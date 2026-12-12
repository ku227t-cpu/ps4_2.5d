# 《梦幻之星IV HD-2.5D》剧情动画演出导演剧本与 3D 换皮底帧分镜手册（前两章全 8 场）

本手册面向 **Godot 4.7.2 3D 换皮角色实机摆位 + Gemini 10s/15s 视频制作区连续长镜头生成** 联合管线编写，覆盖从「皮亚塔学院接受委托」至「出生物工厂·希德自爆」67 张 3D 地图范围内的全部 **8 场核心漫画分镜主线剧情**。

## 一、连续长镜头叙事与 3D 换皮角色驱动规范

为彻底解决传统短切镜头的破碎感与纯文生视频的角色漂移问题，所有过场动画统一遵循以下四条导演与技术准则：

1. **严禁碎切，单镜 10～15 秒一镜到底（One Continuous Take）**：每个生成镜头只允许包含 **1 个连续机位与 1 条平滑运镜轨迹**（如 12 秒缓慢推轨、10 秒低机位跟拍、14 秒越肩微摇），绝不在单个 10～15 秒视频内部切镜；每场主线剧情由 **3～4 个 10～15 秒连续镜头**顺序拼接成 **36～52 秒**的完整叙事短片，留足人物走位、眼神停顿与呼吸余韵。

2. **Godot 3D 换皮角色与动捕底图锚定（`--export-cutscene-plates`）**：先在 Godot 4.7.2 真实 3D 地图中，摆好我方 8～8.5 头身换皮角色（莱娜、鲁迪、汉恩、法儿、斯林、芙蕾娜）的 3D 空间站位与动捕起手帧（`idle` / `walk` / `talk` / `cast` / `hurt`），一键导出无 UI 的 `1920×1080` 纯净 3D 机位底图作为参考帧，锁死服装结构、身高差、武器挂载与空间透视。

3. **视频生成层注入「微表情 + 眼神流转 + 中文对白语音 + 物理细节」**：在 3D 骨架与造型锁定的基础上，由 Gemini 10s/15s 视频模型补齐实时引擎难以硬掰的微表演——瞳孔高光与视线转移、嘴唇开合与中文角色语音对白、风吹发丝与披风布料波动、环境烟尘与光影冷暖过渡。

4. **无缝回嵌 Godot 4.7.2 原生播放器**：将每场拼好音画的 3～4 段视频合成为单个 `.ogv` 文件（`ffmpeg -i scene.mp4 -c:v libtheora -q:v 8 -c:a libvorbis story/videos/<剧情ID>.ogv`），工程内 `piata_game.gd` 已实装的 `VideoStreamPlayer` 会自动以全屏电影画幅接管播放，播完无缝交还 3D 地图控制权。

| 场次编号 | 剧情名称（对应 `ps4_rebuild` 原版数据） | 触发地图 | 镜头数 × 单镜时长 | 成片总时长 | 对应引擎剧情 ID | 
| ----- | ----- | ----- | ----- | ----- | ----- | 
| **第 1 场** | 皮亚塔院长室：地下怪物委托与莱娜谈价 (`school_dialogue`) | `Map 20` 院长室 | 3 镜（12s + 14s + 12s） | **38 秒** | `commission.ogv` | 
| **第 2 场** | 地下生物实验室：培养舱碎裂与异形母体苏醒 (`school_dialogue`) | `Map 23` 生物实验室 | 3 镜（12s + 12s + 12s） | **36 秒** | `boss_intro.ogv` | 
| **第 3 场** | 塞玛石化惨剧：广场上的霍鲁特教授石像 (`cn_37ee40_212_1`) | `Map 36` 塞玛镇广场 | 3 镜（13s + 13s + 12s） | **38 秒** | `zema_holt_petrified.ogv` | 
| **第 4 场** | 莫尔卡姆焦土重逢：白披风法师斯林现身 (`cn_384a16_3_1`) | `Map 64` 莫尔卡姆废墟 | 3 镜（13s + 14s + 13s） | **40 秒** | `molcum_rune_reunion.ogv` | 
| **第 5 场** | 库普拉湖畔学堂：汉恩与未婚妻萨娅重聚 (`cn_37ee40_235_1`) | `Map 58` 萨娅学堂 | 3 镜（12s + 12s + 12s） | **36 秒** | `krup_saya_reunion.ogv` | 
| **第 6 场** | 岩山峡谷迷宫：斯林咏唱「弗雷艾力」破岩 (`cn_384a16_38_1`) | `Map 217` 岩山峡谷东口 | 2 镜（13s + 13s） | **26 秒** | `valley_pass_flaeli.ogv` | 
| **第 7 场** | 阿尔沙林的奇迹：塞玛全镇解除石化复苏 (`cn_37ee40_213_1`) | `Map 36` 塞玛镇广场 | 3 镜（12s + 14s + 12s） | **38 秒** | `zema_holt_cured.ogv` | 
| **第 8 场** | 生物工厂终章：希德托付法儿、初见蓝天与自爆 (`cn_39ca8a_0..4_1`) | `Map 173` → `Map 36` 北口 | 4 镜（13s + 13s + 12s + 14s） | **52 秒** | `bioplant_seed_explosion.ogv` | 

