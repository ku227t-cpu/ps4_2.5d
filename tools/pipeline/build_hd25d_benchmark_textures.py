import math
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT_DIR = (Path(__file__).resolve().parents[2] / "tex/benchmark")
OUT_DIR.mkdir(parents=True, exist_ok=True)


def height_to_normal(h: np.ndarray, strength: float = 3.0) -> Image.Image:
    """Convert [0..1] float heightmap into tangent-space OpenGL normal map PNG."""
    gx = np.roll(h, -1, axis=1) - np.roll(h, 1, axis=1)
    gy = np.roll(h, -1, axis=0) - np.roll(h, 1, axis=0)
    nx = -gx * strength
    ny = -gy * strength
    nz = np.ones_like(h)
    inv = 1.0 / np.sqrt(nx * nx + ny * ny + nz * nz + 1e-8)
    rgb = np.stack([(nx * inv * 0.5 + 0.5), (ny * inv * 0.5 + 0.5), (nz * inv * 0.5 + 0.5)], axis=2)
    return Image.fromarray(np.clip(rgb * 255.0, 0, 255).astype(np.uint8))


def make_sandstone_blocks(size=1024):
    rng = np.random.default_rng(11)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    u, v = xx / size, yy / size

    rows = 8
    ry = v * rows
    row_i = np.floor(ry).astype(int)
    fy = ry - row_i
    cols = 4
    rx = (u * cols + (row_i % 2) * 0.5) % cols
    col_i = np.floor(rx).astype(int)
    fx = rx - col_i

    # Deep beveled mortar joints
    edge_y = np.minimum(fy, 1.0 - fy) * rows
    edge_x = np.minimum(fx, 1.0 - fx) * cols
    bevel = np.clip(np.minimum(edge_x, edge_y) / 0.14, 0.0, 1.0) ** 0.65

    # Per-block warm color variation + fine sedimentary grain
    blk_hash = ((row_i * 73 + col_i * 151) % 97) / 97.0
    grain = (
        0.04 * np.sin(v * math.pi * 46.0 + 1.8 * np.sin(u * math.pi * 6.0))
        + np.array(Image.fromarray((rng.random((256, 256)) * 255).astype(np.uint8)).resize((size, size), Image.Resampling.BILINEAR), dtype=np.float32) / 255.0 * 0.10
    )
    h = np.clip(0.15 + 0.85 * bevel * (0.88 + 0.12 * blk_hash + grain * 0.8), 0.0, 1.0)

    # Warm golden Motavian sandstone palette ([184, 146, 102] -> deep mortar [88, 66, 44])
    sh = (0.46 + 0.54 * bevel) * (0.90 + 0.16 * (blk_hash - 0.5) + grain)
    rgb = np.stack([186.0 * sh, 148.0 * sh, 104.0 * sh], axis=2)
    Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8)).save(OUT_DIR / "sandstone_block_albedo.png")
    height_to_normal(h, 4.5).save(OUT_DIR / "sandstone_block_normal.png")


