using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using PSIV25D;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;
using Object=UnityEngine.Object;

// Isolated imported-model GPU samples. Never saves a scene or changes asset materials.
public static class EnemyReview
{
    [Serializable] sealed class Check{public bool ok;public string name;}
    [Serializable] sealed class Frame
    {
        public string file;public float phase,pitch,fov;public Bounds bounds;
        public Vector3 rootPosition;public Quaternion rootRotation;public float[] pivotAngles;
        public int nonBackgroundPixels;
    }
    [Serializable] sealed class Result
    {
        public bool ok,completed;public string asset,engine,graphicsDevice,graphicsApi;
        public int sourceRenderers,renderers,materials,attackPivotCount,stationaryTransforms;
        public long triangles;public Bounds restBounds,framingBounds;public string[] pivotNames;
        public string scope="Editor FBX import, real EnemyView normalization, material checks and isolated GPU pose samples only. No saved scene or source-material changes.";
        public string player="NOT ASSESSED",visualReview="NOT ASSESSED",continuousAnimation="NOT ASSESSED",performance="NOT ASSESSED";
        public List<Check> checks=new List<Check>();public List<string> errors=new List<string>();public List<Frame> frames=new List<Frame>();
    }

    static string Arg(string key){var args=Environment.GetCommandLineArgs();int at=Array.IndexOf(args,key);return at>=0&&at+1<args.Length?args[at+1]:"";}