## 二、重点样板详本：第 8 场《希德托付法儿 · 初见蓝天与希德自爆》（4 镜 · 共 52 秒）

本场是前两章的情感最高潮，工程已为你自动渲染出 4 张无 UI 1080p Godot 3D 换皮角色摆位底图（`plate_s8_shot1..4.png`），可直接拖入 Gemini 10s/15s 视频制作区配合以下分镜剧本逐镜生成。

### 镜头 8-1：千年孤守的托付（时长：13 秒 · 一镜到底）

* **Godot 3D 底图与机位**：`plate_s8_shot1_seed_entrust_3d.png`（`Map 173` 中枢厅，摄像机 `(34.9, 3.85, 29.2)` 斜向越过莱娜与鲁迪肩头看向 `seed_core.glb` 全息柱与法儿，`FOV 27.5`）。

* **唯一连续运镜**：13 秒极缓慢斜向推轨（Slow Diagonal Dolly-In），从五人半圆站位缓缓推近至发光青蓝全息主机「希德」与法儿的中近景，全程不切镜。

* **3D 动作与微表情眼神**：

  * 0.0s–4.5s：全息圆柱主机内部青蓝色数据流光柔和脉动；法儿站在主机前，双手轻贴胸口（`cast` 起手帧），猫耳微微垂下，蓝色眼眸带着不舍抬头望向希德主机。

  * 4.5s–9.0s：莱娜上前一步（`talk` 姿态），眼神从审视转为温和坚定，微微颔首承接托付；鲁迪在右侧放松肩膀露出友善微笑。

  * 9.0s–13.0s：法儿转过身面向莱娜与鲁迪，轻轻鞠躬，眼底泛起对未知世界的憧憬微光。

* **对白与语音指导**：

  * **希德（温和低沉、带轻微电子共鸣的慈父男声，0.8s 起）**：“法儿是我耗费千年改良而来的孩子……请把她也带上吧。”

  * **莱娜（沉稳飒爽的御姐女声，6.2s 起）**：“明白了，希德。这孩子就交给我们吧。”

  * **法儿（清澈轻柔的少女声，9.8s 起）**：“我还从来没有去过外面的世界呢……请多多关照！”

* **Gemini 15s 视频制作区可直接复制提示词**：

  > Single continuous unedited 13-second slow diagonal dolly-in shot inside a dimly lit futuristic sci-fi underground core chamber, zero camera cuts. A towering glowing cyan holographic supercomputer cylinder pulses softly with floating light particles, illuminating Rika (petite anime girl with pink shoulder-length hair, furry cat ears atop her head, blue eyes, white and silver sci-fi suit) standing before it with hands gently at her chest. Deep gentle male AI voice with subtle sci-fi resonance speaks in Mandarin Chinese: "法儿是我耗费千年改良而来的孩子……请把她也带上吧。" Rika glances up affectionately at the hologram, her cat ears twitching softly, before Alys (tall chestnut-haired female hunter in crimson long coat and silver shoulder armor) steps slightly forward with a warm resolute gaze and replies in Mandarin Chinese: "明白了，希德。这孩子就交给我们吧。" Rika turns toward Alys and Chaz (spiky blonde teenage swordsman with red headband) with bright hopeful eyes and bows slightly, speaking in Mandarin Chinese: "我还从来没有去过外面的世界呢……请多多关照！" Soft sci-fi computer hum and tender emotional JRPG synthesizer and string score.

### 镜头 8-2：走出洞口，生平第一次仰望蓝天（时长：13 秒 · 一镜到底）

