import io, json, math, struct
from pathlib import Path
import cv2
import numpy as np
from PIL import Image

GAME = Path(__file__).resolve().parents[2]
MODELS_DIR = GAME / "models"
MODELS_DIR.mkdir(parents=True, exist_ok=True)

def write_pbr_glb(out_path: Path, name: str, pos: np.ndarray, nrm: np.ndarray, uv: np.ndarray, idx: np.ndarray,
                  albedo_png: bytes, normal_png: bytes = b"", metallic: float = 0.45, roughness: float = 0.38):
    pos = np.ascontiguousarray(pos, dtype=np.float32)
    nrm = np.ascontiguousarray(nrm, dtype=np.float32)
    nl = np.linalg.norm(nrm, axis=1, keepdims=True)
    nrm = np.where(nl > 1e-6, nrm / np.maximum(nl, 1e-6), np.array([0.0, 1.0, 0.0], dtype=np.float32)).astype(np.float32)
    uv = np.ascontiguousarray(uv, dtype=np.float32)
    idx = np.ascontiguousarray(idx, dtype=np.uint32)

    bin_chunks, bvs, accs = [], [], []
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
    accs.append({"bufferView": bv_pos, "componentType": 5126, "count": len(pos), "type": "VEC3",
                 "min": pos.min(axis=0).tolist(), "max": pos.max(axis=0).tolist()})
    bv_nrm = push_bytes(nrm.tobytes(), 34962)
    accs.append({"bufferView": bv_nrm, "componentType": 5126, "count": len(nrm), "type": "VEC3"})
    bv_uv = push_bytes(uv.tobytes(), 34962)
    accs.append({"bufferView": bv_uv, "componentType": 5126, "count": len(uv), "type": "VEC2"})
    bv_idx = push_bytes(idx.tobytes(), 34963)
    accs.append({"bufferView": bv_idx, "componentType": 5125, "count": len(idx), "type": "SCALAR"})

    images, textures = [], []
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
        bv_np = push_bytes(normal_png)
        images.append({"bufferView": bv_np, "mimeType": "image/png"})
        textures.append({"source": 1, "sampler": 0})
        mat["normalTexture"] = {"index": 1, "scale": 1.0}

    bin_blob = b"".join(bin_chunks)
    gltf = {
        "asset": {"version": "2.0", "generator": "PSIV_Act2_GLB_Builder"},
        "scene": 0,
        "scenes": [{"nodes": [0]}],
        "nodes": [{"name": name, "mesh": 0}],
        "meshes": [{"name": name, "primitives": [{"attributes": {"POSITION": 0, "NORMAL": 1, "TEXCOORD_0": 2}, "indices": 3, "material": 0}]}],
        "materials": [mat],
        "textures": textures,
        "images": images,
        "samplers": [{"magFilter": 9729, "minFilter": 9987, "wrapS": 10497, "wrapT": 10497}],
        "accessors": accs,
        "bufferViews": bvs,
        "buffers": [{"byteLength": len(bin_blob)}]
    }
    jb = json.dumps(gltf, separators=(",", ":")).encode("utf-8")
    jb += b" " * ((4 - (len(jb) % 4)) % 4)
    with open(out_path, "wb") as f:
        f.write(struct.pack("<III", 0x46546C67, 2, 12 + 8 + len(jb) + 8 + len(bin_blob)))
        f.write(struct.pack("<II", len(jb), 0x4E4F534A)); f.write(jb)
        f.write(struct.pack("<II", len(bin_blob), 0x004E4942)); f.write(bin_blob)
    print(f"Built {out_path.name}: {len(pos):,d} verts, {len(idx)//3:,d} tris, {out_path.stat().st_size/1024:.1f} KB")