    public static void Inspect()
    {
        var report=new Result{asset=Arg("--actor"),engine=Application.unityVersion,graphicsDevice=SystemInfo.graphicsDeviceName,graphicsApi=SystemInfo.graphicsDeviceType.ToString()};
        string folder=Arg("--evidence");Scene scene=default;GameObject stage=null;Camera camera=null;EnemyView view=null;
        RenderTexture target=null;var previousTarget=RenderTexture.active;
        AmbientMode ambientMode=RenderSettings.ambientMode;Color ambient=RenderSettings.ambientLight;bool fog=RenderSettings.fog;
        Material[] sourceMaterials=Array.Empty<Material>();string[] sourceSnapshots=Array.Empty<string>();
        void Log(string message,string stack,LogType type){if(type==LogType.Error||type==LogType.Exception||type==LogType.Assert)report.errors.Add(message);}
        void Need(bool value,string name){report.checks.Add(new Check{ok=value,name=name});if(!value)report.errors.Add(name);}
        void Require(bool value,string name){Need(value,name);if(!value)throw new InvalidDataException(name);}
        Application.logMessageReceived+=Log;
        try
        {
            Require(!string.IsNullOrEmpty(folder),"evidence directory supplied");
            folder=Path.GetFullPath(folder);
            string evidence=Path.Combine(Directory.GetParent(Application.dataPath).FullName,"Evidence")+Path.DirectorySeparatorChar;
            Require(folder.StartsWith(evidence,StringComparison.OrdinalIgnoreCase),"evidence directory belongs to this project");
            Directory.CreateDirectory(folder);
            Require(report.asset.StartsWith("Assets/",StringComparison.Ordinal)&&report.asset.EndsWith(".fbx",StringComparison.OrdinalIgnoreCase),"actor argument is a project FBX asset path");
            var prefab=AssetDatabase.LoadAssetAtPath<GameObject>(report.asset);Require(prefab,"FBX imports as a GameObject");
            var shader=Shader.Find("PSIV25D/OriginalPixelSurface");Require(shader&&shader.isSupported,"actual enemy Surface shader is supported");
            Require(SystemInfo.graphicsDeviceType!=GraphicsDeviceType.Null,"real graphics device available");
            var sourceRenderers=prefab.GetComponentsInChildren<Renderer>(true);report.sourceRenderers=sourceRenderers.Length;
            sourceMaterials=sourceRenderers.SelectMany(r=>r.sharedMaterials).Where(m=>m).Distinct().ToArray();
            sourceSnapshots=sourceMaterials.Select(m=>EditorJsonUtility.ToJson(m)).ToArray();

            scene=EditorSceneManager.NewPreviewScene();stage=new GameObject("Isolated enemy review");SceneManager.MoveGameObjectToScene(stage,scene);
            view=EnemyView.FromModel(prefab,stage.transform,new Vector3(0,1.55f,0),3.1f,shader);
            report.renderers=view.Renderers.Length;report.attackPivotCount=view.AttackPivotCount;
            Require(view.Is3D&&report.renderers==report.sourceRenderers&&report.renderers>0,"real EnemyView preserves imported renderer count");
            Require(view.GetComponentsInChildren<Collider>(true).Length==0,"enemy view adds no colliders");
            Require(view.GetComponentsInChildren<Animator>(true).All(a=>!a.enabled&&!a.applyRootMotion),"imported animators cannot move the root");
            foreach(var renderer in view.Renderers)
            {
                var mesh=MeshOf(renderer);Require(mesh,"renderer has an imported mesh: "+renderer.name);
                for(int i=0;i<mesh.subMeshCount;i++)if(mesh.GetTopology(i)==MeshTopology.Triangles)report.triangles+=(long)mesh.GetIndexCount(i)/3;
            }
            Require(report.triangles>0,"imported model contains triangles");
            var pivots=view.GetComponentsInChildren<Transform>(true).Where(t=>t.name=="PSIV_Alien_LeftArm"||t.name=="PSIV_Alien_RightArm").ToArray();
            report.pivotNames=pivots.Select(t=>t.name).ToArray();
            Require(report.attackPivotCount==2&&pivots.Length==2&&report.pivotNames.Distinct().Count()==2,"both named attack pivots are present exactly once");
            Require(pivots.All(t=>t.GetComponentsInChildren<Renderer>(true).Length>0),"both attack pivots own visible model parts");
            var restRotations=pivots.Select(t=>t.localRotation).ToArray();
            var restTransforms=view.GetComponentsInChildren<Transform>(true).ToDictionary(t=>t,t=>t.localToWorldMatrix);
            var stationary=restTransforms.Keys.Where(t=>!pivots.Any(p=>t==p||t.IsChildOf(p))).ToArray();report.stationaryTransforms=stationary.Length;
            Require(stationary.Any(t=>t.GetComponent<Renderer>()),"non-attack body renderers remain available for invariance checks");
            report.restBounds=BoundsOf(view.Renderers);report.framingBounds=report.restBounds;
            Need(Mathf.Abs(report.restBounds.size.y-3.1f)<.005f&&Mathf.Abs(report.restBounds.min.y)<.005f,"renderer bounds normalize to 3.1m height with feet at ground");
            Need(Mathf.Abs(report.restBounds.center.x)<.005f&&Mathf.Abs(report.restBounds.center.z)<.005f,"renderer bounds remain centred in XZ");
            var phases=new[]{0f,.25f,.5f,.75f,1f};
            foreach(float phase in phases){view.AttackPose(phase);var bounds=report.framingBounds;bounds.Encapsulate(BoundsOf(view.Renderers));report.framingBounds=bounds;}
            view.ResetPose();

            var light=new GameObject("Single directional review light").AddComponent<Light>();light.transform.SetParent(stage.transform,false);
            light.type=LightType.Directional;light.transform.rotation=Quaternion.Euler(42,-32,0);light.intensity=1.05f;light.color=new Color(1,.96f,.90f);light.shadows=LightShadows.Soft;
            RenderSettings.ambientMode=AmbientMode.Flat;RenderSettings.ambientLight=new Color(.30f,.34f,.40f);RenderSettings.fog=false;
            camera=new GameObject("Enemy review camera").AddComponent<Camera>();camera.transform.SetParent(stage.transform,false);camera.scene=scene;camera.enabled=false;
            camera.orthographic=false;camera.fieldOfView=40;camera.aspect=1600f/900;camera.nearClipPlane=.03f;camera.allowHDR=false;camera.allowMSAA=true;
            camera.clearFlags=CameraClearFlags.SolidColor;camera.backgroundColor=new Color(.13f,.19f,.24f);
            target=new RenderTexture(1600,900,24){antiAliasing=4};target.Create();Require(target.IsCreated(),"GPU render target created");camera.targetTexture=target;
            foreach(float pitch in new[]{20f,30f})
            {
                FrameCamera(camera,pitch,report.framingBounds);
                for(int i=0;i<phases.Length;i++)
                {
                    float phase=phases[i];view.AttackPose(phase);
                    Need(Same(view.transform.localToWorldMatrix,restTransforms[view.transform]),"logical root remains fixed at "+pitch+" degrees / phase "+phase);
                    Need(stationary.All(t=>Same(t.localToWorldMatrix,restTransforms[t])),"non-attack body world transforms stay fixed at "+pitch+" degrees / phase "+phase);
                    var angles=pivots.Select((t,index)=>Quaternion.Angle(restRotations[index],t.localRotation)).ToArray();
                    Need(phase>0&&phase<1?angles.All(a=>a>.1f):angles.All(a=>a<.01f),"both pivots rotate or restore at "+pitch+" degrees / phase "+phase);
                    if(phase==1)Need(restTransforms.All(p=>Same(p.Key.localToWorldMatrix,p.Value)),"all model world transforms restore at phase 1 / "+pitch);
                    string file="enemy_"+(int)pitch+"_phase"+i+".png";
                    int pixels=Capture(camera,target,Path.Combine(folder,file));Need(pixels>100,"GPU image contains the enemy: "+file);
                    report.frames.Add(new Frame{file=file,phase=phase,pitch=pitch,fov=camera.fieldOfView,bounds=BoundsOf(view.Renderers),rootPosition=view.transform.position,rootRotation=view.transform.rotation,pivotAngles=angles,nonBackgroundPixels=pixels});
                }
            }
            view.ResetPose();
            var materials=view.Renderers.SelectMany(r=>r.sharedMaterials).ToArray();report.materials=materials.Length;
            Require(materials.Length>0&&materials.All(m=>m&&m.HasProperty("_Tint")&&!EditorUtility.IsPersistent(m)),"all renderers use independent runtime tint materials");
            var colors=materials.Select(m=>m.GetColor("_Tint")).ToArray();var tint=new Color(2,.35f,.35f,1);view.SetTint(tint);
            Need(materials.Select((m,i)=>Vector4.Distance(m.GetColor("_Tint"),colors[i]*tint)<.0001f).All(v=>v),"hit tint updates every material using its own original colour");
            FrameCamera(camera,20,report.framingBounds);int hitPixels=Capture(camera,target,Path.Combine(folder,"enemy_20_hit_tint.png"));Need(hitPixels>100,"hit-tint GPU capture contains the enemy");
            view.SetTint(Color.white);Need(materials.Select((m,i)=>Vector4.Distance(m.GetColor("_Tint"),colors[i])<.0001f).All(v=>v),"white tint restores every material's own original colour");
            Need(sourceMaterials.Select((m,i)=>m&&EditorJsonUtility.ToJson(m)==sourceSnapshots[i]).All(v=>v),"source asset materials remain unchanged");
            report.completed=true;
        }
        catch(Exception e){report.errors.Add(e.ToString());Debug.LogException(e);}
        finally
        {
            if(camera)camera.targetTexture=null;RenderTexture.active=previousTarget;
            if(target){target.Release();Object.DestroyImmediate(target);}
            // EnemyView owns these temporary materials; remove them before edit-mode teardown.
            if(view)foreach(var material in view.Renderers.Where(r=>r).SelectMany(r=>r.sharedMaterials).Where(m=>m&&!EditorUtility.IsPersistent(m)).Distinct())Object.DestroyImmediate(material);
            if(stage)Object.DestroyImmediate(stage);if(scene.IsValid())EditorSceneManager.ClosePreviewScene(scene);
            RenderSettings.ambientMode=ambientMode;RenderSettings.ambientLight=ambient;RenderSettings.fog=fog;
            Application.logMessageReceived-=Log;
        }
        report.ok=report.completed&&report.errors.Count==0&&report.checks.All(c=>c.ok);
        if(!string.IsNullOrEmpty(folder)&&Directory.Exists(folder))File.WriteAllText(Path.Combine(folder,"result.json"),JsonUtility.ToJson(report,true));
        EditorApplication.Exit(report.ok?0:1);
    }