* **Godot 3D 底图与机位**：`plate_s8_shot2_rika_bluesky_3d.png`（`Map 36` 北口洞穴外草地，摄像机 `(29.35, 2.35, 19.35)` 正面三分之四中景反打洞口，`FOV 25.5`）。

* **唯一连续运镜**：13 秒平缓后拉跟拍并微幅上摇（Slow Pull-Back Tracking + Gentle Upward Tilt），伴随法儿从幽暗洞口阴影一步步踏入金色阳光草地。

* **3D 动作与微表情眼神**：

  * 0.0s–5.0s：法儿从岩洞暗影中迈出两步踏上洒满阳光的绿草地，阳光扫过她的粉色发梢与猫耳绒毛；她下意识微眯双眼适应强光，随即蓝色瞳孔骤然放大，映出湛蓝天空与白云的高光。

  * 5.0s–9.5s：她的视线从高空缓缓移向脚边随风摇曳的野花，双手自然张开感受山谷微风，嘴角绽开纯粹惊喜的笑容。

  * 9.5s–13.0s：洞口后方浅景深处的鲁迪与莱娜并肩走出阴影，鲁迪看着法儿的背影与莱娜相视一笑。

* **对白与语音指导**：

  * **法儿（充满惊叹、轻盈颤动的少女声，2.2s 起）**：“这就是外面的世界啊……天空那么蓝，连鲜花都好美！”

  * **鲁迪（爽朗温和的少年声，8.8s 起）**：“一直待在工厂里面，难怪看什么都觉得新鲜呢。”

* **Gemini 15s 视频制作区可直接复制提示词**：

  > Single continuous unedited 13-second medium tracking pull-back shot outside a dark rocky cave archway opening onto a sunlit green cliffside meadow with wildflowers under a vivid blue sky, zero camera cuts. Rika (pink-haired girl with furry cat ears on top of her head in a white and silver sci-fi bodysuit) walks slowly out of the cave shadow into warm golden daylight; her eyes blink softly against the sun and then widen in pure wonder with bright sky reflections as her gaze sweeps from the blue clouds to the swaying wildflowers, speaking breathlessly in Mandarin Chinese: "这就是外面的世界啊……天空那么蓝，连鲜花都好美！" Behind her near the cave mouth, Chaz (spiky blonde swordsman with red headband and white chest armor) walks out alongside Alys (chestnut-haired hunter in crimson coat), watches Rika with a gentle smile, and says warmly in Mandarin Chinese: "一直待在工厂里面，难怪看什么都觉得新鲜呢。" Gentle mountain breeze blowing hair and wildflowers, birdsong, and serene JRPG flute and piano melody.

### 镜头 8-3：希德的决意与山崖轰鸣自爆（时长：12 秒 · 一镜到底）

* **Godot 3D 底图与机位**：`plate_s8_shot3_explosion_wide_3d.png`（`Map 36` 远景反打北侧山崖与生物工厂金属门，`FOV 29.5`）。

* **唯一连续运镜**：12 秒广角越肩稳拍，在第 3.5 秒爆炸冲出山崖瞬间加入真实重低音摄影机震动（Handheld Shockwave Shake），随后缓慢上摇追随腾空而起的火焰等离子蘑菇云。

* **3D 动作与微表情眼神**：

  * 0.0s–3.5s：山崖深处隐约传来希德最后一句空灵心声独白；草地上的五人原本正准备转身向南离开。

  * 3.5s–8.0s：伴随沉闷的地底轰鸣，远方崖壁上的生物工厂入口猛然喷涌出炽烈橙红烈焰与青蓝色 AI 核心等离子光柱，碎石与浓烟冲天而起！气浪吹得整片草地野花剧烈伏倒，五人同时猛然回头（`hurt` 惊愕受震姿态）。

  * 8.0s–12.0s：火光映红了鲁迪震惊的侧脸，法儿双腿微晃、双手捂唇失声痛呼。

* **对白与语音指导**：

  * **希德（画外音混响、平静释然，0.4s 起）**：“千年的研究成果已经送到世上了……法儿，祝你幸福……”

  * **鲁迪（震惊急促，4.8s 起）**：“啊……大爆炸！？”

  * **法儿（撕心裂肺的哭腔惊呼，8.2s 起）**：“希德——！！”

