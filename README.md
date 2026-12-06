# PSIV 2.5D 学院与双城原型

本仓库是41版玩法基础上的完整、可构建Unity工程。角色模型、原动作与烘焙动作、材质、Shader、高清图集、剧情/原世界素材、已编译场景和重建所需原料均随仓库提供；不依赖旁边的旧项目或作者机器目录。B型小异形原地站定，只动攻击前肢；大型Boss仍使用2D原图。界面使用随项目打包的Noto CJK字体，字体原文件、来源摘要及SIL Open Font License均在Assets/Resources/Fonts中，不再读取系统微软雅黑。

## 克隆

先安装Git和Git LFS，再执行：

```powershell
git lfs install
git clone https://github.com/ku227t-cpu/ps4_2.5d.git
cd ps4_2.5d
git lfs pull
```

PNG、FBX、GLB及中文字体通过Git LFS存储。不要只下载缺少LFS实际内容的代码指针。不要复制旧Library；Unity会重新导入。

## 构建 Windows Player

安装Unity **6000.6.7f1**及Windows构建模块，激活自己的Unity许可。正式工具链使用Python 3.12或更新版本，以及本仓库requirements.txt中的Pillow。Unity引擎、许可、Python运行时和可重新安装的软件包不放进资源仓库。

下面唯一需要填写的机器路径是你自己安装的Unity可执行文件：

```powershell
python -m pip install -r requirements.txt
$env:UNITY_EDITOR = Read-Host '输入本机 Unity.exe 的完整路径'
python -B -X utf8 Tools/test_portable_paths.py
python -B -X utf8 Tools/run_unity.py prepare --method BuildDemo.PrepareBuild --build-folder PSIV25D_complete
python -B -X utf8 Tools/run_unity.py build --method BuildDemo.Build --build-folder PSIV25D_complete
```

输出为 `Builds/PSIV25D_complete/PSIV25D.exe`。也可用 `--unity` 显式传入编辑器路径；Player检查不需要编辑器。每次用新证据标签和新构建目录，工具会拒绝覆盖旧构建。

已提供角色烘焙缓存及全部源依赖。若编辑模型、动作、Shader或Unity导入设置，导致缓存失效，先运行 `python -B -X utf8 Tools/bake_party.py --prefix rebake`，再用新的prepare/build标签准备和构建。不要删除旧缓存来掩盖指纹不匹配。

也可用Unity打开本仓库，打开 `Assets/Demo/Scenes/Academy25D.unity` 试玩；已包含该场景引用的DemoAssets与角色缓存。

## 修改场景数据后

原地图/剧情/人物帧原料位于 `SourceData/PSIV`，B型敌人的参考图与原GLB位于 `SourceData/EnemyB`。原ROM不参与构建。源码/标注改变后，先重建再准备：

```powershell
python -B -X utf8 Tools/reconstruct_scene.py build --evidence Evidence/reconstruction_new
python -B -X utf8 Tools/verify_architecture.py
python -B -X utf8 Tools/verify_story_sources.py
python -B -X utf8 Tools/run_unity.py prepare_new --method BuildDemo.PrepareBuild --build-folder PSIV25D_complete_new
python -B -X utf8 Tools/run_unity.py build_new --method BuildDemo.Build --build-folder PSIV25D_complete_new
```

路径检查拒绝目录外原料、绝对资源路径和越界链接。SourceData与Assets、Packages、ProjectSettings、Tools一起纳入输入摘要。Unity内置Shader/模块属于引擎例外。历史首次素材导入、AI生成及服装修补实验工具不属于常规构建流程；其完成产物和源角色都已包含。

## 验证与操作

```powershell
python -B -X utf8 Tools/run_unity.py check --player --build-folder PSIV25D_complete
```

WASD移动，X走跑，Tab换领队，E/Enter交互，滚轮或+/-缩放，F2切换完整墙体，F5试战，J/K/L攻击/施法/重击，F7换剑，Alt+F4退出。F6/F9只保存/读取学院回报后的有限旅程检查点，不是完整存档。

行走30°、战斗20°，原版蒙塔比亚保持像素俯视；允许自然/UI遮挡。当前可玩到学院调查、Boss及回报、原世界、玛依鲁和塞玛初访。完整规则/经济/成长/原入队、声音及复活剧情尚未完成。纹理、受光、敌人材质和近NPC重叠仍待精修；历史偶发退出卡住尚未宣布修复。构建通过不代表最终美术或用户体验通过。

当前发布验证见 `Docs/BUILD_VERIFICATION.json`。原制作来源版本为 `426e3ddd465eba733e0194e0442ce68cc3dca7f6`；历史机器保护/旧HEAD回执不作为新克隆的构建门槛。