    static Mesh MeshOf(Renderer renderer){var skin=renderer as SkinnedMeshRenderer;return skin?skin.sharedMesh:renderer.GetComponent<MeshFilter>()?.sharedMesh;}
    static Bounds BoundsOf(Renderer[] renderers){var bounds=renderers[0].bounds;foreach(var renderer in renderers.Skip(1))bounds.Encapsulate(renderer.bounds);return bounds;}
    static bool Same(Matrix4x4 a,Matrix4x4 b){for(int i=0;i<16;i++)if(Mathf.Abs(a[i]-b[i])>.0001f)return false;return true;}
    static void FrameCamera(Camera camera,float pitch,Bounds bounds)
    {
        float radius=bounds.extents.magnitude,distance=radius/Mathf.Sin(camera.fieldOfView*Mathf.Deg2Rad*.5f)*1.12f;
        camera.transform.rotation=Quaternion.Euler(pitch,0,0);camera.transform.position=bounds.center-camera.transform.forward*distance;camera.farClipPlane=distance+radius*4+10;
    }
    static int Capture(Camera camera,RenderTexture target,string path)
    {
        camera.Render();var previous=RenderTexture.active;RenderTexture.active=target;Texture2D image=null;
        try
        {
            image=new Texture2D(target.width,target.height,TextureFormat.RGB24,false);image.ReadPixels(new Rect(0,0,target.width,target.height),0,0);image.Apply();
            var pixels=image.GetPixels32();var background=pixels[0];int visible=pixels.Count(p=>Mathf.Abs(p.r-background.r)>4||Mathf.Abs(p.g-background.g)>4||Mathf.Abs(p.b-background.b)>4);
            File.WriteAllBytes(path,image.EncodeToPNG());return visible;
        }
        finally{RenderTexture.active=previous;if(image)Object.DestroyImmediate(image);}
    }
}
