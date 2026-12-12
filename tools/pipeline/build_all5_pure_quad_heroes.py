import io
import json
import math
import struct
import zlib
from pathlib import Path
import numpy as np
from PIL import Image, ImageFilter
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components, shortest_path
from scipy.spatial import cKDTree

REPO_ROOT = Path(__file__).resolve().parents[2]
INTER_DIR = REPO_ROOT / "tools"
BACKUP_DIR = REPO_ROOT / "tools" / "base_rigs"
TRIPO_DIR = REPO_ROOT / "tools" / "tripo_cache"
GODOT_DIR = REPO_ROOT
MODELS_DIR = GODOT_DIR / "models"


def load_glb(path: Path):
    raw = path.read_bytes()
    jlen = struct.unpack_from("<I", raw, 12)[0]
    g = json.loads(raw[20 : 20 + jlen])
    buf = raw[20 + jlen + 8 :]
    return g, buf


def save_glb(path: Path, g: dict, bin_bytes: bytes):
    b = bytearray(bin_bytes)
    while len(b) % 4 != 0:
        b.append(0)
    g["buffers"] = [{"byteLength": len(b)}]
    jb = json.dumps(g, separators=(",", ":")).encode("utf-8")
    while len(jb) % 4 != 0:
        jb += b" "
    total = 12 + 8 + len(jb) + 8 + len(b)
    with open(path, "wb") as f:
        f.write(struct.pack("<4sII", b"glTF", 2, total))
        f.write(struct.pack("<II", len(jb), 0x4E4F534A))
        f.write(jb)
        f.write(struct.pack("<II", len(b), 0x004E4942))
        f.write(b)


def get_acc(g, buf, idx):
    acc = g["accessors"][idx]
    bv = g["bufferViews"][acc["bufferView"]]
    off = bv.get("byteOffset", 0) + acc.get("byteOffset", 0)
    cnt = acc["count"]
    ctype = {5126: np.float32, 5123: np.uint16, 5125: np.uint32, 5121: np.uint8}[acc["componentType"]]
    ncomp = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4, "MAT4": 16}[acc["type"]]
    stride = bv.get("byteStride", 0)
    ib = np.dtype(ctype).itemsize * ncomp
    if stride and stride != ib:
        out = np.zeros((cnt, ncomp), dtype=ctype)
        for i in range(cnt):
            out[i] = np.frombuffer(buf, dtype=ctype, count=ncomp, offset=off + i * stride)
        return out.copy()
    return np.frombuffer(buf, dtype=ctype, count=cnt * ncomp, offset=off).reshape(cnt, ncomp).copy()


def quat_to_mat(q):
    x, y, z, w = q
    return np.array([
        [1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)],
        [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
        [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)],
    ], dtype=np.float64)


def mat_to_quat(R):
    tr = R[0, 0] + R[1, 1] + R[2, 2]
    if tr > 0:
        S = math.sqrt(tr + 1.0) * 2.0
        w = 0.25 * S
        x = (R[2, 1] - R[1, 2]) / S
        y = (R[0, 2] - R[2, 0]) / S
        z = (R[1, 0] - R[0, 1]) / S
    elif (R[0, 0] > R[1, 1]) and (R[0, 0] > R[2, 2]):
        S = math.sqrt(1.0 + R[0, 0] - R[1, 1] - R[2, 2]) * 2.0
        w = (R[2, 1] - R[1, 2]) / S
        x = 0.25 * S
        y = (R[0, 1] + R[1, 0]) / S
        z = (R[0, 2] + R[2, 0]) / S
    elif R[1, 1] > R[2, 2]:
        S = math.sqrt(1.0 + R[1, 1] - R[0, 0] - R[2, 2]) * 2.0
        w = (R[0, 2] - R[2, 0]) / S
        x = (R[0, 1] + R[1, 0]) / S
        y = 0.25 * S
        z = (R[1, 2] + R[2, 1]) / S
    else:
        S = math.sqrt(1.0 + R[2, 2] - R[0, 0] - R[1, 1]) * 2.0
        w = (R[1, 0] - R[0, 1]) / S
        x = (R[0, 2] + R[2, 0]) / S
        y = (R[1, 2] + R[2, 1]) / S
        z = 0.25 * S
    q = np.array([x, y, z, w], dtype=np.float64)
    return (q / np.linalg.norm(q)).tolist()


def compute_world_mats(g):
    parents = {}
    for pi, n in enumerate(g["nodes"]):
        for ci in n.get("children", []):
            parents[ci] = pi
    wm = {}

    def get_w(ni):
        if ni in wm:
            return wm[ni]
        n = g["nodes"][ni]
        if "matrix" in n:
            M = np.array(n["matrix"], dtype=np.float64).reshape(4, 4).T
        else:
            M = np.eye(4, dtype=np.float64)
            if "scale" in n:
                M[:3, :3] = np.diag(n["scale"])
            if "rotation" in n:
                M[:3, :3] = quat_to_mat(n["rotation"]) @ M[:3, :3]
            if "translation" in n:
                M[:3, 3] = n["translation"]
        if ni in parents:
            M = get_w(parents[ni]) @ M
        wm[ni] = M
        return M

    for i in range(len(g["nodes"])):
        get_w(i)
    return wm


def load_fbx_quad_mesh(fbx_path: Path):
    data = fbx_path.read_bytes()
    version = struct.unpack_from("<I", data, 23)[0]
    is64 = version >= 7500
    pos = 27

    def read_prop(p):
        t = chr(data[p])
        p += 1
        if t == "Y":
            return struct.unpack_from("<h", data, p)[0], p + 2
        if t == "C":
            return bool(data[p]), p + 1
        if t == "I":
            return struct.unpack_from("<i", data, p)[0], p + 4
        if t == "F":
            return struct.unpack_from("<f", data, p)[0], p + 4
        if t == "D":
            return struct.unpack_from("<d", data, p)[0], p + 8
        if t == "L":
            return struct.unpack_from("<q", data, p)[0], p + 8
        if t in ("S", "R"):
            ln = struct.unpack_from("<I", data, p)[0]
            p += 4
            raw = data[p : p + ln]
            return (raw.decode("utf-8", "replace") if t == "S" else raw), p + ln
        if t in ("f", "d", "l", "i", "b"):
            arr_len, enc, comp_len = struct.unpack_from("<III", data, p)
            p += 12
            buf = data[p : p + comp_len]
            p += comp_len
            if enc == 1:
                buf = zlib.decompress(buf)
            dt = {"f": np.float32, "d": np.float64, "l": np.int64, "i": np.int32, "b": np.uint8}[t]
            return np.frombuffer(buf, dtype=dt).copy(), p
        raise ValueError(f"Unsupported FBX prop {t}")

    def read_node(p):
        if is64:
            end_off, num_props, prop_len, name_len = struct.unpack_from("<QQQB", data, p)
            p += 25
        else:
            end_off, num_props, prop_len, name_len = struct.unpack_from("<IIIB", data, p)
            p += 13
        if end_off == 0:
            return None, p
        name = data[p : p + name_len].decode("utf-8", "replace")
        p += name_len
        props = []
        for _ in range(num_props):
            v, p = read_prop(p)
            props.append(v)
        ch = []
        nl = 25 if is64 else 13
        while p + nl <= end_off:
            c, p = read_node(p)
            if c is None:
                break
            ch.append(c)
        return (name, props, ch), end_off

    out = {}
    while pos < len(data) - 30:
        n, pos = read_node(pos)
        if n is None:
            break

        def scan(node):
            nm, pr, ch = node
            if nm == "Vertices":
                out["verts"] = pr[0].reshape(-1, 3)
            elif nm == "PolygonVertexIndex":
                out["pvi"] = pr[0]
            elif nm == "Normals":
                out["nrm"] = pr[0].reshape(-1, 3)
            for c in ch:
                scan(c)

        scan(n)

    polys = []
    cur = []
    for idx in out["pvi"]:
        if idx < 0:
            cur.append(~int(idx))
            polys.append(cur)
            cur = []
        else:
            cur.append(int(idx))
    return out["verts"], out["nrm"], polys


def pil_to_png_bytes(im: Image.Image) -> bytes:
    ob = io.BytesIO()
    im.save(ob, format="PNG", optimize=True)
    return ob.getvalue()


def smoothstep(e0: float, e1: float, x: np.ndarray) -> np.ndarray:
    t = np.clip((x - e0) / max(e1 - e0, 1e-6), 0.0, 1.0)
    return t * t * (3.0 - 2.0 * t)


def make_custom_eyeball_texture(iris_top_rgb, iris_bot_rgb, limbal_rgb, size=1024) -> Image.Image:
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    u = (xx + 0.5) / size
    v = (yy + 0.5) / size
    dx = (u - 0.5) * 2.0
    dy = (v - 0.5) * 2.0
    r = np.sqrt(dx * dx + (dy * 0.90) ** 2)

    scl_shade = np.clip(1.0 - 0.16 * (r ** 1.5) - 0.10 * np.clip(-dy * 1.4, 0.0, 1.0), 0.70, 1.0)
    rgb = np.stack([222.0 * scl_shade, 224.0 * scl_shade, 232.0 * scl_shade], axis=2)

    r_iris = 0.425
    rn = np.clip(r / r_iris, 0.0, 1.0)
    ang = np.arctan2(dy, dx)
    spokes = 0.5 + 0.5 * np.cos(ang * 22.0)
    bg = np.clip((dy / r_iris + 0.40) * 0.80, 0.0, 1.0) ** 1.25

    ir_r = iris_top_rgb[0] * (1.0 - bg) + iris_bot_rgb[0] * bg + 14.0 * spokes
    ir_g = iris_top_rgb[1] * (1.0 - bg) + iris_bot_rgb[1] * bg + 18.0 * spokes
    ir_b = iris_top_rgb[2] * (1.0 - bg) + iris_bot_rgb[2] * bg + 16.0 * spokes

    limbal = np.clip((rn - 0.80) / 0.20, 0.0, 1.0) ** 1.4
    ir_r = ir_r * (1.0 - 0.80 * limbal) + limbal_rgb[0] * (0.80 * limbal)
    ir_g = ir_g * (1.0 - 0.80 * limbal) + limbal_rgb[1] * (0.80 * limbal)
    ir_b = ir_b * (1.0 - 0.78 * limbal) + limbal_rgb[2] * (0.78 * limbal)

    rp = np.sqrt((dx * 1.12) ** 2 + (dy * 0.88) ** 2) / r_iris
    pupil_m = np.clip((0.35 - rp) / 0.06, 0.0, 1.0)
    ir_r = ir_r * (1.0 - 0.90 * pupil_m) + 10.0 * (0.90 * pupil_m)
    ir_g = ir_g * (1.0 - 0.90 * pupil_m) + 14.0 * (0.90 * pupil_m)
    ir_b = ir_b * (1.0 - 0.88 * pupil_m) + 22.0 * (0.88 * pupil_m)

    iris_alpha = np.clip((r_iris + 0.018 - r) / 0.024, 0.0, 1.0)
    iris_rgb = np.stack([ir_r, ir_g, ir_b], axis=2)
    rgb = rgb * (1.0 - iris_alpha[:, :, None]) + iris_rgb * iris_alpha[:, :, None]

    c1 = np.exp(-(((dx + 0.140) / 0.074) ** 2 + ((dy + 0.150) / 0.062) ** 2) * 2.6)
    c2 = np.exp(-(((dx - 0.130) / 0.040) ** 2 + ((dy - 0.145) / 0.036) ** 2) * 2.8)
    hl = np.clip(c1 + 0.85 * c2, 0.0, 1.0)[:, :, None]
    rgb = rgb * (1.0 - hl) + 252.0 * hl
    return Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8))


