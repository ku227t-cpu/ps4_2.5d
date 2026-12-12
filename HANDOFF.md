# 梦幻之星IV HD-2.5D 重制版（Godot 4.7.2）工程换手文档

## 1. 当前版本与仓库分支概览

- **仓库地址**：`https://github.com/ku227t-cpu/ps4_2.5d.git`
- **当前分支**：`godot-hd25d`（独立存放完整可运行 Godot 4.7.2 HD-2.5D 工程、角色编译管线与三视图资源；原 `main` 分支的 Unity 6000.6.7f1 原型工程完整保留未改动）
- **引擎版本**：Godot Engine `4.7.2.stable`（兼容渲染器 `gl_compatibility`，默认分辨率 `1920×1080`，开启 `MSAA 3D 2x`）
- **叙事与地图跨度**：严格对齐《梦幻之星IV：千年纪的终结》原版推进节奏，完整贯通从**皮亚塔学院受托调查**起步，经**蒙塔比亚大地图、玛依鲁沙地虫牧场、塞玛石化与阿尔沙林解救、莫尔卡姆重逢斯林、库普拉萨娅学堂、岩山迷宫破岩、托诺埃地下钛矿洞、生命之谷**，直至**古代生物工厂营救霍鲁特教授、法儿入队、走出生物工厂见证「希德（Seed）」自爆**为止的全部 **67 张连通 3D 地图**。

### 核心启动与验证入口

克隆本分支后无需依赖任何外部工作区或 Git LFS 指针即可直接在 Godot 4.7.2 打开或命令行运行：

```bash
git clone -b godot-hd25d https://github.com/ku227t-cpu/ps4_2.5d.git
cd ps4_2.5d

# 1. 启动全 67 张连通 3D 地图主游戏
godot --path . res://main.tscn

# 2. 启动砂岩神殿对话 + 哥特地下迷宫战斗 HD-2.5D 视线与光照基准演示
godot --path . res://hd25d_benchmark_showcase.tscn

# 3. 启动莱娜（Alys）H3.5 + 8K + 原神动作 + 独立眼球专项验收场景
godot --path . res://qa_alys_h35_8k.tscn

# 4. 无头语法静态检查
godot --headless --path . --check-only --script res://piata_game.gd
```

游戏内调试与畅玩快捷键：`W/A/S/D` 移动，`E/Enter` 交互/开宝箱/进商店，`M` 十大核心据点一键快传，`Tab` 切换领队，`H` 切换汉恩编队，`F2` 建筑剖墙开关，`F3` 遍历全部 67 张地图，`F5` 触发当前区域 3D 战斗，`J/K/L` 普攻/聚气施法/角色专属绝技。

## 2. 已完成进度总结

### 2.1 全 67 张连通 3D 地图与主线闭环（100% 已实装可玩）

1. **蒙塔比亚 3D 立体大地图（`Map 0`，共 1 张）**：256×256 立体山脉地形、下沉水系、流沙盆地、95 株 3D 棕榈树与 6 座穹顶微缩城镇地标。
2. **皮亚塔学院篇（`Maps 16..28`，共 13 张）**：全镇街道、旅馆、道具店、宿舍、学院 1F/2F、院长室、地下迷宫及生物实验室异形母体 `igglanova.glb` 3D Boss 战。
3. **玛依鲁沙地虫牧场篇（`Maps 29, 31..35`，共 6 张）**：村落与木栏牧场 `sandworm.glb` 3D 巨虫 Boss 战。
4. **塞玛石化与复苏篇（`Maps 36..42`，共 7 张）**：前期全镇 3D 花岗岩石像与紫黑瘴气，取得【阿尔沙林】后全镇解除石化并开放北桥。
5. **莫尔卡姆废墟篇（`Map 64`，共 1 张）**：被杰奥焚毁的废墟残垣与斯林重逢主线（`cn_384a16_3_1`）。
6. **库普拉湖畔与萨娅学堂篇（`Maps 57..63`，共 7 张）**：湖畔城镇与汉恩未婚妻萨娅 3D 讲台学堂剧情（`cn_37ee40_235_1`）。
7. **岩山迷宫篇（`Maps 216, 155..161, 217`，共 9 张）**：多层洞窟、遗迹宝箱与斯林施展「弗雷艾力」轰碎东口巨岩演出（`cn_384a16_38_1`）。
8. **托诺埃与地下钛矿洞篇（`Maps 65..74`，共 10 张）**：帐篷村落、多林情报屋、持双刃战斧 `battle_axe.glb` 的巴克及 4 层钛矿洞，于 `Map 74` 取得秘药【阿尔沙林】（`cn_384a16_39_1`）。
9. **生命之谷篇（`Maps 43..44`，共 2 张）**：圣地峡谷、洞窟与遇袭调查团学生。
10. **古代生物工厂与希德自毁终点篇（`Maps 162..164, 166..173`，共 11 张）**：科幻金属廊道、警卫机兵 `biomech.glb` 防卫战、B4 中枢 3.2 米高全息生物电脑 `seed_core.glb` 营救霍鲁特教授、法儿正式入队及走出生物工厂后希德自爆全套过场演出（`cn_39ca8a_0..4_1`）。