class MeshBuilder:
    def __init__(self):
        self.v, self.n, self.u, self.i = [], [], [], []

    def count(self):
        return sum(len(x) for x in self.v)

    def add_grid(self, P: np.ndarray, U: np.ndarray, V: np.ndarray, flip: bool = False):
        R, C, _ = P.shape
        base = self.count()
        dPdu = np.gradient(P, axis=1)
        dPdv = np.gradient(P, axis=0)
        N = np.cross(dPdu, dPdv)
        if flip:
            N = -N
        nl = np.linalg.norm(N, axis=2, keepdims=True)
        N = np.where(nl > 1e-7, N / np.maximum(nl, 1e-7), np.array([0.0, 1.0, 0.0]))
        self.v.append(P.reshape(-1, 3))
        self.n.append(N.reshape(-1, 3))
        self.u.append(np.stack([U, V], axis=-1).reshape(-1, 2))
        r_i = np.arange(R - 1)[:, None]
        c_i = np.arange(C - 1)[None, :]
        i00 = base + r_i * C + c_i
        i01, i10, i11 = i00 + 1, i00 + C, i00 + C + 1
        tris = np.stack([i00, i11, i10, i00, i01, i11] if flip else [i00, i10, i11, i00, i11, i01], axis=-1).reshape(-1)
        self.i.append(tris)

    def add_box(self, center, size, u_range=(0.05, 0.45), v_range=(0.05, 0.45), rot_x=0.0, rot_y=0.0, rot_z=0.0):
        cx, cy, cz = center
        sx, sy, sz = size[0]*0.5, size[1]*0.5, size[2]*0.5
        rx, ry, rz = math.radians(rot_x), math.radians(rot_y), math.radians(rot_z)
        Rx = np.array([[1,0,0],[0,math.cos(rx),-math.sin(rx)],[0,math.sin(rx),math.cos(rx)]])
        Ry = np.array([[math.cos(ry),0,math.sin(ry)],[0,1,0],[-math.sin(ry),0,math.cos(ry)]])
        Rz = np.array([[math.cos(rz),-math.sin(rz),0],[math.sin(rz),math.cos(rz),0],[0,0,1]])
        Rmat = Ry @ Rx @ Rz
        faces = [
            ([[-sx,-sy, sz],[ sx,-sy, sz],[ sx, sy, sz],[-sx, sy, sz]], [0,0,1]),
            ([[ sx,-sy,-sz],[-sx,-sy,-sz],[-sx, sy,-sz],[ sx, sy,-sz]], [0,0,-1]),
            ([[-sx,-sy,-sz],[-sx,-sy, sz],[-sx, sy, sz],[-sx, sy,-sz]], [-1,0,0]),
            ([[ sx,-sy, sz],[ sx,-sy,-sz],[ sx, sy,-sz],[ sx, sy, sz]], [1,0,0]),
            ([[-sx, sy, sz],[ sx, sy, sz],[ sx, sy,-sz],[-sx, sy,-sz]], [0,1,0]),
            ([[-sx,-sy,-sz],[ sx,-sy,-sz],[ sx,-sy, sz],[-sx,-sy, sz]], [0,-1,0]),
        ]
        u0, u1 = u_range; v0, v1 = v_range
        for pts, nrm in faces:
            base = self.count()
            p_rot = (np.array(pts, dtype=np.float32) @ Rmat.T) + np.array([cx, cy, cz], dtype=np.float32)
            n_rot = np.broadcast_to((np.array(nrm, dtype=np.float32) @ Rmat.T), (4, 3)).copy()
            self.v.append(p_rot)
            self.n.append(n_rot)
            self.u.append(np.array([[u0,v0],[u1,v0],[u1,v1],[u0,v1]], dtype=np.float32))
            self.i.append(np.array([base, base+1, base+2, base, base+2, base+3], dtype=np.uint32))

    def add_tube(self, spine: np.ndarray, radii: np.ndarray, v0: float, v1: float, c_steps: int = 24):
        R = len(spine)
        tang = np.gradient(spine, axis=0)
        tang /= np.maximum(np.linalg.norm(tang, axis=1, keepdims=True), 1e-6)
        up = np.array([0.0, 0.0, 1.0]) if abs(float(tang[0, 1])) > 0.9 else np.array([0.0, 1.0, 0.0])
        n1 = np.cross(tang, up[None, :])
        nl = np.linalg.norm(n1, axis=1, keepdims=True)
        n1 = np.where(nl > 1e-5, n1 / np.maximum(nl, 1e-5), np.array([1.0, 0.0, 0.0]))
        n2 = np.cross(tang, n1)
        th = np.linspace(0.0, 2.0 * math.pi, c_steps)[None, :]
        rr = radii[:, None]
        P = spine[:, None, :] + (rr * np.cos(th))[..., None] * n1[:, None, :] + (rr * np.sin(th))[..., None] * n2[:, None, :]
        U = np.broadcast_to(th / (2.0 * math.pi), (R, c_steps)).copy()
        V = np.broadcast_to(np.linspace(v0, v1, R)[:, None], (R, c_steps)).copy()
        self.add_grid(P, U, V, flip=True)