def make_character_skin_atlas(skin_rgb, brow_rgb, lip_rgb, lip_strength=0.36, blush_strength=0.45, draw_brows=True, size=1024) -> Image.Image:
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    u = (xx + 0.5) / size
    v = (yy + 0.5) / size

    base = np.zeros((size, size, 3), dtype=np.float32)
    base[:, :, 0] = skin_rgb[0]
    base[:, :, 1] = skin_rgb[1]
    base[:, :, 2] = skin_rgb[2]

    in_face = u < 0.5
    ul = u * 2.0
    vl = v
    fx = (ul - 0.5) * 0.170
    fy = 1.565 - vl * 0.180

    blush = np.exp(-(((np.abs(fx) - 0.038) / 0.020) ** 2 + ((fy - 1.460) / 0.015) ** 2)) * blush_strength * in_face
    base[:, :, 0] += 11.0 * blush
    base[:, :, 1] -= 15.0 * blush
    base[:, :, 2] -= 12.0 * blush

    lx = (ul - 0.5) / 0.105
    ly = (vl - 0.720) / 0.028
    lip_m = np.clip(1.0 - np.sqrt(lx * lx + (ly * (1.0 + 0.35 * np.abs(lx))) ** 2), 0.0, 1.0) ** 0.85 * in_face
    for c_i in range(3):
        base[:, :, c_i] = base[:, :, c_i] * (1.0 - lip_strength * lip_m) + lip_rgb[c_i] * (lip_strength * lip_m)

    if draw_brows:
        bx = (np.abs(ul - 0.5) - 0.225) / 0.118
        arch_v = 0.298 - 0.018 * (1.0 - bx * bx) + 0.008 * bx
        by = (vl - arch_v) / (0.012 * np.clip(1.15 - 0.42 * (bx + 0.5), 0.38, 1.2))
        brow_m = (np.abs(bx) < 1.0) * np.exp(-(by * by) * 1.8) * np.clip(1.15 - np.abs(bx) ** 3, 0.0, 1.0) * in_face
        for c_i in range(3):
            base[:, :, c_i] = base[:, :, c_i] * (1.0 - 0.88 * brow_m) + brow_rgb[c_i] * (0.88 * brow_m)

    in_body = ~in_face
    ub = (u - 0.5) * 2.0
    b_shade = 0.96 + 0.05 * np.sin(ub * math.pi)
    for c_i in range(3):
        base[:, :, c_i] = np.where(in_body, base[:, :, c_i] * b_shade, base[:, :, c_i])

    return Image.fromarray(np.clip(base, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.4))


def make_strand_hair_tex(base_rgb, halo_rgb, size=512) -> Image.Image:
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32) / size
    strands = 0.5 + 0.26 * np.sin(xx * math.pi * 40.0 + 0.4 * np.sin(yy * 6.0)) + 0.18 * np.sin(xx * math.pi * 96.0)
    halo = np.exp(-(((yy - 0.25) / 0.09) ** 2)) * (0.4 + 0.5 * strands)
    sh = 0.74 + 0.24 * strands - 0.09 * yy
    rgb = np.stack([
        base_rgb[0] * sh + halo_rgb[0] * halo,
        base_rgb[1] * sh + halo_rgb[1] * halo,
        base_rgb[2] * sh + halo_rgb[2] * halo,
    ], axis=2)
    return Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8))


def make_fabric_or_metal_tex(rgb_base, grain_amp=2.5, size=256) -> Image.Image:
    rng = np.random.default_rng(int(sum(rgb_base)) + 17)
    n = rng.normal(0.0, grain_amp, (size, size)).astype(np.float32)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32) / size
    pleat = 1.0 + 0.032 * np.sin(xx * math.pi * 14.0)
    rgb = np.stack([
        rgb_base[0] * pleat + n,
        rgb_base[1] * pleat + n,
        rgb_base[2] * pleat + n,
    ], axis=2)
    return Image.fromarray(np.clip(rgb, 8, 246).astype(np.uint8))


def build_eyeball_sphere(center: np.ndarray, radius: float = 0.0138, rings: int = 18, sectors: int = 26):
    verts, nrms, uvs, tris = [], [], [], []
    for r_i in range(rings + 1):
        phi = math.pi * r_i / rings
        sp, cp = math.sin(phi), math.cos(phi)
        for s_i in range(sectors + 1):
            theta = 2.0 * math.pi * s_i / sectors
            ct, st = math.cos(theta), math.sin(theta)
            nx, ny, nz = sp * ct, sp * st, -cp
            verts.append([center[0] + radius * nx, center[1] + radius * ny, center[2] + radius * nz])
            nrms.append([nx, ny, nz])
            r_uv = min(0.49, (phi / (math.pi * 0.44)) * 0.48)
            uvs.append([0.5 + r_uv * ct, 0.5 - r_uv * st])
    stride = sectors + 1
    for r_i in range(rings):
        for s_i in range(sectors):
            a = r_i * stride + s_i
            b, c, d = a + 1, a + stride + 1, a + stride
            tris.extend([[a, b, c], [a, c, d]])
    return (
        np.array(verts, dtype=np.float32),
        np.array(nrms, dtype=np.float32),
        np.array(uvs, dtype=np.float32),
        np.array(tris, dtype=np.uint32),
    )


def split_triangles_by_sdf(v_pos_d, v_pos_raw, v_nrm, v_j, v_w, tri_list, sdf_vals):
    """Exact SDF=0 Marching-Triangles cutter: returns (pos_d, pos_raw, nrm, j, w, tris_ge_zero, tris_lt_zero)."""
    pos_d = list(v_pos_d)
    pos_raw = list(v_pos_raw)
    nrm_l = list(v_nrm)
    j_l = list(v_j)
    w_l = list(v_w)
    edge_cache = {}

    def interp_vert(ia: int, ib: int) -> int:
        key = (min(ia, ib), max(ia, ib))
        if key in edge_cache:
            return edge_cache[key]
        sa, sb = float(sdf_vals[ia]), float(sdf_vals[ib])
        t = np.clip(sa / (sa - sb + 1e-12), 0.0, 1.0)
        pd = (1.0 - t) * pos_d[ia] + t * pos_d[ib]
        pt = (1.0 - t) * pos_raw[ia] + t * pos_raw[ib]
        nn = (1.0 - t) * nrm_l[ia] + t * nrm_l[ib]
        nn = nn / max(float(np.linalg.norm(nn)), 1e-8)
        wmap = {}
        for slot in range(4):
            ja, wa = int(j_l[ia][slot]), float(w_l[ia][slot]) * (1.0 - t)
            jb, wb = int(j_l[ib][slot]), float(w_l[ib][slot]) * t
            if wa > 1e-6:
                wmap[ja] = wmap.get(ja, 0.0) + wa
            if wb > 1e-6:
                wmap[jb] = wmap.get(jb, 0.0) + wb
        top4 = sorted(wmap.items(), key=lambda kv: -kv[1])[:4]
        tot = sum(val for _, val in top4) or 1.0
        nj = np.zeros(4, dtype=np.uint16)
        nw = np.zeros(4, dtype=np.float32)
        for s_i, (jb_i, val) in enumerate(top4):
            nj[s_i] = jb_i
            nw[s_i] = val / tot
        idx_new = len(pos_d)
        pos_d.append(pd)
        pos_raw.append(pt)
        nrm_l.append(nn)
        j_l.append(nj)
        w_l.append(nw)
        edge_cache[key] = idx_new
        return idx_new

    tris_in, tris_out = [], []
    for a, b, c in tri_list:
        sa, sb, sc = float(sdf_vals[a]), float(sdf_vals[b]), float(sdf_vals[c])
        ins = [sa >= 0.0, sb >= 0.0, sc >= 0.0]
        cnt_in = sum(ins)
        if cnt_in == 3:
            tris_in.append([a, b, c])
        elif cnt_in == 0:
            tris_out.append([a, b, c])
        else:
            verts3 = [a, b, c]
            if cnt_in == 1:
                k0 = ins.index(True)
                v0, v1, v2 = verts3[k0], verts3[(k0 + 1) % 3], verts3[(k0 + 2) % 3]
                m01, m02 = interp_vert(v0, v1), interp_vert(v0, v2)
                tris_in.append([v0, m01, m02])
                tris_out.extend([[m01, v1, v2], [m01, v2, m02]])
            else:
                k0 = ins.index(False)
                v0, v1, v2 = verts3[k0], verts3[(k0 + 1) % 3], verts3[(k0 + 2) % 3]
                m01, m02 = interp_vert(v0, v1), interp_vert(v0, v2)
                tris_out.append([v0, m01, m02])
                tris_in.extend([[m01, v1, v2], [m01, v2, m02]])

    return (
        np.array(pos_d, dtype=np.float64),
        np.array(pos_raw, dtype=np.float64),
        np.array(nrm_l, dtype=np.float64),
        np.array(j_l, dtype=np.uint16),
        np.array(w_l, dtype=np.float32),
        tris_in,
        tris_out,
    )


def build_gold_circlet_for_alys(head_y: float, head_z_front: float):
    """PSIV Gold Diamond Forehead Circlet on Alys's forehead."""
    verts, tris = [], []
    cx, cy, cz = 0.0, head_y + 0.056, head_z_front - 0.005
    dw, dh, dd = 0.012, 0.020, 0.006
    verts.extend([
        [cx, cy, cz - dd], [cx, cy + dh, cz + 0.001], [cx + dw, cy, cz + 0.001],
        [cx, cy - dh, cz + 0.001], [cx - dw, cy, cz + 0.001], [cx, cy, cz + dd],
    ])
    tris.extend([[0, 2, 1], [0, 3, 2], [0, 4, 3], [0, 1, 4], [5, 1, 2], [5, 2, 3], [5, 3, 4], [5, 4, 1]])
    segs = 18
    base_idx = len(verts)
    for si in range(segs + 1):
        ang = math.radians(-38.0 + 76.0 * si / segs)
        bx = 0.088 * math.sin(ang)
        bz = (cz + 0.086) - 0.088 * math.cos(ang)
        for dy, dz in [(0.0028, 0.0), (-0.0028, 0.0), (0.0, -0.0025), (0.0, 0.0022)]:
            verts.append([bx, cy + dy, bz + dz])
    for si in range(segs):
        b0 = base_idx + si * 4
        b1 = b0 + 4
        tris.extend([
            [b0+0, b0+2, b1+2], [b0+0, b1+2, b1+0],
            [b0+2, b0+1, b1+1], [b0+2, b1+1, b1+2],
            [b0+1, b0+3, b1+3], [b0+1, b1+3, b1+1],
            [b0+3, b0+0, b1+0], [b0+3, b1+0, b1+3],
        ])
    vp = np.array(verts, dtype=np.float32)
    tp = np.array(tris, dtype=np.uint32)
    nrm = np.zeros_like(vp)
    v0, v1, v2 = vp[tp[:, 0]], vp[tp[:, 1]], vp[tp[:, 2]]
    fn = np.cross(v1 - v0, v2 - v0)
    for k in range(3):
        np.add.at(nrm, tp[:, k], fn)
    nrm /= np.maximum(np.linalg.norm(nrm, axis=1, keepdims=True), 1e-8)
    uv = np.full((len(vp), 2), 0.5, dtype=np.float32)
    return vp, nrm, uv, tp


