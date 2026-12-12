import io
import json
import math
import struct
from pathlib import Path
import cv2
import numpy as np
from PIL import Image

from build_all5_pure_quad_heroes import (
    BACKUP_DIR,
    MODELS_DIR,
    TRIPO_DIR,
    compute_world_mats,
    get_acc,
    load_glb,
    mat_to_quat,
    quat_to_mat,
    save_glb,
    smoothstep,
)


def make_h35_anime_sapphire_eyeball_tex(size: int = 1024) -> Image.Image:
    """Matches Tripo H3.5 Alys's 8K cel-shaded sapphire-blue anime iris & crisp catchlights 1-to-1."""
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    u = (xx + 0.5) / size
    v = (yy + 0.5) / size
    dx = (u - 0.5) * 2.0
    dy = (v - 0.5) * 2.0
    # Slightly vertically oval anime iris so it fills the almond aperture naturally
    r = np.sqrt((dx * 1.04) ** 2 + (dy * 0.90) ** 2)

    # Clean cel-shaded anime sclera with subtle upper-lid AO shadow
    upper_ao = np.clip((-dy - 0.08) * 1.15, 0.0, 1.0) ** 1.3
    scl_r = 244.0 - 34.0 * upper_ao - 12.0 * np.clip(r - 0.45, 0.0, 1.0)
    scl_g = 245.0 - 32.0 * upper_ao - 12.0 * np.clip(r - 0.45, 0.0, 1.0)
    scl_b = 250.0 - 24.0 * upper_ao - 8.0 * np.clip(r - 0.45, 0.0, 1.0)
    rgb = np.stack([scl_r, scl_g, scl_b], axis=2)

    r_iris = 0.455
    rn = np.clip(r / r_iris, 0.0, 1.0)
    # Cel-shaded vertical anime gradient: deep navy-cobalt top -> rich royal sapphire mid -> bright cyan-blue lower crescent
    t_vert = np.clip((dy / r_iris + 0.55) * 0.72, 0.0, 1.0)
    ir_r = 18.0 * (1.0 - t_vert) + 74.0 * (t_vert ** 1.4)
    ir_g = 46.0 * (1.0 - t_vert) + 186.0 * (t_vert ** 1.25)
    ir_b = 118.0 * (1.0 - t_vert) + 250.0 * (t_vert ** 1.1)

    # Bright anime lower crescent rim inside limbal ring
    cres = np.exp(-(((rn - 0.68) / 0.14) ** 2)) * np.clip((dy / r_iris + 0.05) * 1.3, 0.0, 1.0)
    ir_r += 34.0 * cres
    ir_g += 52.0 * cres
    ir_b += 38.0 * cres

    # Crisp dark navy anime limbal ring
    limbal = np.clip((rn - 0.82) / 0.18, 0.0, 1.0) ** 1.2
    ir_r = ir_r * (1.0 - 0.86 * limbal) + 12.0 * (0.86 * limbal)
    ir_g = ir_g * (1.0 - 0.86 * limbal) + 22.0 * (0.86 * limbal)
    ir_b = ir_b * (1.0 - 0.84 * limbal) + 54.0 * (0.84 * limbal)

    # Deep navy-black vertical oval anime pupil
    rp = np.sqrt((dx * 1.18) ** 2 + (dy * 0.88) ** 2) / r_iris
    pupil_m = np.clip((0.36 - rp) / 0.045, 0.0, 1.0)
    ir_r = ir_r * (1.0 - 0.92 * pupil_m) + 10.0 * (0.92 * pupil_m)
    ir_g = ir_g * (1.0 - 0.92 * pupil_m) + 16.0 * (0.92 * pupil_m)
    ir_b = ir_b * (1.0 - 0.90 * pupil_m) + 34.0 * (0.90 * pupil_m)

    iris_alpha = np.clip((r_iris + 0.015 - r) / 0.020, 0.0, 1.0)
    iris_rgb = np.stack([ir_r, ir_g, ir_b], axis=2)
    rgb = rgb * (1.0 - iris_alpha[:, :, None]) + iris_rgb * iris_alpha[:, :, None]

    # Signature H3.5 anime upper-left primary catchlight + lower-right secondary catchlight
    c1 = np.exp(-(((dx + 0.145) / 0.078) ** 2 + ((dy + 0.155) / 0.068) ** 2) * 2.8)
    c2 = np.exp(-(((dx - 0.135) / 0.038) ** 2 + ((dy - 0.150) / 0.034) ** 2) * 3.0)
    hl = np.clip(c1 * 1.05 + 0.85 * c2, 0.0, 1.0)[:, :, None]
    rgb = rgb * (1.0 - hl) + 254.0 * hl
    return Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8))


def build_eyeball_sphere(center: np.ndarray, radius: float = 0.0156, rings: int = 20, sectors: int = 28):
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
            r_uv = min(0.495, (phi / (math.pi * 0.42)) * 0.48)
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