def make_scifi_atlas():
    # Shared high-detail 1024x1024 sci-fi PBR atlas:
    # v in [0.00, 0.45]: Brushed dark gunmetal-cobalt titanium armor plates & panel seams
    # v in [0.45, 0.72]: Glowing cyan-emerald holographic AI glass core & neural circuit grid
    # v in [0.72, 0.86]: Glowing crimson-amber plasma cannon / visor / treasure lock energy
    # v in [0.86, 1.00]: Burnished antique gold-bronze trim & ribbed cable conduit
    W, H = 1024, 1024
    rng = np.random.default_rng(77)
    uu = np.linspace(0, 1, W, dtype=np.float32)[None, :]
    vv = np.linspace(0, 1, H, dtype=np.float32)[:, None]
    nf = cv2.GaussianBlur(rng.uniform(-1, 1, (H, W)).astype(np.float32), (0, 0), 1.4)
    rgb = np.zeros((H, W, 3), dtype=np.float32)
    hmap = np.zeros((H, W), dtype=np.float32)

    # 1) Dark gunmetal-cobalt titanium armor
    m1 = (vv < 0.45)
    seam_x = (np.abs(np.sin(uu * math.pi * 8.0)) > 0.97).astype(np.float32)
    seam_y = (np.abs(np.sin(vv * math.pi * 18.0)) > 0.96).astype(np.float32)
    seam = np.maximum(seam_x, seam_y)
    c1 = np.array([0.19, 0.23, 0.30])[None, None, :] * (1.0 - 0.55 * seam[..., None]) + nf[..., None] * 0.02
    rgb = np.where(m1[..., None], c1, rgb)
    hmap = np.where(m1, 0.6 - 0.45 * seam + nf * 0.08, hmap)

    # 2) Cyan-emerald holographic AI core & neural circuits
    m2 = (vv >= 0.45) & (vv < 0.72)
    grid_c = np.maximum((np.abs(np.sin(uu * math.pi * 24.0)) > 0.90), (np.abs(np.sin(vv * math.pi * 40.0)) > 0.90)).astype(np.float32)
    pulse = 0.5 + 0.5 * np.sin((vv - 0.45) / 0.27 * math.pi * 6.0)
    c2 = np.array([0.06, 0.36, 0.38])[None, None, :] + np.array([0.18, 0.52, 0.48])[None, None, :] * (0.45 * pulse[..., None] + 0.55 * grid_c[..., None])
    rgb = np.where(m2[..., None], c2, rgb)
    hmap = np.where(m2, 0.5 + 0.3 * grid_c, hmap)

    # 3) Crimson-amber optic visor / plasma energy
    m3 = (vv >= 0.72) & (vv < 0.86)
    glow = 0.65 + 0.35 * np.sin(uu * math.pi * 12.0)
    c3 = np.array([0.68, 0.14, 0.18])[None, None, :] * glow[..., None]
    rgb = np.where(m3[..., None], c3, rgb)
    hmap = np.where(m3, 0.5, hmap)

    # 4) Burnished gold-bronze trim & ribbed cable
    m4 = (vv >= 0.86)
    rib = 0.5 + 0.5 * np.sin(vv * math.pi * 90.0)
    c4 = np.array([0.52, 0.38, 0.16])[None, None, :] * (0.72 + 0.28 * rib[..., None]) + nf[..., None] * 0.025
    rgb = np.where(m4[..., None], c4, rgb)
    hmap = np.where(m4, rib * 0.6 + nf * 0.1, hmap)

    ba = io.BytesIO()
    Image.fromarray(np.clip(rgb * 255.0, 0, 255).astype(np.uint8), "RGB").convert("RGBA").save(ba, format="PNG")
    gx = cv2.Sobel(hmap, cv2.CV_32F, 1, 0, ksize=3) * 2.8
    gy = cv2.Sobel(hmap, cv2.CV_32F, 0, 1, ksize=3) * 2.8
    nz = np.ones_like(hmap)
    ln = np.sqrt(gx*gx + gy*gy + nz*nz)
    n_u8 = np.stack([(gx/ln*0.5+0.5)*255, (-gy/ln*0.5+0.5)*255, (nz/ln*0.5+0.5)*255], axis=-1).clip(0, 255).astype(np.uint8)
    bn = io.BytesIO()
    Image.fromarray(n_u8, "RGB").save(bn, format="PNG")
    return ba.getvalue(), bn.getvalue()