def build_pure_quad_hero(cfg: dict):
    hero = cfg["hero"]
    print(f"\n================ BUILDING PURE-SKELETON P2.0 QUAD {hero.upper()} ================")
    g, buf = load_glb(BACKUP_DIR / cfg["base_glb"])
    node_by_name = {}
    for ni, n in enumerate(g["nodes"]):
        nm = n.get("name", "")
        if nm and nm not in node_by_name:
            node_by_name[nm] = ni

    # 1. Optional Skeletal Proportion Calibration
    bone_local_deltas = cfg.get("bone_deltas", {})
    delta_by_ni = {}
    for ni, n in enumerate(g["nodes"]):
        nm = n.get("name", "")
        if nm in bone_local_deltas:
            dt = np.array(bone_local_deltas[nm], dtype=np.float64)
            delta_by_ni[ni] = dt
            old_t = np.array(n.get("translation", [0.0, 0.0, 0.0]), dtype=np.float64)
            n["translation"] = (old_t + dt).tolist()

    wm = compute_world_mats(g)

    def bpos(name):
        return wm[node_by_name[name]][:3, 3].copy()

    # 2. Load Tripo3D Smart Mesh P2.0 Native Quad FBX
    vf, nf, polys = load_fbx_quad_mesh(TRIPO_DIR / f"{hero}_p2_quad.fbx")
    target_h = cfg["target_height"]
    vs = np.stack([-vf[:, 1], vf[:, 2] - vf[:, 2].min(), -vf[:, 0]], axis=1).astype(np.float64) * target_h
    ns = np.stack([-nf[:, 1], nf[:, 2], -nf[:, 0]], axis=1).astype(np.float64)
    ns /= np.maximum(np.linalg.norm(ns, axis=1, keepdims=True), 1e-8)

    rows, cols = [], []
    for p in polys:
        for i in range(len(p)):
            a, b = p[i], p[(i + 1) % len(p)]
            rows.extend([a, b])
            cols.extend([b, a])
    nc, shell_id = connected_components(csr_matrix((np.ones(len(rows)), (rows, cols)), shape=(len(vs), len(vs))), directed=False)

    # Center X symmetry cleanly using the sculpted eye shells (100% sub-millimeter symmetric!)
    f_sid_main = cfg["face_shell"]
    if len(cfg.get("eye_shells", [])) >= 2:
        es_pts = vs[np.isin(shell_id, cfg["eye_shells"][:2])]
        x_sym = float(0.5 * (es_pts[:, 0].min() + es_pts[:, 0].max()))
    else:
        fv0 = vs[shell_id == f_sid_main]
        x_sym = float(0.5 * (np.percentile(fv0[:, 0], 5) + np.percentile(fv0[:, 0], 95)))
    vs[:, 0] -= x_sym

    # IMPORTANT: Save centered RAW T-pose coordinates BEFORE z_shift so every X/Y/Z threshold in classify_fn & SDF cutters is 100% invariant to z_shift!
    vs_raw = vs.copy()
    p_cen_raw = np.array([vs_raw[p].mean(0) for p in polys])

    EYE_RADIUS = cfg.get("eye_radius", 0.0138)
    if len(cfg.get("eye_shells", [])) >= 2:
        e_pts_raw = vs_raw[np.isin(shell_id, cfg["eye_shells"][:2])]
        eye_x_abs = float(np.median(np.abs(e_pts_raw[:, 0])))
        eye_y_raw = float(0.5 * (e_pts_raw[:, 1].min() + e_pts_raw[:, 1].max()))
        eye_front_z_raw = float(np.percentile(e_pts_raw[:, 2], 18))
    else:
        eye_x_abs = cfg["eye_x_abs"]
        eye_y_raw = cfg["eye_y"]
        eye_front_z_raw = cfg["eye_z_raw"]
    eye_z_center_raw = eye_front_z_raw + EYE_RADIUS + cfg.get("eye_z_inset", 0.0006)

    # Center X onto Genshin skeleton spine midline and align Z depth to Genshin UpperArm Z:
    skel_mid_x = float(0.5 * (bpos("Bip001 L UpperArm")[0] + bpos("Bip001 R UpperArm")[0]))
    sh_band = vs_raw[(np.abs(vs_raw[:, 0]) > 0.16) & (np.abs(vs_raw[:, 0]) < 0.34) & (vs_raw[:, 1] > target_h * 0.66) & (vs_raw[:, 1] < target_h * 0.86)]
    tripo_arm_z = float(np.median(sh_band[:, 2])) if len(sh_band) else -0.04
    skel_arm_z = float(0.5 * (bpos("Bip001 L UpperArm")[2] + bpos("Bip001 R UpperArm")[2]))
    z_shift = skel_arm_z - tripo_arm_z

    vs[:, 0] += skel_mid_x
    vs[:, 2] += z_shift
    l_eye_center = np.array([skel_mid_x - eye_x_abs, eye_y_raw, eye_z_center_raw + z_shift], dtype=np.float64)
    r_eye_center = np.array([skel_mid_x + eye_x_abs, eye_y_raw, eye_z_center_raw + z_shift], dtype=np.float64)
    print(f"  {hero}: z_shift={z_shift:+.4f}, eye_L={np.round(l_eye_center,4)}, eye_R={np.round(r_eye_center,4)}")

    FACE_Y_SPAN = cfg.get("face_y_span", 0.178)
    FACE_Y_TOP = eye_y_raw + 0.395 * FACE_Y_SPAN
    FACE_X_HALF = max(eye_x_abs / 0.215, 0.135)

    # 3. Unified C1 Smoothstep Arm & Leg Pose Alignment onto Genshin Bind Pose!
    hair_shells = set(cfg.get("hair_shells", []))
    pauldron_shells = set(cfg.get("pauldron_shells", []))
    cape_shells = set(cfg.get("cape_shells", []))
    head_only_shells = hair_shells | set(cfg.get("headgear_shells", [])) | set(cfg.get("eye_shells", [])) | set(cfg.get("lash_shells", [])) | set(cfg.get("extra_head_shells", []))
    if not cfg.get("face_shell_is_full_body", False):
        head_only_shells.add(f_sid_main)

    # Boolean mask of head/neck vertices (handles both standalone face shells AND merged body+face shells like Chaz s2 & Demi s11!)
    face_y_min_on_body = cfg.get("face_y_min_on_body", target_h * 0.825)
    is_head_vert = np.isin(shell_id, list(head_only_shells)) | (
        (vs_raw[:, 1] >= (face_y_min_on_body - 0.055)) & (np.abs(vs_raw[:, 0]) < 0.138)
    )

    for sgn in (-1.0, +1.0):
        su = bpos("Bip001 L UpperArm" if sgn < 0 else "Bip001 R UpperArm")
        sh = bpos("Bip001 L Hand" if sgn < 0 else "Bip001 R Hand")
        target_vec = sh - su

        not_prot = (~is_head_vert) & (~np.isin(shell_id, list(cape_shells | pauldron_shells)))
        far_arm_m = not_prot & (sgn * vs_raw[:, 0] > 0.38) & (vs_raw[:, 1] > target_h * 0.56)
        sh_piv_m = not_prot & (sgn * vs_raw[:, 0] > 0.11) & (sgn * vs_raw[:, 0] < 0.18) & (vs_raw[:, 1] > target_h * 0.70) & (vs_raw[:, 1] < target_h * 0.88)
        piv_y = float(np.median(vs_raw[sh_piv_m, 1])) if sh_piv_m.any() else su[1]
        piv = np.array([skel_mid_x + sgn * 0.125, piv_y, su[2]], dtype=np.float64)

        tip_idx = np.argmax(sgn * vs_raw[far_arm_m, 0])
        tip_pt = vs[np.where(far_arm_m)[0][tip_idx]]
        cur_vec = tip_pt - piv
        ang_cur = math.atan2(cur_vec[1], cur_vec[0])
        ang_tgt = math.atan2(target_vec[1], target_vec[0])
        d_ang = ang_tgt - ang_cur
        while d_ang > math.pi:
            d_ang -= 2 * math.pi
        while d_ang < -math.pi:
            d_ang += 2 * math.pi

        cur_len = max(float(np.linalg.norm(cur_vec[:2])), 0.25)
        tgt_len = float(np.linalg.norm(target_vec)) * 1.15
        arm_scale = np.clip(tgt_len / cur_len, 0.82, 1.18)

        arm_cand = (
            not_prot
            & (sgn * vs_raw[:, 0] > 0.105)
            & (vs_raw[:, 1] > target_h * 0.58)
            & (vs_raw[:, 1] < target_h * 0.88)
        )
        arm_cand &= ~((vs_raw[:, 1] < target_h * 0.70) & (np.abs(vs_raw[:, 0]) < 0.25))

        idxs = np.where(arm_cand)[0]
        w_rot = smoothstep(0.105, 0.165, sgn * vs_raw[idxs, 0])
        for vi, wr in zip(idxs, w_rot):
            wr_f = float(wr)
            sc_f = 1.0 + (arm_scale - 1.0) * wr_f
            af = d_ang * wr_f
            ca, sa = math.cos(af), math.sin(af)
            R = np.array([[ca, -sa, 0.0], [sa, ca, 0.0], [0.0, 0.0, 1.0]], dtype=np.float64)
            vs[vi] = piv + ((vs[vi] - piv) * sc_f) @ R.T
            dist_u = float(np.clip((sgn * vs_raw[vi, 0] - 0.15) / 0.44, 0.0, 1.0))
            vs[vi, 2] += math.sin(dist_u * math.pi) * 0.020 * wr_f
            ns[vi] = ns[vi] @ R.T

        side_paul = np.isin(shell_id, list(pauldron_shells)) & (sgn * vs_raw[:, 0] > 0.0)
        if side_paul.any():
            pa = d_ang * 0.26
            cpa, spa = math.cos(pa), math.sin(pa)
            Rpa = np.array([[cpa, -spa, 0.0], [spa, cpa, 0.0], [0.0, 0.0, 1.0]], dtype=np.float64)
            p_piv = np.array([skel_mid_x + sgn * 0.095, piv_y + 0.02, su[2]], dtype=np.float64)
            vs[side_paul] = p_piv[None, :] + (vs[side_paul] - p_piv[None, :]) @ Rpa.T
            ns[side_paul] = ns[side_paul] @ Rpa.T

        ft_b = bpos("Bip001 L Foot" if sgn < 0 else "Bip001 R Foot")
        th_b = bpos("Bip001 L Thigh" if sgn < 0 else "Bip001 R Thigh")
        coat_shells = set(cfg.get("coat_skirt_shells", []))
        leg_m = (
            (~is_head_vert)
            & (~np.isin(shell_id, list(cape_shells | coat_shells | pauldron_shells)))
            & (vs_raw[:, 1] < target_h * 0.53)
            & (sgn * vs_raw[:, 0] > -0.005)
        )
        ank_m = leg_m & (vs_raw[:, 1] > 0.04) & (vs_raw[:, 1] < 0.16)
        if ank_m.any():
            hip_piv = np.array([th_b[0], target_h * 0.52, th_b[2]], dtype=np.float64)
            cur_ax = float(vs[ank_m, 0].mean())
            cur_ay = float(vs[ank_m, 1].mean())
            tgt_ax = float(ft_b[0])
            leg_ang = math.atan2(cur_ay - hip_piv[1], tgt_ax - hip_piv[0]) - math.atan2(cur_ay - hip_piv[1], cur_ax - hip_piv[0])
            leg_ang = float(np.clip(leg_ang, math.radians(-14.0), math.radians(14.0)))
            for vi in np.where(leg_m)[0]:
                wl = float(np.clip((target_h * 0.52 - vs_raw[vi, 1]) / 0.12, 0.0, 1.0))
                al = leg_ang * wl
                cl, sl = math.cos(al), math.sin(al)
                Rl = np.array([[cl, -sl, 0.0], [sl, cl, 0.0], [0.0, 0.0, 1.0]], dtype=np.float64)
                vs[vi] = hip_piv + (vs[vi] - hip_piv) @ Rl.T
                ns[vi] = ns[vi] @ Rl.T

    min_y = float(vs[:, 1].min())
    vs[:, 1] -= min_y
    l_eye_center[1] -= min_y
    r_eye_center[1] -= min_y
    ns /= np.maximum(np.linalg.norm(ns, axis=1, keepdims=True), 1e-8)

    # 4. Reposition `+EyeBone L/R A01/A02` on `Bip001 Head` to exact Standalone Eyeball Sphere Centers!
    eye_bone_names = ["+EyeBone L A01", "+EyeBone L A02", "+EyeBone R A01", "+EyeBone R A02"]
    eye_nis = {node_by_name[nm]: nm for nm in eye_bone_names if nm in node_by_name}
    for anim in g["animations"]:
        anim["channels"] = [ch for ch in anim["channels"] if ch["target"]["node"] not in eye_nis]

    W_head = wm[node_by_name["Bip001 Head"]]
    W_head_inv = np.linalg.inv(W_head)
    for side_tag, eye_c in [("L", l_eye_center), ("R", r_eye_center)]:
        ni_a01 = node_by_name[f"+EyeBone {side_tag} A01"]
        ni_a02 = node_by_name[f"+EyeBone {side_tag} A02"]
        W_eye_t = np.eye(4, dtype=np.float64)
        W_eye_t[:3, 3] = eye_c
        L_a01 = W_head_inv @ W_eye_t
        g["nodes"][ni_a01].pop("matrix", None)
        g["nodes"][ni_a01]["translation"] = L_a01[:3, 3].tolist()
        g["nodes"][ni_a01]["rotation"] = mat_to_quat(L_a01[:3, :3])
        g["nodes"][ni_a01]["scale"] = [1.0, 1.0, 1.0]
        g["nodes"][ni_a02].pop("matrix", None)
        g["nodes"][ni_a02]["translation"] = [0.0, 0.0, 0.0]
        g["nodes"][ni_a02]["rotation"] = [0.0, 0.0, 0.0, 1.0]
        g["nodes"][ni_a02]["scale"] = [1.0, 1.0, 1.0]

    wm = compute_world_mats(g)

    # 5. Anatomical Zone-Isolated 4-Bone Skinning Weights
    best_skin = max(g["skins"], key=lambda s: len(s.get("joints", [])))["joints"]
    skin_joints = list(best_skin)
    req_bones = [
        "Bip001 Pelvis", "Bip001 Spine", "Bip001 Spine1", "Bip001 Spine2", "Bip001 Neck", "Bip001 Head",
        "+EyeBone L A02", "+EyeBone R A02",
        "Bip001 L Clavicle", "Bip001 L UpperArm", "Bip001 L Forearm", "Bip001 L Hand",
        "Bip001 R Clavicle", "Bip001 R UpperArm", "Bip001 R Forearm", "Bip001 R Hand",
        "Bip001 L Thigh", "Bip001 L Calf", "Bip001 L Foot", "Bip001 L Toe0",
        "Bip001 R Thigh", "Bip001 R Calf", "Bip001 R Foot", "Bip001 R Toe0",
    ]
    for enm in req_bones:
        if enm in node_by_name and node_by_name[enm] not in skin_joints:
            skin_joints.append(node_by_name[enm])
    j_slot_of = {g["nodes"][nj].get("name", str(nj)): idx for idx, nj in enumerate(skin_joints)}

    def seg_samples(b_a, b_b, n_pts=22):
        pa, pb = bpos(b_a), bpos(b_b)
        ts = np.linspace(0.0, 1.0, n_pts)[:, None]
        return pa[None, :] * (1.0 - ts) + pb[None, :] * ts

    def assign_chain_weights(pts: np.ndarray, chain_specs: list, sharpness: float = 28.0):
        M = len(pts)
        scores = np.zeros((M, len(chain_specs)), dtype=np.float64)
        j_indices = [j_slot_of[bn] for bn, _ in chain_specs]
        for ci, (_, spts) in enumerate(chain_specs):
            d, _ = cKDTree(spts).query(pts, k=1)
            scores[:, ci] = np.exp(-sharpness * (d ** 1.6)) + 1.0 / (1.0 + (d * 35.0) ** 3)
        out_j = np.zeros((M, 4), dtype=np.uint16)
        out_w = np.zeros((M, 4), dtype=np.float32)
        ks = min(4, len(chain_specs))
        order = np.argsort(-scores, axis=1)[:, :ks]
        for k in range(ks):
            ci_k = order[:, k]
            out_j[:, k] = np.array([j_indices[c] for c in ci_k], dtype=np.uint16)
            out_w[:, k] = scores[np.arange(M), ci_k].astype(np.float32)
        out_w /= np.maximum(out_w.sum(axis=1, keepdims=True), 1e-8)
        return out_j, out_w

    torso_specs = [
        ("Bip001 Pelvis", seg_samples("Bip001 Pelvis", "Bip001 Spine", 14)),
        ("Bip001 Spine", seg_samples("Bip001 Spine", "Bip001 Spine1", 14)),
        ("Bip001 Spine1", seg_samples("Bip001 Spine1", "Bip001 Spine2", 14)),
        ("Bip001 Spine2", seg_samples("Bip001 Spine2", "Bip001 Neck", 16)),
        ("Bip001 Neck", seg_samples("Bip001 Neck", "Bip001 Head", 14)),
    ]
    l_leg_specs = [
        ("Bip001 Pelvis", bpos("Bip001 Pelvis")[None, :] + np.array([[-0.04, -0.02, 0.0]])),
        ("Bip001 L Thigh", seg_samples("Bip001 L Thigh", "Bip001 L Calf", 26)),
        ("Bip001 L Calf", seg_samples("Bip001 L Calf", "Bip001 L Foot", 26)),
        ("Bip001 L Foot", seg_samples("Bip001 L Foot", "Bip001 L Toe0", 14)),
    ]
    r_leg_specs = [
        ("Bip001 Pelvis", bpos("Bip001 Pelvis")[None, :] + np.array([[+0.04, -0.02, 0.0]])),
        ("Bip001 R Thigh", seg_samples("Bip001 R Thigh", "Bip001 R Calf", 26)),
        ("Bip001 R Calf", seg_samples("Bip001 R Calf", "Bip001 R Foot", 26)),
        ("Bip001 R Foot", seg_samples("Bip001 R Foot", "Bip001 R Toe0", 14)),
    ]
    l_arm_specs = [
        ("Bip001 Spine2", bpos("Bip001 L Clavicle")[None, :]),
        ("Bip001 L Clavicle", seg_samples("Bip001 L Clavicle", "Bip001 L UpperArm", 12)),
        ("Bip001 L UpperArm", seg_samples("Bip001 L UpperArm", "Bip001 L Forearm", 22)),
        ("Bip001 L Forearm", seg_samples("Bip001 L Forearm", "Bip001 L Hand", 22)),
        ("Bip001 L Hand", bpos("Bip001 L Hand")[None, :] + np.array([[-0.04, -0.07, 0.0]])),
    ]
    r_arm_specs = [
        ("Bip001 Spine2", bpos("Bip001 R Clavicle")[None, :]),
        ("Bip001 R Clavicle", seg_samples("Bip001 R Clavicle", "Bip001 R UpperArm", 12)),
        ("Bip001 R UpperArm", seg_samples("Bip001 R UpperArm", "Bip001 R Forearm", 22)),
        ("Bip001 R Forearm", seg_samples("Bip001 R Forearm", "Bip001 R Hand", 22)),
        ("Bip001 R Hand", bpos("Bip001 R Hand")[None, :] + np.array([[+0.04, -0.07, 0.0]])),
    ]

    V = len(vs)
    v_joints = np.zeros((V, 4), dtype=np.uint16)
    v_weights = np.zeros((V, 4), dtype=np.float32)
    j_head = j_slot_of["Bip001 Head"]
    j_neck = j_slot_of["Bip001 Neck"]
    j_sp2 = j_slot_of["Bip001 Spine2"]
    j_sp1 = j_slot_of["Bip001 Spine1"]
    j_pelvis = j_slot_of["Bip001 Pelvis"]
    j_lth = j_slot_of["Bip001 L Thigh"]
    j_rth = j_slot_of["Bip001 R Thigh"]

    is_cape_or_skirt = np.isin(shell_id, list(cape_shells))
    # On Hahn (`s5`), only the lower coat skirt (`y_raw < 1.15` and `|x_raw| < 0.30`) is coat skirt; upper torso/sleeves (`|x_raw| > 0.135, y_raw > 1.15`) must bind to arms/torso!
    if hero == "hahn":
        is_cape_or_skirt |= (shell_id == 5) & (vs_raw[:, 1] < 1.16)
    elif hero == "rune":
        is_cape_or_skirt |= (shell_id == 1) & ((vs_raw[:, 2] > -0.03) | (vs_raw[:, 1] < 1.24))

    m_arm_band = (~is_head_vert) & (~is_cape_or_skirt) & (np.abs(vs_raw[:, 0]) > 0.135) & (vs_raw[:, 1] > target_h * 0.62)
    m_l_arm = m_arm_band & (vs_raw[:, 0] < 0)
    m_r_arm = m_arm_band & (vs_raw[:, 0] >= 0)
    m_l_leg = (~is_head_vert) & (~is_cape_or_skirt) & (~m_arm_band) & (vs_raw[:, 1] < target_h * 0.53) & (vs_raw[:, 0] < 0)
    m_r_leg = (~is_head_vert) & (~is_cape_or_skirt) & (~m_arm_band) & (vs_raw[:, 1] < target_h * 0.53) & (vs_raw[:, 0] >= 0)
    m_torso = (~is_head_vert) & (~is_cape_or_skirt) & (~m_arm_band) & (~m_l_leg) & (~m_r_leg)

    for mask, specs in [
        (m_l_arm, l_arm_specs),
        (m_r_arm, r_arm_specs),
        (m_l_leg, l_leg_specs),
        (m_r_leg, r_leg_specs),
        (m_torso, torso_specs + [("Bip001 L Thigh", bpos("Bip001 L Thigh")[None, :]), ("Bip001 R Thigh", bpos("Bip001 R Thigh")[None, :]), ("Bip001 L Clavicle", bpos("Bip001 L Clavicle")[None, :]), ("Bip001 R Clavicle", bpos("Bip001 R Clavicle")[None, :])]),
    ]:
        if mask.any():
            jj, ww = assign_chain_weights(vs[mask], specs)
            v_joints[mask] = jj
            v_weights[mask] = ww

    neck_y = float(bpos("Bip001 Neck")[1])
    for vi in np.where(is_head_vert)[0]:
        yt = float(vs_raw[vi, 1])
        zt = float(vs_raw[vi, 2])
        sid_v = int(shell_id[vi])
        if sid_v in hair_shells and yt < (face_y_min_on_body + 0.020) and zt >= (eye_front_z_raw + 0.055):
            uh = float(np.clip((yt - (neck_y - 0.26)) / 0.30, 0.0, 1.0)) ** 1.3
            v_joints[vi] = [j_head, j_neck, j_sp2, 0]
            v_weights[vi] = [uh, (1.0 - uh) * 0.45, (1.0 - uh) * 0.55, 0.0]
        elif yt >= face_y_min_on_body + 0.032:
            v_joints[vi] = [j_head, 0, 0, 0]
            v_weights[vi] = [1.0, 0.0, 0.0, 0.0]
        else:
            t_n = float(np.clip((yt - (face_y_min_on_body - 0.055)) / 0.087, 0.0, 1.0))
            uh = t_n * t_n * (3.0 - 2.0 * t_n)
            v_joints[vi] = [j_head, j_neck, j_sp2, 0]
            v_weights[vi] = [uh, (1.0 - uh) * 0.58, (1.0 - uh) * 0.42, 0.0]

    for vi in np.where(is_cape_or_skirt)[0]:
        yt = float(vs_raw[vi, 1])
        xt = float(vs_raw[vi, 0])
        if yt > target_h * 0.72:
            v_joints[vi] = [j_sp2, j_sp1, 0, 0]
            v_weights[vi] = [0.80, 0.20, 0.0, 0.0]
        else:
            ulow = float(np.clip((target_h * 0.62 - yt) / (target_h * 0.38), 0.0, 1.0))
            j_leg = j_lth if xt < 0 else j_rth
            w_leg = 0.46 * ulow
            w_pel = 0.38 * ulow + 0.35 * (1.0 - ulow)
            w_sp = 1.0 - w_leg - w_pel
            v_joints[vi] = [j_sp1, j_pelvis, j_leg, 0]
            v_weights[vi] = [w_sp, w_pel, w_leg, 0.0]

    # Precompute Rune s8 crease-penalized geodesic distance from nose bridge so face vs hair/braids cuts along the exact sculpted crease!
    rune_face_dist = None
    if hero == "rune":
        s8_idx = np.where(shell_id == 8)[0]
        seed_vi = s8_idx[int(np.argmin(np.linalg.norm(vs_raw[s8_idx] - np.array([0.0, 1.60, -0.175]), axis=1)))]
        r8, c8, w8 = [], [], []
        n_raw = np.stack([-nf[:, 1], nf[:, 2], -nf[:, 0]], axis=1).astype(np.float64)
        n_raw /= np.maximum(np.linalg.norm(n_raw, axis=1, keepdims=True), 1e-8)
        for p in polys:
            if shell_id[p[0]] != 8:
                continue
            for i in range(len(p)):
                a, b = p[i], p[(i + 1) % len(p)]
                elen = float(np.linalg.norm(vs_raw[a] - vs_raw[b]))
                ndiff = 1.0 - float(np.clip(np.dot(n_raw[a], n_raw[b]), -1.0, 1.0))
                cost = elen + 0.36 * (ndiff ** 1.5)
                r8.extend([a, b])
                c8.extend([b, a])
                w8.extend([cost, cost])
        g8 = csr_matrix((w8, (r8, c8)), shape=(len(vs_raw), len(vs_raw)))
        rune_face_dist = shortest_path(g8, directed=False, indices=seed_vi)

    # 6. Carve Smooth C2 Almond Eye Apertures on the Face Shell & Drop Pre-Sculpted Static Eyeballs!
    drop_shells = set(cfg.get("eye_shells", []))
    lash_shells = set(cfg.get("lash_shells", []))
    carve_eyes = cfg.get("carve_eyes", True)

    face_tris = []
    rune_s8_rest_tris = []
    rune_s1_tris = []
    other_polys = []

    for pi, p in enumerate(polys):
        sid = int(shell_id[p[0]])
        if sid in drop_shells:
            continue
        ctp = p_cen_raw[pi]
        is_face_eye_region = (
            carve_eyes
            and (sid == f_sid_main)
            and (abs(ctp[1] - eye_y_raw) < 0.045)
            and (abs(ctp[0]) < 0.075)
            and (ctp[2] < (eye_z_center_raw + 0.015))
        )
        if is_face_eye_region:
            for k in range(1, len(p) - 1):
                face_tris.append([p[0], p[k], p[k + 1]])
        elif hero == "rune" and sid == 8:
            for k in range(1, len(p) - 1):
                rune_s8_rest_tris.append([p[0], p[k], p[k + 1]])
        elif hero == "rune" and sid == 1:
            for k in range(1, len(p) - 1):
                rune_s1_tris.append([p[0], p[k], p[k + 1]])
        else:
            other_polys.append((pi, p))

    rx_eye = cfg.get("eye_rx", 0.0148)
    ry_eye = cfg.get("eye_ry", 0.0102)
    dx_e = (np.abs(vs_raw[:, 0]) - eye_x_abs) / rx_eye
    arch_shift = 0.0016 * np.sin(np.clip(dx_e, -1.0, 1.0) * math.pi * 0.5)
    dy_e = (vs_raw[:, 1] - (eye_y_raw + arch_shift)) / ry_eye
    eye_dist = np.sqrt(dx_e * dx_e + dy_e * dy_e)
    eye_sdf = np.where(vs_raw[:, 2] < (eye_z_center_raw + 0.012), eye_dist - 1.0, 1.0)

    vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext = vs, vs_raw, ns, v_joints, v_weights
    kept_face_tris = []

    if face_tris:
        vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, kept_face_tris, carved_hole_tris = split_triangles_by_sdf(
            vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, face_tris, eye_sdf
        )
        print(f"  {hero}: C2 Almond Eye Carver opened {len(carved_hole_tris)} inner eye tris (kept {len(kept_face_tris)} eyelid/cheek tris)")

    # Special C2 SDF Marching-Triangles Cuts for Rune (`s8` face vs hair crease, `s1` pearl-white outer cloak vs dark-navy inner tunic & teal hem border!)
    rune_extra_mat_tris = []  # list of (mat_idx, tri)
    if hero == "rune":
        # A) Cut remaining s8 triangles smoothly along geodesic crease SDF (`sdf >= 0` -> hair `1`, `sdf < 0` -> face/throat skin `0`)
        # Note: newly added vertices from eye carving aren't referenced by rune_s8_rest_tris, pad rune_face_dist cleanly:
        pad_len = len(vsr_ext) - len(rune_face_dist)
        r_dist_ext = np.concatenate([rune_face_dist, np.zeros(max(0, pad_len))])
        # Also include front throat cylinder (`y in [1.47..1.56], |x| < 0.048, z < -0.075`) as skin!
        throat_d = np.maximum(np.abs(vsr_ext[:, 0]) - 0.046, np.maximum(1.475 - vsr_ext[:, 1], vsr_ext[:, 2] - (-0.075)))
        s8_hair_sdf = np.minimum(r_dist_ext - 0.258, throat_d * 3.5)
        vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, s8_hair_tris, s8_skin_tris = split_triangles_by_sdf(
            vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, rune_s8_rest_tris, s8_hair_sdf
        )
        for t in s8_skin_tris:
            rune_extra_mat_tris.append((0, t))
        for t in s8_hair_tris:
            rune_extra_mat_tris.append((1, t))

        # B) Cut s1 smoothly into Sweeping Pearl-White Outer Cloak (`3` + Teal Hem `7`) vs Fitted Obsidian-Navy Inner Coat & Sleeves (`4`)!
        # Smooth front cloak opening curve: narrower near chest clasp (`0.135` at `y=1.34`), flaring gracefully down to `0.215` at `y=0.20`;
        # sleeves (`y > 1.29` and `|x| > 0.23` and `z < 0.01`) belong to the fitted navy inner coat (`cloak_sdf < 0`)!
        yr = vsr_ext[:, 1]
        axr = np.abs(vsr_ext[:, 0])
        zr = vsr_ext[:, 2]
        open_half_w = 0.215 - 0.082 * np.clip((yr - 0.25) / 1.08, 0.0, 1.0)
        front_open_sdf = np.maximum(axr - open_half_w, zr - (-0.055))
        sleeve_pen = np.where((yr > 1.255) & (axr > 0.205), -0.45, 0.0)
        cloak_sdf = front_open_sdf + sleeve_pen

        vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, s1_cloak_all, s1_navy_tris = split_triangles_by_sdf(
            vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, rune_s1_tris, cloak_sdf
        )
        # Cut bottom dark-teal border smoothly at `y = 0.248` (`hem_sdf = y - 0.248 >= 0` -> PearlWhite `3`, `< 0` -> TealBorder `7`)!
        hem_sdf = vsr_ext[:, 1] - 0.248
        vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, s1_white_tris, s1_teal_tris = split_triangles_by_sdf(
            vs_ext, vsr_ext, ns_ext, vj_ext, vw_ext, s1_cloak_all, hem_sdf
        )
        for t in s1_navy_tris:
            rune_extra_mat_tris.append((4, t))
        for t in s1_white_tris:
            rune_extra_mat_tris.append((3, t))
        for t in s1_teal_tris:
            rune_extra_mat_tris.append((7, t))
        print(f"  rune: C2 Cloak & Face Cutter -> {len(s8_skin_tris)} face tris, {len(s1_white_tris)} white cloak tris, {len(s1_navy_tris)} inner navy coat tris")

    # 7. Per-Hero Semantic Material Routing Function (`classify_fn(sid, x_raw, y_raw, z_raw, target_h)`)
    classify_fn = cfg["classify_fn"]
    mat_defs = cfg["materials"]
    n_mats = len(mat_defs)

    prim_Verts = {m_i: [] for m_i in range(n_mats)}
    prim_Tris = {m_i: [] for m_i in range(n_mats)}
    vert_cache = {m_i: {} for m_i in range(n_mats)}

    def get_mat_vert(m_i: int, vi_e: int, uv_xy: tuple):
        key = (vi_e, round(uv_xy[0], 4), round(uv_xy[1], 4))
        mp = vert_cache[m_i]
        if key in mp:
            return mp[key]
        idx_new = len(prim_Verts[m_i])
        prim_Verts[m_i].append((vi_e, uv_xy[0], uv_xy[1]))
        mp[key] = idx_new
        return idx_new

    def calc_uv(m_i: int, vi_e: int, is_ff: bool) -> tuple:
        vx, vy, vz = float(vsr_ext[vi_e, 0]), float(vsr_ext[vi_e, 1]), float(vsr_ext[vi_e, 2])
        if is_ff:
            ul = np.clip(0.5 + vx / (2.0 * FACE_X_HALF), 0.02, 0.98)
            vl = np.clip((FACE_Y_TOP - vy) / FACE_Y_SPAN, 0.02, 0.98)
            return (float(ul * 0.5), float(vl))
        elif m_i == 0:
            u_b = 0.55 + 0.38 * (0.5 + 0.5 * math.sin(vx * 6.0 + vz * 6.0))
            v_b = float(np.clip(1.0 - (vy / target_h), 0.05, 0.95))
            return (u_b, v_b)
        elif m_i == 1:
            az = math.atan2(vx, vz - 0.03) / math.pi
            return (float((az * 0.5 + 0.5) % 1.0), float(np.clip((target_h - vy) / (target_h * 0.42), 0.03, 0.97)))
        else:
            return (float(((vx + vz) * 2.2) % 1.0), float((vy * 1.8) % 1.0))

    for tri in kept_face_tris:
        ctp = vsr_ext[tri].mean(0)
        if hero == "rune":
            # Also check if outer corners of kept_face_tris belong to side hair locks (`r_dist > 0.258` and `ed > 1.25`)
            dxe = (abs(ctp[0]) - eye_x_abs) / rx_eye
            dye = (ctp[1] - eye_y_raw) / ry_eye
            ed = math.sqrt(dxe * dxe + dye * dye)
            if ed < 1.24 and ctp[1] > eye_y_raw - 0.001:
                m_i = 2
            elif abs(ctp[0]) > 0.064 and ctp[2] < -0.155:
                m_i = 1
            else:
                m_i = 0
        else:
            dxe = (abs(ctp[0]) - eye_x_abs) / rx_eye
            dye = (ctp[1] - eye_y_raw) / ry_eye
            ed = math.sqrt(dxe * dxe + dye * dye)
            m_i = 2 if (ed < 1.24 and ctp[1] > eye_y_raw - 0.001) else 0
        is_ff = (m_i == 0)
        pmv = [get_mat_vert(m_i, vi, calc_uv(m_i, vi, is_ff)) for vi in tri]
        prim_Tris[m_i].append(pmv)

    for m_i, tri in rune_extra_mat_tris:
        ctp = vsr_ext[tri].mean(0)
        is_ff = (m_i == 0) and (ctp[1] > 1.50) and (ctp[2] < (eye_z_center_raw + 0.045)) and (abs(ctp[0]) < 0.080)
        pmv = [get_mat_vert(m_i, vi, calc_uv(m_i, vi, is_ff)) for vi in tri]
        prim_Tris[m_i].append(pmv)

    for pi, p in other_polys:
        sid = int(shell_id[p[0]])
        ctp = p_cen_raw[pi]
        xt, yt, zt = float(ctp[0]), float(ctp[1]), float(ctp[2])
        if sid in lash_shells:
            m_i = 2
        else:
            m_i = classify_fn(sid, xt, yt, zt, target_h)
        is_ff = (m_i == 0) and (yt > face_y_min_on_body) and (zt < (eye_z_center_raw + 0.040)) and (abs(xt) < 0.085)
        pmv = [get_mat_vert(m_i, vi, calc_uv(m_i, vi, is_ff)) for vi in p]
        for k in range(1, len(pmv) - 1):
            prim_Tris[m_i].append([pmv[0], pmv[k], pmv[k + 1]])

    # 8. Assemble Binary GLB (`0%` original Genshin mesh + Pure Quad Body + 2 Standalone Movable Eyeballs!)
    new_bin = bytearray()
    new_bvs, new_accs = [], []

    def add_bv(data: bytes, target=None):
        while len(new_bin) % 4 != 0:
            new_bin.append(0)
        off = len(new_bin)
        new_bin.extend(data)
        bv = {"buffer": 0, "byteOffset": off, "byteLength": len(data)}
        if target is not None:
            bv["target"] = target
        new_bvs.append(bv)
        return len(new_bvs) - 1

    def add_acc(arr: np.ndarray, comp_type: int, acc_type: str, target=None, minmax=False):
        bv = add_bv(arr.tobytes(), target=target)
        acc = {"bufferView": bv, "componentType": comp_type, "count": int(len(arr)), "type": acc_type}
        if minmax:
            if arr.ndim > 1:
                acc["min"] = arr.min(0).astype(float).tolist()
                acc["max"] = arr.max(0).astype(float).tolist()
            else:
                acc["min"] = [float(arr.min())]
                acc["max"] = [float(arr.max())]
        new_accs.append(acc)
        return len(new_accs) - 1

    new_anims = []
    for anim in g["animations"]:
        samplers_out, channels_out = [], []
        for ch in anim["channels"]:
            old_s = anim["samplers"][ch["sampler"]]
            t_in = get_acc(g, buf, old_s["input"]).reshape(-1).astype("<f4")
            v_out = get_acc(g, buf, old_s["output"]).astype("<f4")
            tni = ch["target"]["node"]
            path = ch["target"]["path"]
            if path == "translation" and tni in delta_by_ni:
                v_out = (v_out.astype(np.float64) + delta_by_ni[tni][None, :]).astype("<f4")
            acc_in = add_acc(t_in, 5126, "SCALAR", minmax=True)
            v_type = "VEC4" if v_out.shape[1] == 4 else "VEC3"
            acc_out = add_acc(v_out, 5126, v_type)
            s_idx = len(samplers_out)
            samplers_out.append({"input": acc_in, "output": acc_out, "interpolation": old_s.get("interpolation", "LINEAR")})
            channels_out.append({"sampler": s_idx, "target": {"node": tni, "path": path}})
        new_anims.append({"name": anim["name"], "samplers": samplers_out, "channels": channels_out})

    new_images, new_textures, new_materials = [], [], []

    def add_tex_mat(name: str, pil_im: Image.Image, metallic=0.04, roughness=0.68, double_sided=True):
        bv = add_bv(pil_to_png_bytes(pil_im))
        ii = len(new_images)
        new_images.append({"bufferView": bv, "mimeType": "image/png"})
        ti = len(new_textures)
        new_textures.append({"source": ii})
        mi = len(new_materials)
        new_materials.append({
            "name": name,
            "doubleSided": double_sided,
            "pbrMetallicRoughness": {"baseColorTexture": {"index": ti}, "metallicFactor": metallic, "roughnessFactor": roughness},
        })
        return mi

    mat_gl_ids = {}
    for m_i, (mname, pim, met, rgh) in mat_defs.items():
        mat_gl_ids[m_i] = add_tex_mat(f"{hero}_{mname}", pim, metallic=met, roughness=rgh)

    mat_eyeball = add_tex_mat(f"{hero}_StandaloneEyeball", cfg["eyeball_tex"], metallic=0.0, roughness=0.12, double_sided=False)

    new_meshes, new_skins, smr_nodes = [], [], []
    ibms_body = np.array([np.linalg.inv(wm[nj]).T for nj in skin_joints], dtype="<f4")
    skin_body_idx = len(new_skins)
    new_skins.append({"name": f"skin_PureQuad_{hero}", "joints": skin_joints, "inverseBindMatrices": add_acc(ibms_body, 5126, "MAT4")})

    body_prims = []
    tot_tris = 0
    for m_i in range(n_mats):
        vlist = prim_Verts[m_i]
        tlist = prim_Tris[m_i]
        if not tlist:
            continue
        orig_idx = np.array([x[0] for x in vlist], dtype=np.int32)
        uv_arr = np.array([[x[1], x[2]] for x in vlist], dtype=np.float32)
        p_arr = vs_ext[orig_idx].astype("<f4")
        n_arr = ns_ext[orig_idx].astype("<f4")
        j_arr = vj_ext[orig_idx].astype("<u2")
        w_arr = vw_ext[orig_idx].astype("<f4")
        i_arr = np.array(tlist, dtype="<u4").reshape(-1)
        tot_tris += len(tlist)
        body_prims.append({
            "attributes": {
                "POSITION": add_acc(p_arr, 5126, "VEC3", target=34962, minmax=True),
                "NORMAL": add_acc(n_arr, 5126, "VEC3", target=34962),
                "TEXCOORD_0": add_acc(uv_arr, 5126, "VEC2", target=34962),
                "JOINTS_0": add_acc(j_arr, 5123, "VEC4", target=34962),
                "WEIGHTS_0": add_acc(w_arr, 5126, "VEC4", target=34962),
            },
            "indices": add_acc(i_arr, 5125, "SCALAR", target=34963),
            "material": mat_gl_ids[m_i],
        })

    mi_body = len(new_meshes)
    new_meshes.append({"name": f"PureTripoP2Quad_{hero}", "primitives": body_prims})
    smr_nodes.append({"name": f"SMR_PureTripoP2Quad_{hero}", "mesh": mi_body, "skin": skin_body_idx})

    # Standalone Left & Right 3D Eyeball Spheres (`100%` weighted to `+EyeBone L/R A02`)
    for side_tag, eye_c in [("L", l_eye_center), ("R", r_eye_center)]:
        eb_ni = node_by_name[f"+EyeBone {side_tag} A02"]
        ibm_eye = np.linalg.inv(wm[eb_ni]).T.astype("<f4")[None, :, :]
        si_eye = len(new_skins)
        new_skins.append({"name": f"skin_StandaloneEyeball_{side_tag}", "joints": [eb_ni], "inverseBindMatrices": add_acc(ibm_eye, 5126, "MAT4")})
        ep, en, euv, etri = build_eyeball_sphere(eye_c, radius=EYE_RADIUS)
        ej = np.zeros((len(ep), 4), dtype="<u2")
        ew = np.zeros((len(ep), 4), dtype="<f4")
        ew[:, 0] = 1.0
        mi_eye = len(new_meshes)
        new_meshes.append({
            "name": f"StandaloneEyeball_{side_tag}",
            "primitives": [{
                "attributes": {
                    "POSITION": add_acc(ep, 5126, "VEC3", target=34962, minmax=True),
                    "NORMAL": add_acc(en, 5126, "VEC3", target=34962),
                    "TEXCOORD_0": add_acc(euv, 5126, "VEC2", target=34962),
                    "JOINTS_0": add_acc(ej, 5123, "VEC4", target=34962),
                    "WEIGHTS_0": add_acc(ew, 5126, "VEC4", target=34962),
                },
                "indices": add_acc(etri.reshape(-1), 5125, "SCALAR", target=34963),
                "material": mat_eyeball,
            }],
        })
        smr_nodes.append({"name": f"SMR_StandaloneEyeball_{side_tag}", "mesh": mi_eye, "skin": si_eye})

    # PSIV Gold Diamond Forehead Circlet on Alys
    if hero == "alys":
        head_ni = node_by_name["Bip001 Head"]
        ibm_hd = np.linalg.inv(wm[head_ni]).T.astype("<f4")[None, :, :]
        si_circ = len(new_skins)
        new_skins.append({"name": "skin_GoldCirclet", "joints": [head_ni], "inverseBindMatrices": add_acc(ibm_hd, 5126, "MAT4")})
        cp, cn, cuv, ctri = build_gold_circlet_for_alys(float(l_eye_center[1]), float(l_eye_center[2] - EYE_RADIUS))
        cp[:, 0] += skel_mid_x
        cj = np.zeros((len(cp), 4), dtype="<u2")
        cw = np.zeros((len(cp), 4), dtype="<f4")
        cw[:, 0] = 1.0
        mat_gold = len(new_materials)
        new_materials.append({
            "name": "Alys_GoldCirclet",
            "doubleSided": True,
            "pbrMetallicRoughness": {"baseColorFactor": [0.92, 0.75, 0.28, 1.0], "metallicFactor": 0.82, "roughnessFactor": 0.24},
        })
        mi_circ = len(new_meshes)
        new_meshes.append({
            "name": "PSIV_GoldCirclet",
            "primitives": [{
                "attributes": {
                    "POSITION": add_acc(cp, 5126, "VEC3", target=34962, minmax=True),
                    "NORMAL": add_acc(cn, 5126, "VEC3", target=34962),
                    "TEXCOORD_0": add_acc(cuv, 5126, "VEC2", target=34962),
                    "JOINTS_0": add_acc(cj, 5123, "VEC4", target=34962),
                    "WEIGHTS_0": add_acc(cw, 5126, "VEC4", target=34962),
                },
                "indices": add_acc(ctri.reshape(-1), 5125, "SCALAR", target=34963),
                "material": mat_gold,
            }],
        })
        smr_nodes.append({"name": "SMR_PSIV_GoldCirclet", "mesh": mi_circ, "skin": si_circ})

    # Strip 100% of original Genshin meshes!
    root_ni = g["scenes"][g.get("scene", 0)]["nodes"][0]
    for n in g["nodes"]:
        n.pop("mesh", None)
        n.pop("skin", None)
    g["nodes"][root_ni]["children"] = [
        ci for ci in g["nodes"][root_ni].get("children", [])
        if not g["nodes"][ci].get("name", "").startswith("SMR_")
    ]
    for sn in smr_nodes:
        ni_new = len(g["nodes"])
        g["nodes"].append(sn)
        g["nodes"][root_ni]["children"].append(ni_new)

    g["bufferViews"] = new_bvs
    g["accessors"] = new_accs
    g["images"] = new_images
    g["textures"] = new_textures
    g["materials"] = new_materials
    g["meshes"] = new_meshes
    g["skins"] = new_skins
    g["animations"] = new_anims

    out_p = MODELS_DIR / f"{hero}.glb"
    save_glb(out_p, g, bytes(new_bin))
    print(f"  SUCCESS -> {out_p} ({out_p.stat().st_size / 1e6:.2f} MB, {tot_tris} tris, {len(new_anims)} mocap clips)")