def make_sandstone_carved_relief(size=1024):
    """Ornate carved geometric Greek-key / Motavian diamond & rosette pillar relief matching image_d66366 & image_d66369!"""
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    u, v = xx / size, yy / size

    # Vertical molded frame borders on left & right [0..0.16] and [0.84..1.0]
    bx = np.abs(u - 0.5) * 2.0  # 0 at center, 1 at outer edge
    frame_molding = np.sin(np.clip((bx - 0.66) / 0.34, 0.0, 1.0) * math.pi * 3.0) * (bx > 0.66)

    # Repeating carved diamond + scroll rosette motifs down the central panel!
    panel_in = (bx <= 0.66).astype(np.float32)
    pu = (u - 0.17) / 0.66  # 0..1 inside panel
    pv = (v * 5.0) % 1.0    # 5 vertical medallions per tile
    dx = (pu - 0.5) * 2.0
    dy = (pv - 0.5) * 2.0
    d_manhattan = np.abs(dx) + np.abs(dy)
    d_rad = np.sqrt(dx * dx + dy * dy)
    ang = np.arctan2(dy, dx)

    diamond_ring = np.exp(-(((d_manhattan - 0.78) / 0.085) ** 2))
    rosette = np.exp(-(((d_rad - 0.36 - 0.08 * np.cos(ang * 8.0)) / 0.075) ** 2))
    center_gem = np.clip(1.0 - d_rad / 0.18, 0.0, 1.0)
    recess = -0.35 * panel_in + 0.55 * panel_in * np.maximum(np.maximum(diamond_ring, rosette), center_gem)

    h = np.clip(0.55 + 0.35 * frame_molding + recess, 0.0, 1.0)
    ao = 0.62 + 0.44 * h
    rgb = np.stack([180.0 * ao, 142.0 * ao, 98.0 * ao], axis=2)
    Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8)).save(OUT_DIR / "sandstone_carved_albedo.png")
    height_to_normal(h, 5.5).save(OUT_DIR / "sandstone_carved_normal.png")


def make_mossy_cobblestone(size=1024):
    """Voronoi rounded courtyard flagstones with warm sandstone/slate tones & lush green moss in joints (image_d66366)!"""
    rng = np.random.default_rng(33)
    n_cells = 64
    pts = rng.random((n_cells, 2)).astype(np.float32)
    stone_tint = rng.uniform(0.82, 1.16, n_cells).astype(np.float32)
    stone_warm = rng.uniform(-12.0, 14.0, n_cells).astype(np.float32)

    grid = 512
    yy, xx = np.mgrid[0:grid, 0:grid].astype(np.float32) / grid
    # Tileable 3x3 Voronoi distance
    d1 = np.full((grid, grid), 10.0, dtype=np.float32)
    d2 = np.full((grid, grid), 10.0, dtype=np.float32)
    cid = np.zeros((grid, grid), dtype=np.int32)

    for i in range(n_cells):
        px, py = pts[i]
        dx = np.abs(xx - px)
        dx = np.minimum(dx, 1.0 - dx)
        dy = np.abs(yy - py)
        dy = np.minimum(dy, 1.0 - dy)
        # Organic wobble
        wob = 0.014 * np.sin(xx * math.pi * 10.0 + i) * np.cos(yy * math.pi * 10.0 - i)
        dist = np.sqrt(dx * dx + (dy * 1.15) ** 2) + wob
        m1 = dist < d1
        d2 = np.where(m1, d1, np.minimum(d2, dist))
        cid = np.where(m1, i, cid)
        d1 = np.where(m1, dist, d1)

    gap = d2 - d1
    stone_dome = np.clip(gap / 0.032, 0.0, 1.0) ** 0.55
    moss_mask = np.clip((0.022 - gap) / 0.016, 0.0, 1.0) * (0.55 + 0.45 * np.sin(xx * 25.0 + yy * 19.0))

    tint = stone_tint[cid]
    warm = stone_warm[cid]
    sr = (158.0 * tint + warm) * (0.55 + 0.45 * stone_dome)
    sg = (142.0 * tint + warm * 0.5) * (0.55 + 0.45 * stone_dome)
    sb = (118.0 * tint - warm * 0.4) * (0.55 + 0.45 * stone_dome)

    # Blend lush oasis moss into crevices ([76, 118, 52])
    r = sr * (1.0 - moss_mask) + 74.0 * moss_mask
    g = sg * (1.0 - moss_mask) + 116.0 * moss_mask
    b = sb * (1.0 - moss_mask) + 48.0 * moss_mask

    im_alb = Image.fromarray(np.clip(np.stack([r, g, b], axis=2), 0, 255).astype(np.uint8)).resize((size, size), Image.Resampling.BICUBIC)
    im_alb.save(OUT_DIR / "mossy_cobble_albedo.png")
    h_full = np.array(Image.fromarray((stone_dome * 255).astype(np.uint8)).resize((size, size), Image.Resampling.BICUBIC), dtype=np.float32) / 255.0
    height_to_normal(h_full, 5.2).save(OUT_DIR / "mossy_cobble_normal.png")