alb_png, nrm_png = make_scifi_atlas()

# === 1. `models/seed_core.glb` — Bio-Plant AI Supercomputer "Seed" (希德 3D 生物主机, ~18k tris) ===
mb_seed = MeshBuilder()
# Tiered octagonal titanium pedestal at y=0.0..0.52m
for y0, y1, r0, r1 in [(0.0, 0.22, 1.48, 1.32), (0.22, 0.48, 1.32, 1.02), (2.55, 2.88, 1.05, 1.36)]:
    sp = np.array([[0.0, y0, 0.0], [0.0, (y0+y1)*0.5, 0.0], [0.0, y1, 0.0]])
    mb_seed.add_tube(sp, np.array([r0, (r0+r1)*0.5, r1]), 0.04, 0.40, c_steps=18)
# Central glowing cyan-emerald glass bio-cylinder (y=0.45..2.58m)
sp_cyl = np.stack([np.zeros(24), np.linspace(0.45, 2.58, 24), np.zeros(24)], axis=-1)
mb_seed.add_tube(sp_cyl, np.full(24, 0.72), 0.47, 0.70, c_steps=36)
# Dual inner helical neural DNA strands inside core
for phase in [0.0, math.pi]:
    t_h = np.linspace(0.0, 1.0, 48)
    ang_h = t_h * math.pi * 4.0 + phase
    sp_h = np.stack([0.34 * np.cos(ang_h), 0.52 + t_h * 2.0, 0.34 * np.sin(ang_h)], axis=-1)
    mb_seed.add_tube(sp_h, np.full(48, 0.085), 0.74, 0.84, c_steps=14)
# 8 Heavy ribbed biomechanical cables sweeping from floor anchors into top & base collars
for k in range(8):
    ang = k * (math.pi / 4.0)
    t_c = np.linspace(0.0, 1.0, 28)
    rad_c = 1.45 - 0.42 * np.sin(t_c * math.pi) + 0.18 * (1.0 - t_c)
    sp_c = np.stack([rad_c * math.cos(ang), t_c * 2.72, rad_c * math.sin(ang)], axis=-1)
    mb_seed.add_tube(sp_c, np.full(28, 0.075), 0.87, 0.98, c_steps=14)
# 2 Tilted holographic orbital data rings
for tilt_deg, rad_r in [(22.0, 1.18), (-24.0, 1.28)]:
    t_r = np.linspace(0.0, 2.0 * math.pi, 48)
    tl = math.radians(tilt_deg)
    x_r = rad_r * np.cos(t_r)
    y_r = 1.55 + rad_r * np.sin(t_r) * math.sin(tl)
    z_r = rad_r * np.sin(t_r) * math.cos(tl)
    mb_seed.add_tube(np.stack([x_r, y_r, z_r], axis=-1), np.full(48, 0.042), 0.48, 0.70, c_steps=10)