* **Gemini 15s 视频制作区可直接复制提示词**：

  > Single continuous unedited 12-second wide cinematic over-the-shoulder shot facing a futuristic metallic Bio-Plant gate embedded in a rocky desert canyon cliff under a blue sky, zero camera cuts. In the foreground meadow stand Rika, Alys, Chaz, Hahn, and Rune seen from three-quarter back view. A gentle echoing male AI voiceover whispers in Mandarin Chinese: "法儿，祝你幸福……" Suddenly at second 3.5, the cliffside Bio-Plant gate erupts in a colossal fiery orange and glowing cyan plasma self-destruct explosion with subtle camera shake, billowing dark smoke, and flying rock debris; shockwave wind flattens the grass and whips everyone's hair and cloaks backward as all five spin around toward the cliff. Chaz shouts in shock in Mandarin Chinese: "啊……大爆炸！？" and Rika stumbles half a step forward reaching out her hand, crying out in Mandarin Chinese: "希德——！！" Thunderous explosion boom, roaring fire and wind, dramatic orchestral brass swell.

### 镜头 8-4：不要回头——继承意志的启程（时长：14 秒 · 一镜到底）

* **Godot 3D 底图与机位**：`plate_s8_shot4_alys_rika_resolve_3d.png`（莱娜、法儿、鲁迪三人近景特写，背景虚化处仍有微弱火光与飘散余烬，`FOV 23.5`）。

* **唯一连续运镜**：14 秒近景缓慢推轨环绕（Slow Intimate Arc Dolly-In），从三人中近景柔和推至法儿与莱娜的双人面部特写，不切镜。

* **3D 动作与微表情眼神**：

  * 0.0s–4.5s：法儿眼角含泪望着远方火光，肩膀微微颤抖；莱娜走到她身侧，抬起右手稳稳按在法儿肩头，力道温柔却不容置疑。

  * 4.5s–9.5s：法儿怔怔侧头望向莱娜；莱娜低头直视法儿的双眼，神情肃穆而温暖，长发与红色大衣在余波微风中轻拂。鲁迪在一旁握紧腰间剑柄，用坚定的眼神向法儿点头。

  * 9.5s–14.0s：法儿深吸一口气，抬手拭去眼角泪光，原本悲伤颤抖的蓝色瞳孔重新凝聚起坚毅光芒，重重点头转身面向前方阳光大道。

* **对白与语音指导**：

  * **莱娜（低沉有力、饱含温暖与决断，1.8s 起）**：“法儿，你已经继承了希德的意志……不要再往后看了！”

  * **法儿（吸气停顿 1 秒后，带着泪音却无比坚定，9.6s 起）**：“……是！！”

* **Gemini 15s 视频制作区可直接复制提示词**：

  > Single continuous unedited 14-second emotional close-medium slow dolly-in shot on a sunlit cliffside meadow with warm orange explosion glow and floating embers softly blurred in the distant canyon background, zero camera cuts. Rika (pink-haired girl with furry cat ears in white-silver suit) trembles with tear-filled blue eyes looking back toward the distant fire until Alys (tall chestnut-haired hunter in crimson coat and silver shoulder armor) places a firm, reassuring hand on Rika's shoulder, looking directly into Rika's eyes with calm strength and speaking in Mandarin Chinese: "法儿，你已经继承了希德的意志……不要再往后看了！" Beside them, Chaz (spiky blonde swordsman with red headband) grips his sword hilt and nods encouragingly. Rika looks up at Alys, breathes in deeply as wind blows her pink hair across her cheek, wipes away her tears as her eyes shift from grief to fierce determination, and answers clearly in Mandarin Chinese: "……是！！" Emotional JRPG solo cello rising into heroic orchestral strings and wind ambience.

## 三、前两章其余 7 场主线剧情动画分镜剧本（每镜 ≤15 秒）

### 第 1 场《皮亚塔院长室：地下怪物委托与莱娜谈价》（3 镜 · 共 38 秒）

1. **镜头 1-1（12 秒 · 缓慢推轨中景）**：`Map 20` 院长办公桌前，年迈院长双手紧握在胸前焦急踱步，向桌前抱胸而立的莱娜与少年鲁迪诉苦；院长声音发颤说：“学院地下室突然涌出了大批怪物……再这样下去学生们就危险了！”鲁迪好奇探头，莱娜微微挑眉打量院长。