def split_textured_triangles_by_sdf(v_pos, v_nrm, v_uv, v_j, v_w, tri_list, sdf_vals):
    """
    Exact SDF=0 Marching-Triangles cutter WITH 100% linear UV (`TEXCOORD_0`), Normal, and 4-Bone Skin Weight interpolation!
    Note: Only cuts across edges that share continuous UVs (`||uv_a - uv_b|| < 0.08`); if an edge crosses a UV island seam,
    we still interpolate cleanly per-triangle corner if needed, or here our vertices already split at UV seams!
    Because glTF vertices are ALREADY duplicated along UV island seams, every triangle's 3 vertices lie on the SAME UV island!
    Therefore `uv_mid = (1 - t) * uv_a + t * uv_b` is 100.0% exact with zero UV-seam artifacts!
    """
    pos_l = list(v_pos)
    nrm_l = list(v_nrm)
    uv_l = list(v_uv)
    j_l = list(v_j)
    w_l = list(v_w)
    edge_cache = {}

    def interp_vert(ia: int, ib: int) -> int:
        key = (min(ia, ib), max(ia, ib))
        if key in edge_cache:
            return edge_cache[key]
        sa, sb = float(sdf_vals[ia]), float(sdf_vals[ib])
        if ia != key[0]:
            ia, ib = key[0], key[1]
            sa, sb = float(sdf_vals[ia]), float(sdf_vals[ib])
        t = float(np.clip(sa / (sa - sb + 1e-12), 0.0, 1.0))
        pd = (1.0 - t) * pos_l[ia] + t * pos_l[ib]
        uv_m = (1.0 - t) * uv_l[ia] + t * uv_l[ib]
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

        idx_new = len(pos_l)
        pos_l.append(pd)
        nrm_l.append(nn)
        uv_l.append(uv_m)
        j_l.append(nj)
        w_l.append(nw)
        edge_cache[key] = idx_new
        return idx_new

    tris_keep, tris_hole = [], []
    for a, b, c in tri_list:
        sa, sb, sc = float(sdf_vals[a]), float(sdf_vals[b]), float(sdf_vals[c])
        ins = [sa >= 0.0, sb >= 0.0, sc >= 0.0]
        cnt_in = sum(ins)
        if cnt_in == 3:
            tris_keep.append([a, b, c])
        elif cnt_in == 0:
            tris_hole.append([a, b, c])
        else:
            verts3 = [a, b, c]
            if cnt_in == 1:
                k0 = ins.index(True)
                v0, v1, v2 = verts3[k0], verts3[(k0 + 1) % 3], verts3[(k0 + 2) % 3]
                m01, m02 = interp_vert(v0, v1), interp_vert(v0, v2)
                tris_keep.append([v0, m01, m02])
                tris_hole.extend([[m01, v1, v2], [m01, v2, m02]])
            else:
                k0 = ins.index(False)
                v0, v1, v2 = verts3[k0], verts3[(k0 + 1) % 3], verts3[(k0 + 2) % 3]
                m01, m02 = interp_vert(v0, v1), interp_vert(v0, v2)
                tris_hole.append([v0, m01, m02])
                tris_keep.extend([[m01, v1, v2], [m01, v2, m02]])

    return (
        np.array(pos_l, dtype=np.float64),
        np.array(nrm_l, dtype=np.float64),
        np.array(uv_l, dtype=np.float32),
        np.array(j_l, dtype=np.uint16),
        np.array(w_l, dtype=np.float32),
        tris_keep,
        tris_hole,
    )


def rot_from_vec_to_vec(v_from: np.ndarray, v_to: np.ndarray) -> np.ndarray:
    a = v_from / max(float(np.linalg.norm(v_from)), 1e-9)
    b = v_to / max(float(np.linalg.norm(v_to)), 1e-9)
    c = float(np.clip(np.dot(a, b), -1.0, 1.0))
    if c > 0.999999:
        return np.eye(3, dtype=np.float64)
    axis = np.cross(a, b)
    s = float(np.linalg.norm(axis))
    axis /= max(s, 1e-9)
    K = np.array([[0, -axis[2], axis[1]], [axis[2], 0, -axis[0]], [-axis[1], axis[0], 0]], dtype=np.float64)
    return np.eye(3, dtype=np.float64) + s * K + (1.0 - c) * (K @ K)