### 2.2 H3.5 + 多视图 + 8K 贴图 + 自动绑骨 + 原神骨骼与独立可动眼球管线（已在莱娜 100% 验证落地）

已确立并实测通过媲美《原神》（以琳妮特/玛薇卡骨架与渲染质感为基准）的角色黄金制作管线，并在女主角**莱娜（Alys，`models/alys.glb`）**上完成全链路闭环：

- **第一步（`16:9` 标准三视图输入）**：统一使用纯白背景、40° 标准 A-Pose 正面/左侧面/背面 `16:9`（`2720×1530`）高精角色设定三视图。
- **第二步（Tripo3D H3.5 多视图 + 8K + 一键绑骨）**：在 `tripo3d.com` 选择**「高精度模型」** → 导入三视图 → 点击**「生成多视图」** → 选择 **`H3.5 预览版`（`v3.5-20261108`）+ `8K 贴图` + `超清几何`** 生成模型 → 点击**「一键绑骨（Auto-Rig）」**生成 41 骨骼神经网络蒙皮权重 → 在模型信息中设为**「公开（Public）」**。
- **第三步（WASM Meshopt 解码与保 UV/保权重减面）**：通过 `tools/pipeline/gltf_tools/simplify_h35_rigged.mjs` 解码 `EXT_meshopt_compression` 与 `KHR_mesh_quantization`，调用 `MeshoptSimplifier.simplifyWithAttributes` 将原始约 `496 万` 三角面精准减至约 `65,000` 游戏级三角面（莱娜实测 `43,774` 顶点 / `65,022` 面，几何误差仅 `0.000286`），完整保留 8K UV 接缝与 41 根骨骼权重。
- **第四步（原神骨骼 1:1 姿态对齐与防撕裂蒙皮映射）**：通过 `tools/pipeline/build_h35_8k_rigged_alys.py` 利用 Tripo 41 骨骼权重做 LBS 姿态变换，将角色四肢精准对齐到原神基底骨骼（`tools/base_rigs/*_orig_backup.glb`），**100% 剔除原原神角色网格、100% 保留全部 8 段原神动作捕捉动画**，并注入锁骨（Clavicle）与长发背部吸附防撕裂权重稳定器。
- **第五步（8K 保留黑眼线 C2 眼眶开孔 + 自发光独立可动 3D 眼球）**：在 8K 面部贴图上精准识别虹膜/巩膜区域，保留外圈黑色眼线与睫毛，沿杏仁眼轮廓做 C2 平滑内凹开孔，并在 `+EyeBone L A02` / `+EyeBone R A02` 骨骼上挂载独立 3D 眼球网格 `SMR_StandaloneEyeball_L/R`（带 `emissiveTexture` 与 `[0.58, 0.60, 0.65]` 自发光系数，彻底解决上眼睑阴影把动漫眼白染灰的问题）。

### 2.3 三态动态头部/眼球视线追踪与声画演出标准（已实装）

- **三态视线规避恐怖谷机制**（实装于 `piata_game.gd` 与 `hd25d_benchmark_showcase.gd`）：
  1. **探索行走态**：头部与独立眼球自然平视角色正前方；
  2. **过场对话态**：在场所有角色头部（`Bip001 Head`）与左右独立眼球（`+EyeBone L/R A02`）实时平滑转向当前发言者的头部坐标；
  3. **战斗交锋态**：攻击方与受击方头部及眼球实时锁定目标头部，且**在攻击动作演出期间底部角色状态面板自动 100% 透明隐藏**，不遮挡近战连击与法术特效。
- **配音标点静音停顿标准**（实装于 `tools/pipeline/enforce_punctuation_pauses.py` 与 `audio/voice_gaze_timeline.json`）：所有中文语音对白严格执行**逗号 `400ms` 静音停顿、句号/问号/感叹号 `800ms` 静音停顿**。

## 3. 已有资源全集索引

### 3.1 我方 6 位主角三视图、Tripo3D H3.5 + 8K 云端资产与运行模型状态表