write_pbr_glb(
    MODELS_DIR / "seed_core.glb", "SeedSupercomputer",
    np.concatenate(mb_seed.v), np.concatenate(mb_seed.n), np.concatenate(mb_seed.u), np.concatenate(mb_seed.i),
    alb_png, normal_png=nrm_png, metallic=0.42, roughness=0.34
)

# === 2. `models/biomech.glb` — Autonomous Bio-Plant / Mine Security Walker Mech (~14k tris, grounded at y=0.0!) ===
mb_mech = MeshBuilder()
# Grounded reverse-jointed strider legs + feet pads at y=0.0!
for sx in [-0.46, 0.46]:
    # Foot claws solidly on y=0.0..0.12
    mb_mech.add_box([sx, 0.07, 0.06], [0.28, 0.14, 0.46], (0.05, 0.40), (0.05, 0.40))
    mb_mech.add_box([sx - 0.07, 0.05, 0.30], [0.08, 0.10, 0.22], (0.1, 0.3), (0.87, 0.98))
    mb_mech.add_box([sx + 0.07, 0.05, 0.30], [0.08, 0.10, 0.22], (0.1, 0.3), (0.87, 0.98))
    # Lower shin -> knee -> upper thigh -> hip joint
    leg_sp = np.array([
        [sx, 0.08, 0.04],
        [sx * 1.06, 0.48, -0.22],
        [sx * 1.04, 0.92, 0.14],
        [sx * 0.82, 1.18, 0.02],
    ], dtype=np.float32)
    # Smooth 20-point leg curve
    t_l = np.linspace(0, 1, 20)
    sp_l = np.stack([np.interp(t_l, [0, 0.35, 0.72, 1.0], leg_sp[:, c]) for c in range(3)], axis=-1)
    mb_mech.add_tube(sp_l, np.linspace(0.11, 0.14, 20), 0.06, 0.42, c_steps=16)
    mb_mech.add_box([sx * 1.05, 0.92, 0.14], [0.24, 0.22, 0.26], (0.1, 0.35), (0.87, 0.98))

# Pelvis & Angular Armored Mech Torso (y=1.12..1.88m)
mb_mech.add_box([0.0, 1.18, 0.0], [0.76, 0.22, 0.44], (0.05, 0.42), (0.05, 0.40))
mb_mech.add_box([0.0, 1.54, 0.06], [0.96, 0.52, 0.68], (0.04, 0.44), (0.04, 0.42), rot_x=8.0)
# Glowing Crimson-Red Cylon Visor Optic Slit + Chest Cyan Reactor Core
mb_mech.add_box([0.0, 1.62, 0.41], [0.62, 0.11, 0.08], (0.10, 0.90), (0.74, 0.84), rot_x=8.0)
mb_mech.add_box([0.0, 1.42, 0.39], [0.32, 0.18, 0.10], (0.15, 0.85), (0.48, 0.68), rot_x=8.0)
# Dorsal Stabilizer Fins & Twin Arm-Mounted Heavy Plasma Pulse Cannons pointing +Z!
for sx in [-0.66, 0.66]:
    mb_mech.add_box([sx * 0.55, 1.92, -0.18], [0.10, 0.36, 0.44], (0.08, 0.38), (0.08, 0.38), rot_x=-22.0)
    mb_mech.add_box([sx, 1.58, 0.04], [0.28, 0.32, 0.36], (0.06, 0.40), (0.06, 0.40))
    sp_gun = np.stack([np.full(16, sx), np.linspace(1.44, 1.38, 16), np.linspace(-0.08, 0.78, 16)], axis=-1)
    rad_gun = np.where(np.linspace(0, 1, 16) < 0.45, 0.115, 0.078)
    mb_mech.add_tube(sp_gun, rad_gun, 0.06, 0.42, c_steps=18)
    # Glowing plasma muzzle ring
    sp_muz = np.stack([np.full(6, sx), np.linspace(1.382, 1.376, 6), np.linspace(0.72, 0.82, 6)], axis=-1)
    mb_mech.add_tube(sp_muz, np.full(6, 0.084), 0.74, 0.84, c_steps=16)