# ==============================================================================
# EXACT SEMANTIC MATERIAL CONFIGS FOR ALL 5 HEROES (VERIFIED AGAINST GODOT QA)
# ==============================================================================
def build_all_five():
    lash_tex = Image.fromarray(np.full((64, 64, 3), [24, 18, 22], dtype=np.uint8))

    # ---------------- 1. ALYS (`莱娜`, 1.74m Supermodel Hunter) ----------------
    def classify_alys(sid, xt, yt, zt, th):
        ax = abs(xt)
        if sid in (23, 24, 18, 44, 26, 52, 31, 27, 53, 28, 49):
            return 1  # Chestnut wavy hair + sculpted eyebrows
        if sid in (25, 45):
            return 0  # Face, ears & neck skin
        if sid in (19, 21, 47, 33, 63, 64):
            return 4  # Silver shoulder pauldrons
        if sid in (12, 13, 14, 15, 16, 17, 41, 42, 43, 20, 46, 35, 65, 22, 48, 66, 34):
            return 6  # Gold chest clasp, buttons & boot gold trim
        if sid in (5, 54, 6, 7, 8, 9, 10, 11, 55, 56, 57, 58, 59, 60, 61, 62):
            return 5  # White forearm gauntlets & gloves
        if sid in (0, 37):
            return 5  # White heeled boot feet
        if sid in (1, 36):
            if yt < 0.405:
                return 5
            elif yt < 0.432:
                return 6
            else:
                return 7
        if sid in (3, 38, 39, 40):
            return 7  # Stocking top band
        if sid == 4:
            return 0 if (yt > 0.685 and yt < 0.805) else 7
        if ax > 0.365:
            return 6 if ax < 0.392 else 5
        if (ax < 0.019 and zt < -0.04) or (yt < 0.822 and ax < 0.24):
            return 5  # Crisp white center stripe & skirt hem trim
        return 3      # Rich crimson tunic

    alys_cfg = {
        "hero": "alys",
        "base_glb": "alys_orig_backup.glb",
        "target_height": 1.74,
        "face_shell": 25,
        "eye_shells": [29, 50, 30, 51],  # Drop pre-sculpted eyeballs & eye highlights cleanly!
        "hair_shells": [23, 24, 18, 44, 26, 52, 31, 27, 53, 28, 49],
        "extra_head_shells": [45],
        "pauldron_shells": [19, 21, 47],
        "face_y_min_on_body": 1.44,
        "eye_radius": 0.0148,
        "eye_z_inset": 0.0002,
        "eye_rx": 0.0144,
        "eye_ry": 0.0098,
        "eyeball_tex": make_custom_eyeball_texture((20, 62, 156), (72, 188, 248), (12, 24, 64)),
        "materials": {
            0: ("WarmSkin", make_character_skin_atlas((200, 160, 144), (102, 58, 38), (194, 86, 88), 0.42, 0.52, draw_brows=False), 0.0, 0.75),
            1: ("ChestnutHair", make_strand_hair_tex((138, 76, 46), (56, 32, 18)), 0.03, 0.52),
            2: ("ObsidianLash", lash_tex, 0.04, 0.45),
            3: ("CrimsonTunic", make_fabric_or_metal_tex((168, 28, 36)), 0.04, 0.64),
            4: ("SilverPauldron", make_fabric_or_metal_tex((176, 184, 196), 2.0), 0.72, 0.26),
            5: ("WhiteGauntletBoot", make_fabric_or_metal_tex((212, 214, 222), 1.8), 0.12, 0.42),
            6: ("GoldTrim", make_fabric_or_metal_tex((206, 164, 64), 2.0), 0.76, 0.28),
            7: ("SheerBlackStocking", make_fabric_or_metal_tex((34, 30, 34), 1.8), 0.06, 0.58),
        },
        "classify_fn": classify_alys,
    }

    # ---------------- 2. CHAZ (`鲁迪`, 1.68m Young Swordsman) ----------------
    d_ct, d_cc = 0.038, 0.038
    chaz_deltas = {
        "Bip001": [0.0, d_ct + d_cc, 0.0],
        "Bip001 Footsteps": [0.0, 0.0, d_ct + d_cc],
        "Bip001 L Calf": [-d_ct, 0.0, 0.0], "Bip001 R Calf": [-d_ct, 0.0, 0.0],
        "AO_Bip001 L Calf": [-d_ct, 0.0, 0.0], "AO_Bip001 R Calf": [-d_ct, 0.0, 0.0],
        "Bip001 L Foot": [-d_cc, 0.0, 0.0], "Bip001 R Foot": [-d_cc, 0.0, 0.0],
        "AO_Bip001 L Foot": [-d_cc, 0.0, 0.0], "AO_Bip001 R Foot": [-d_cc, 0.0, 0.0],
        "Bip001 Spine": [-0.012, 0.0, 0.0], "Bip001 Spine2": [-0.013, 0.0, 0.0],
    }

    def classify_chaz(sid, xt, yt, zt, th):
        ax = abs(xt)
        if sid in (14, 46, 47, 48):
            return 1  # Spiky golden-blonde hair
        if sid in (17, 27, 28, 29):
            return 3  # Crimson headband & rear ribbons!
        if sid in (18, 15):
            return 0  # Neck & rear head skin
        if sid in (10, 36, 11, 33, 26, 44, 23, 42, 12, 34, 25, 43, 13, 21, 22, 24, 37, 45, 49, 50):
            return 4  # White rounded shoulder pauldrons & armor rivets/straps
        if sid in (1, 38, 39, 40, 8, 30, 6, 3, 9, 31, 32):
            return 6  # Brown leather waist belt & hip pouches
        if sid == 0:
            if yt >= 0.365:
                return 7  # Dark navy trousers
            return 6 if yt < 0.032 else 5  # Brown sole trim + white folded-cuff boots!
        # Shell 2: Contains Chaz's sculpted front face (`yt >= 1.368 and ax < 0.125`) + torso + short sleeves + arms!
        if yt >= 1.368 and ax < 0.125:
            return 0  # Chaz's warm sculpted face, ears & throat!
        if ax > 0.655:
            return 0  # Exposed bare fingers!
        if ax >= 0.415:
            return 6  # Brown leather forearm bracers & fingerless gloves!
        if ax >= 0.285:
            return 0  # Bare athletic mid-arms outside short sleeves!
        if yt >= 1.075 and yt <= 1.355 and ax < 0.165 and zt < 0.095:
            return 4  # White steel chestplate!
        return 3      # Crimson short-sleeve tunic!

    chaz_cfg = {
        "hero": "chaz",
        "base_glb": "chaz_orig_backup.glb",
        "target_height": 1.68,
        "bone_deltas": chaz_deltas,
        "face_shell": 2,
        "face_shell_is_full_body": True,
        "face_y_min_on_body": 1.368,
        "carve_eyes": False,  # Chaz's s2 ALREADY has clean open sculpted eye sockets behind s16/s35!
        "eye_shells": [16, 35],
        "hair_shells": [14, 46, 47, 48],
        "headgear_shells": [17, 27, 28, 29],
        "extra_head_shells": [18, 15],
        "pauldron_shells": [10, 36],
        "eye_radius": 0.0136,
        "eye_z_inset": 0.0005,
        "eyeball_tex": make_custom_eyeball_texture((18, 96, 132), (68, 206, 198), (12, 38, 52)),
        "materials": {
            0: ("WarmSkin", make_character_skin_atlas((202, 160, 142), (138, 94, 38), (178, 114, 102), 0.20, 0.28, draw_brows=True), 0.0, 0.76),
            1: ("GoldenHair", make_strand_hair_tex((212, 164, 64), (56, 44, 18)), 0.03, 0.50),
            2: ("ObsidianLash", lash_tex, 0.04, 0.45),
            3: ("CrimsonTunicBand", make_fabric_or_metal_tex((172, 34, 38)), 0.03, 0.68),
            4: ("WhiteArmorPlate", make_fabric_or_metal_tex((212, 216, 224), 2.0), 0.48, 0.32),
            5: ("WhiteBoots", make_fabric_or_metal_tex((206, 204, 200), 2.2), 0.08, 0.54),
            6: ("BrownLeather", make_fabric_or_metal_tex((104, 64, 38), 2.8), 0.12, 0.52),
            7: ("NavyTrousers", make_fabric_or_metal_tex((42, 48, 60), 2.2), 0.02, 0.78),
        },
        "classify_fn": classify_chaz,
    }

    # ---------------- 3. HAHN (`汉恩`, 1.80m Academy Scholar-Warrior) ----------------
    def classify_hahn(sid, xt, yt, zt, th):
        ax = abs(xt)
        if sid in (38, 44, 58, 100, 89):
            return 1  # Neat chestnut-brown hair
        if sid in (37, 36, 43, 39, 79, 41, 81, 11, 92):
            return 0  # Face, neck skin & thumbs!
        if sid in (27, 34, 35, 40, 78, 80):
            return 4  # White steel breastplate & cream-white inner collar trim!
        if sid in (29, 82, 84, 32, 75, 33, 77, 30, 54, 53, 55, 83, 85, 98, 99):
            return 5  # Silver layered shoulder pauldrons & shoulder rivets
        if sid in (0, 59):
            return 6  # Brown leather knee-high boots
        if sid == 2:
            return 7  # Dark slate-brown trousers
        if sid in (10, 90, 91, 12, 50, 93, 101):
            return 0 if ax > 0.665 else 6  # Open hands = warm skin, forearm bracers = brown leather!
        if sid in (1, 3, 4, 6, 7, 17, 21, 22, 24, 26, 28, 47, 48, 49, 60, 63, 64, 65, 66, 70, 73, 74, 94, 95, 96):
            return 8  # Antique brass coat buttons & boot buckles!
        if sid in (8, 13, 14, 15, 16, 18, 19, 20, 23, 31, 61, 62, 67, 68, 69, 71, 72, 76, 9, 51, 52, 56, 57, 97):
            return 6  # Brown leather waist belt, pouches & diagonal chest cross-strap!
        return 3      # Emerald-green high-collar knee-length scholar coat tunic!

    hahn_cfg = {
        "hero": "hahn",
        "base_glb": "rune_orig_backup.glb",
        "target_height": 1.80,
        "face_shell": 37,
        "eye_shells": [45, 87, 46, 88],  # Drop pre-sculpted eyeballs & tiny highlight shells!
        "lash_shells": [42, 86],
        "hair_shells": [38, 44, 58, 100, 89],
        "extra_head_shells": [36, 43, 39, 79, 41, 81],
        "pauldron_shells": [29, 82, 84],
        "coat_skirt_shells": [5],
        "face_y_min_on_body": 1.46,
        "eye_radius": 0.0138,
        "eye_rx": 0.0146,
        "eye_ry": 0.0100,
        "eyeball_tex": make_custom_eyeball_texture((112, 62, 24), (198, 138, 58), (48, 24, 10)),
        "materials": {
            0: ("WarmSkin", make_character_skin_atlas((196, 156, 138), (92, 58, 36), (172, 112, 100), 0.18, 0.20, draw_brows=False), 0.0, 0.76),
            1: ("ChestnutHair", make_strand_hair_tex((116, 74, 48), (42, 26, 16)), 0.03, 0.54),
            2: ("ObsidianLash", lash_tex, 0.04, 0.45),
            3: ("EmeraldScholarCoat", make_fabric_or_metal_tex((44, 96, 72), 2.4), 0.03, 0.72),
            4: ("WhiteBreastplateCollar", make_fabric_or_metal_tex((212, 215, 220), 1.8), 0.42, 0.34),
            5: ("SilverPauldrons", make_fabric_or_metal_tex((174, 182, 194), 2.0), 0.72, 0.26),
            6: ("BrownLeatherGear", make_fabric_or_metal_tex((102, 64, 38), 2.8), 0.12, 0.52),
            7: ("DarkSlateTrousers", make_fabric_or_metal_tex((56, 50, 46), 2.0), 0.02, 0.78),
            8: ("AntiqueBrassButtons", make_fabric_or_metal_tex((196, 156, 68), 2.0), 0.76, 0.28),
        },
        "classify_fn": classify_hahn,
    }

    # ---------------- 4. RUNE (`斯林`, 1.86m Aristocratic Mystic Mage) ----------------
    def classify_rune(sid, xt, yt, zt, th):
        if sid in (22, 23, 43):
            return 1  # Front ice-blue hair lock + sculpted ice-blue eyebrows!
        if sid in (19, 28):
            return 3  # Pearl-white high-collar shoulder mantle!
        if sid in (9, 10, 11, 13, 16, 17, 20, 21, 33, 40, 4, 48, 5, 6, 7, 39, 41, 42, 49):
            return 5  # Silver belt, buckle, front clasps & cuff bands!
        if sid in (3, 47):
            return 6  # Black leather mage gloves!
        if sid == 2:
            return 4  # Deep obsidian-navy trousers!
        if sid in (0, 27):
            return 6  # Black knee-high boots!
        return 4

    rune_cfg = {
        "hero": "rune",
        "base_glb": "rune_orig_backup.glb",
        "target_height": 1.86,
        "face_shell": 8,
        "eye_shells": [26, 46],  # Centers X symmetry on Rune's actual sculpted eyes (`±0.0405, y=1.651`)!
        "lash_shells": [24, 45, 25, 44],
        "hair_shells": [22, 23, 43],
        "cape_shells": [19, 28],
        "face_y_min_on_body": 1.48,
        "eye_radius": 0.0144,
        "eye_z_inset": 0.0002,
        "eye_rx": 0.0142,
        "eye_ry": 0.0094,
        "eyeball_tex": make_custom_eyeball_texture((16, 78, 148), (96, 218, 252), (10, 28, 62)),
        "materials": {
            0: ("AristocratSkin", make_character_skin_atlas((204, 170, 156), (96, 142, 168), (178, 124, 118), 0.18, 0.16, draw_brows=False), 0.0, 0.76),
            1: ("IceBlueHair", make_strand_hair_tex((146, 192, 214), (48, 58, 64)), 0.04, 0.48),
            2: ("ObsidianLash", lash_tex, 0.04, 0.45),
            3: ("PearlWhiteCloak", make_fabric_or_metal_tex((210, 214, 222), 1.8), 0.02, 0.66),
            4: ("ObsidianNavyCoat", make_fabric_or_metal_tex((30, 36, 52), 2.0), 0.04, 0.70),
            5: ("SilverClaspsBelt", make_fabric_or_metal_tex((186, 194, 206), 1.8), 0.76, 0.25),
            6: ("BlackGlovesBoots", make_fabric_or_metal_tex((24, 26, 32), 2.0), 0.15, 0.34),
            7: ("TealCloakBorder", make_fabric_or_metal_tex((44, 88, 98), 2.0), 0.08, 0.60),
        },
        "classify_fn": classify_rune,
    }

    # ---------------- 5. DEMI (`芙蕾娜`, 1.58m Futuristic Android Girl) ----------------
    d_dt, d_dc = 0.032, 0.032
    demi_deltas = {
        "Bip001": [0.0, d_dt + d_dc, 0.0],
        "Bip001 Footsteps": [0.0, 0.0, d_dt + d_dc],
        "Bip001 L Calf": [-d_dt, 0.0, 0.0], "Bip001 R Calf": [-d_dt, 0.0, 0.0],
        "AO_Bip001 L Calf": [-d_dt, 0.0, 0.0], "AO_Bip001 R Calf": [-d_dt, 0.0, 0.0],
        "Bip001 L Foot": [-d_dc, 0.0, 0.0], "Bip001 R Foot": [-d_dc, 0.0, 0.0],
        "AO_Bip001 L Foot": [-d_dc, 0.0, 0.0], "AO_Bip001 R Foot": [-d_dc, 0.0, 0.0],
    }

    def classify_demi(sid, xt, yt, zt, th):
        ax = abs(xt)
        if sid in (32, 36, 37, 44, 42, 82):
            return 1  # Mint-emerald bobbed hair, front bangs (`s32`), and emerald eyebrows (`s42/82`)!
        if sid == 83:
            return 0  # Outer cheek/eye-socket porcelain skin!
        if sid in (41, 85):
            return 5  # Winged mechanical ear-headset visors (gold-trimmed!)
        if sid in (33, 79, 38, 39):
            return 3  # Ear-headset porcelain-white pods & white android collar ring!
        if sid in (20, 21, 71, 72, 31, 106, 107, 55, 111, 4, 68, 5, 69, 7, 10, 17, 90, 23, 75, 25, 76, 34, 35, 77, 59, 105):
            return 5  # Gold mechanical joint & hip/knee/collar armor accents!
        if sid in (0, 61, 1, 60, 8, 65, 9, 70, 19, 73, 30, 80, 18, 89, 27, 86, 12, 91, 52, 100, 22):
            return 3  # Porcelain-white sculpted android armor plates (chest/shoulders/gauntlets/thighs/shins/heels)!
        if sid == 11:
            # Above android collar (`yt >= 1.328 and ax < 0.120`) = Demi's Porcelain Android Face!
            if yt >= 1.328 and ax < 0.120:
                return 0
            # Upper chest armor plate (`1.115 < yt < 1.295` and `zt < 0.045`) = porcelain-white!
            if 1.115 < yt < 1.295 and zt < 0.045:
                return 3
            return 4
        return 4

    demi_cfg = {
        "hero": "demi",
        "base_glb": "demi_orig_backup.glb",
        "target_height": 1.58,
        "bone_deltas": demi_deltas,
        "face_shell": 11,
        "face_shell_is_full_body": True,
        "face_y_min_on_body": 1.328,
        "eye_shells": [40, 78, 83],  # Demi's real sculpted eye shells (`y ≈ 1.397, |x| ≈ 0.0415`) underneath emerald bangs `s32`!
        "lash_shells": [43, 84],
        "hair_shells": [32, 36, 37, 44, 42, 82],
        "headgear_shells": [41, 85, 33, 79],
        "extra_head_shells": [38, 39],
        "pauldron_shells": [30, 80],
        "eye_radius": 0.0138,
        "eye_z_inset": 0.0004,
        "eye_rx": 0.0144,
        "eye_ry": 0.0102,
        "eyeball_tex": make_custom_eyeball_texture((16, 118, 104), (82, 232, 196), (10, 48, 44)),
        "materials": {
            0: ("PorcelainSkin", make_character_skin_atlas((208, 174, 160), (54, 128, 98), (194, 118, 118), 0.28, 0.42, draw_brows=False), 0.0, 0.72),
            1: ("MintEmeraldHair", make_strand_hair_tex((96, 186, 148), (44, 62, 52)), 0.03, 0.48),
            2: ("ObsidianLash", lash_tex, 0.04, 0.45),
            3: ("PorcelainWhiteArmor", make_fabric_or_metal_tex((216, 220, 228), 1.6), 0.34, 0.28),
            4: ("ObsidianTechSuit", make_fabric_or_metal_tex((32, 38, 52), 1.8), 0.24, 0.42),
            5: ("GoldMechTrim", make_fabric_or_metal_tex((204, 168, 82), 2.0), 0.78, 0.26),
        },
        "classify_fn": classify_demi,
    }

    for cfg in [alys_cfg, chaz_cfg, hahn_cfg, rune_cfg, demi_cfg]:
        build_pure_quad_hero(cfg)


if __name__ == "__main__":
    build_all_five()