所有已公开的 Tripo3D 资产均可通过免登录元数据接口 `https://api-cn.tripo3d.com/v2/studio/project/detail/v3/<UUID>` 直接获取签名 `_meshopt.glb` 下载地址（缓存副本亦保存在 `tools/tripo_cache/`）：

| 角色 | 校准身高 | 定稿 `16:9` 三视图路径 | Tripo3D H3.5 + 8K 模型 UUID 与公开状态 | Tripo 一键绑骨状态 | 原神动作基底骨架 | 当前游戏内 `models/*.glb` 状态 |
| :--- | :---: | :--- | :--- | :--- | :--- | :--- |
| **莱娜 (Alys)** | `1.74m` | `assets/turnarounds_h35/0_alys_3view_h35.jpg` | `2a582848-ec62-4c40-a51e-244494bad15e`（已公开） | **已完成**（`is_rigged: true`） | `tools/base_rigs/alys_orig_backup.glb` | **H3.5 + 8K + 原神 8 动作 + 独立蓝宝石眼球正式版** |
| **法儿 (Rika)** | `1.66m` | `assets/turnarounds_h35/1_rika_sheertights_3view_h35.jpg`（半透明黑丝+全黑亮面皮衣定稿版） | 待用新黑丝版三视图生成并设为公开 | **待生成并绑骨** | `tools/base_rigs/rika_orig_backup.glb` | P2.0 Quad + 独立眼球过渡可玩版 |
| **鲁迪 (Chaz)** | `1.68m` | `assets/turnarounds_h35/2_chaz_3view_h35.jpg` | `0e1fa49b-a38a-4929-9df7-706ced3c01c2`（已公开，画质已核验通过） | **待点「一键绑骨」**（`is_rigged: false`） | `tools/base_rigs/chaz_orig_backup.glb` | P2.0 Quad + 独立眼球过渡可玩版 |
| **汉恩 (Hahn)** | `1.80m` | `assets/turnarounds_h35/3_hahn_scholar_3view_h35.jpg`（去重甲皮亚塔学院学者定稿版） | 待用新学者版三视图生成并设为公开（旧铁甲版已废弃） | **待生成并绑骨** | `tools/base_rigs/hahn_orig_backup.glb` | P2.0 Quad + 独立眼球过渡可玩版 |
| **斯林 (Rune)** | `1.86m` | `assets/turnarounds_h35/4_rune_3view_h35.jpg` | `b99b6b5f-ca4a-4679-9bdd-c6143d8958b7`（已公开，披风与双腿完美分离无粘连） | **待点「一键绑骨」**（`is_rigged: false`） | `tools/base_rigs/rune_orig_backup.glb` | P2.0 Quad + 独立眼球过渡可玩版 |
| **芙蕾娜 (Demi)** | `1.58m` | `assets/turnarounds_h35/5_demi_longhair_3view_h35.jpg`（及腰薄荷绿长发机娘定稿版） | `1d288b3c-252b-4b78-b3fe-d9ab56bbebaa`（已公开，及腰长发与装甲已核验通过） | **待点「一键绑骨」**（`is_rigged: false`） | `tools/base_rigs/demi_orig_backup.glb` | P2.0 Quad + 独立眼球过渡可玩版 |

已公开 Tripo3D H3.5 + 8K 模型的网页直达链接：
- 莱娜（已绑骨）：https://studio.tripo3d.com/3d-model/female-warrior-character-in-red-armor-like-outfit-with-shoulder-plates-2a582848-ec62-4c40-a51e-244494bad15e
- 鲁迪（待绑骨）：https://studio.tripo3d.com/3d-model/stylized-knight-character-wearing-red-tunic-and-white-armor-with-brown-0e1fa49b-a38a-4929-9df7-706ced3c01c2
- 斯林（待绑骨）：https://studio.tripo3d.com/3d-model/blue-haired-knight-wearing-a-dark-uniform-with-a-white-cape-and-silver-b99b6b5f-ca4a-4679-9bdd-c6143d8958b7
- 长发版芙蕾娜（待绑骨）：https://studio.tripo3d.com/3d-model/armored-humanoid-girl-in-white-and-gold-suit-with-teal-hair-1d288b3c-252b-4b78-b3fe-d9ab56bbebaa

### 3.2 仓库目录与核心资产结构

