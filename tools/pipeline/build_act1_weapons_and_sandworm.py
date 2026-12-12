import io, json, math, re, struct
from pathlib import Path
import cv2
import numpy as np
from PIL import Image

ROOT = (Path(__file__).resolve().parents[3] / "ps4_2.5d")
GAME = Path(__file__).resolve().parents[2]
MODELS_DIR = GAME / "models"
MODELS_DIR.mkdir(parents=True, exist_ok=True)

# 1. Build GUID -> path map inside Weapons directory
guid_map = {}
for meta in (ROOT / "Assets/Party/Actors/Weapons").rglob("*.meta"):
    txt = meta.read_text(errors="ignore")
    m = re.search(r"guid:\s*([0-9a-f]{32})", txt)
    if m and meta.with_suffix("").exists():
        guid_map[m.group(1)] = meta.with_suffix("")

FMT_BYTES = {
    0: (4, "<f"), 1: (2, "<e"), 2: (1, "<B"), 3: (1, "<b"),
    4: (2, "<H"), 5: (2, "<h"), 6: (1, "<B"), 7: (1, "<b"),
    8: (2, "<H"), 9: (2, "<h"), 10: (4, "<I"), 11: (4, "<i"),
}

def decode_mat_maintex_png(mat_path: Path) -> bytes:
    mtxt = mat_path.read_text(errors="ignore")
    mt = re.search(r"_MainTex:\s+m_Texture:\s*\{fileID:\s*\d+,\s*guid:\s*([0-9a-f]{32})", mtxt)
    if not mt:
        return b""
    tp = guid_map.get(mt.group(1))
    if not tp:
        return b""
    ttxt = tp.read_text(errors="ignore")
    w = int(re.search(r"m_Width:\s*(\d+)", ttxt).group(1))
    h = int(re.search(r"m_Height:\s*(\d+)", ttxt).group(1))
    tf = int(re.search(r"m_TextureFormat:\s*(\d+)", ttxt).group(1))
    raw = bytes.fromhex(re.search(r"_typelessdata:\s*([0-9a-fA-F]+)", ttxt).group(1))
    if tf == 25:
        im = Image.frombytes("RGBA", (w, h), raw[:w*h], "bcn", 7).transpose(Image.FLIP_TOP_BOTTOM)
    elif tf == 4:
        im = Image.frombytes("RGBA", (w, h), raw[:w*h*4]).transpose(Image.FLIP_TOP_BOTTOM)
    else:
        im = Image.frombytes("RGB", (w, h), raw[:w*h*3]).convert("RGBA").transpose(Image.FLIP_TOP_BOTTOM)
    r, g, b, _ = im.split()
    im = Image.merge("RGBA", (r, g, b, Image.new("L", im.size, 255)))
    buf = io.BytesIO()
    im.save(buf, format="PNG")
    return buf.getvalue()

