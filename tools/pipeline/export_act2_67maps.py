import json, math, shutil, struct
from collections import deque
from pathlib import Path
import cv2
import numpy as np
from PIL import Image, ImageEnhance

ROOT_25D = (Path(__file__).resolve().parents[3] / "ps4_2.5d")
REB_GAME = (Path(__file__).resolve().parents[3] / "ps4_rebuild/game")
GAME = Path(__file__).resolve().parents[2]
GEN_DIR = (Path(__file__).resolve().parents[2] / "assets" / "raw_inputs")

# 1. Clean & save newly generated 16:9 HD Bio-Plant Stage & Seed/Rika Split-Panel Anime Cutscene!
def save_clean_1080p_plate(src_jpg: Path, dst_png: Path, is_manga: bool = False):
    if not src_jpg.exists():
        print("WARNING missing:", src_jpg)
        return
    im = cv2.imread(str(src_jpg), cv2.IMREAD_COLOR)
    h, w = im.shape[:2]
    mask = np.zeros((h, w), dtype=np.uint8)
    mask[int(h * 0.90):h, int(w * 0.91):w] = 255
    cleaned = cv2.inpaint(im, mask, 7, cv2.INPAINT_TELEA)
    if is_manga:
        # Restore crisp white outer margin & black frame border at bottom-right corner
        white_r = int(np.sum(cleaned[h//2, w-30:w].mean(axis=1) > 200))
        white_b = int(np.sum(cleaned[h-30:h, w//2].mean(axis=1) > 200))
        cleaned[h-120:h-28, w-32:w] = cleaned[h//2-46:h//2+46, w-32:w]
        cleaned[h-28:h, w-150:w] = cleaned[h-28:h, w//2-75:w//2+75]
        if white_b >= 6:
            cleaned[h-white_b:h, w-150:w] = 255
        if white_r >= 6:
            cleaned[h-120:h, w-white_r:w] = 255
    resized = cv2.resize(cleaned, (1920, 1080), interpolation=cv2.INTER_LANCZOS4)
    cv2.imwrite(str(dst_png), resized)
    print(f"Saved clean 1920x1080 plate: {dst_png.name}")

save_clean_1080p_plate(GEN_DIR / "watermarked_img_3252309833976312960.jpg", GAME / "story/stage_bioplant.png", False)
save_clean_1080p_plate(GEN_DIR / "watermarked_img_1696225329109224086.jpg", GAME / "story/cutscene_seed_rika.png", True)

# 2. Load existing 27-map catalog (`0, 16..28, 29..42`) & compile 40 brand-new 3D Voxel/Diorama maps (`total 67 maps!`)
cat_path = GAME / "maps/piata_catalog.json"
catalog_out = json.loads(cat_path.read_text())
sc_all = json.loads((REB_GAME / "content/scenes.json").read_text())["scenes"]

NEW_40_MAPS = [
    # Birth Valley (2)
    (43,  "生命之谷",       "cave"),
    (44,  "生命之谷深处",   "cave"),
    # Krup Town & Interiors (7)
    (57,  "库普拉镇",       "town_krup"),
    (58,  "库普拉萨娅学堂", "interior"),
    (59,  "库普拉武器店",   "interior"),
    (60,  "库普拉道具店",   "interior"),
    (61,  "库普拉民居",     "interior"),
    (62,  "库普拉旅馆一楼", "interior"),
    (63,  "库普拉旅馆二楼", "interior"),
    # Burned Molcum Village (1)
    (64,  "莫尔卡姆废墟",   "town_molcum"),
    # Valley Pass Maze to Tonoe (9)
    (216, "岩山峡谷西口",   "cave"),
    (155, "岩山洞窟一层",   "cave"),
    (156, "岩山洞窟支洞一", "cave"),
    (157, "岩山洞窟二层",   "cave"),
    (158, "岩山洞窟支洞二", "cave"),
    (159, "岩山洞窟三层",   "cave"),
    (160, "岩山洞窟支洞三", "cave"),
    (161, "岩山洞窟东段",   "cave"),
    (217, "岩山峡谷东口",   "cave"),
    # Tonoe Motavian Village & Titanium Mine (10)
    (65,  "托诺埃村",       "town_tonoe"),
    (66,  "托诺埃储藏室",   "interior"),
    (67,  "托诺埃情报屋",   "interior"),
    (68,  "托诺埃帐篷一",   "interior"),
    (69,  "托诺埃帐篷二",   "interior"),
    (70,  "托诺埃旅馆",     "interior"),
    (71,  "托诺埃钛矿洞B1", "cave"),
    (72,  "托诺埃钛矿洞B2", "cave"),
    (73,  "托诺埃钛矿洞B3", "cave"),
    (74,  "托诺埃钛矿洞B4", "cave"),
    # Ancient Sci-Fi Bio-Plant & Seed Core (11)
    (162, "生物工厂入口",   "scifi"),
    (163, "生物工厂走廊一", "scifi"),
    (164, "生物工厂走廊二", "scifi"),
    (166, "生物工厂B1研究区","scifi"),
    (167, "生物工厂B2培养区","scifi"),
    (168, "生物工厂B2副室", "scifi"),
    (169, "生物工厂B3基因区","scifi"),
    (170, "生物工厂B3通道", "scifi"),
    (171, "生物工厂B4前厅", "scifi"),
    (172, "生物工厂B4控制室","scifi"),
    (173, "生物工厂希德中枢","scifi"),
]

def write_mesh_bin(bin_path: Path, verts, norms, uvs, cols, indices):
    v = np.asarray(verts, dtype=np.float32).copy(); v[:, 2] *= -1.0
    n = np.asarray(norms, dtype=np.float32).copy(); n[:, 2] *= -1.0
    nl = np.linalg.norm(n, axis=1, keepdims=True)
    n = np.where(nl > 1e-6, n / np.maximum(nl, 1e-6), np.array([0.0, 1.0, 0.0], dtype=np.float32))
    u = np.asarray(uvs, dtype=np.float32).copy(); u[:, 1] = 1.0 - u[:, 1]
    c = np.asarray(cols, dtype=np.float32)
    idx = np.asarray(indices, dtype=np.int32).reshape(-1, 3)[:, [0, 2, 1]].reshape(-1)
    with open(bin_path, "wb") as f:
        f.write(struct.pack("<II", len(v), len(idx)))
        f.write(v.tobytes()); f.write(n.tobytes()); f.write(u.tobytes()); f.write(c.tobytes()); f.write(idx.tobytes())

# Map item IDs in ROM chests to authentic PSIV Chinese item names & gameplay rewards!
CHEST_ITEMS = {
    141: ("秘药【阿尔沙林】", "alshaline", 0),
    12:  ("高级回复药", "heal_all", 60),
    11:  ("单体回复药", "heal_all", 40),
    26:  ("解毒复活剂", "max_hp", 8),
    125: ("钛合金利爪 (法儿攻击+10)", "atk", 10),
    128: ("钛合金护冠 (全员HP上限+10)", "max_hp", 10),
    133: ("白银护甲 (全员HP上限+14)", "max_hp", 14),
    1:   ("陶瓷短剑 (近战攻击+6)", "atk", 6),
}

# Build incoming spawn lookup so every map knows its valid walkable player arrival cells!
incoming_spawns = {}
for sid_str, s_obj in sc_all.items():
    for pt in s_obj.get("portals", []):
        tid = int(pt["target_id"])
        sp = pt["spawn"]
        incoming_spawns.setdefault(tid, []).append((sp[0], sp[1]))

for idx_m, (mid, cn_title, kind) in enumerate(NEW_40_MAPS, start=31):
    ha = idx_m  # hd_31 .. hd_70
    s = sc_all[str(mid)]
    w_px, h_px = s["size"]
    w_cells, h_cells = w_px // 16, h_px // 16
    cs = s["terrain_kind"]["cell_size"]
    oy = s["terrain_kind"]["origin_y"]

    # Composite BG and FG layers cleanly
    bg_im = Image.new("RGBA", (w_px, h_px), (0, 0, 0, 0))
    fg_im = Image.new("RGBA", (w_px, h_px), (0, 0, 0, 0))
    full_im = Image.new("RGBA", (w_px, h_px), (0, 0, 0, 255))
    for l in sorted(s["layers"], key=lambda x: x["z_index"]):
        lim = Image.open(REB_GAME / l["texture"].removeprefix("res://")).convert("RGBA")
        full_im.alpha_composite(lim)
        if "_bg_" in l["texture"]:
            bg_im.alpha_composite(lim)
        else:
            fg_im.alpha_composite(lim)

    # Save crisp enhanced Albedo (`hd_<ha>.png`) + Sobel Normal Map (`hd_<ha>_n.png`)
    alb_rgb = ImageEnhance.Contrast(ImageEnhance.Color(full_im.convert("RGB")).enhance(1.14)).enhance(1.06)
    dst_png = GAME / "tex" / f"hd_{ha}.png"
    dst_nrm = GAME / "tex" / f"hd_{ha}_n.png"
    alb_rgb.save(dst_png, optimize=True)

    im_cv = cv2.imread(str(dst_png), cv2.IMREAD_COLOR)
    gray = cv2.cvtColor(im_cv, cv2.COLOR_BGR2GRAY).astype(np.float32) / 255.0
    gx_s = cv2.Sobel(gray, cv2.CV_32F, 1, 0, ksize=3) * 3.0
    gy_s = cv2.Sobel(gray, cv2.CV_32F, 0, 1, ksize=3) * 3.0
    nz_s = np.ones_like(gray)
    ln_s = np.sqrt(gx_s*gx_s + gy_s*gy_s + nz_s*nz_s)
    bgr_n = np.stack([(nz_s/ln_s*0.5+0.5)*255, (-gy_s/ln_s*0.5+0.5)*255, (-gx_s/ln_s*0.5+0.5)*255], axis=-1).clip(0, 255).astype(np.uint8)
    cv2.imwrite(str(dst_nrm), bgr_n)

    full_arr = np.array(alb_rgb, dtype=np.float32)
    fg_arr = np.array(fg_im, dtype=np.float32)
    rows_arr = np.array([list(r) for r in s["collision"]["rows"]])

    # Per-cell visual statistics (h_cells x w_cells)
    cell_rgb = full_arr.reshape(h_cells, 16, w_cells, 16, 3).mean(axis=(1, 3))
    cell_max = full_arr.max(axis=-1).reshape(h_cells, 16, w_cells, 16).mean(axis=(1, 3))
    fg_cov = (fg_arr[..., 3] > 32).reshape(h_cells, 16, w_cells, 16).mean(axis=(1, 3))

    # Active non-void mask: non-black visual pixels OR reachable walkable floor from portals/spawns!
    non_black = (cell_max > 10.0)
    raw_walk = np.isin(rows_arr, ['0', '1'])

    # Seed BFS from all incoming spawns & portal positions so interior walkable floors stay 100% open,
    # while unreachable black void outside indoor room walls is cleanly culled!
    seeds = []
    for sx_p, sy_p in incoming_spawns.get(mid, []) + [tuple(pt["position"]) for pt in s.get("portals", [])]:
        cx0 = int(np.clip(sx_p // cs, 0, w_cells - 1))
        cz0 = int(np.clip((sy_p + oy) // cs, 0, h_cells - 1))
        for dz in range(-2, 3):
            for dx in range(-2, 3):
                xx, zz = cx0 + dx, cz0 + dz
                if 0 <= xx < w_cells and 0 <= zz < h_cells and raw_walk[zz, xx] and non_black[zz, xx]:
                    seeds.append((xx, zz))
    if not seeds:
        ys_w, xs_w = np.where(raw_walk & non_black)
        if len(xs_w) > 0:
            seeds.append((int(xs_w[len(xs_w)//2]), int(ys_w[len(ys_w)//2])))

    reach_walk = np.zeros((h_cells, w_cells), dtype=bool)
    q = deque(seeds)
    for sx_i, sz_i in seeds:
        reach_walk[sz_i, sx_i] = True
    while q:
        x_c, z_c = q.popleft()
        for dx, dz in ((1,0),(-1,0),(0,1),(0,-1)):
            nx, nz = x_c + dx, z_c + dz
            if 0 <= nx < w_cells and 0 <= nz < h_cells and not reach_walk[nz, nx]:
                if raw_walk[nz, nx] and (non_black[nz, nx] or kind.startswith("town_")):
                    reach_walk[nz, nx] = True
                    q.append((nx, nz))

    # Active geometry envelope = non_black OR within 2 cells of reach_walk
    active_env = non_black | cv2.dilate(reach_walk.astype(np.uint8), np.ones((5, 5), np.uint8)).astype(bool)
    if kind.startswith("town_"):
        active_env[:, :] = True

    # Classify each cell's 3D voxel height `h_cell` and `cutaway` flag!
    h_grid = np.full((h_cells, w_cells), -99.0, dtype=np.float32)  # -99 = culled void
    cut_grid = np.zeros((h_cells, w_cells), dtype=np.float32)

    is_counter = (rows_arr == 'c') & active_env
    is_blocked = (~reach_walk) & active_env & (~is_counter)
    is_water = is_blocked & (cell_rgb[..., 2] > cell_rgb[..., 0] + 22.0) & (cell_rgb[..., 2] > 48.0)

    # Connected components of solid wall/building blocks to distinguish small furniture vs full walls/houses!
    wall_mask = (is_blocked & (~is_water) & non_black).astype(np.uint8)
    num_lbl, lbl_img, stats, centroids = cv2.connectedComponentsWithStats(wall_mask, connectivity=4)

    dist_wall = cv2.distanceTransform(wall_mask, cv2.DIST_L2, 3)

    trees_out = []
    domes_to_add = []

    for cy in range(h_cells):
        for cx in range(w_cells):
            if not active_env[cy, cx]:
                continue
            if reach_walk[cy, cx]:
                h_grid[cy, cx] = 0.0
            elif is_counter[cy, cx]:
                h_grid[cy, cx] = 0.92
                cut_grid[cy, cx] = 0.0
            elif is_water[cy, cx]:
                h_grid[cy, cx] = -0.22
            elif wall_mask[cy, cx] > 0:
                comp_id = lbl_img[cy, cx]
                comp_area = int(stats[comp_id, cv2.CC_STAT_AREA])
                r_v, g_v, b_v = cell_rgb[cy, cx]
                # Detect green trees in outdoor towns!
                if kind.startswith("town_") and g_v > r_v + 14.0 and g_v > b_v + 16.0 and fg_cov[cy, cx] > 0.25:
                    h_grid[cy, cx] = 0.0
                    if (cx + cy) % 2 == 0 and len(trees_out) < 42:
                        trees_out.append([round(cx + 0.5, 2), 0.0, round(cy + 0.5, 2)])
                    continue
                if kind == "interior":
                    if comp_area <= 6:
                        h_grid[cy, cx] = 0.86  # 3D tables, beds, desks, crates!
                        cut_grid[cy, cx] = 0.0
                    else:
                        h_grid[cy, cx] = 2.35  # 3D room walls with cutaway!
                        cut_grid[cy, cx] = 1.0
                elif kind == "cave":
                    h_grid[cy, cx] = min(2.55, 1.45 + float(dist_wall[cy, cx]) * 0.36)
                    cut_grid[cy, cx] = 1.0
                elif kind == "scifi":
                    h_grid[cy, cx] = 1.10 if comp_area <= 4 else 2.25
                    cut_grid[cy, cx] = 0.0 if comp_area <= 4 else 1.0
                elif kind == "town_molcum":
                    # Burned Molcum ruins: jagged broken stone walls & pillars (0.7m .. 1.6m)!
                    h_grid[cy, cx] = 0.65 + ((cx * 7 + cy * 11) % 4) * 0.28
                    cut_grid[cy, cx] = 0.0
                else:
                    # Krup & Tonoe towns: small props/fences 0.9m, houses/tents 2.05m!
                    if comp_area <= 5:
                        h_grid[cy, cx] = 0.88
                        cut_grid[cy, cx] = 0.0
                    else:
                        h_grid[cy, cx] = 2.05
                        cut_grid[cy, cx] = 1.0

    # Add 3D Ellipsoid Domes / Conical Hut Roofs above town house clusters in Krup (57) & Tonoe (65)!
    if kind in ("town_krup", "town_tonoe"):
        for pt in s.get("portals", []):
            tid = int(pt["target_id"])
            if tid <= 0: continue
            dx_p = pt["position"][0] / 16.0 + 0.5
            dz_p = (pt["position"][1] + oy) / 16.0 + 0.5
            # Place a 3D domed/hut roof centered 2.5m north of each house door!
            domes_to_add.append((dx_p, dz_p - 2.4, 4.2 if kind == "town_krup" else 4.6, 1.55 if kind == "town_krup" else 1.95))

    # Build 3D Voxel Mesh (`v, n, u, c, i`) with top faces + 4 vertical side faces wherever adjacent height drops!
    bk_v, bk_n, bk_u, bk_c, bk_i = [], [], [], [], []
    def push_quad(a, b, c_pt, d, u0, v0, u1, v1, shade=1.0, cut=0.0):
        base = len(bk_v)
        va, vb, vc, vd = np.array(a), np.array(b), np.array(c_pt), np.array(d)
        nrm = np.cross(vb - va, vc - va)
        nl = np.linalg.norm(nrm)
        nrm = nrm / nl if nl > 1e-8 else np.array([0.0, 1.0, 0.0])
        if abs(nrm[1]) > 0.85 and nrm[1] < 0:
            nrm = -nrm
        col = [shade, shade, shade, cut]
        bk_v.extend([va, vb, vc, vd])
        bk_n.extend([nrm, nrm, nrm, nrm])
        bk_u.extend([[u0, v0], [u0, v1], [u1, v1], [u1, v0]])
        bk_c.extend([col, col, col, col])
        bk_i.extend([base, base+1, base+2, base, base+2, base+3])

    inv_w, inv_h = 1.0 / float(w_cells), 1.0 / float(h_cells)
    eps_u, eps_v = 0.5 / float(w_px), 0.5 / float(h_px)

    for cy in range(h_cells):
        for cx in range(w_cells):
            hc = float(h_grid[cy, cx])
            if hc < -50.0:
                continue
            cut = float(cut_grid[cy, cx])
            x0, x1 = float(cx), float(cx + 1)
            z0, z1 = -float(cy), -float(cy + 1)  # Unity LH z = -godot_z
            u0 = cx * inv_w + eps_u
            u1 = (cx + 1) * inv_w - eps_u
            # Unity UV v=0 at bottom, v=1 at top!
            v_top = 1.0 - cy * inv_h - eps_v
            v_bot = 1.0 - (cy + 1) * inv_h + eps_v

            # Top horizontal face
            sh_top = 1.0 if hc <= 0.05 else 0.96
            push_quad([x0, hc, z1], [x0, hc, z0], [x1, hc, z0], [x1, hc, z1], u0, v_bot, u1, v_top, sh_top, cut)

            # 4 vertical side faces where neighbor is lower (or void down to y=0.0)
            for (nx, ny), (pa, pb), sh_side in [
                ((cx, cy + 1), ([x0, 0, z1], [x1, 0, z1]), 0.92),  # South face (facing camera!)
                ((cx, cy - 1), ([x1, 0, z0], [x0, 0, z0]), 0.82),  # North face
                ((cx - 1, cy), ([x0, 0, z0], [x0, 0, z1]), 0.86),  # West face
                ((cx + 1, cy), ([x1, 0, z1], [x1, 0, z0]), 0.88),  # East face
            ]:
                hn = float(h_grid[ny, nx]) if (0 <= nx < w_cells and 0 <= ny < h_cells) else -99.0
                if hn < -50.0:
                    hn = 0.0 if hc > 0.0 else hc
                if hc > hn + 0.04:
                    push_quad(
                        [pa[0], hn, pa[2]], [pa[0], hc, pa[2]],
                        [pb[0], hc, pb[2]], [pb[0], hn, pb[2]],
                        u0, v_bot, u1, v_top, sh_side, cut
                    )

    # Add 3D Domes for Krup / Tonoe houses!
    for d_cx, d_cz, d_rad_w, d_h in domes_to_add:
        u_c = np.clip(d_cx * inv_w, 0.05, 0.95)
        v_c = np.clip(1.0 - d_cz * inv_h, 0.05, 0.95)
        rings, segs = 10, 22
        base = len(bk_v)
        for rg in range(rings + 1):
            for sg in range(segs + 1):
                vt, ut = rg / rings, sg / segs
                th, ph = vt * math.pi * 0.5, ut * math.pi * 2.0
                sx_d, sy_d, sz_d = math.sin(th)*math.cos(ph), math.cos(th), math.sin(th)*math.sin(ph)
                vx = d_cx + (d_rad_w * 0.5) * sx_d
                vy = 2.05 + d_h * sy_d
                vz = -d_cz + (d_rad_w * 0.5) * sz_d
                bk_v.append([vx, vy, vz])
                bk_n.append([sx_d, sy_d, sz_d])
                bk_u.append([u_c + sx_d * inv_w * 1.2, v_c + sz_d * inv_h * 1.2])
                bk_c.append([0.98, 0.98, 0.98, 1.0])
                if rg < rings and sg < segs:
                    i0 = base + rg * (segs + 1) + sg
                    i1 = i0 + segs + 1
                    bk_i.extend([i0, i0+1, i1, i1, i0+1, i1+1])

    bname = f"m{mid}_ha{ha}.bin"
    write_mesh_bin(GAME / "maps" / bname, bk_v, bk_n, bk_u, bk_c, bk_i)

    # Portals
    portals_out = []
    for pt in s.get("portals", []):
        shp = pt["shape"]
        p_kind = shp["kind"]
        pw, ph = shp.get("size", [16, 16]) if p_kind == "rectangle" else [1, 1]
        p_out = {
            "id": pt["id"],
            "x": pt["position"][0],
            "y": pt["position"][1],
            "kind": p_kind,
            "width": pw,
            "height": ph,
            "axis": shp.get("axis", 0),
            "less": shp.get("comparison") == "less_equal",
            "target": int(pt["target_id"]),
            "spawnX": pt["spawn"][0],
            "spawnY": pt["spawn"][1],
            "facing": pt.get("facing", 0),
        }
        if p_kind == "rectangle":
            gx_p = pt["position"][0] / 16.0
            gz_p = (pt["position"][1] + oy) / 16.0
            p_out["rect_godot"] = [round(gx_p, 3), round(gz_p, 3), round(pw / 16.0, 3), round(ph / 16.0, 3)]
        portals_out.append(p_out)

    # Actors
    actors_out = []
    for ac in s.get("actors", []):
        vis = bool(ac.get("visible", True)) and ac.get("render_kind") != "invisible_source_blocker"
        ax = round(ac["position"][0] / 16.0 + 0.5, 3)
        az = round((ac["position"][1] + oy) / 16.0 + 0.5, 3)
        # Filter out off-map staging coordinates like (4.5, 5.5) in indoor rooms
        if kind == "interior" and not active_env[int(np.clip(az, 0, h_cells-1)), int(np.clip(ax, 0, w_cells-1))]:
            vis = False
        actors_out.append({
            "id": ac["id"],
            "gx": ax,
            "gz": az,
            "facing": ac.get("facing", 0),
            "visible": vis,
            "petrified": (mid == 44 and ac["id"] in ("npc_0", "npc_1")),
        })

    # 3D Interactive Treasure Chests!
    chests_out = []
    for ch in s.get("chests", []):
        cx_p, cy_p = ch["at"]
        cgx = round(cx_p / 16.0 + 0.5, 3)
        cgz = round((cy_p + oy) / 16.0 + 0.5, 3)
        rtype = int(ch.get("reward_type", 0))
        item_id = int(ch.get("item", 0))
        amt = int(ch.get("amount", 1))
        if rtype == 1:
            cname, ckind, cval = f"{amt} 美塞塔", "meseta", amt
        else:
            cname, ckind, cval = CHEST_ITEMS.get(item_id, (f"古代补给箱 (+150M)", "meseta", 150))
        chests_out.append({
            "id": f"m{mid}_{ch['id']}",
            "gx": cgx,
            "gz": cgz,
            "label": cname,
            "kind": ckind,
            "val": cval,
        })

    # Valid walkable spawn cell for F3 / headless verification
    valid_sp = [round(w_cells * 0.5, 2), round(h_cells * 0.5, 2)]
    if seeds:
        valid_sp = [round(seeds[0][0] + 0.5, 2), round(seeds[0][1] + 0.5, 2)]

    solid_rows = ["".join("0" if reach_walk[cy, cx] else "1" for cx in range(w_cells)) for cy in range(h_cells)]
    ground_flat = [0.0] * (w_cells * h_cells)

    catalog_out["maps"][str(mid)] = {
        "id": mid,
        "title": cn_title,
        "width": w_cells,
        "height": h_cells,
        "cellPixels": cs,
        "originY": oy,
        "exterior": kind.startswith("town_") or mid in (216, 217),
        "theme": kind,
        "gridSubdiv": 1,
        "halfWidth": w_cells,
        "halfHeight": h_cells,
        "ground": ground_flat,
        "stairs": [],
        "ramps": [],
        "solid": solid_rows,
        "meshes": [{"bin": f"res://maps/{bname}", "ha": ha}],
        "trees": trees_out,
        "lights": [],
        "portals": portals_out,
        "actors": actors_out,
        "chests": chests_out,
        "defaultSpawn": valid_sp,
    }
    print(f"Compiled 3D Map {mid:3d} ({cn_title:10s}) [{kind:11s}]: ha={ha:2d}, portals={len(portals_out):2d}, npcs={sum(a['visible'] for a in actors_out):2d}, chests={len(chests_out)}")

cat_path.write_text(json.dumps(catalog_out, ensure_ascii=False, separators=(",", ":")))
print(f"\nSaved complete 67-MAP catalog -> {len(catalog_out['maps'])} playable 3D maps!")

# 3. Extract & Merge ALL Authentic Chinese ROM Story Cutscenes, Original Manga Panels, Portraits & NPC Bindings!
story_path = GAME / "story/academy_story.json"
story_obj = json.loads(story_path.read_text())
existing_rec_ids = {r["id"] for r in story_obj["records"]}
existing_bind_keys = {(int(b["map"]), str(b["actor"])) for b in story_obj["bindings"]}

rom_records = {}
for bname in ["dialogue", "school_dialogue", "map_dialogue"]:
    bp = REB_GAME / f"content/{bname}.json"
    if bp.exists():
        rom_records.update(json.loads(bp.read_text()).get("records", {}))

native_panels = json.loads((REB_GAME / "content/native_panels.json").read_text())["panels"]
native_portraits = json.loads((REB_GAME / "content/native_portraits.json").read_text())["portraits"]

used_panels = set()
used_portraits = set()

def decode_rom_record(rec_key: str, default_portrait: int = 0) -> list:
    if rec_key not in rom_records:
        return []
    r = rom_records[rec_key]
    text = r["text"].replace("\ufffd", "啊")
    events = r.get("events", [])
    boundaries = {0, len(text)}
    boundaries.update(i + 1 for i, c in enumerate(text) if c == "\x0c")
    boundaries.update(e["text_offset"] for e in events if e["kind"] in ("portrait", "return_to_caller_after_buffer") and "text_offset" in e)
    pts = sorted(b for b in boundaries if 0 <= b <= len(text))
    stack = []
    portrait = default_portrait
    cursor = 0
    pages = []
    for a, b in zip(pts, pts[1:]):
        while cursor < len(events) and events[cursor].get("text_offset", 0) <= a:
            ev = events[cursor]; cursor += 1
            if ev["kind"] == "portrait":
                pid = int(ev["portrait_id"])
                portrait = 14 if pid == 6 else (13 if pid == 4 else pid)
            elif ev["kind"] == "game_action":
                act = ev["action_id"]
                if act == 0:
                    args = ev["parameters"]
                    stack.append(args[1] * 256 + args[2])
                elif act == 1 and stack:
                    stack.pop()
                elif act == 2:
                    stack.clear()
        body = text[a:b].strip("\x0c\n ")
        if not body or body in ("y", "B"):
            continue
        used_panels.update(stack)
        if portrait > 0:
            used_portraits.add(portrait)
        pages.append({"portrait": portrait, "panels": list(stack), "text": body})
    return pages

def add_story_rec(rec_id: str, pages: list):
    if not pages:
        return
    # Replace if already exists so we can upgrade, else append!
    for i, r in enumerate(story_obj["records"]):
        if r["id"] == rec_id:
            story_obj["records"][i] = {"id": rec_id, "pages": pages}
            return
    story_obj["records"].append({"id": rec_id, "pages": pages})
    existing_rec_ids.add(rec_id)

# A) Main Act-2 Story Cutscene Records (100% Authentic Chinese ROM Scripts + Original Comic Panels!)
add_story_rec("molcum_rune_reunion", decode_rom_record("cn_384a16_3_1", 13))
add_story_rec("krup_saya_reunion", decode_rom_record("cn_37ee40_235_1", 3))
add_story_rec("valley_pass_flaeli", decode_rom_record("cn_384a16_38_1", 13))
add_story_rec("tonoe_dorin_gryz", decode_rom_record("cn_384a16_37_1", 2))
add_story_rec("tonoe_storage_open", decode_rom_record("cn_384a16_36_1", 1))
add_story_rec("tonoe_alshaline_found", decode_rom_record("cn_384a16_39_1", 1))
add_story_rec("zema_holt_cured", decode_rom_record("cn_37ee40_213_1", 3))
add_story_rec(
    "bioplant_seed_rika",
    decode_rom_record("cn_39ca8a_0_1", 3)
    + decode_rom_record("cn_39ca8a_1_1", 14)
    + decode_rom_record("cn_39ca8a_2_1", 0)
    + decode_rom_record("cn_39ca8a_4_1", 13)
)

# B) Automatic NPC Bindings across ALL 40 New Maps!
# Plus assign Tonoe outdoor/hut NPC records (`cn_384a16_5..35_1`) where `dialogue_ids['1']` was runtime-dispatched!
tonoe_fallback_dids = {
    (65, "npc_0"): "cn_384a16_5_1",
    (65, "npc_1"): "cn_384a16_7_1",
    (65, "npc_2"): "cn_384a16_8_1",
    (65, "npc_3"): "cn_384a16_9_1",
    (65, "npc_4"): "cn_384a16_10_1",
    (65, "npc_5"): "cn_384a16_11_1",
    (65, "npc_6"): "cn_384a16_36_1",
    (67, "npc_0"): "cn_384a16_24_1",
    (67, "npc_1"): "cn_384a16_29_1",
    (67, "npc_2"): "cn_384a16_33_1",
    (68, "npc_0"): "cn_384a16_34_1",
    (69, "npc_0"): "cn_384a16_35_1",
    (70, "npc_0"): "cn_384a16_13_1",
    (64, "npc_0"): "cn_384a16_0_1",
    (64, "npc_1"): "cn_384a16_1_1",
    (64, "npc_2"): "cn_384a16_9_1",
}

for mid, _, _ in NEW_40_MAPS:
    s = sc_all[str(mid)]
    for ac in s.get("actors", []):
        if not ac.get("visible", True): continue
        aid = ac["id"]
        did = (ac.get("dialogue_ids") or {}).get("1") or tonoe_fallback_dids.get((mid, aid))
        if not did or did not in rom_records:
            continue
        pages = decode_rom_record(did, 0)
        if not pages:
            continue
        rkey = f"npc_{mid}_{aid}"
        add_story_rec(rkey, pages)
        if (mid, aid) not in existing_bind_keys:
            story_obj["bindings"].append({"map": mid, "actor": aid, "record": rkey})
            existing_bind_keys.add((mid, aid))

# Copy all newly referenced original comic panels (`panel_%03d.png`) & portraits (`portrait_%02d.png`) from ps4_rebuild!
copied_panels = 0
for pid in sorted(used_panels):
    dst_p = GAME / "story" / f"panel_{pid:03d}.png"
    if not dst_p.exists() and str(pid) in native_panels:
        src_rel = native_panels[str(pid)]["image"].removeprefix("res://")
        src_p = REB_GAME / src_rel
        if src_p.exists():
            shutil.copy2(src_p, dst_p)
            copied_panels += 1

copied_portraits = 0
for pid in sorted(used_portraits):
    dst_p = GAME / "story" / f"portrait_{pid:02d}.png"
    if not dst_p.exists() and str(pid) in native_portraits:
        src_rel = native_portraits[str(pid)]["path"].removeprefix("res://")
        src_p = REB_GAME / src_rel
        if src_p.exists():
            shutil.copy2(src_p, dst_p)
            copied_portraits += 1

story_path.write_text(json.dumps(story_obj, ensure_ascii=False, indent=2))
print(f"Updated story/academy_story.json: {len(story_obj['records'])} records, {len(story_obj['bindings'])} bindings, +{copied_panels} new original manga panels, +{copied_portraits} new portraits!")