- **`project.godot` / `main.tscn` / `piata_game.gd`**：Godot 4.7.2 主工程配置与全 67 张地图、剧情状态机、商店经济、队伍编成、回合制动态隐藏 HUD 战斗及三态视线追踪核心代码。
- **`hd25d_benchmark_showcase.tscn` / `hd25d_benchmark_showcase.gd`**：砂岩神殿（行走+多角色对话视线切换）与哥特地下城（战斗锁头视线+连击隐藏 HUD）1080p 演示场景。
- **`qa_alys_h35_8k.tscn` / `qa_all6_pure_quad_and_gaze.tscn` / `record_alys_h35_8k_video.tscn`**：角色五姿态动捕抽检、微距三态眼球注视网格检验与视频录制场景。
- **`cutaway_arch.gdshader` / `tilt_shift_post.gdshader`**：HD-2.5D 建筑前景智能剖墙着色器与微缩移轴景深后处理着色器。
- **`models/`**：当前全套角色、NPC、怪物与武器 3D 模型（6 名主角 GLB + 异形母体 `igglanova.glb`、小型寄生兽 `ParasiteB.fbx`、沙地巨虫 `sandworm.glb`、自律机兵 `biomech.glb`、希德全息主机 `seed_core.glb`、萨娅/NPC `xana.glb` / `headmaster.glb` / `resident.glb`、3D 宝箱 `chest_3d.glb` 及武器 `steel_sword.glb` / `fulmen_gun.glb` / `battle_axe.glb`）。
- **`maps/` & `tex/`**：`piata_catalog.json` 与全部 67 张地图二进制几何高度/碰撞层（`m0_ha30.bin` 至 `m173_ha70.bin`），以及 `hd_1..70` 高清反照率贴图、法线贴图（`_n.png`）与 `tex/benchmark/` 材质包。
- **`story/` & `audio/` & `fonts/`**：原版漫画分镜面板（`panel_*.png`）、头像立绘（`portrait_*.png`）、主线剧本 `academy_story.json`、BGM 与技能音效（`.ogg`）、按 `400ms/800ms` 标点规则对齐的对白音频与视线时间轴 `voice_gaze_timeline.json`，以及内置开源字体 `NotoSansCJKsc-Regular.otf`。
- **`assets/turnarounds_h35/`**：全 6 名主角定稿版 `16:9` 40° A-Pose 标准三视图（含最新半透明黑丝法儿与学院学者汉恩）及高分验收截图 `docs/evidence/`。
- **`tools/pipeline/` & `tools/base_rigs/` & `tools/tripo_cache/`**：
  - `tools/pipeline/gltf_tools/simplify_h35_rigged.mjs`（支持命令行参数 `node simplify_h35_rigged.mjs <input_meshopt.glb> <output_game.glb> [targetTris]` 的通用 Meshopt 解码与保属性减面器）；
  - `tools/pipeline/build_h35_8k_rigged_alys.py`（H3.5 + 8K 蒙皮对齐、原神骨骼 1:1 权重映射、眼眶 C2 开孔与自发光独立眼球编译器，路径已全部改为相对仓库根目录自动解析）；
  - `tools/pipeline/build_all5_pure_quad_heroes.py`（通用 GLB 读写、骨骼世界矩阵求解与原神基底骨骼工具库）；
  - `tools/pipeline/enforce_punctuation_pauses.py`（语音分句静音检测与 `400ms` 逗号 / `800ms` 句号精确重排工具）；
  - `tools/pipeline/export_act2_67maps.py` & `build_hd25d_benchmark_textures.py`（全 67 张 3D 地图导出与 PBR 材质生成脚本）；
  - `tools/base_rigs/{alys,rika,chaz,hahn,rune,demi}_orig_backup.glb`（6 名角色未裁剪的原始原神骨骼与 8 段动作捕捉动画母本）；
  - `tools/tripo_cache/`（已拉取的莱娜、鲁迪、斯林、长发芙蕾娜 Tripo3D `detail/v3` JSON 回执与 3D 预览图）。

## 4. 下一步接力开发计划（Remaining Plan）

接手开发者或 AI Agent 按以下 3 步即可完成其余 5 名主角向 H3.5 + 8K 黄金标准的全面升级：

1. **Step 1 — 在 Tripo3D 网页端完成剩余 2 人生成与 5 人「一键绑骨」**：
   - 登录 `tripo3d.com`（账号 `qinjian7906`），依次导入 `assets/turnarounds_h35/1_rika_sheertights_3view_h35.jpg`（半透明黑丝版法儿）与 `assets/turnarounds_h35/3_hahn_scholar_3view_h35.jpg`（皮亚塔学院学者版汉恩），选择**「高精度模型 → 生成多视图 → H3.5 预览版 + 8K 贴图」**生成 3D 模型；
   - 对已生成的**鲁迪、斯林、长发版芙蕾娜**以及新生成的**黑丝版法儿、学者版汉恩**共 5 个模型分别点击**「一键绑骨（Auto-Rig）」**，并在「模型信息」中确认全部设为**「公开（Public）」**，记录新法儿与新汉恩的 UUID。