def make_desert_sand(size=1024):
    rng = np.random.default_rng(99)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    u, v = xx / size, yy / size
    ripples = 0.5 + 0.5 * np.sin(v * math.pi * 24.0 + 0.65 * np.sin(u * math.pi * 4.0))
    sparkle = rng.normal(0.0, 0.025, (size, size)).astype(np.float32)
    h = np.clip(0.35 + 0.50 * ripples + sparkle, 0.0, 1.0)
    sh = 0.88 + 0.14 * ripples + sparkle
    rgb = np.stack([204.0 * sh, 162.0 * sh, 108.0 * sh], axis=2)
    Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8)).save(OUT_DIR / "desert_sand_albedo.png")
    height_to_normal(h, 2.8).save(OUT_DIR / "desert_sand_normal.png")


def make_palm_frond_and_bark():
    # 1. Pinnate Date-Palm Frond RGBA (512x1024: stem runs from v=1.0 base up to v=0.04 tip, 38 pairs of sharp leaflets!)
    W, H = 512, 1024
    im = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    dr = ImageDraw.Draw(im)
    cx = W * 0.5
    # Central rachis stem
    for y in range(45, H):
        t = (H - y) / float(H - 45)  # 0 at base, 1 at tip
        hw = max(1.5, 6.5 * (1.0 - 0.78 * t))
        dr.ellipse([cx - hw, y - 2, cx + hw, y + 2], fill=(96, 128, 52, 255))

    # 36 pairs of arching sword-shaped leaflets!
    n_leaflets = 36
    for i in range(n_leaflets):
        t = (i + 0.5) / n_leaflets  # 0 near base, 1 near tip
        y0 = H - 35 - t * (H - 110)
        span = math.sin(math.pow(t, 0.68) * math.pi * 0.92) * (W * 0.46) + 18.0
        droop = 28.0 + 45.0 * t
        half_w = 8.5 * (1.0 - 0.45 * t)
        for sgn in (-1.0, 1.0):
            # Build 9-point tapered leaflet polygon
            pts_top, pts_bot = [], []
            for k in range(7):
                uk = k / 6.0
                px = cx + sgn * span * uk
                py = y0 - span * 0.32 * uk + droop * (uk ** 1.8)
                w_loc = half_w * math.sin(math.pow(uk, 0.55) * math.pi) * (1.0 - 0.15 * uk)
                pts_top.append((px, py - w_loc))
                pts_bot.append((px, py + w_loc))
            poly = pts_top + pts_bot[::-1]
            g_col = int(112 + 36 * math.sin(t * 3.1) + (i % 3) * 6)
            r_col = int(68 + 26 * t)
            b_col = int(38 + 14 * t)
            dr.polygon(poly, fill=(r_col, g_col, b_col, 255))
            # Midrib highlight
            dr.line([(cx, y0), pts_top[3], pts_top[-1]], fill=(r_col + 26, min(255, g_col + 28), b_col + 12, 255), width=2)

    im.save(OUT_DIR / "palm_frond_alpha.png")

    # 2. Ringed Date-Palm Trunk Bark (512x512)
    S = 512
    yy, xx = np.mgrid[0:S, 0:S].astype(np.float32) / S
    rings = np.abs(np.sin(yy * math.pi * 18.0 + 0.25 * np.sin(xx * math.pi * 6.0))) ** 0.6
    scales = 0.5 + 0.5 * np.cos(xx * math.pi * 16.0 + np.floor(yy * 18.0) * 1.5)
    h = np.clip(0.2 + 0.55 * rings + 0.25 * scales, 0.0, 1.0)
    sh = 0.55 + 0.45 * h
    rgb = np.stack([112.0 * sh, 84.0 * sh, 58.0 * sh], axis=2)
    Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8)).save(OUT_DIR / "palm_bark_albedo.png")
    height_to_normal(h, 4.8).save(OUT_DIR / "palm_bark_normal.png")