write_pbr_glb(
    MODELS_DIR / "biomech.glb", "BioPlantSentinelMech",
    np.concatenate(mb_mech.v), np.concatenate(mb_mech.n), np.concatenate(mb_mech.u), np.concatenate(mb_mech.i),
    alb_png, normal_png=nrm_png, metallic=0.64, roughness=0.30
)

# === 3. `models/chest_3d.glb` — 3D Sci-Fi / Ancient Relic Hinged Treasure Chest ===
mb_ch = MeshBuilder()
mb_ch.add_box([0.0, 0.24, 0.0], [0.82, 0.48, 0.56], (0.05, 0.42), (0.05, 0.40))
# Gold-bronze corner straps & glowing cyan lock
for sx in [-0.30, 0.30]:
    mb_ch.add_box([sx, 0.26, 0.0], [0.09, 0.50, 0.59], (0.1, 0.9), (0.87, 0.98))
# Arched Vaulted Lid (half-cylinder along X)
th_lid = np.linspace(0.0, math.pi, 16)[:, None]
x_lid = np.linspace(-0.42, 0.42, 12)[None, :]
P_lid = np.stack([
    np.broadcast_to(x_lid, (16, 12)),
    0.48 + 0.24 * np.sin(th_lid) * np.ones_like(x_lid),
    0.29 * np.cos(th_lid) * np.ones_like(x_lid)
], axis=-1)
mb_ch.add_grid(P_lid, np.broadcast_to((x_lid + 0.42)/0.84, (16, 12)).copy(), np.broadcast_to(0.06 + 0.34*(th_lid/math.pi), (16, 12)).copy(), flip=False)
mb_ch.add_box([0.0, 0.46, 0.29], [0.16, 0.16, 0.06], (0.2, 0.8), (0.48, 0.68))

write_pbr_glb(
    MODELS_DIR / "chest_3d.glb", "RelicTreasureChest",
    np.concatenate(mb_ch.v), np.concatenate(mb_ch.n), np.concatenate(mb_ch.u), np.concatenate(mb_ch.i),
    alb_png, normal_png=nrm_png, metallic=0.58, roughness=0.32
)

# === 4. `models/battle_axe.glb` — Gryz (巴克) Motavian Heavy Double-Bitted Battle Axe ===
mb_ax = MeshBuilder()
sp_haft = np.stack([np.zeros(14), np.zeros(14), np.linspace(-0.22, 0.88, 14)], axis=-1)
mb_ax.add_tube(sp_haft, np.full(14, 0.022), 0.87, 0.98, c_steps=12)
# Twin crescent axe blades near z = 0.68
for sx in [-1.0, 1.0]:
    u_b = np.linspace(0.0, 1.0, 12)[:, None]
    v_b = np.linspace(-1.0, 1.0, 16)[None, :]
    r_edge = 0.04 + 0.24 * u_b * (1.0 + 0.32 * (v_b ** 2))
    z_edge = 0.68 + v_b * (0.08 + 0.16 * u_b)
    thk = 0.018 * (1.0 - 0.85 * u_b) * (1.0 - 0.4 * (v_b ** 2))
    for side_y, fl in [(1.0, sx > 0), (-1.0, sx < 0)]:
        P_bl = np.stack([sx * r_edge, side_y * thk * np.ones_like(z_edge), z_edge], axis=-1)
        mb_ax.add_grid(P_bl, np.broadcast_to(0.06 + 0.34*u_b, (12, 16)).copy(), np.broadcast_to(0.06 + 0.34*(v_b*0.5+0.5), (12, 16)).copy(), flip=fl)

write_pbr_glb(
    MODELS_DIR / "battle_axe.glb", "MotavianBattleAxe",
    np.concatenate(mb_ax.v), np.concatenate(mb_ax.n), np.concatenate(mb_ax.u), np.concatenate(mb_ax.i),
    alb_png, normal_png=nrm_png, metallic=0.72, roughness=0.26
)