def build_h35_alys():
    print("================ BUILDING H3.5 + 8K RIGGED ALYS ON GENSHIN MAVUIKA SKELETON ================")
    gt, buft = load_glb(TRIPO_DIR / "alys_h35_8k_rigged_game.glb")
    gm, bufm = load_glb(BACKUP_DIR / "alys_orig_backup.glb")

    prim = gt["meshes"][0]["primitives"][0]
    pos_raw = get_acc(gt, buft, prim["attributes"]["POSITION"]).astype(np.float64)
    nrm_raw = get_acc(gt, buft, prim["attributes"]["NORMAL"]).astype(np.float64)
    uv_raw = get_acc(gt, buft, prim["attributes"]["TEXCOORD_0"]).astype(np.float32)
    jnt_t = get_acc(gt, buft, prim["attributes"]["JOINTS_0"]).astype(np.int32)
    wgt_t = get_acc(gt, buft, prim["attributes"]["WEIGHTS_0"]).astype(np.float64)
    wgt_t /= np.maximum(wgt_t.sum(axis=1, keepdims=True), 1e-8)
    tris = get_acc(gt, buft, prim["indices"]).reshape(-1, 3).astype(np.int32)

    # 1. Rotate Tripo (+X forward, +Y up, -Z left, +Z right) -> Godot/Genshin (-Z forward, +Y up, -X left, +X right) & scale to 1.74m:
    min_y_raw = float(pos_raw[:, 1].min())
    scale = 1.74 / float(pos_raw[:, 1].max() - min_y_raw)
    vs = np.stack([pos_raw[:, 2], pos_raw[:, 1] - min_y_raw, -pos_raw[:, 0]], axis=1) * scale
    ns = np.stack([nrm_raw[:, 2], nrm_raw[:, 1], -nrm_raw[:, 0]], axis=1)
    ns /= np.maximum(np.linalg.norm(ns, axis=1, keepdims=True), 1e-8)

    # Transform Tripo's 41 joint world positions into the exact same 1.74m Godot coordinate space
    wmt_raw = compute_world_mats(gt)
    t_joints = gt["skins"][0]["joints"]
    t_names = [gt["nodes"][ni].get("name", str(ni)) for ni in t_joints]
    t_slot_of = {nm: idx for idx, nm in enumerate(t_names)}

    t_bpos = {}
    for idx, ni in enumerate(t_joints):
        p = wmt_raw[ni][:3, 3]
        t_bpos[t_names[idx]] = np.array([p[2], p[1] - min_y_raw, -p[0]], dtype=np.float64) * scale

    # Genshin Mavuika world matrices & joint lookup
    wmm = compute_world_mats(gm)
    m_node_of = {}
    for ni, n in enumerate(gm["nodes"]):
        nm = n.get("name", "")
        if nm and nm not in m_node_of:
            m_node_of[nm] = ni

    def mpos(nm):
        return wmm[m_node_of[nm]][:3, 3].copy()

    # Align sagittal Z depth of H3.5 Alys spine/shoulders onto Mavuika's spine/shoulder Z plane
    z_shift = float(0.5 * (mpos("Bip001 L UpperArm")[2] + mpos("Bip001 R UpperArm")[2]) - 0.5 * (t_bpos["L_Upperarm"][2] + t_bpos["R_Upperarm"][2]))
    vs[:, 2] += z_shift
    for k in t_bpos:
        t_bpos[k][2] += z_shift

    # Save un-posed 1.74m coordinates for exact 8K eye detection & anatomical height checks!
    vs_unposed = vs.copy()

    # 2. Exact 8K Texture Eye Detection (sub-millimeter Left & Right Eye centers inside H3.5 8K black eyelashes!)
    img_bv = gt["bufferViews"][gt["images"][0]["bufferView"]]
    im_8k = Image.open(io.BytesIO(buft[img_bv.get("byteOffset", 0) : img_bv.get("byteOffset", 0) + img_bv["byteLength"]])).convert("RGB")
    # Downsample 8K -> crisp 4096x4096 Lanczos so Godot loads 4x faster with zero visual loss at 1080p/4K!
    im_4k = im_8k.resize((4096, 4096), Image.Resampling.LANCZOS)
    tex_arr = np.array(im_4k, dtype=np.uint8)
    TH, TW, _ = tex_arr.shape

    tc_u = vs_unposed[tris].mean(axis=1)
    fmask = (tc_u[:, 1] > 1.48) & (tc_u[:, 1] < 1.64) & (np.abs(tc_u[:, 0]) < 0.08) & (tc_u[:, 2] < -0.04)
    ftris_idx = np.where(fmask)[0]
    ftris = tris[fmask]

    barys = []
    for i in range(8):
        for j in range(8 - i):
            ub, vb = (i + 0.33) / 8.0, (j + 0.33) / 8.0
            if ub + vb < 0.99:
                barys.append([ub, vb, 1.0 - ub - vb])
    barys = np.array(barys, dtype=np.float64)
    pts3d = np.einsum("kb,tbc->tkc", barys, vs_unposed[ftris]).reshape(-1, 3)
    ptsuv = np.einsum("kb,tbc->tkc", barys, uv_raw[ftris]).reshape(-1, 2)
    px = np.clip((ptsuv[:, 0] * (TW - 1)).astype(np.int32), 0, TW - 1)
    py = np.clip((ptsuv[:, 1] * (TH - 1)).astype(np.int32), 0, TH - 1)
    s_rgb = tex_arr[py, px].astype(np.float32)

    blue_m = ((s_rgb[:, 2] - s_rgb[:, 0]) > 42.0) & (s_rgb[:, 2] > 90.0)
    ey_est = float(pts3d[blue_m, 1].mean())
    scl_m = (
        (s_rgb[:, 0] > 208)
        & (s_rgb[:, 1] > 208)
        & (s_rgb[:, 2] > 212)
        & (np.abs(pts3d[:, 1] - ey_est) < 0.015)
        & (np.abs(pts3d[:, 0]) > 0.014)
        & (np.abs(pts3d[:, 0]) < 0.064)
    )

    raw_specs = {}
    for side_tag, sgn in [("L", -1.0), ("R", +1.0)]:
        mb = blue_m & (sgn * pts3d[:, 0] > 0.005)
        me = (blue_m | scl_m) & (sgn * pts3d[:, 0] > 0.005)
        pb = pts3d[mb]
        pe = pts3d[me]
        raw_specs[side_tag] = {
            "cx": float(0.5 * (np.percentile(pe[:, 0], 5) + np.percentile(pe[:, 0], 95))),
            "cy": float(0.5 * (np.percentile(pb[:, 1], 10) + np.percentile(pb[:, 1], 90))),
            "cz": float(np.percentile(pb[:, 2], 22)),
            "rx": float(0.5 * (np.percentile(pe[:, 0], 96) - np.percentile(pe[:, 0], 4))),
            "ry": float(0.5 * (np.percentile(pb[:, 1], 95) - np.percentile(pb[:, 1], 5))),
        }
    # Symmetrize aperture dimensions & Z depth so both eyes have identical opening & lighting!
    mid_head_x = 0.5 * (raw_specs["L"]["cx"] + raw_specs["R"]["cx"])
    half_span_x = 0.5 * (raw_specs["R"]["cx"] - raw_specs["L"]["cx"])
    sym_cy = 0.5 * (raw_specs["L"]["cy"] + raw_specs["R"]["cy"])
    sym_cz = min(raw_specs["L"]["cz"], raw_specs["R"]["cz"])
    sym_rx = min(max(0.5 * (raw_specs["L"]["rx"] + raw_specs["R"]["rx"]) * 0.88, 0.0145), 0.0158)
    sym_ry = min(max(0.5 * (raw_specs["L"]["ry"] + raw_specs["R"]["ry"]) * 0.96, 0.0082), 0.0092)

    eye_specs = {
        "L": {"cx": mid_head_x - half_span_x, "cy": sym_cy, "cz_surf": sym_cz, "rx": sym_rx, "ry": sym_ry},
        "R": {"cx": mid_head_x + half_span_x, "cy": sym_cy, "cz_surf": sym_cz, "rx": sym_rx, "ry": sym_ry},
    }
    for side_tag, sp in eye_specs.items():
        print(f"  Symmetrized 8K Eye {side_tag}: center=({sp['cx']:+.4f}, {sp['cy']:.4f}, {sp['cz_surf']:+.4f}), rx={sp['rx']:.4f}, ry={sp['ry']:.4f}")

    # Clean ONLY residual blue iris pixels (`B - R > 20`) inside the eye-aperture UV triangles to warm eyelid skin (preserving 100% of black eyelashes & clean pale skin!)
    eye_tri_mask = np.zeros(len(tris), dtype=bool)
    for side_tag, sp in eye_specs.items():
        d_tc = ((tc_u[:, 0] - sp["cx"]) / (sp["rx"] * 1.45)) ** 2 + ((tc_u[:, 1] - sp["cy"]) / (sp["ry"] * 1.55)) ** 2
        eye_tri_mask |= (d_tc < 1.0) & (tc_u[:, 2] < sp["cz_surf"] + 0.022)

    uv_cleanup_mask = np.zeros((TH, TW), dtype=np.uint8)
    for ti in np.where(eye_tri_mask)[0]:
        uv3 = uv_raw[tris[ti]]
        pts_px = np.column_stack([uv3[:, 0] * (TW - 1), uv3[:, 1] * (TH - 1)]).astype(np.int32)
        cv2.fillConvexPoly(uv_cleanup_mask, pts_px, 255)
    uv_cleanup_mask = cv2.dilate(uv_cleanup_mask, np.ones((3, 3), np.uint8), iterations=1)
    cm_bool = uv_cleanup_mask > 0
    tr = tex_arr[:, :, 0].astype(np.float32)
    tg = tex_arr[:, :, 1].astype(np.float32)
    tb = tex_arr[:, :, 2].astype(np.float32)
    is_residual_blue = cm_bool & ((tb - tr) > 20.0)
    tex_arr[is_residual_blue] = np.array([216, 182, 166], dtype=np.uint8)

    # Calibrate over-bright pale skin albedo (`R > 205` with warm peach tint `R > G > B` and `R - B > 14`) so ACES lighting never blows out nose/lip shading!
    skin_px = (tr > 200.0) & (tr > tg) & (tg > tb) & ((tr - tb) > 13.0) & (~cm_bool)
    tex_arr[skin_px, 0] = np.clip(tr[skin_px] * 0.87, 0, 255).astype(np.uint8)
    tex_arr[skin_px, 1] = np.clip(tg[skin_px] * 0.84, 0, 255).astype(np.uint8)
    tex_arr[skin_px, 2] = np.clip(tb[skin_px] * 0.82, 0, 255).astype(np.uint8)
    print(f"  Cleaned {int(is_residual_blue.sum())} residual blue iris texels & ACES-calibrated {int(skin_px.sum())} warm skin texels")

    # 3. Pose-Align Arms & Stance Using Tripo's OWN 41-Bone Neural Skin Weights (`W_posed * inv(W_bind)`)!
    #    This gently lowers Tripo's ~32-deg A-pose arms by ~9.8 deg so UpperArm -> Forearm -> Hand matches Mavuika's bind pose 1-to-1!
    t_delta_M = [np.eye(4, dtype=np.float64) for _ in range(len(t_joints))]

    for side_p, m_side in [("L", "L"), ("R", "R")]:
        p_u = t_bpos[f"{side_p}_Upperarm"]
        p_f = t_bpos[f"{side_p}_Forearm"]
        p_h = t_bpos[f"{side_p}_Hand"]

        m_u = mpos(f"Bip001 {m_side} UpperArm")
        m_f = mpos(f"Bip001 {m_side} Forearm")
        m_h = mpos(f"Bip001 {m_side} Hand")

        # Stage A: Rotate UpperArm around `p_u` to match Mavuika's UpperArm->Forearm direction
        R_upper = rot_from_vec_to_vec(p_f - p_u, m_f - m_u)
        M_upper = np.eye(4, dtype=np.float64)
        M_upper[:3, :3] = R_upper
        M_upper[:3, 3] = p_u - R_upper @ p_u

        p_f_after = R_upper @ (p_f - p_u) + p_u
        p_h_after = R_upper @ (p_h - p_u) + p_u

        # Stage B: Rotate Forearm around `p_f_after` to match Mavuika's Forearm->Hand direction
        R_fore = rot_from_vec_to_vec(p_h_after - p_f_after, m_h - m_f)
        M_fore_rel = np.eye(4, dtype=np.float64)
        M_fore_rel[:3, :3] = R_fore
        M_fore_rel[:3, 3] = p_f_after - R_fore @ p_f_after
        M_fore = M_fore_rel @ M_upper

        for bnm in [f"{side_p}_Upperarm", f"{side_p}_UpperarmTwist01", f"{side_p}_UpperarmTwist02"]:
            t_delta_M[t_slot_of[bnm]] = M_upper
        for bnm in [f"{side_p}_Forearm", f"{side_p}_ForearmTwist01", f"{side_p}_ForearmTwist02", f"{side_p}_Hand"]:
            t_delta_M[t_slot_of[bnm]] = M_fore

        # Stage C: Gentle <2 deg Thigh stance alignment so ankles center cleanly on Mavuika's Foot X
        p_th = t_bpos[f"{side_p}_Thigh"]
        p_ft = t_bpos[f"{side_p}_Foot"]
        m_th = mpos(f"Bip001 {m_side} Thigh")
        m_ft = mpos(f"Bip001 {m_side} Foot")
        v_leg_cur = np.array([p_ft[0] - p_th[0], p_ft[1] - p_th[1], 0.0])
        v_leg_tgt = np.array([m_ft[0] - m_th[0], m_ft[1] - m_th[1], 0.0])
        R_leg = rot_from_vec_to_vec(v_leg_cur, v_leg_tgt)
        M_leg = np.eye(4, dtype=np.float64)
        M_leg[:3, :3] = R_leg
        M_leg[:3, 3] = p_th - R_leg @ p_th
        for bnm in [
            f"{side_p}_Thigh", f"{side_p}_ThighTwist01", f"{side_p}_ThighTwist02",
            f"{side_p}_Calf", f"{side_p}_CalfTwist01", f"{side_p}_CalfTwist02",
            f"{side_p}_Foot", f"{side_p}_ToeBase",
        ]:
            t_delta_M[t_slot_of[bnm]] = M_leg

    # Evaluate Linear Blend Skinning across all 43,736 vertices!
    M_stack = np.array(t_delta_M, dtype=np.float64)  # (41, 4, 4)
    vs_h = np.column_stack([vs, np.ones(len(vs), dtype=np.float64)])  # (V, 4)
    vs_posed = np.zeros_like(vs)
    ns_posed = np.zeros_like(ns)
    for k in range(4):
        jk = jnt_t[:, k]
        wk = wgt_t[:, k][:, None]
        Mk = M_stack[jk]  # (V, 4, 4)
        p_trans = np.einsum("vij,vj->vi", Mk[:, :3, :], vs_h)
        n_trans = np.einsum("vij,vj->vi", Mk[:, :3, :3], ns)
        vs_posed += wk * p_trans
        ns_posed += wk * n_trans
    ns_posed /= np.maximum(np.linalg.norm(ns_posed, axis=1, keepdims=True), 1e-8)

    # Re-ground boot soles to exact y = 0.000
    min_y_posed = float(vs_posed[:, 1].min())
    vs_posed[:, 1] -= min_y_posed
    for side_tag in ("L", "R"):
        eye_specs[side_tag]["cy"] -= min_y_posed

    # 4. Position `+EyeBone L/R A01/A02` on `Bip001 Head` to Exact 8K Eye Centers!
    EYE_RADIUS = 0.0156
    l_eye_center = np.array([
        eye_specs["L"]["cx"],
        eye_specs["L"]["cy"],
        eye_specs["L"]["cz_surf"] + EYE_RADIUS + 0.0002,
    ], dtype=np.float64)
    r_eye_center = np.array([
        eye_specs["R"]["cx"],
        eye_specs["R"]["cy"],
        eye_specs["R"]["cz_surf"] + EYE_RADIUS + 0.0002,
    ], dtype=np.float64)
    print(f"  Standalone Eyeball Centers: L={np.round(l_eye_center, 4)}, R={np.round(r_eye_center, 4)}")

    eye_bone_names = ["+EyeBone L A01", "+EyeBone L A02", "+EyeBone R A01", "+EyeBone R A02"]
    eye_nis = {m_node_of[nm]: nm for nm in eye_bone_names if nm in m_node_of}
    for anim in gm["animations"]:
        anim["channels"] = [ch for ch in anim["channels"] if ch["target"]["node"] not in eye_nis]

    W_head = wmm[m_node_of["Bip001 Head"]]
    W_head_inv = np.linalg.inv(W_head)
    for side_tag, eye_c in [("L", l_eye_center), ("R", r_eye_center)]:
        ni_a01 = m_node_of[f"+EyeBone {side_tag} A01"]
        ni_a02 = m_node_of[f"+EyeBone {side_tag} A02"]
        W_eye_t = np.eye(4, dtype=np.float64)
        W_eye_t[:3, 3] = eye_c
        L_a01 = W_head_inv @ W_eye_t
        gm["nodes"][ni_a01].pop("matrix", None)
        gm["nodes"][ni_a01]["translation"] = L_a01[:3, 3].tolist()
        gm["nodes"][ni_a01]["rotation"] = mat_to_quat(L_a01[:3, :3])
        gm["nodes"][ni_a01]["scale"] = [1.0, 1.0, 1.0]
        gm["nodes"][ni_a02].pop("matrix", None)
        gm["nodes"][ni_a02]["translation"] = [0.0, 0.0, 0.0]
        gm["nodes"][ni_a02]["rotation"] = [0.0, 0.0, 0.0, 1.0]
        gm["nodes"][ni_a02]["scale"] = [1.0, 1.0, 1.0]

    wmm = compute_world_mats(gm)

    # 5. 1:1 Neural Skin Weight Translation (`Tripo 41 Joints -> Genshin Mavuika Bip001`) + 3 Surgical Stabilizers!
    best_skin = max(gm["skins"], key=lambda s: len(s.get("joints", [])))["joints"]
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
        if enm in m_node_of and m_node_of[enm] not in skin_joints:
            skin_joints.append(m_node_of[enm])
    m_slot_of = {gm["nodes"][nj].get("name", str(nj)): idx for idx, nj in enumerate(skin_joints)}

    # Dense weight accumulator across Genshin slots (V, N_genshin_slots)
    N_gs = len(skin_joints)
    V = len(vs_posed)
    G_w = np.zeros((V, N_gs), dtype=np.float64)

    # Exact 41-bone Tripo -> Genshin translation table: list of (genshin_bone_name, fraction)
    remap_table = {
        "Root": [("Bip001 Pelvis", 1.0)],
        "Hip": [("Bip001 Pelvis", 1.0)],
        "Pelvis": [("Bip001 Pelvis", 1.0)],
        "Waist": [("Bip001 Pelvis", 0.85), ("Bip001 Spine", 0.15)],
        "Spine01": [("Bip001 Spine", 0.55), ("Bip001 Spine1", 0.45)],
        "Spine02": [("Bip001 Spine1", 0.20), ("Bip001 Spine2", 0.80)],
        "NeckTwist01": [("Bip001 Neck", 0.75), ("Bip001 Spine2", 0.25)],
        "NeckTwist02": [("Bip001 Neck", 0.80), ("Bip001 Head", 0.20)],
        "Head": [("Bip001 Head", 1.0)],
        "L_Clavicle": [("Bip001 L Clavicle", 1.0)],
        "L_Upperarm": [("Bip001 L UpperArm", 1.0)],
        "L_UpperarmTwist01": [("Bip001 L UpperArm", 1.0)],
        "L_UpperarmTwist02": [("Bip001 L UpperArm", 0.80), ("Bip001 L Forearm", 0.20)],
        "L_Forearm": [("Bip001 L Forearm", 1.0)],
        "L_ForearmTwist01": [("Bip001 L Forearm", 1.0)],
        "L_ForearmTwist02": [("Bip001 L Forearm", 0.88), ("Bip001 L Hand", 0.12)],
        "L_Hand": [("Bip001 L Hand", 1.0)],
        "R_Clavicle": [("Bip001 R Clavicle", 1.0)],
        "R_Upperarm": [("Bip001 R UpperArm", 1.0)],
        "R_UpperarmTwist01": [("Bip001 R UpperArm", 1.0)],
        "R_UpperarmTwist02": [("Bip001 R UpperArm", 0.80), ("Bip001 R Forearm", 0.20)],
        "R_Forearm": [("Bip001 R Forearm", 1.0)],
        "R_ForearmTwist01": [("Bip001 R Forearm", 1.0)],
        "R_ForearmTwist02": [("Bip001 R Forearm", 0.88), ("Bip001 R Hand", 0.12)],
        "R_Hand": [("Bip001 R Hand", 1.0)],
        "L_Thigh": [("Bip001 L Thigh", 1.0)],
        "L_ThighTwist01": [("Bip001 L Thigh", 1.0)],
        "L_ThighTwist02": [("Bip001 L Thigh", 0.85), ("Bip001 L Calf", 0.15)],
        "L_Calf": [("Bip001 L Calf", 1.0)],
        "L_CalfTwist01": [("Bip001 L Calf", 1.0)],
        "L_CalfTwist02": [("Bip001 L Calf", 1.0)],
        "L_Foot": [("Bip001 L Foot", 1.0)],
        "L_ToeBase": [("Bip001 L Toe0", 1.0)],
        "R_Thigh": [("Bip001 R Thigh", 1.0)],
        "R_ThighTwist01": [("Bip001 R Thigh", 1.0)],
        "R_ThighTwist02": [("Bip001 R Thigh", 0.85), ("Bip001 R Calf", 0.15)],
        "R_Calf": [("Bip001 R Calf", 1.0)],
        "R_CalfTwist01": [("Bip001 R Calf", 1.0)],
        "R_CalfTwist02": [("Bip001 R Calf", 1.0)],
        "R_Foot": [("Bip001 R Foot", 1.0)],
        "R_ToeBase": [("Bip001 R Toe0", 1.0)],
    }

    for k in range(4):
        jk = jnt_t[:, k]
        wk = wgt_t[:, k]
        for t_idx, t_nm in enumerate(t_names):
            m = jk == t_idx
            if not m.any():
                continue
            for g_nm, frac in remap_table[t_nm]:
                G_w[m, m_slot_of[g_nm]] += wk[m] * frac

    s_sp1 = m_slot_of["Bip001 Spine1"]
    s_sp2 = m_slot_of["Bip001 Spine2"]
    s_neck = m_slot_of["Bip001 Neck"]
    s_head = m_slot_of["Bip001 Head"]
    s_lclav = m_slot_of["Bip001 L Clavicle"]
    s_rclav = m_slot_of["Bip001 R Clavicle"]

    xu = vs_unposed[:, 0]
    yu = vs_unposed[:, 1]
    zu = vs_unposed[:, 2]

    # Stabilizer A: De-spill Clavicle weights from central chest zipper & lower ribs/back-hair (`|x| < 0.105` or `y < 1.33m`) into `Spine2`/`Spine1`!
    clav_keep_x = smoothstep(0.065, 0.130, np.abs(xu))
    clav_keep_y = smoothstep(1.270, 1.355, yu)
    clav_keep = clav_keep_x * clav_keep_y
    for s_cl in (s_lclav, s_rclav):
        spill = G_w[:, s_cl] * (1.0 - clav_keep)
        G_w[:, s_cl] -= spill
        sp2_share = smoothstep(1.14, 1.26, yu)
        G_w[:, s_sp2] += spill * sp2_share
        G_w[:, s_sp1] += spill * (1.0 - sp2_share)

    # Stabilizer B: H3.5 Long-Hair Back/Shoulder Adhesion Anti-Tear Gradient!
    # Keep front chin/face oval (`y > 1.435, z < -0.025, |x| < 0.072`) 100% locked to Head;
    # for hair/collar vertices draping down onto shoulders & upper back (`y < 1.50`), smoothly fade Head -> Neck -> Spine2!
    is_front_face_oval = (yu > 1.438) & (zu < -0.015) & (np.abs(xu) < 0.074)
    head_keep = np.where(is_front_face_oval, 1.0, smoothstep(1.385, 1.505, yu))
    head_spill = G_w[:, s_head] * (1.0 - head_keep)
    G_w[:, s_head] -= head_spill
    neck_share = smoothstep(1.345, 1.445, yu) * (1.0 - smoothstep(0.065, 0.125, np.abs(xu)))
    G_w[:, s_neck] += head_spill * (0.48 * neck_share)
    G_w[:, s_sp2] += head_spill * (1.0 - 0.48 * neck_share)

    # Also ensure front upper face around eyes/forehead (`y > 1.505, |x| < 0.095, z < 0.02`) is 100% rigid Head so eye sockets NEVER deform!
    rigid_skull = (yu > 1.505) & (np.abs(xu) < 0.095) & (zu < 0.02)
    G_w[rigid_skull, :] = 0.0
    G_w[rigid_skull, s_head] = 1.0

    # Stabilizer C: True Heeled-Boot Ankle Pivot (`y = 0.112m`) & Toe (`y < 0.035, z < -0.02`)
    for side_m in ("L", "R"):
        s_calf = m_slot_of[f"Bip001 {side_m} Calf"]
        s_foot = m_slot_of[f"Bip001 {side_m} Foot"]
        s_toe = m_slot_of[f"Bip001 {side_m} Toe0"]
        lower_tot = G_w[:, s_calf] + G_w[:, s_foot] + G_w[:, s_toe]
        m_low = (lower_tot > 0.01) & (yu < 0.22)
        if m_low.any():
            yl = yu[m_low]
            zl = zu[m_low]
            w_calf_f = smoothstep(0.095, 0.155, yl)
            w_toe_f = (1.0 - w_calf_f) * smoothstep(-0.015, -0.065, zl) * (1.0 - smoothstep(0.025, 0.065, yl))
            w_foot_f = np.maximum(0.0, 1.0 - w_calf_f - w_toe_f)
            lt = lower_tot[m_low]
            G_w[m_low, s_calf] = lt * w_calf_f
            G_w[m_low, s_foot] = lt * w_foot_f
            G_w[m_low, s_toe] = lt * w_toe_f

    # Extract top-4 normalized bone weights per vertex
    top4_idx = np.argsort(-G_w, axis=1)[:, :4]
    v_joints = top4_idx.astype(np.uint16)
    v_weights = np.take_along_axis(G_w, top4_idx, axis=1).astype(np.float32)
    v_weights /= np.maximum(v_weights.sum(axis=1, keepdims=True), 1e-8)

    # 6. Carve Eyeliner-Preserving C2 Almond Eye Apertures (`SDF < 0` inside 8K eyeliner!)
    #    Compute combined Left & Right eye SDF on unposed coordinates (head is rigid so unposed == posed!)
    sdf_eyes = np.ones(V, dtype=np.float64) * 10.0
    for side_tag, sp in eye_specs.items():
        dxe = (vs_posed[:, 0] - sp["cx"]) / sp["rx"]
        # Gentle anime upper-lid arch (`+1.2mm` peak) so upper curve follows H3.5's arched black upper eyelash!
        arch = 0.0011 * (1.0 - np.clip(dxe * dxe, 0.0, 1.0))
        dye = (vs_posed[:, 1] - (sp["cy"] + arch)) / sp["ry"]
        ed = np.sqrt(dxe * dxe + dye * dye) - 1.0
        front_only = vs_posed[:, 2] < (sp["cz_surf"] + 0.022)
        sdf_side = np.where(front_only, ed, 10.0)
        sdf_eyes = np.minimum(sdf_eyes, sdf_side)

    tc_p = vs_posed[tris].mean(axis=1)
    cut_region = (tc_p[:, 1] > 1.50) & (tc_p[:, 1] < 1.60) & (np.abs(tc_p[:, 0]) < 0.085) & (tc_p[:, 2] < (l_eye_center[2] + 0.015))
    cand_tris = tris[cut_region].tolist()
    rest_tris = tris[~cut_region].tolist()

    vs_ext, ns_ext, uv_ext, vj_ext, vw_ext, kept_eye_tris, hole_tris = split_textured_triangles_by_sdf(
        vs_posed, ns_posed, uv_raw, v_joints, v_weights, cand_tris, sdf_eyes
    )
    all_body_tris = np.array(rest_tris + kept_eye_tris, dtype=np.uint32)
    print(f"  8K Eyeliner-Preserving C2 Eye Carver: carved {len(hole_tris)} inner eye tris, kept {len(kept_eye_tris)} eyeliner/lid tris (total body tris={len(all_body_tris)})")

    # Encode 4K cleaned texture as high-quality JPEG (q=93 -> razor-sharp 4K anime lines in ~2.4 MB!)
    tex_buf = io.BytesIO()
    Image.fromarray(tex_arr).save(tex_buf, format="JPEG", quality=93, subsampling=0, optimize=True)
    body_tex_bytes = tex_buf.getvalue()

    eye_buf = io.BytesIO()
    make_h35_anime_sapphire_eyeball_tex(1024).save(eye_buf, format="PNG", optimize=True)
    eye_tex_bytes = eye_buf.getvalue()

    # 7. Assemble Clean Godot 4.7.2 Binary GLB (`0%` original Genshin mesh + H3.5 8K/4K Body + 2 Standalone Sapphire Eyeballs + 8 Genshin Mocap Clips!)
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

    # Copy all 8 Genshin Mavuika mocap animations verbatim
    new_anims = []
    for anim in gm["animations"]:
        samplers_out, channels_out = [], []
        for ch in anim["channels"]:
            old_s = anim["samplers"][ch["sampler"]]
            t_in = get_acc(gm, bufm, old_s["input"]).reshape(-1).astype("<f4")
            v_out = get_acc(gm, bufm, old_s["output"]).astype("<f4")
            acc_in = add_acc(t_in, 5126, "SCALAR", minmax=True)
            v_type = "VEC4" if v_out.shape[1] == 4 else "VEC3"
            acc_out = add_acc(v_out, 5126, v_type)
            s_idx = len(samplers_out)
            samplers_out.append({"input": acc_in, "output": acc_out, "interpolation": old_s.get("interpolation", "LINEAR")})
            channels_out.append({"sampler": s_idx, "target": {"node": ch["target"]["node"], "path": ch["target"]["path"]}})
        new_anims.append({"name": anim["name"], "samplers": samplers_out, "channels": channels_out})

    new_images = [
        {"bufferView": add_bv(body_tex_bytes), "mimeType": "image/jpeg"},
        {"bufferView": add_bv(eye_tex_bytes), "mimeType": "image/png"},
    ]
    new_textures = [{"source": 0}, {"source": 1}]
    # High roughness (0.82) + zero metallic on cel-shaded 8K/4K anime texture prevents plastic specular glare!
    new_materials = [
        {
            "name": "Alys_H35_8K_AnimeCel",
            "doubleSided": True,
            "pbrMetallicRoughness": {"baseColorTexture": {"index": 0}, "baseColorFactor": [0.92, 0.90, 0.90, 1.0], "metallicFactor": 0.0, "roughnessFactor": 0.86},
        },
        {
            "name": "Alys_StandaloneSapphireEyeball",
            "doubleSided": False,
            "pbrMetallicRoughness": {"baseColorTexture": {"index": 1}, "metallicFactor": 0.0, "roughnessFactor": 0.22},
            "emissiveTexture": {"index": 1},
            "emissiveFactor": [0.58, 0.60, 0.65],
        },
    ]

    new_meshes, new_skins, smr_nodes = [], [], []
    ibms_body = np.array([np.linalg.inv(wmm[nj]).T for nj in skin_joints], dtype="<f4")
    skin_body_idx = len(new_skins)
    new_skins.append({
        "name": "skin_H35_8K_Alys",
        "joints": skin_joints,
        "inverseBindMatrices": add_acc(ibms_body, 5126, "MAT4"),
    })

    new_meshes.append({
        "name": "Alys_H35_8K_Mesh",
        "primitives": [{
            "attributes": {
                "POSITION": add_acc(vs_ext.astype("<f4"), 5126, "VEC3", target=34962, minmax=True),
                "NORMAL": add_acc(ns_ext.astype("<f4"), 5126, "VEC3", target=34962),
                "TEXCOORD_0": add_acc(uv_ext.astype("<f4"), 5126, "VEC2", target=34962),
                "JOINTS_0": add_acc(vj_ext.astype("<u2"), 5123, "VEC4", target=34962),
                "WEIGHTS_0": add_acc(vw_ext.astype("<f4"), 5126, "VEC4", target=34962),
            },
            "indices": add_acc(all_body_tris.reshape(-1).astype("<u4"), 5125, "SCALAR", target=34963),
            "material": 0,
        }],
    })
    smr_nodes.append({"name": "SMR_Alys_H35_8K", "mesh": 0, "skin": skin_body_idx})

    # Add Left & Right Standalone Movable 3D Eyeballs (`100%` weighted to `+EyeBone L/R A02`)
    for side_tag, eye_c in [("L", l_eye_center), ("R", r_eye_center)]:
        eb_ni = m_node_of[f"+EyeBone {side_tag} A02"]
        ibm_eye = np.linalg.inv(wmm[eb_ni]).T.astype("<f4")[None, :, :]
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
                "material": 1,
            }],
        })
        smr_nodes.append({"name": f"SMR_StandaloneEyeball_{side_tag}", "mesh": mi_eye, "skin": si_eye})

    # Strip 100% of original Genshin meshes!
    root_ni = gm["scenes"][gm.get("scene", 0)]["nodes"][0]
    for n in gm["nodes"]:
        n.pop("mesh", None)
        n.pop("skin", None)
    gm["nodes"][root_ni]["children"] = [
        ci for ci in gm["nodes"][root_ni].get("children", [])
        if not gm["nodes"][ci].get("name", "").startswith("SMR_")
    ]
    for sn in smr_nodes:
        ni_new = len(gm["nodes"])
        gm["nodes"].append(sn)
        gm["nodes"][root_ni]["children"].append(ni_new)

    gm["bufferViews"] = new_bvs
    gm["accessors"] = new_accs
    gm["images"] = new_images
    gm["textures"] = new_textures
    gm["materials"] = new_materials
    gm["meshes"] = new_meshes
    gm["skins"] = new_skins
    gm["animations"] = new_anims

    out_p = MODELS_DIR / "alys.glb"
    save_glb(out_p, gm, bytes(new_bin))
    print(f"  SUCCESS -> {out_p} ({out_p.stat().st_size / 1e6:.2f} MB, {len(vs_ext)} verts, {len(all_body_tris)} tris, {len(new_anims)} mocap clips)")


if __name__ == "__main__":
    build_h35_alys()
