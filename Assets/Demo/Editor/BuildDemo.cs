using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Animations;
using UnityEngine.Playables;
using UnityEngine.Rendering;
using PSIV25D;
using Object=UnityEngine.Object;
using Motion=PSIV25D.Motion;

public static class BuildDemo
{
    [Serializable] class SourceMotion{public string name,asset;}
    [Serializable] class Gait{public float duration,metres;public float[] phaseDistance;}
    [Serializable] class Gaits{public Gait walk,run;}
    [Serializable] class SourceActor{public string id,label,prefab;public SourceMotion[] motions;public Gaits gaits;public float sourceHeight;}
    [Serializable] class Sources{public SourceActor[] actors;}
    [Serializable] class HdCatalog{public string[] atlases;}
    [Serializable] class WorldFrames{public float[] frameSeconds;public Vector2[] offsets;}
    [Serializable] class ActorReceipt{public bool ok;public string id,sourceFingerprint,outputsFingerprint;public int motions,baked,bones,renderers,morphs;public float floorLift;}
    static string OutputFingerprint(string folder)
    {
        using(var sha=System.Security.Cryptography.SHA256.Create())
        {
            var entries=Directory.GetFiles(folder,"*",SearchOption.AllDirectories).Where(p=>p.EndsWith(".anim")||p.EndsWith(".asset")||p.EndsWith(".prefab")||p.EndsWith(".anim.meta")||p.EndsWith(".asset.meta")||p.EndsWith(".prefab.meta")).OrderBy(p=>p).Select(p=>Path.GetRelativePath(folder,p)+BitConverter.ToString(sha.ComputeHash(File.ReadAllBytes(p))));
            return BitConverter.ToString(sha.ComputeHash(System.Text.Encoding.UTF8.GetBytes(string.Join("\n",entries))));
        }
    }
    static SourceActor ActorSource(string id)
    {
        var source=Source().actors.FirstOrDefault(a=>a.id==id);if(source!=null)return source;
        Check(id=="headmaster"||id=="resident","Unknown actor "+id);string kind=id=="headmaster"?"Headmaster":"Resident";
        return new SourceActor{id=id,label=id=="headmaster"?"院长":"学生",prefab=$"Assets/AcademySlice/Npcs/{kind}/{kind}.prefab",motions=new[]{new SourceMotion{name="idle",asset=$"Assets/AcademySlice/Npcs/{kind}/Motions/Idle.anim"},new SourceMotion{name="talk",asset=$"Assets/AcademySlice/Npcs/{kind}/Motions/Talk.anim"}}};
    }
    static Actor BakedActor(string id)
    {
        string fingerprint=BakeFingerprint(ActorSource(id)),folder=Generated+"/"+id+"/Bakes/"+fingerprint;
        Check(File.Exists(folder+"/receipt.json"),"Missing or stale actor bake; run Tools/bake_party.py: "+id);
        var receipt=JsonUtility.FromJson<ActorReceipt>(File.ReadAllText(folder+"/receipt.json"));
        Check(receipt.ok&&receipt.sourceFingerprint==fingerprint&&receipt.outputsFingerprint==OutputFingerprint(folder),"Actor cache outputs changed: "+id);
        var holder=AssetDatabase.LoadAssetAtPath<DemoAssets>(folder+"/Actor.asset");Check(holder&&holder.party!=null&&holder.party.Length==1,"Invalid cached actor holder: "+id);
        var actor=holder.party[0];Check(actor.id==id&&actor.prefab&&actor.motions!=null&&actor.motions.All(m=>m.clip),"Cached actor references are missing: "+id);return actor;
    }
    static string BakeRecipe()
    {
        string code=File.ReadAllText("Assets/Demo/Editor/BuildDemo.cs");
        int first=code.IndexOf("\n    sealed class Sampler",StringComparison.Ordinal),last=code.IndexOf("\n    public static void PrepareBuild",StringComparison.Ordinal);
        Check(first>=0&&last>first+1000,"Cannot locate the actual bake implementation");return code.Substring(first,last-first);
    }
    static string BakeFingerprint(SourceActor source,string recipe=null)
    {
        string inputs=JsonUtility.ToJson(source)+(recipe??BakeRecipe());
        foreach(string path in new[]{source.prefab}.Concat(source.motions.Select(m=>m.asset)).Distinct().OrderBy(p=>p))inputs+=path+AssetDatabase.GetAssetDependencyHash(path);
        using(var sha=System.Security.Cryptography.SHA256.Create())return BitConverter.ToString(sha.ComputeHash(System.Text.Encoding.UTF8.GetBytes(inputs))).Replace("-","").ToLowerInvariant();
    }
    const string Generated="Assets/Demo/Generated";
    static string Arg(string key)
    {var args=Environment.GetCommandLineArgs();int i=Array.IndexOf(args,key);return i>=0&&i+1<args.Length?args[i+1]:"";}
    static void Check(bool value,string message){if(!value)throw new InvalidDataException(message);}
    static void Guard(){Check(File.Exists(Path.Combine(Application.dataPath,"Demo/Source/actors.json")),"Open the PSIV project containing Assets/Demo/Source/actors.json");}
    [Serializable] class DependencyReceipt{public bool ok;public string[] files;}
    static void CheckDependencies(string scene)
    {
        var sources=new[]{"alys","chaz","rika","rune","demi","headmaster","resident"}.Select(ActorSource).ToArray();
        const string fontPath="Assets/Resources/Fonts/NotoSansCJKsc-Regular.otf";
        var font=AssetDatabase.LoadAssetAtPath<Font>(fontPath);
        Check(font&&font.HasCharacter('学')&&font.HasCharacter('院'),"Bundled CJK font must contain the UI glyphs");
        var seeds=sources.SelectMany(s=>new[]{s.prefab}.Concat(s.motions.Select(m=>m.asset))).Append(scene).Append(fontPath).ToArray();
        var files=AssetDatabase.GetDependencies(seeds,true);
        foreach(string path in files)
        {
            if(path=="Resources/unity_builtin_extra"||path=="Library/unity default resources")continue;
            Check(path.StartsWith("Assets/",StringComparison.Ordinal)&&File.Exists(path),"Missing or external project asset: "+path);
        }
        SaveReceipt("dependencies.json",new DependencyReceipt{ok=true,files=files});
    }
    static Sources Source()=>JsonUtility.FromJson<Sources>(File.ReadAllText("Assets/Demo/Source/actors.json"));
    static void SaveReceipt(string name,object data){string folder=Arg("--evidence");Directory.CreateDirectory(folder);File.WriteAllText(Path.Combine(folder,name),JsonUtility.ToJson(data,true));}
    public static void Configure()
    {
        try
        {
            Guard();PlayerSettings.companyName="PSIV Prototype";PlayerSettings.productName="PSIV 2.5D Academy";
            PlayerSettings.defaultScreenWidth=1600;PlayerSettings.defaultScreenHeight=900;PlayerSettings.fullScreenMode=FullScreenMode.Windowed;PlayerSettings.resizableWindow=true;PlayerSettings.runInBackground=true;
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.StandaloneWindows64,false);PlayerSettings.SetGraphicsAPIs(BuildTarget.StandaloneWindows64,new[]{GraphicsDeviceType.Direct3D11});
            PlayerSettings.colorSpace=ColorSpace.Linear;QualitySettings.antiAliasing=4;
            foreach(string path in AssetDatabase.GetAllAssetPaths().Where(p=>p.StartsWith("Assets/Demo/Source/")&&p.EndsWith(".png")))
            {
                var importer=(TextureImporter)AssetImporter.GetAtPath(path);importer.textureType=TextureImporterType.Default;importer.sRGBTexture=true;importer.alphaSource=TextureImporterAlphaSource.FromInput;importer.alphaIsTransparency=true;importer.filterMode=path.EndsWith("enemy_hd.png")?FilterMode.Bilinear:FilterMode.Point;importer.mipmapEnabled=false;importer.npotScale=TextureImporterNPOTScale.None;importer.textureCompression=TextureImporterCompression.Uncompressed;importer.maxTextureSize=2048;importer.SaveAndReimport();
            }
            // Authoring files keep 8K; this display trial uses a derived 4K import.
            foreach(string path in AssetDatabase.GetAllAssetPaths().Where(p=>p.StartsWith("Assets/RenderActors/Final/")&&p.EndsWith(".png")))
            {
                var importer=(TextureImporter)AssetImporter.GetAtPath(path);importer.maxTextureSize=4096;importer.textureCompression=TextureImporterCompression.CompressedHQ;importer.SaveAndReimport();
            }
            Directory.CreateDirectory(Generated);AssetDatabase.Refresh();AssetDatabase.SaveAssets();SaveReceipt("configure.json",new ActorReceipt{ok=true,id="configuration"});EditorApplication.Exit(0);
        }
        catch(Exception e){Debug.LogException(e);EditorApplication.Exit(1);}
    }
    sealed class Sampler:IDisposable
    {
        PlayableGraph graph;AnimationClipPlayable playable;
        public Sampler(Animator animator,AnimationClip clip)
        {animator.Rebind();animator.applyRootMotion=false;graph=PlayableGraph.Create("Native full body bake");graph.SetTimeUpdateMode(DirectorUpdateMode.Manual);playable=AnimationClipPlayable.Create(graph,clip);playable.SetApplyFootIK(false);playable.SetApplyPlayableIK(false);AnimationPlayableOutput.Create(graph,"Original skeleton",animator).SetSourcePlayable(playable);graph.Play();}
        public void At(float t){playable.SetTime(t);graph.Evaluate(0);}
        public void Dispose(){graph.Destroy();}
    }
    public static void BakeActor()
    {
        try
        {
            Guard();string id=Arg("--actor");var source=ActorSource(id);
            string fingerprint=BakeFingerprint(source),folder=Generated+"/"+id;
            string cache=folder+"/Bakes/"+fingerprint;
            if(File.Exists(cache+"/receipt.json"))
            {
                var previous=JsonUtility.FromJson<ActorReceipt>(File.ReadAllText(cache+"/receipt.json"));
                if(previous.ok&&previous.sourceFingerprint==fingerprint&&File.Exists(cache+"/Actor.asset")&&File.Exists(cache+"/Model.prefab")&&previous.outputsFingerprint==OutputFingerprint(cache))
                {SaveReceipt("actor.json",previous);EditorApplication.Exit(0);return;}
            }
            Check(!Directory.Exists(cache),"Incomplete or modified bake cache preserved; inspect before rebuilding: "+cache);
            folder=cache;Directory.CreateDirectory(folder+"/Motions");AssetDatabase.Refresh();
            EditorSceneManager.NewScene(NewSceneSetup.EmptyScene,NewSceneMode.Single);
            var model=Object.Instantiate(AssetDatabase.LoadAssetAtPath<GameObject>(source.prefab));Check(model,"Model absent "+source.prefab);
            foreach(var t in model.GetComponentsInChildren<Transform>(true))GameObjectUtility.RemoveMonoBehavioursWithMissingScript(t.gameObject);
            model.transform.SetPositionAndRotation(Vector3.zero,Quaternion.identity);model.transform.localScale=Vector3.one;
            var animator=model.GetComponentInChildren<Animator>();Check(animator&&animator.avatar&&animator.avatar.isValid,"Original Avatar required");animator.cullingMode=AnimatorCullingMode.AlwaysAnimate;
            foreach(var skin in model.GetComponentsInChildren<SkinnedMeshRenderer>(true))skin.updateWhenOffscreen=true;
            var idle=AssetDatabase.LoadAssetAtPath<AnimationClip>(source.motions.First(m=>m.name=="idle").asset);
            using(var sampler=new Sampler(animator,idle))sampler.At(0);
            float floor=Floor(model);var motions=new List<Motion>();int baked=0;
            foreach(var motion in source.motions)
            {
                var clip=AssetDatabase.LoadAssetAtPath<AnimationClip>(motion.asset);Check(clip,"Motion absent "+motion.asset);
                if(!clip.legacy){clip=Bake(model,animator,clip,folder+"/Motions/"+motion.name+".anim");baked++;}
                motions.Add(new Motion{id=motion.name,clip=clip});
            }
            using(var sampler=new Sampler(animator,idle))sampler.At(0);
            animator.runtimeAnimatorController=null;
            string cleanPrefab=folder+"/Model.prefab";Check(PrefabUtility.SaveAsPrefabAsset(model,cleanPrefab),"Clean prefab save failed");
            var actor=new Actor{id=id,label=source.label,prefab=AssetDatabase.LoadAssetAtPath<GameObject>(cleanPrefab),motions=motions.ToArray(),floorLift=-floor,sourceHeight=source.sourceHeight,
                walkDistance=source.gaits?.walk.metres??0,runDistance=source.gaits?.run.metres??0,walkPhase=source.gaits?.walk.phaseDistance,runPhase=source.gaits?.run.phaseDistance};
            var holder=ScriptableObject.CreateInstance<DemoAssets>();holder.party=new[]{actor};AssetDatabase.CreateAsset(holder,folder+"/Actor.asset");
            var receipt=new ActorReceipt{ok=true,id=id,motions=motions.Count,baked=baked,bones=model.GetComponentsInChildren<Transform>(true).Length,renderers=model.GetComponentsInChildren<SkinnedMeshRenderer>(true).Length,morphs=model.GetComponentsInChildren<SkinnedMeshRenderer>(true).Sum(r=>r.sharedMesh.blendShapeCount),floorLift=-floor};
            AssetDatabase.SaveAssets();receipt.sourceFingerprint=fingerprint;receipt.outputsFingerprint=OutputFingerprint(folder);
            File.WriteAllText(folder+"/receipt.json",JsonUtility.ToJson(receipt,true));
            SaveReceipt("actor.json",receipt);Object.DestroyImmediate(model);EditorApplication.Exit(0);
        }
        catch(Exception e){Debug.LogException(e);EditorApplication.Exit(1);}
    }
    static float Floor(GameObject model)
    {
        float min=float.PositiveInfinity;
        foreach(var skin in model.GetComponentsInChildren<SkinnedMeshRenderer>().Where(r=>r.enabled&&r.gameObject.activeInHierarchy))
        {
            var mesh=new Mesh();skin.BakeMesh(mesh,true);foreach(var v in mesh.vertices)min=Mathf.Min(min,skin.transform.TransformPoint(v).y);Object.DestroyImmediate(mesh);
        }
        Check(!float.IsInfinity(min)&&Mathf.Abs(min)<2,"Invalid native floor");return min;
    }
    static AnimationClip Bake(GameObject model,Animator animator,AnimationClip source,string path)
    {
        Check(!File.Exists(path),"Do not reuse an unverified animation by filename: "+path);
        var transforms=model.GetComponentsInChildren<Transform>(true).Where(t=>t!=model.transform).GroupBy(t=>AnimationUtility.CalculateTransformPath(t,model.transform)).Where(g=>g.Count()==1).Select(g=>g.Single()).ToArray();
        var paths=transforms.Select(t=>AnimationUtility.CalculateTransformPath(t,model.transform)).ToArray();
        var shapes=model.GetComponentsInChildren<SkinnedMeshRenderer>(true).SelectMany(r=>Enumerable.Range(0,r.sharedMesh.blendShapeCount).Select(i=>(renderer:r,index:i,path:AnimationUtility.CalculateTransformPath(r.transform,model.transform),name:"blendShape."+r.sharedMesh.GetBlendShapeName(i)))).ToArray();
        var settings=AnimationUtility.GetAnimationClipSettings(source);float duration=settings.stopTime-settings.startTime;int count=Mathf.RoundToInt(duration*30)+1;
        Check(duration>0&&duration<30,"Unexpected motion duration");var values=new float[count][];
        using(var sample=new Sampler(animator,source))for(int f=0;f<count;f++)
        {
            sample.At(duration*f/(count-1));var row=new List<float>();
            foreach(var t in transforms){var p=t.localPosition;var q=t.localRotation;var s=t.localScale;row.AddRange(new[]{p.x,p.y,p.z,q.x,q.y,q.z,q.w,s.x,s.y,s.z,t.gameObject.activeSelf?1f:0f});}
            foreach(var shape in shapes)row.Add(shape.renderer.GetBlendShapeWeight(shape.index));values[f]=row.ToArray();Check(values[f].All(v=>!float.IsNaN(v)&&!float.IsInfinity(v)),"Invalid native pose");
        }
        var clip=new AnimationClip{name=source.name+"_NativeBones",legacy=true,frameRate=30};var bindings=new List<EditorCurveBinding>();var curves=new List<AnimationCurve>();
        void Curve(int column,string target,Type type,string property)
        {
            bool constant=values.All(v=>Mathf.Abs(v[column]-values[0][column])<.0000001f);
            var keys=constant?new[]{new Keyframe(0,values[0][column]),new Keyframe(duration,values[0][column])}:Enumerable.Range(0,count).Select(i=>new Keyframe(duration*i/(count-1),values[i][column])).ToArray();
            var curve=new AnimationCurve(keys);for(int k=0;k<keys.Length;k++){AnimationUtility.SetKeyLeftTangentMode(curve,k,AnimationUtility.TangentMode.Linear);AnimationUtility.SetKeyRightTangentMode(curve,k,AnimationUtility.TangentMode.Linear);}
            bindings.Add(EditorCurveBinding.FloatCurve(target,type,property));curves.Add(curve);
        }
        string[] properties={"m_LocalPosition.x","m_LocalPosition.y","m_LocalPosition.z","m_LocalRotation.x","m_LocalRotation.y","m_LocalRotation.z","m_LocalRotation.w","m_LocalScale.x","m_LocalScale.y","m_LocalScale.z","m_IsActive"};
        for(int i=0;i<transforms.Length;i++)for(int c=0;c<11;c++)Curve(i*11+c,paths[i],c==10?typeof(GameObject):typeof(Transform),properties[c]);
        for(int i=0;i<shapes.Length;i++)Curve(transforms.Length*11+i,shapes[i].path,typeof(SkinnedMeshRenderer),shapes[i].name);
        AnimationUtility.SetEditorCurves(clip,bindings.ToArray(),curves.ToArray());clip.EnsureQuaternionContinuity();AssetDatabase.CreateAsset(clip,path);AssetDatabase.SaveAssets();
        var copy=Object.Instantiate(model);foreach(var a in copy.GetComponentsInChildren<Animator>(true))Object.DestroyImmediate(a);
        foreach(int f in new[]{0,count/2,count-1})
        {
            clip.SampleAnimation(copy,duration*f/(count-1));
            for(int i=0;i<paths.Length;i++)
            {
                var t=copy.transform.Find(paths[i]);int c=i*11;var p=new Vector3(values[f][c],values[f][c+1],values[f][c+2]);var q=new Quaternion(values[f][c+3],values[f][c+4],values[f][c+5],values[f][c+6]);
                Check(Vector3.Distance(p,t.localPosition)<.0001f&&Quaternion.Angle(q,t.localRotation)<.12f,"Baked native pose mismatch "+source.name+"/"+paths[i]);
            }
        }
        Object.DestroyImmediate(copy);return clip;
    }
    public static void PrepareBuild(){BuildPlayer(false);}
    public static void Build(){BuildPlayer(true);}
    [Serializable] class CacheContractReceipt{public bool ok,sourceChangeDetected,recipeChangeDetected,metaChangeDetected;public int recipeCharacters;}
    static void ValidateCacheContracts()
    {
        var source=ActorSource("alys");string before=BakeFingerprint(source),recipe=BakeRecipe();source.sourceHeight+=.001f;
        bool sourceChanged=BakeFingerprint(source)!=before;source=ActorSource("alys");
        string changed=recipe.Replace("duration*30","duration*31");bool recipeChanged=changed!=recipe&&BakeFingerprint(source,changed)!=before;
        string folder=Path.Combine(Arg("--evidence"),"cache_contract_fixture");Directory.CreateDirectory(folder);
        File.WriteAllText(Path.Combine(folder,"clip.anim"),"synthetic animation bytes");File.WriteAllText(Path.Combine(folder,"clip.anim.meta"),"before");
        string original=OutputFingerprint(folder);File.WriteAllText(Path.Combine(folder,"clip.anim.meta"),"after");bool metaChanged=OutputFingerprint(folder)!=original;
        SaveReceipt("cache_contracts.json",new CacheContractReceipt{ok=sourceChanged&&recipeChanged&&metaChanged,sourceChangeDetected=sourceChanged,recipeChangeDetected=recipeChanged,metaChangeDetected=metaChanged,recipeCharacters=recipe.Length});
        Check(sourceChanged&&recipeChanged&&metaChanged,"Bake cache invalidation contract failed");
    }
    static void BuildPlayer(bool build)
    {
        try
        {
            Guard();ValidateCacheContracts();var data=ScriptableObject.CreateInstance<DemoAssets>();
            data.party=new[]{"alys","chaz","rika","rune","demi"}.Select(BakedActor).ToArray();
            data.npcs=new[]{"headmaster","resident"}.Select(BakedActor).ToArray();
            data.story=JsonUtility.FromJson<StoryCatalog>(File.ReadAllText("Assets/Demo/Source/academy_story.json"));
            foreach(string path in AssetDatabase.GetAllAssetPaths().Where(p=>p.StartsWith("Assets/Demo/Source/Story/")&&p.EndsWith(".png")))
            {
                var importer=(TextureImporter)AssetImporter.GetAtPath(path);Check(importer,"Missing story image "+path);
                importer.alphaIsTransparency=true;importer.npotScale=TextureImporterNPOTScale.None;importer.mipmapEnabled=false;importer.textureCompression=TextureImporterCompression.Uncompressed;importer.filterMode=path.Contains("portrait")?FilterMode.Bilinear:FilterMode.Point;importer.SaveAndReimport();
            }
            foreach(var art in data.story.panels.Concat(data.story.portraits)){art.texture=AssetDatabase.LoadAssetAtPath<Texture2D>(art.path);Check(art.texture,"Story image import failed");}
            data.bossIdle=AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Demo/Source/Story/boss_idle.png");Check(data.bossIdle,"Native boss art missing");
            data.maps=JsonUtility.FromJson<GridCatalog>(File.ReadAllText("Assets/Demo/Source/maps.json")).maps;
            foreach(var map in data.maps)
            {
                string path=$"Assets/Demo/Source/map_{map.id}.png";var importer=(TextureImporter)AssetImporter.GetAtPath(path);
                importer.maxTextureSize=4096;importer.filterMode=FilterMode.Point;importer.mipmapEnabled=false;importer.npotScale=TextureImporterNPOTScale.None;importer.textureCompression=TextureImporterCompression.Uncompressed;importer.SaveAndReimport();
                map.texture=AssetDatabase.LoadAssetAtPath<Texture2D>(path);Check(map.texture&&map.texture.width==map.width*16&&map.texture.height==map.height*16,"Original map shape mismatch "+map.id);
            }
            var architecture=JsonUtility.FromJson<ArchitectureCatalog>(File.ReadAllText("Assets/Demo/Source/architecture.json"));
            var hdTextures=JsonUtility.FromJson<HdCatalog>(File.ReadAllText("Assets/Demo/Source/HD/atlas_catalog.json")).atlases.Select(name=>
            {
                string path="Assets/Demo/Source/HD/"+name+".png";var importer=(TextureImporter)AssetImporter.GetAtPath(path);Check(importer,"Missing HD atlas "+path);
                importer.textureType=TextureImporterType.Default;importer.sRGBTexture=true;importer.alphaSource=TextureImporterAlphaSource.FromInput;importer.alphaIsTransparency=true;
                importer.filterMode=FilterMode.Bilinear;importer.mipmapEnabled=false;importer.npotScale=TextureImporterNPOTScale.None;importer.textureCompression=TextureImporterCompression.Uncompressed;importer.maxTextureSize=2048;importer.SaveAndReimport();
                return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
            }).ToArray();data.hdSurfaces=hdTextures[0];
            foreach(var map in data.maps.Where(m=>!m.nativeWorld))
            {
                map.architecture=architecture.maps.First(a=>a.id==map.id);
                map.architecture.cleanTexture=AssetDatabase.LoadAssetAtPath<Texture2D>($"Assets/Demo/Source/clean_{map.id}.png");
                map.architecture.atlasTexture=AssetDatabase.LoadAssetAtPath<Texture2D>($"Assets/Demo/Source/materials_{map.id}.png");
                map.architecture.hdTextures=hdTextures;
                var nativeImporter=(TextureImporter)AssetImporter.GetAtPath($"Assets/Demo/Source/materials_{map.id}.png");nativeImporter.maxTextureSize=2048;nativeImporter.npotScale=TextureImporterNPOTScale.None;nativeImporter.mipmapEnabled=false;nativeImporter.filterMode=FilterMode.Point;nativeImporter.textureCompression=TextureImporterCompression.Uncompressed;nativeImporter.SaveAndReimport();
                Check(map.architecture.cleanTexture&&map.architecture.atlasTexture,"Semantic textures missing "+map.id);
                Check(map.architecture.surfaces!=null&&map.architecture.surfaces.Length>0,"Run reconstruct_scene.py build before building the Player");
                Check(map.architecture.surfaces.All(s=>s.uv.width>0&&s.uv.height>0)&&map.architecture.materials.Where(p=>p.hdAtlas>=4).All(p=>p.hdRect.width>0&&p.hdRect.height>0),"Source UV rectangles must survive Unity JSON deserialization");
                Check(map.architecture.HdComplete,"Visible scene still uses a native pixel material on map "+map.id);
            }
            data.architectureShader=Shader.Find("PSIV25D/SourceArchitecture");Check(data.architectureShader,"Structure shader missing");
            data.nativeWorldShader=Shader.Find("PSIV25D/NativeWorld");data.stoneShader=Shader.Find("Standard");Check(data.nativeWorldShader&&data.stoneShader,"World/stone shader missing");
            var worldImporter=(TextureImporter)AssetImporter.GetAtPath("Assets/Demo/Source/world_party.png");worldImporter.filterMode=FilterMode.Point;worldImporter.mipmapEnabled=false;worldImporter.npotScale=TextureImporterNPOTScale.None;worldImporter.textureCompression=TextureImporterCompression.Uncompressed;worldImporter.alphaIsTransparency=true;worldImporter.SaveAndReimport();
            var worldFrames=JsonUtility.FromJson<WorldFrames>(File.ReadAllText("Assets/Demo/Source/world_party.json"));data.worldFrameSeconds=worldFrames.frameSeconds;data.worldOffsets=worldFrames.offsets;
            Check(data.worldFrameSeconds.Length==5&&data.worldFrameSeconds.All(t=>t>0)&&data.worldOffsets.Length==80,"Native frame timing/anchors missing");
            data.worldParty=AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Demo/Source/world_party.png");Check(data.worldParty&&data.worldParty.width==256&&data.worldParty.height==160,"Native world party atlas changed shape");
            data.visibilityShader=Shader.Find("Hidden/PSIV25D/VisibilityMask");Check(data.visibilityShader,"Visibility verification shader missing");
            data.gridShader=Shader.Find("PSIV25D/OriginalGrid");Check(data.gridShader,"Original grid shader missing");
            Texture2D Tex(string name)=>AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Demo/Source/"+name+".png");
            data.academy=Tex("academy");data.town=Tex("town");data.basement=Tex("basement");data.tree=Tex("tree");data.enemy=Tex("enemy_hd");data.enemyRect=new Rect(74,71,1107,1097);data.battleWall=Tex("battle_wall");data.surfaceShader=Shader.Find("PSIV25D/OriginalPixelSurface");data.shadowShader=Shader.Find("PSIV25D/ContactShadow");
            Check(data.tree&&data.enemy&&data.surfaceShader&&data.shadowShader,"Scene art missing");
            // Only the image-guided B candidate is eligible; rejected Tripo studies stay in Evidence.
            data.smallAlien=AssetDatabase.LoadAssetAtPath<GameObject>("Assets/Demo/Enemies/ParasiteB/ParasiteB.fbx");
            Check(data.smallAlien,"Image-guided B enemy FBX missing");
            if(data.smallAlien)
            {
                Check(data.smallAlien.GetComponentsInChildren<MeshRenderer>(true).Length>0,"Alien replacement has no model renderers");
                Check(data.smallAlien.GetComponentsInChildren<Transform>(true).Count(t=>t.name=="PSIV_Alien_LeftArm"||t.name=="PSIV_Alien_RightArm")==2,"Alien local attack pivots missing");
            }
            AssetDatabase.CreateAsset(data,Generated+"/DemoAssets.asset");
            var scene=EditorSceneManager.NewScene(NewSceneSetup.EmptyScene,NewSceneMode.Single);
            var camera=new GameObject("Front 45 degree perspective camera").AddComponent<Camera>();camera.tag="MainCamera";camera.allowHDR=false;camera.allowMSAA=true;
            var demo=new GameObject("PSIV Academy 2.5D").AddComponent<AcademyDemo>();demo.assets=data;demo.viewCamera=camera;
            Directory.CreateDirectory("Assets/Demo/Scenes");AssetDatabase.Refresh();string scenePath="Assets/Demo/Scenes/Academy25D.unity";Check(EditorSceneManager.SaveScene(scene,scenePath),"Scene save failed");
            EditorBuildSettings.scenes=new[]{new EditorBuildSettingsScene(scenePath,true)};AssetDatabase.SaveAssets();
            CheckDependencies(scenePath);
            if(!build){SaveReceipt("prepare.json",new ActorReceipt{ok=true,id="Build inputs prepared"});EditorApplication.Exit(0);return;}
            string output=Arg("--build-folder");if(string.IsNullOrEmpty(output))output="PSIV25D";
            Check(Path.GetFileName(output)==output&&!output.Contains(".."),"Build folder must be a local name");
            string buildFolder="Builds/"+output;
            Check(!Directory.Exists(buildFolder)||!Directory.EnumerateFileSystemEntries(buildFolder).Any(),"Use a new build directory; old binaries are preserved");
            Directory.CreateDirectory(buildFolder);var report=BuildPipeline.BuildPlayer(new BuildPlayerOptions{scenes=new[]{scenePath},locationPathName=buildFolder+"/PSIV25D.exe",target=BuildTarget.StandaloneWindows64,options=BuildOptions.Development});
            Check(report.summary.result==UnityEditor.Build.Reporting.BuildResult.Succeeded,"Player build failed: "+report.summary.result);
            SaveReceipt("build.json",new ActorReceipt{ok=true,id="WindowsPlayer",motions=data.party.Sum(a=>a.motions.Length)});EditorApplication.Exit(0);
        }
        catch(Exception e){Debug.LogException(e);EditorApplication.Exit(1);}
    }
}