2. **镜头 1-2（14 秒 · 越肩双人近景微摇）**：镜头越过院长肩膀对准莱娜与鲁迪；莱娜嘴角勾起一抹精明自信的猎人微笑，伸出一根手指晃了晃：“调查可以，不过危险津贴得按这个数算。”院长擦汗连连点头答应，一旁的鲁迪瞪大眼睛侧头小声吐槽：“大姐，你也太狠了吧……”莱娜斜睨鲁迪一眼，鲁迪立刻闭嘴站直。

3. **镜头 1-3（12 秒 · 跟拍转身中景）**：莱娜潇洒转身披风微扬迈向门口，抬手招呼：“走吧鲁迪，先去一楼找那个叫汉恩的助手问清底细！”鲁迪精神一振按住剑柄快步跟上，阳光从高窗洒落在两人背影上。

### 第 2 场《地下生物实验室：培养舱碎裂与异形母体苏醒》（3 镜 · 共 36 秒）

1. **镜头 2-1（12 秒 · 低机位前推跟拍）**：`Map 23` 幽暗碧绿的生物实验室走廊，破碎玻璃培养舱流淌着荧光绿液；汉恩举着记录板惊恐后退半步：“怎么可能……这些生化容器竟然是从内部被撞破的！”莱娜与鲁迪左右警戒缓步推进。

2. **镜头 2-2（12 秒 · 仰拍缓慢上摇）**：深处主培养槽猛然爆裂出墨绿雾气，4.5 万面真 3D 异形母体「伊格拉诺瓦」（深紫生物甲壳与发光青绿毒囊）踏碎玻璃沉重落地，张开巨颚发出粘稠震耳的咆哮，两只扎纳虫从两侧暗影爬出稳稳伏地。

3. **镜头 2-3（12 秒 · 侧面横移战前特写）**：气浪吹动三人衣摆；汉恩咽了口唾沫仍鼓起勇气抬起右手凝聚冰蓝微光，鲁迪拔出钢制阔剑横于身前，莱娜冷笑一声反手抽出双回旋镖：“正好，把委托金一次性赚回来——上吧！”无缝切入 3D Boss 战。

### 第 3 场《塞玛石化惨剧：广场上的霍鲁特教授石像》（3 镜 · 共 38 秒）

1. **镜头 3-1（13 秒 · 跟拍横摇广角）**：`Map 36` 塞玛镇死寂无声，灰白石化的村民雕像凝固在逃跑瞬间；汉恩冲进广场中央，扑跪在保持惊呼姿态的霍鲁特教授石像前，颤抖着双手触碰冰冷岩石：“教授！！霍鲁特教授！怎么连您也变成石头了……”

2. **镜头 3-2（13 秒 · 越肩特写慢推）**：莱娜俯身仔细检视石像肩头缠绕的暗紫瘴气微粒，神色凝重地起身看向鲁迪与汉恩：“这不是普通魔法，是某种强力石化毒素……唯有托诺埃地下出产的秘药‘阿尔沙林’能解开。”

3. **镜头 3-3（12 秒 · 正面三人中景）**：汉恩咬牙站起身握紧双拳：“托诺埃在东南方山谷对面，我一定要救醒教授！”鲁迪拍了拍汉恩肩膀：“我们先往南去莫尔卡姆打听进山的路，走！”三人转身迎着沙漠风沙奔出塞玛南门。

### 第 4 场《莫尔卡姆焦土重逢：白披风法师斯林现身》（3 镜 · 共 40 秒）

1. **镜头 4-1（13 秒 · 废墟横移慢推）**：`Map 64` 莫尔卡姆村断壁残垣冒着黑烟，火星在风中飘散；鲁迪看着满目疮痍的蒙塔比亚人村落咬紧牙关：“又是那个叫杰奥的家伙干的吗……太可恶了！”

2. **镜头 4-2（14 秒 · 逆风低机位慢推）**：焦土高处一道修长白色宽披风背影迎风伫立；来人缓缓转过身，青蓝碎发与左肩麻花辫在热风中扬起，斯林嘴角带着玩味笑意看向莱娜：“好久不见啊，莱娜——还是老样子带着小鬼头到处跑？”

3. **镜头 4-3（13 秒 · 三人对手戏中近景）**：鲁迪炸毛上前一步指着斯林：“你说谁是小鬼头？！”莱娜抬手拦住鲁迪，眼底闪过熟稔笑意：“正好缺个识路的向导。我们要去托诺埃找阿尔沙林，算你一个？”斯林轻抖白披风握住法杖：“哼，顺路而已，跟紧了。”