def make_dungeon_stone_and_persian_rug(size=1024):
    # 1. Dark Gothic Dungeon Flagstones (`image_d66369.jpg` cool slate-grey/brown stones with deep joints)
    rng = np.random.default_rng(404)
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32) / size
    rows, cols = 6, 4
    ry = yy * rows
    ri = np.floor(ry).astype(int)
    fy = ry - ri
    rx = (xx * cols + (ri % 2) * 0.5) % cols
    ci = np.floor(rx).astype(int)
    fx = rx - ci

    wob = 0.02 * np.sin(xx * 32.0) * np.cos(yy * 28.0)
    bevel = np.clip(np.minimum(np.minimum(fx, 1.0 - fx) * cols, np.minimum(fy, 1.0 - fy) * rows) / 0.13 + wob, 0.0, 1.0) ** 0.6
    bh = ((ri * 53 + ci * 131) % 89) / 89.0
    noise = np.array(Image.fromarray((rng.random((256, 256)) * 255).astype(np.uint8)).resize((size, size), Image.Resampling.BILINEAR), dtype=np.float32) / 255.0
    h = np.clip(0.12 + 0.88 * bevel * (0.85 + 0.15 * noise), 0.0, 1.0)
    sh = (0.38 + 0.62 * bevel) * (0.82 + 0.24 * bh + 0.14 * (noise - 0.5))
    rgb = np.stack([78.0 * sh, 74.0 * sh, 72.0 * sh], axis=2)
    Image.fromarray(np.clip(rgb, 0, 255).astype(np.uint8)).save(OUT_DIR / "dungeon_stone_albedo.png")
    height_to_normal(h, 5.0).save(OUT_DIR / "dungeon_stone_normal.png")

    # 2. Ornate Worn Crimson-Gold-Obsidian Persian Runner Carpet (`image_d66369.jpg` centerpiece!)
    u, v = xx, yy
    bx = np.abs(u - 0.5) * 2.0  # 0 center -> 1 outer edge
    by = np.abs(v - 0.5) * 2.0

    # Deep burgundy-crimson field ([128, 34, 28])
    r = np.full((size, size), 126.0, dtype=np.float32)
    g = np.full((size, size), 34.0, dtype=np.float32)
    b = np.full((size, size), 28.0, dtype=np.float32)

    # Multi-band ornate gold & obsidian-navy Persian border (`bx > 0.68` or `by > 0.86`)
    border_d = np.maximum(bx, (by - 0.55) / 0.45)
    in_outer_gold = ((bx > 0.72) & (bx < 0.94)) | ((by > 0.86) & (by < 0.96))
    in_dark_band = ((bx > 0.77) & (bx < 0.89)) & (by < 0.92)
    scroll = (np.sin(u * math.pi * 44.0) * np.cos(v * math.pi * 68.0)) > 0.12

    # Gold border floral vine
    gold_m = (in_outer_gold & (~in_dark_band)) | (in_dark_band & scroll)
    navy_m = in_dark_band & (~scroll)
    r = np.where(navy_m, 26.0, np.where(gold_m, 174.0, r))
    g = np.where(navy_m, 24.0, np.where(gold_m, 134.0, g))
    b = np.where(navy_m, 30.0, np.where(gold_m, 58.0, b))

    # Central repeating Persian floral medallions (2 medallions along runner length)
    mv = ((v * 2.0) % 1.0 - 0.5) * 2.0
    mu = (u - 0.5) * 2.0 / 0.68
    mr = np.sqrt(mu * mu + (mv * 0.85) ** 2)
    mang = np.arctan2(mv, mu)
    lobed = mr + 0.11 * np.cos(mang * 8.0) + 0.05 * np.cos(mang * 16.0)
    in_field = (bx <= 0.71) & (by <= 0.85)
    med_gold = in_field & (((lobed > 0.48) & (lobed < 0.64)) | ((lobed < 0.24) & (lobed > 0.10)))
    med_cream = in_field & ((lobed <= 0.48) & (lobed >= 0.24) & ((np.sin(mang * 12.0 + mr * 18.0)) > 0.0))
    med_dark = in_field & (lobed <= 0.10)
    vine_field = in_field & (lobed >= 0.64) & ((np.sin(mu * 18.0) * np.cos(mv * 22.0)) > 0.58)

    for m_cond, col in [
        (vine_field, (158.0, 118.0, 52.0)),
        (med_gold, (182.0, 140.0, 62.0)),
        (med_cream, (148.0, 96.0, 48.0)),
        (med_dark, (32.0, 24.0, 28.0)),
    ]:
        r = np.where(m_cond, col[0], r)
        g = np.where(m_cond, col[1], g)
        b = np.where(m_cond, col[2], b)

    # Woven wool warp/weft micro-texture + authentic dungeon stone-wear patches (`image_d66369.jpg` worn dark patches!)
    weave = 0.92 + 0.08 * np.sin(xx * size * 1.1) * np.sin(yy * size * 1.1)
    wear_low = np.array(Image.fromarray((rng.random((32, 32)) * 255).astype(np.uint8)).resize((size, size), Image.Resampling.BICUBIC), dtype=np.float32) / 255.0
    worn_hole = np.clip((wear_low - 0.70) / 0.12, 0.0, 1.0)
    r = (r * weave) * (1.0 - 0.68 * worn_hole) + 46.0 * (0.68 * worn_hole)
    g = (g * weave) * (1.0 - 0.68 * worn_hole) + 44.0 * (0.68 * worn_hole)
    b = (b * weave) * (1.0 - 0.68 * worn_hole) + 42.0 * (0.68 * worn_hole)

    Image.fromarray(np.clip(np.stack([r, g, b], axis=2), 0, 255).astype(np.uint8)).save(OUT_DIR / "persian_rug_albedo.png")
    rug_h = np.clip(weave * (1.0 - 0.7 * worn_hole), 0.0, 1.0)
    height_to_normal(rug_h, 2.6).save(OUT_DIR / "persian_rug_normal.png")