def parse_unity_mesh(mesh_path: Path):
    txt = mesh_path.read_text(errors="ignore")
    vcount = int(re.search(r"m_VertexCount:\s*(\d+)", txt).group(1))
    ch_block = txt.split("m_Channels:")[1].split("m_DataSize:")[0]
    channels = [tuple(int(x) for x in cm.groups()) for cm in re.finditer(r"stream:\s*(\d+)\s+offset:\s*(\d+)\s+format:\s*(\d+)\s+dimension:\s*(\d+)", ch_block)]
    raw = bytes.fromhex(re.search(r"_typelessdata:\s*([0-9a-fA-F]+)", txt).group(1))
    streams = {}
    for st, off, fmt, dim in channels:
        d = dim & 0xF
        if d:
            streams[st] = max(streams.get(st, 0), off + FMT_BYTES[fmt][0] * d)
    stream_starts, cur = {}, 0
    for st in sorted(streams):
        stream_starts[st] = cur
        cur += (streams[st] * vcount + 15) & ~15

    def rch(ci):
        st, off, fmt, dim = channels[ci]
        d = dim & 0xF
        if d == 0:
            return None
        stride = streams[st]
        bsize, code = FMT_BYTES[fmt]
        buf = np.frombuffer(raw, dtype=np.uint8, count=stride * vcount, offset=stream_starts[st]).reshape(vcount, stride)
        return np.ascontiguousarray(buf[:, off:off + bsize * d]).view(np.dtype(code)).reshape(vcount, d)

    pos = rch(0).astype(np.float32)
    nrm = rch(1).astype(np.float32) if rch(1) is not None else np.tile(np.array([0.0, 1.0, 0.0], dtype=np.float32), (vcount, 1))
    uv0 = rch(4).astype(np.float32) if rch(4) is not None else np.zeros((vcount, 2), dtype=np.float32)
    ifmt = int(re.search(r"m_IndexFormat:\s*(\d+)", txt).group(1))
    ibytes = bytes.fromhex(re.search(r"m_IndexBuffer:\s*([0-9a-fA-F]*)", txt).group(1))
    ibuf = np.frombuffer(ibytes, dtype=np.uint16 if ifmt == 0 else np.uint32)
    bpe = 2 if ifmt == 0 else 4
    sub_sec = txt.split("m_SubMeshes:")[1].split("m_Shapes:")[0]
    subs = []
    for sm in re.finditer(r"firstByte:\s*(\d+)\s+indexCount:\s*(\d+)", sub_sec):
        fb, ic = int(sm.group(1)), int(sm.group(2))
        subs.append(ibuf[fb // bpe : fb // bpe + ic].astype(np.uint32))
    idx = np.concatenate(subs, axis=0)
    return pos, nrm, uv0, idx

def write_single_pbr_glb(out_path: Path, name: str, pos: np.ndarray, nrm: np.ndarray, uv: np.ndarray, idx: np.ndarray,
                         albedo_png: bytes, normal_png: bytes = b"", metallic: float = 0.35, roughness: float = 0.42):
    pos = np.ascontiguousarray(pos, dtype=np.float32)
    nrm = np.ascontiguousarray(nrm, dtype=np.float32)
    nl = np.linalg.norm(nrm, axis=1, keepdims=True)
    nrm = np.where(nl > 1e-6, nrm / np.maximum(nl, 1e-6), np.array([0.0, 1.0, 0.0], dtype=np.float32)).astype(np.float32)
    uv = np.ascontiguousarray(uv, dtype=np.float32)
    idx = np.ascontiguousarray(idx, dtype=np.uint32)

    bin_chunks = []
    bvs = []
    accs = []

    def push_bytes(b: bytes, target=None):
        off = sum(len(c) for c in bin_chunks)
        pad = (4 - (len(b) % 4)) % 4
        bin_chunks.append(b + b"\x00" * pad)
        bv = {"buffer": 0, "byteOffset": off, "byteLength": len(b)}
        if target is not None:
            bv["target"] = target
        bvs.append(bv)
        return len(bvs) - 1

    bv_pos = push_bytes(pos.tobytes(), 34962)
    accs.append({
        "bufferView": bv_pos, "componentType": 5126, "count": len(pos), "type": "VEC3",
        "min": pos.min(axis=0).tolist(), "max": pos.max(axis=0).tolist()
    })
    bv_nrm = push_bytes(nrm.tobytes(), 34962)
    accs.append({"bufferView": bv_nrm, "componentType": 5126, "count": len(nrm), "type": "VEC3"})
    bv_uv = push_bytes(uv.tobytes(), 34962)
    accs.append({"bufferView": bv_uv, "componentType": 5126, "count": len(uv), "type": "VEC2"})
    bv_idx = push_bytes(idx.tobytes(), 34963)
    accs.append({"bufferView": bv_idx, "componentType": 5125, "count": len(idx), "type": "SCALAR"})

    images = []
    textures = []
    bv_alb = push_bytes(albedo_png)
    images.append({"bufferView": bv_alb, "mimeType": "image/png"})
    textures.append({"source": 0, "sampler": 0})

    mat = {
        "name": name + "_Mat",
        "doubleSided": True,
        "pbrMetallicRoughness": {
            "baseColorTexture": {"index": 0},
            "metallicFactor": metallic,
            "roughnessFactor": roughness,
        }
    }
    if normal_png:
        bv_npng = push_bytes(normal_png)
        images.append({"bufferView": bv_npng, "mimeType": "image/png"})
        textures.append({"source": 1, "sampler": 0})
        mat["normalTexture"] = {"index": 1, "scale": 1.0}

    bin_blob = b"".join(bin_chunks)
    gltf = {
        "asset": {"version": "2.0", "generator": "PSIV_Act1_GLB_Builder"},
        "scene": 0,
        "scenes": [{"nodes": [0]}],
        "nodes": [{"name": name, "mesh": 0}],
        "meshes": [{
            "name": name,
            "primitives": [{
                "attributes": {"POSITION": 0, "NORMAL": 1, "TEXCOORD_0": 2},
                "indices": 3,
                "material": 0
            }]
        }],
        "materials": [mat],
        "textures": textures,
        "images": images,
        "samplers": [{"magFilter": 9729, "minFilter": 9987, "wrapS": 10497, "wrapT": 10497}],
        "accessors": accs,
        "bufferViews": bvs,
        "buffers": [{"byteLength": len(bin_blob)}]
    }
    jbytes = json.dumps(gltf, separators=(",", ":")).encode("utf-8")
    jpad = (4 - (len(jbytes) % 4)) % 4
    jbytes += b" " * jpad
    total_len = 12 + 8 + len(jbytes) + 8 + len(bin_blob)
    with open(out_path, "wb") as f:
        f.write(struct.pack("<III", 0x46546C67, 2, total_len))
        f.write(struct.pack("<II", len(jbytes), 0x4E4F534A))
        f.write(jbytes)
        f.write(struct.pack("<II", len(bin_blob), 0x004E4942))
        f.write(bin_blob)
    print(f"Built {out_path.name}: {len(pos):,d} verts, {len(idx)//3:,d} tris, {out_path.stat().st_size/1024:.1f} KB")

# === A. Export Demi's Original 3D Assault Rifle `fulmen_gun.glb` ===
fulmen_dir = ROOT / "Assets/Party/Actors/Weapons/Fulmen"
f_pos_l, f_nrm_l, f_uv_l, f_idx_l = [], [], [], []
v_off = 0
for part in ["Main", "PartA", "PartC", "PartD"]:
    mp = fulmen_dir / "Geometry" / f"Original_Equip_Gun_AssaultRifle_Fulmen_{part}_Model.asset"
    p, n, u, ix = parse_unity_mesh(mp)
    # Convert Unity LH (x, y, z) -> Godot RH (x, y, -z), flip winding, flip V (1 - v)
    p[:, 2] *= -1.0
    n[:, 2] *= -1.0
    u[:, 1] = 1.0 - u[:, 1]
    ix = ix.reshape(-1, 3)[:, [0, 2, 1]].reshape(-1) + v_off
    f_pos_l.append(p); f_nrm_l.append(n); f_uv_l.append(u); f_idx_l.append(ix)
    v_off += len(p)

fulmen_png = decode_mat_maintex_png(fulmen_dir / "Imported/Original_Fulmen.mat")
write_single_pbr_glb(
    MODELS_DIR / "fulmen_gun.glb", "FulmenRifle",
    np.concatenate(f_pos_l), np.concatenate(f_nrm_l), np.concatenate(f_uv_l), np.concatenate(f_idx_l),
    fulmen_png, metallic=0.62, roughness=0.30
)

# === B. Export Chaz's Original 3D Broadsword `steel_sword.glb` ===
steel_dir = ROOT / "Assets/Party/Actors/Weapons/Steel"
sp, sn, su, six = parse_unity_mesh(steel_dir / "Geometry/Steel.asset")
sp[:, 2] *= -1.0
sn[:, 2] *= -1.0
su[:, 1] = 1.0 - su[:, 1]
six = six.reshape(-1, 3)[:, [0, 2, 1]].reshape(-1)
steel_png = decode_mat_maintex_png(steel_dir / "Imported/Original_Steel.mat")
write_single_pbr_glb(
    MODELS_DIR / "steel_sword.glb", "SteelSword",
    sp, sn, su, six,
    steel_png, metallic=0.78, roughness=0.22
)

# === C. Sculpt True 3D Giant Armored Motavia Sandworm `sandworm.glb` (玛依鲁巨型沙地虫, ~28k tris, 2K PBR) ===
# UV Atlas Layout:
#   v in [0.00, 0.55]: Segmented ochre-amber armored chitin carapace & ventral belly plates with dark inter-ring grooves & pores
#   v in [0.55, 0.78]: Bioluminescent crimson-violet fleshy inner gullet & mandible gum tissue
#   v in [0.78, 0.90]: Curved ivory-keratin predator fangs & dorsal chitin spines
#   v in [0.90, 1.00]: Granular Motavia golden desert sand mound & sandstone pebbles at base y=0.0
TW, TH = 1024, 1024
rng = np.random.default_rng(42)
uu = np.linspace(0, 1, TW, dtype=np.float32)[None, :]
vv = np.linspace(0, 1, TH, dtype=np.float32)[:, None]

noise_fine = cv2.GaussianBlur(rng.uniform(-1, 1, (TH, TW)).astype(np.float32), (0, 0), 1.6)
noise_med = cv2.GaussianBlur(rng.uniform(-1, 1, (TH, TW)).astype(np.float32), (0, 0), 5.5)

tex_rgb = np.zeros((TH, TW, 3), dtype=np.float32)
h_map = np.zeros((TH, TW), dtype=np.float32)

# 1) Carapace & ventral plates (v: 0..0.55)
m1 = (vv < 0.55)
v1 = np.clip(vv / 0.55, 0.0, 1.0)
seg_wave = np.abs(np.sin(v1 * math.pi * 16.0)) ** 0.55
belly_mask = np.exp(-((uu - 0.5) / 0.19) ** 2)  # Center of U is ventral belly, sides/edges are dorsal armor!
dorsal_col = np.array([0.36, 0.20, 0.09], dtype=np.float32)
groove_col = np.array([0.09, 0.04, 0.02], dtype=np.float32)
belly_col = np.array([0.52, 0.37, 0.21], dtype=np.float32)
rib_wave = 0.5 + 0.5 * np.cos(v1 * math.pi * 32.0)
base_c = groove_col[None, None, :] * (1.0 - seg_wave[..., None]) + dorsal_col[None, None, :] * seg_wave[..., None]
belly_c = belly_col[None, None, :] * (0.72 + 0.28 * rib_wave[..., None])
c1 = base_c * (1.0 - 0.78 * belly_mask[..., None]) + belly_c * (0.78 * belly_mask[..., None])
c1 += noise_med[..., None] * 0.06 + noise_fine[..., None] * 0.035
tex_rgb = np.where(m1[..., None], c1, tex_rgb)
h_map = np.where(m1, seg_wave * 0.75 + noise_med * 0.22 + noise_fine * 0.12, h_map)

# 2) Inner crimson-violet maw / gullet (v: 0.55..0.78)
m2 = (vv >= 0.55) & (vv < 0.78)
v2 = np.clip((vv - 0.55) / 0.23, 0.0, 1.0)
vein = 0.5 + 0.5 * np.sin(uu * math.pi * 24.0 + noise_med * 4.0)
c2 = np.array([0.28, 0.04, 0.08])[None, None, :] * (1.0 - v2[..., None]*0.45) + np.array([0.58, 0.12, 0.18])[None, None, :] * (vein[..., None] * 0.35)
tex_rgb = np.where(m2[..., None], c2, tex_rgb)
h_map = np.where(m2, vein * 0.45 + noise_fine * 0.15, h_map)

# 3) Ivory fangs & dark-tipped chitin spines (v: 0.78..0.90)
m3 = (vv >= 0.78) & (vv < 0.90)
v3 = np.clip((vv - 0.78) / 0.12, 0.0, 1.0)  # 0=root, 1=tip
c3 = np.array([0.20, 0.12, 0.06])[None, None, :] * (1.0 - v3[..., None]) + np.array([0.68, 0.60, 0.46])[None, None, :] * v3[..., None]
c3 = c3 + noise_fine[..., None] * 0.03
tex_rgb = np.where(m3[..., None], c3, tex_rgb)
h_map = np.where(m3, 0.5 + noise_fine * 0.08, h_map)

# 4) Desert sand crater mound (v: 0.90..1.00)
m4 = (vv >= 0.90)
c4 = np.array([0.46, 0.34, 0.19])[None, None, :] + noise_med[..., None] * 0.06 + noise_fine[..., None] * 0.04
tex_rgb = np.where(m4[..., None], c4, tex_rgb)
h_map = np.where(m4, 0.4 + noise_fine * 0.35 + noise_med * 0.25, h_map)

alb_u8 = np.clip(tex_rgb * 255.0, 0, 255).astype(np.uint8)
buf_alb = io.BytesIO()
Image.fromarray(alb_u8, mode="RGB").convert("RGBA").save(buf_alb, format="PNG")

gx = cv2.Sobel(h_map, cv2.CV_32F, 1, 0, ksize=3) * 3.2
gy = cv2.Sobel(h_map, cv2.CV_32F, 0, 1, ksize=3) * 3.2
nz = np.ones_like(h_map)
ln = np.sqrt(gx*gx + gy*gy + nz*nz)
nrm_u8 = np.stack([(gx/ln*0.5+0.5)*255, (-gy/ln*0.5+0.5)*255, (nz/ln*0.5+0.5)*255], axis=-1).clip(0, 255).astype(np.uint8)
buf_nrm = io.BytesIO()
Image.fromarray(nrm_u8, mode="RGB").save(buf_nrm, format="PNG")

sw_v, sw_n, sw_u, sw_i = [], [], [], []

def add_grid_mesh(P: np.ndarray, U: np.ndarray, V: np.ndarray, flip_winding: bool = False):
    # P: (R, C, 3), U, V: (R, C)
    R, C, _ = P.shape
    base = sum(len(x) for x in sw_v)
    dPdu = np.gradient(P, axis=1)
    dPdv = np.gradient(P, axis=0)
    N = np.cross(dPdu, dPdv)
    if flip_winding:
        N = -N
    nl = np.linalg.norm(N, axis=2, keepdims=True)
    N = np.where(nl > 1e-7, N / np.maximum(nl, 1e-7), np.array([0.0, 1.0, 0.0]))
    sw_v.append(P.reshape(-1, 3))
    sw_n.append(N.reshape(-1, 3))
    sw_u.append(np.stack([U, V], axis=-1).reshape(-1, 2))
    r_idx = np.arange(R - 1)[:, None]
    c_idx = np.arange(C - 1)[None, :]
    i00 = base + r_idx * C + c_idx
    i01 = i00 + 1
    i10 = i00 + C
    i11 = i10 + 1
    if not flip_winding:
        tris = np.stack([i00, i10, i11, i00, i11, i01], axis=-1).reshape(-1)
    else:
        tris = np.stack([i00, i11, i10, i00, i01, i11], axis=-1).reshape(-1)
    sw_i.append(tris)

# 1) Main Arched S-Curve Segmented Worm Body (112 rings x 64 radial cols = 14k tris)
# Emerges from y=0.0 sand pit, coils slightly in X, rears up to y=2.55m, and pitches forward toward +Z (heroes)!
R_BODY, C_BODY = 112, 64
t = np.linspace(0.0, 1.0, R_BODY)[:, None]
th = np.linspace(0.0, 2.0 * math.pi, C_BODY)[None, :]

# Spine curve C(t)
cx = 0.24 * np.sin(t * math.pi * 1.65)
cy = 2.48 * np.sin(t * math.pi * 0.66) ** 0.88
cz = -0.52 + 0.42 * (t ** 1.35) + 0.28 * (t ** 3.2)
spine = np.concatenate([cx, cy, cz], axis=1)  # (R, 3)

tang = np.gradient(spine, axis=0)
tang /= np.linalg.norm(tang, axis=1, keepdims=True)
ref_x = np.array([1.0, 0.0, 0.0])[None, :]
bnrm = np.cross(tang, ref_x)
bnrm /= np.linalg.norm(bnrm, axis=1, keepdims=True)
nvec = np.cross(bnrm, tang)  # Points roughly right/outward; bnrm points forward/upward

# Body radius with 14 deeply sculpted armored chitin segments + dorsal ridge + flattened ventral belly!
seg_bulge = 1.0 + 0.115 * np.abs(np.sin(t * math.pi * 14.0)) ** 0.65 - 0.065 * (np.cos(t * math.pi * 28.0) > 0.72)
taper = (0.98 - 0.22 * (t ** 1.6)) * (0.72 + 0.28 * np.sin(np.clip(t / 0.12, 0.0, 1.0) * math.pi * 0.5))
base_rad = 0.76 * taper * seg_bulge
# th=0 points forward (+Z/belly), th=pi points dorsal (-Z/back)
belly_flat = 1.0 - 0.12 * np.maximum(0.0, np.cos(th)) ** 2
dorsal_keel = 1.0 + 0.10 * np.maximum(0.0, -np.cos(th)) ** 4
rad = base_rad * belly_flat * dorsal_keel

# Build 3D points around spine: nvec is lateral (X), bnrm is forward-ventral (+Z/-Y)
P_body = (
    spine[:, None, :]
    + (rad * np.sin(th))[..., None] * nvec[:, None, :]
    + (rad * np.cos(th))[..., None] * bnrm[:, None, :]
)
P_body[..., 1] = np.maximum(0.0, P_body[..., 1])
U_body = np.broadcast_to(0.5 + (th - math.pi) / (2.0 * math.pi), (R_BODY, C_BODY)).copy()
V_body = np.broadcast_to(0.02 + 0.51 * t, (R_BODY, C_BODY)).copy()
add_grid_mesh(P_body, U_body, V_body, flip_winding=True)

# 2) Inner Recessed Bioluminescent Crimson Maw Tunnel at Head Tip (t=1.0)
head_c = spine[-1]
head_T = tang[-1]     # Points forward/down toward party!
head_N = nvec[-1]     # Right
head_B = bnrm[-1]     # Ventral/forward
head_r = float(base_rad[-1, 0]) * 0.92

R_MAW, C_MAW = 20, 48
tm = np.linspace(0.0, 1.0, R_MAW)[:, None]
thm = np.linspace(0.0, 2.0 * math.pi, C_MAW)[None, :]
rm = head_r * (1.0 - 0.82 * (tm ** 1.15)) * (1.0 + 0.06 * np.cos(thm * 5.0))
P_maw = (
    head_c[None, None, :]
    - (tm * 0.72)[..., None] * head_T[None, None, :]
    + (rm * np.sin(thm))[..., None] * head_N[None, None, :]
    + (rm * np.cos(thm))[..., None] * head_B[None, None, :]
)
add_grid_mesh(
    P_maw,
    np.broadcast_to(thm / (2.0 * math.pi), (R_MAW, C_MAW)).copy(),
    np.broadcast_to(0.57 + 0.19 * tm, (R_MAW, C_MAW)).copy(),
    flip_winding=False
)

# 3) 5 Articulated Outer Mandible Jaws + 25 Curved Inner Ivory Predator Fangs!
def add_curved_horn(root_p, dir_out, dir_fwd, base_r, length, bend, v0, v1, r_steps=14, c_steps=14):
    ts = np.linspace(0.0, 1.0, r_steps)[:, None]
    ang = np.linspace(0.0, 2.0 * math.pi, c_steps)[None, :]
    d_out = dir_out / max(np.linalg.norm(dir_out), 1e-6)
    d_fwd = dir_fwd / max(np.linalg.norm(dir_fwd), 1e-6)
    d_side = np.cross(d_fwd, d_out)
    d_side /= max(np.linalg.norm(d_side), 1e-6)
    d_out = np.cross(d_side, d_fwd)

    sp = (
        root_p[None, :]
        + (ts * length) * d_fwd[None, :]
        + (bend * (ts ** 1.8) * length) * d_out[None, :]
    )
    rr = base_r * ((1.0 - ts) ** 0.82) * (1.0 + 0.15 * np.sin(ts * math.pi))
    P_h = (
        sp[:, None, :]
        + (rr * np.cos(ang))[..., None] * d_out[None, None, :]
        + (rr * np.sin(ang))[..., None] * d_side[None, None, :]
    )
    add_grid_mesh(
        P_h,
        np.broadcast_to(ang / (2.0 * math.pi), (r_steps, c_steps)).copy(),
        np.broadcast_to(v0 + (v1 - v0) * ts, (r_steps, c_steps)).copy(),
        flip_winding=False
    )

# 5 giant outer chitin mandibles flaring around the circular maw
for k in range(5):
    phi = k * (2.0 * math.pi / 5.0) + math.pi * 0.2
    radial = math.sin(phi) * head_N + math.cos(phi) * head_B
    root_p = head_c + radial * (head_r * 0.88) - head_T * 0.06
    # Flare slightly outward then hook inward fiercely!
    fwd_dir = head_T * 0.86 + radial * 0.48
    add_curved_horn(root_p, -radial, fwd_dir, 0.19, 0.72, 0.58, 0.79, 0.89, 16, 18)

# 2 rings of razor-sharp curved inner ivory teeth (15 outer + 10 deep throat fangs)
for ring_i, (n_teeth, r_mul, depth_off, flen, frad) in enumerate([(15, 0.80, 0.05, 0.34, 0.058), (10, 0.54, 0.26, 0.26, 0.045)]):
    for k in range(n_teeth):
        phi = (k + 0.5 * ring_i) * (2.0 * math.pi / n_teeth)
        radial = math.sin(phi) * head_N + math.cos(phi) * head_B
        root_p = head_c + radial * (head_r * r_mul) - head_T * depth_off
        fwd_dir = head_T * 0.72 - radial * 0.35
        add_curved_horn(root_p, -radial, fwd_dir, frad, flen, 0.45, 0.80, 0.895, 10, 10)

# Dorsal dual rows of backward-swept armored chitin spines along segments!
for seg_k in range(2, 13):
    ri = int(seg_k * (R_BODY / 14.0))
    sc = spine[ri]
    sT = tang[ri]
    sN = nvec[ri]
    sB = bnrm[ri]
    sr = float(base_rad[ri, 0])
    for side in [-0.34, 0.0, 0.34]:
        dorsal_dir = -sB * math.cos(side) + sN * math.sin(side)
        root_p = sc + dorsal_dir * (sr * 0.94)
        spine_len = (0.34 if side == 0.0 else 0.24) * (1.05 - 0.35 * (ri / R_BODY))
        add_curved_horn(root_p, -sT, dorsal_dir * 0.85 - sT * 0.45, 0.065 if side == 0.0 else 0.048, spine_len, 0.32, 0.785, 0.88, 10, 10)

# 4) Grounded Desert Sand-Crater Eruption Collar at y = 0.0 (no floating gap!)
R_SAND, C_SAND = 18, 56
ts_m = np.linspace(0.0, 1.0, R_SAND)[:, None]
ths_m = np.linspace(0.0, 2.0 * math.pi, C_SAND)[None, :]
r_inner = 0.56
r_outer = 1.52 + 0.14 * np.sin(ths_m * 5.0) + 0.08 * np.cos(ths_m * 9.0)
rs = r_inner + (r_outer - r_inner) * ts_m
# Rises to a jagged crater lip at ts_m ~ 0.28, then slopes down cleanly to y = 0.0 at ts_m = 1.0!
ys = 0.36 * np.sin(np.clip(ts_m, 0.0, 1.0) * math.pi) ** 0.75 * (1.0 - ts_m * 0.65) * (1.0 + 0.22 * np.sin(ths_m * 7.0))
ys[-1, :] = 0.0
ys[0, :] = 0.02
base_x, base_z = float(spine[0, 0]), float(spine[0, 2])
P_sand = np.stack([
    base_x + rs * np.sin(ths_m),
    ys,
    base_z + rs * np.cos(ths_m)
], axis=-1)
add_grid_mesh(
    P_sand,
    np.broadcast_to(ths_m / (2.0 * math.pi), (R_SAND, C_SAND)).copy(),
    np.broadcast_to(0.91 + 0.08 * ts_m, (R_SAND, C_SAND)).copy(),
    flip_winding=True
)

write_single_pbr_glb(
    MODELS_DIR / "sandworm.glb", "MotaviaGiantSandworm",
    np.concatenate(sw_v), np.concatenate(sw_n), np.concatenate(sw_u), np.concatenate(sw_i),
    buf_alb.getvalue(), normal_png=buf_nrm.getvalue(), metallic=0.14, roughness=0.46
)