2. **Step 2 — 批量拉取 `_meshopt.glb`、减面至 65k 并编译原神骨骼 + 8K 独立眼球**：
   - 请求 `https://api-cn.tripo3d.com/v2/studio/project/detail/v3/<UUID>`，确认 `is_rigged: true`，从返回 JSON 的绑骨节点下载带 41 骨骼权重的签名 `*_meshopt.glb`；
   - 在 `tools/pipeline/gltf_tools/` 下执行 `npm install`，随后对 5 个角色依次执行：
     ```bash
     node tools/pipeline/gltf_tools/simplify_h35_rigged.mjs <raw_meshopt.glb> <simplified_65k.glb> 65000
     ```
   - 以 `tools/pipeline/build_h35_8k_rigged_alys.py` 为模板，按各角色身高、虹膜配色与服装防撕裂规则批量编译输出 `models/{rika,chaz,hahn,rune,demi}.glb`：
     - **法儿（`1.66m`）**：翠绿灵动猫瞳，保留黑丝腿部与全黑皮衣高光粗糙度分层；
     - **鲁迪（`1.68m`）**：清澈少年蓝瞳，短发无需长发背部吸附器；
     - **汉恩（`1.80m`）**：温和学者棕珀瞳，学院礼服下摆权重平滑过渡至 `L_Thigh` / `R_Thigh`；
     - **斯林（`1.86m`）**：冷峻冰蓝/紫晶瞳，对白色长披风启用下摆跟随大腿防穿模权重混合；
     - **芙蕾娜（`1.58m`）**：机娘青翠发光瞳，对及腰薄荷绿长发启用与莱娜一致的背部/胸椎吸附防撕裂稳定器。
3. **Step 3 — Godot 4.7.2 全 6 人实机验收与提交发布**：
   - 运行 `qa_all6_pure_quad_and_gaze.tscn` 渲染全 6 人 H3.5 + 8K 正背面阵容图与微距三态眼球注视图，逐一检查眼线完整性、双目对称度、抬臂肩甲无塌陷、迈腿裙摆/披风无撕裂；
   - 运行 `hd25d_benchmark_showcase.tscn` 与 `main.tscn` 验证过场对话视线切换、战斗锁头视线与无 HUD 遮挡演出，最后提交更新后的 `models/*.glb` 并推送到 `godot-hd25d` 分支。

## 5. 关键技术避坑备忘（Verified Gotchas）

- **Godot 4.7.2 无法直接导入 Tripo 原始 `_meshopt.glb`**：Godot 原生 glTF 导入器不支持 `EXT_meshopt_compression` 扩展，且原始网格高达 `~500 万` 面，必须先过一遍 `tools/pipeline/gltf_tools/simplify_h35_rigged.mjs` 解码并压缩至 `~65,000` 面并调用 `ext.dispose()` 清除扩展标记。
- **Tripo 41 骨骼坐标系与 Godot/原神坐标系转换公式**：Tripo 导出的绑骨 GLB 面朝 `+X`（`+Y` 向上，`-Z` 左，`+Z` 右），而 Godot 4.7.2 与原神基底骨架面朝 `-Z`（`+Y` 向上，`-X` 左，`+X` 右），顶点与骨骼坐标转换必须严格采用 `(x, y, z)_godot = (z, y - min_y, -x)_tripo * (target_height / raw_height)`。
- **独立 3D 眼球防阴影发灰与防凹陷铁律**：计算眼球球心 `Z` 坐标时切勿重复叠加 `z_shift`；修补眼眶切割边缘贴图时只将残留虹膜色像素替换为暖肤色，严禁把浅肤色眼睑边缘涂黑；左右眼眶半轴 `(rx, ry)` 与深度须做左右对称化，且眼球材质必须附带 `emissiveTexture` + `emissiveFactor: [0.58, 0.60, 0.65]`，否则上眼睑实时阴影会把眼白投成暗灰色。
- **无 GPU 云端浏览器访问 Tripo3D 限制**：无显卡的云端自动化浏览器打开 `studio.tripo3d.com/workspace/generate` 会触发 WebGL 500 报错，但访问 2D **「资产（Assets）」**列表页修改模型公开权限（`公开`）完全正常；拉取模型文件直接走 `api-cn.tripo3d.com/v2/studio/project/detail/v3/<UUID>` 最快最稳。