### 第 5 场《库普拉湖畔学堂：汉恩与未婚妻萨娅重聚》（3 镜 · 共 36 秒）

1. **镜头 5-1（12 秒 · 室内暖光推轨）**：`Map 58` 木质学堂内暖阳斜照，年轻女教师萨娅刚送走排队的孩子，抬手拭去额角细汗，听见脚步声抬头望向门口，眼眸瞬间亮起惊喜光芒：“汉恩？！你怎么会回来库普拉？”

2. **镜头 5-2（12 秒 · 双人柔光近景）**：汉恩原本一路紧绷的神情彻底柔和下来，快步走到讲台前握住萨娅的手，声音温柔却认真：“霍鲁特教授在塞玛遇险被石化了，我要和莱娜他们赶去托诺埃取解药。”莱娜与鲁迪在门边抱胸含笑旁观，绝不抢戏。

3. **镜头 5-3（12 秒 · 门口回眸中景）**：萨娅反握住汉恩的手替他理好衣领，温柔微笑点头：“放心去吧，学堂有我守着，平安回来。”汉恩重重点头，转身与伙伴汇合踏上东北岩山之路。

### 第 6 场《岩山峡谷迷宫：斯林咏唱「弗雷艾力」破岩》（2 镜 · 共 26 秒）

1. **镜头 6-1（13 秒 · 仰拍推近特写）**：`Map 217` 峡谷出口被巨大赤褐岩块死死堵住；鲁迪试着推了推纹丝不动，斯林轻笑一声推开鲁迪走上前：“闪开点，别把眉毛烧焦了。”他单手高举法杖，杖尖原地汇聚起高速旋转的炽白火球（严格遵循原地聚球不乱射规范），白色宽披风被魔力气流猛烈吹拂。

2. **镜头 6-2（13 秒 · 广角震屏至烟散）**：斯林沉声低喝：“爆炎——弗雷艾力！”巨岩中心直接轰然炸裂出赤红火柱，碎石飞溅烟尘弥漫；烟雾随山风散去，前方豁然露出通往托诺埃绿洲的阳光山道，鲁迪目瞪口呆，斯林淡定收杖率先迈步走出峡谷。

### 第 7 场《阿尔沙林的奇迹：塞玛全镇解除石化复苏》（3 镜 · 共 38 秒）

1. **镜头 7-1（12 秒 · 矿洞宝箱至塞玛衔接推轨）**：`Map 36` 塞玛广场阳光下，汉恩双手捧着从托诺埃钛矿洞带回的翠绿发光秘药瓶「阿尔沙林」，拔开瓶塞将 shimmering 翠绿光雾洒向霍鲁特教授石像：“拜托了……一定要有效啊！”

2. **镜头 7-2（14 秒 · 特写慢推微表情苏醒）**：翠绿星芒顺着石像表面蔓延，粗糙灰岩纹理如冰雪消融般褪去，重新浮现出温润肤色与银白胡须；霍鲁特教授眼睫微颤，猛地深吸一口气睁开双眼，迷茫眨眼后看清眼前的汉恩：“汉恩……？我刚才、不是看到怪物冲进镇子……”

3. **镜头 7-3（12 秒 · 广场摇镜全景）**：随着清风拂过广场，周围石化的村民接连恢复血色活动手脚欢呼相拥；霍鲁特教授神色一凛指向北方山崖：“不好！怪物是从北边‘生命之谷’深处的古代遗迹涌出来的！”北桥路障应声开启。

## 四、一键导出 3D 底图与实装操作速查

1. **导出无 UI 1080p 3D 换皮角色摆位底图**：
   在 Godot 4.7.2 工程根目录执行 `--export-cutscene-plates` 参数，引擎会自动隐藏全部顶部横幅、对话框与调试文字，渲染输出纯净 1080p 3D 角色动作底图。

2. **在 Gemini 视频制作区逐镜生成（10s / 15s）**：
   上传对应镜头的 3D 摆位底图（或锁定角色三视图），粘贴上方单镜头提示词，生成无切镜的 10～15 秒带语音微表情片段。

3. **拼接并放入游戏自动播放**：
   将同一场的 3～4 个镜头按顺序无损拼接并转为 `.ogv` 放入 `story/videos/` 目录，无需修改任何代码，游戏走到该剧情节点时即自动触发全屏电影演出。