def make_fire_flame_sprite(size=256):
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32) / size
    dx = (xx - 0.5) * 2.0
    # Teardrop flame shape wider at bottom (yy=0.72), tapering to flickering tip at top (yy=0.08)
    t = np.clip((0.88 - yy) / 0.80, 0.0, 1.0)  # 0 at base, 1 at top tip
    width = 0.55 * np.sin(np.power(t, 0.65) * math.pi) + 0.06
    wob = 0.08 * np.sin(yy * 18.0) * t
    rad = np.sqrt(((dx - wob) / np.maximum(width, 0.05)) ** 2 + ((yy - 0.56) / 0.40) ** 2)
    alpha = np.clip(1.0 - rad, 0.0, 1.0) ** 1.35 * (t > 0.01) * (yy > 0.05)

    core = np.clip(1.0 - rad * 1.6, 0.0, 1.0)
    r = np.full_like(alpha, 255.0)
    g = 115.0 + 135.0 * (core ** 0.8)
    b = 20.0 + 195.0 * (core ** 2.0)
    a = alpha * 255.0
    Image.fromarray(np.clip(np.stack([r, g, b, a], axis=2), 0, 255).astype(np.uint8), "RGBA").save(OUT_DIR / "fire_flame_alpha.png")


if __name__ == "__main__":
    make_sandstone_blocks()
    make_sandstone_carved_relief()
    make_mossy_cobblestone()
    make_desert_sand()
    make_palm_frond_and_bark()
    make_dungeon_stone_and_persian_rug()
    make_fire_flame_sprite()
    print("Generated all HD-2.5D benchmark PBR textures in:", OUT_DIR)
