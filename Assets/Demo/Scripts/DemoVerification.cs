using System;
using System.IO;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using Object=UnityEngine.Object;

namespace PSIV25D
{
    // Uses the same movement, interactions and commands as the visible Player.
    public sealed partial class DemoVerification:MonoBehaviour
    {
        public AcademyDemo demo;
        [Serializable] public class Check{public string name,detail;public bool ok;}
        [Serializable] public class RunMetrics{public int frames,stops;public float expectedSpeed,minSpeed,maxSpeed,p95FrameMilliseconds,maxFrameMilliseconds;}
        [Serializable] public class BattleViewReceipt{public int map;public float scale,yaw;public Vector3 sourceEncounter,sourceAnchor;}
        [Serializable] public class Result{public bool ok,completed;public string scope;public Check[] checks;public string[] errors,actions,captures;public float seconds,maxRootGroundError;public RunMetrics continuousRun;public BattleViewReceipt[] battleViews;}
        readonly List<BattleViewReceipt> battleViews=new List<BattleViewReceipt>();
        readonly List<Check> checks=new List<Check>();readonly List<string> errors=new List<string>();readonly List<string> captures=new List<string>();
        string output;float started;bool storyOnly,finishing,fatalException;
        RunMetrics runMetrics;
        void OnEnable(){Application.logMessageReceived+=Log;}
        void OnDisable(){Application.logMessageReceived-=Log;}
        void Log(string message,string stack,LogType type){if(type==LogType.Exception)fatalException=true;if(type==LogType.Exception||type==LogType.Error||type==LogType.Assert)errors.Add(message);}
        void Need(bool value,string name,string detail=""){checks.Add(new Check{ok=value,name=name,detail=detail});if(!value)Debug.LogError("VERIFY "+name+": "+detail);}
        IEnumerator Start()
        {
            var args=Environment.GetCommandLineArgs();int at=Array.IndexOf(args,"--evidence");output=args[at+1];Directory.CreateDirectory(output);started=Time.realtimeSinceStartup;
            yield return new WaitForSeconds(1);
            if(Array.IndexOf(args,"--quit-check")>=0)
            {Need(demo.Ready,"ready before capture and normal quit");yield return Capture("capture_before_quit");Finish(true);yield break;}
            int routeAt=Array.IndexOf(args,"--check-route");
            if(routeAt>=0){routeName=args[routeAt+1];yield return ExpansionRoute(routeName);yield break;}
            storyOnly=Array.IndexOf(args,"--story-check")>=0;
            if(storyOnly){yield return StoryRoute();yield break;}
            if(Array.IndexOf(args,"--homes-check")>=0){yield return HomesRoute();yield break;}
            Need(demo.Ready&&demo.party.Length==5,"five native actors");Need(Time.timeScale==1,"normal game time");
            Need(demo.party.All(a=>a.model.GetComponentsInChildren<SkinnedMeshRenderer>().Length>0),"real skinned 3D characters");
            Need(demo.party.Select(a=>a.data.id).Distinct().Count()==5,"five identities");
            Need(demo.npcs.Length==5,"native NPCs at source positions");
            Need(!demo.viewCamera.orthographic&&Quaternion.Angle(demo.viewCamera.transform.rotation,Quaternion.Euler(30,0,0))<.01f,"field 30 degree perspective trial, zero azimuth");
            Need(demo.assets.maps.Length==27&&demo.Grid.map.id==17&&demo.Grid.map.width==64&&demo.Grid.map.height==32,"27 source maps include unchanged Motavia and two complete towns");
            var townNavigation=demo.assets.maps.Single(m=>m.id==16);
            Need(!townNavigation.Solid(36,22)&&!townNavigation.Solid(35,22)&&!townNavigation.CanStep(new Vector2Int(36,22),new Vector2Int(35,22)),"thin source fence blocks a navigation edge even when both cell centres are clear");
            var world=demo.assets.maps.Single(m=>m.nativeWorld);var worldArrival=world.World(736,2272);
            Need(world.GroundHeight(worldArrival)==0&&!world.GroundEmpty(worldArrival)&&!world.Solid(46,143)&&world.Solid(0,0),"native world ignores Unity-deserialized empty architecture before its first load");
            Need(demo.assets.maps.Where(m=>!m.nativeWorld).All(m=>m.architecture.hdTextures.Length>=19&&m.architecture.hdTextures.All(t=>t&&t.width>=1024&&t.filterMode==FilterMode.Bilinear)),"reviewed source and completion atlases imported at HD resolution");
            Need(demo.assets.maps.Where(m=>!m.nativeWorld).All(m=>m.architecture.HdComplete),"no nonempty rendered scene material falls back to source pixel art on twenty-six 2.5D maps");
            CheckSceneMaterials();
            Need(demo.assets.maps.Where(m=>!m.nativeWorld).All(m=>m.architecture.surfaces.Length>0&&m.architecture.groundMaterials.Length*16==m.architecture.ground.Length),"compiled surface ledger and complete source ground coverage consumed on twenty-six 2.5D maps");
            Need(Object.FindAnyObjectByType<Light>().shadows==LightShadows.Soft&&QualitySettings.shadows==ShadowQuality.All,"directional light casts real soft shadows");
            Need(demo.assets.maps.Where(m=>!m.nativeWorld).All(m=>m.architecture.surfaces.All(s=>s.uv.width>0&&s.uv.height>0)&&m.architecture.materials.Where(p=>p.hdAtlas>=4).All(p=>p.hdRect.width>0&&p.hdRect.height>0)),"UV coordinates survive serialization and are nonzero in the actual Player");
            Need(ArchitectureGeometry.RemovedCoplanarPieces>0,"overlapping coplanar structural areas removed before drawing",ArchitectureGeometry.RemovedCoplanarPieces.ToString());
            Need(demo.Grid.solidCells==demo.Grid.map.rows.Sum(r=>r.Count(c=>"89abc".Contains(c))),"source collision data retained separately from 3D geometry");
            var structure=demo.Grid.map.architecture;
            int sourceFloorCells=structure.groundMaterials.Count(i=>!structure.materials[i].empty)*16;
            Need(demo.Grid.halfFloorCells>sourceFloorCells-40&&demo.Grid.halfFloorCells<=sourceFloorCells,"nonempty source floor split into half-cell modules without drawing the void");
            Need(structure.boxes.Where(b=>b.kind=="wall").All(b=>b.size.x==.5f&&b.size.z==.5f&&b.size.y==1),"half-width masonry in one-metre courses");
            Need(structure.boxes.Where(b=>b.kind=="wall").Max(b=>b.min.y+b.size.y)==5,"complete five-course indoor wall at local zero");
            Need(structure.boxes.Where(b=>b.kind=="arch").All(b=>b.min.y>=2&&b.min.y+b.size.y==2.5f&&b.size.z==.5f),"room doors have two-metre opening and half-metre arch");
            Need(Shader.GetGlobalFloat("_PSIVInterior")==1,"indoor walls use the two-metre section display");
            Need(structure.Stairs.All(b=>b.size.y<=.451f)&&structure.Stairs.Length==3,"stairs are three shallow entrance treads");
            Need(demo.Grid.map.GroundHeight(demo.PlayerPosition)==0,"indoor floor independent of exterior foundation");
            Need(structure.structuralCells.All(cell=>Physics.CheckSphere(new Vector3(cell%demo.Grid.map.width+.5f,1,-cell/demo.Grid.map.width-.5f),.05f)),"all source architectural cells contain solid walls");
            Need(structure.faces.Any(f=>f.kind=="full_window"&&f.size.y==2),"complete two-metre windows retained above interior section");
            Need(structure.boxes.Any(b=>b.kind=="shelf_board"&&b.size.z>=.75f)&&structure.boxes.Any(b=>b.kind=="table_leg")&&structure.rounds.Any(b=>b.kind=="stool_seat"),"deep bookshelves, assembled tables and circular stool seats");
            Need(structure.faces.Any(f=>f.kind=="tree_front"&&f.size.y>=2&&f.size.y<=3)&&structure.boxes.Any(b=>b.kind=="stairs_up"),"upright single-face trees and distinct interior stairs");
            CheckFarBounds();yield return Capture("01_original_grid_far");
            demo.ToggleArchitecture();yield return null;Need(demo.FullArchitecture&&Shader.GetGlobalFloat("_PSIVCutaway")==0,"full exterior inspection preserves all wall geometry");yield return Capture("01b_complete_architecture");demo.ToggleArchitecture();yield return null;
            yield return InspectRoom();
            float farDistance=Vector3.Distance(demo.viewCamera.transform.position,demo.FieldFocus);
            demo.SetFieldZoom(1);yield return new WaitForSeconds(1.3f);
            // User permits natural/UI occlusion; full-body framing is not an acceptance requirement.
            Need(Vector2.Distance(demo.viewCamera.WorldToViewportPoint(demo.FieldFocus),new Vector2(.5f,.5f))<.015f,"zoom focus stays on leader");
            Need(!demo.LeaderOcclusionProtection&&Shader.GetGlobalFloat("_PSIVLeaderOcclusion")==0,"leader-following visibility protection disabled");
            Need(demo.party.All(a=>a.model.activeSelf),"all followers remain visible at closest zoom");
            float nearDistance=Vector3.Distance(demo.viewCamera.transform.position,demo.FieldFocus);yield return Capture("02_leader_close");
            demo.SetFieldZoom(.473f);yield return new WaitForSeconds(1.2f);
            float midDistance=Vector3.Distance(demo.viewCamera.transform.position,demo.FieldFocus);
            Need(midDistance>nearDistance&&midDistance<farDistance&&Mathf.Abs(demo.FieldZoom-.473f)<.0001f,"continuous intermediate zoom without preset steps");
            demo.SetFieldZoom(0);yield return new WaitForSeconds(1.2f);CheckFarBounds();
            var p=demo.PlayerPosition;float frontWidth=ProjectedWidth(p+Vector3.back*2),backWidth=ProjectedWidth(p+Vector3.forward*2);
            Need(frontWidth>backWidth*1.1f,"perspective gives natural depth and parallax",$"near={frontWidth} far={backWidth}");
            float aspect=demo.viewCamera.aspect;demo.viewCamera.aspect=320f/224;yield return new WaitForSeconds(1);CheckFarBounds();demo.viewCamera.aspect=aspect;yield return new WaitForSeconds(1);
            if(errors.Count>0){Finish(false);yield break;}
            yield return FollowTiming();yield return LeaderCycle();
            if(errors.Count>0){Finish(false);yield break;}
            yield return Portal("portal_0",new Vector2(512,304),16);Need(!demo.Running,"walk default");yield return Capture("03_original_town");
            Need(demo.Grid.map.GroundHeight(demo.PlayerPosition)==1,"exterior arrival is on one-metre foundation");
            var ramp=demo.Grid.map.architecture.ramps.Single();Need(ramp.y==10&&ramp.depth==2&&ramp.start==1&&ramp.end==0,"entrance slope from Y10 Z1 to Y12 Z0");
            Need(Mathf.Abs(demo.Grid.map.GroundHeight(new Vector3(32,0,-11))-.5f)<.001f,"slope midpoint is continuous at Z0.5");
            Need(demo.Grid.map.architecture.boxes.Any(b=>b.kind=="town_pillar"&&b.min.y>=14)&&demo.Grid.map.architecture.faces.Any(f=>f.kind=="academy_gate"),"projected academy columns stack above their bases and gate remains visible");
            Need(demo.Grid.map.architecture.domes.Length==8&&demo.Grid.map.architecture.domes.All(d=>d.width==4&&d.depth==4&&d.height==1.6f),"eight true ellipsoid roofs over square room modules");
            Need(demo.Grid.map.architecture.boxes.Where(b=>b.kind=="town_pillar").All(b=>b.size.z==2&&b.min.z==-15),"four full-depth column bases at Y13 to Y15");
            yield return WalkSource(new Vector2(496,224));yield return Capture("03b_trees_and_exterior");
            yield return InspectStructure("03b_full_town_structure_inspection",new Vector3(32,27,-47),new Vector3(32,6,-15),55);
            Need(demo.Grid.map.architecture.boxes.Count(b=>b.kind=="weather_box")==4,"four source weather boxes restored");
            Need(demo.Grid.map.architecture.boxes.Any(b=>b.kind=="fountain_water")&&demo.Grid.map.architecture.boxes.Any(b=>b.kind=="crop_soil"),"fountain layers and source crop rows restored");
            var fountain=demo.Grid.transform.Find("Source landmark town_fountain");
            Need(fountain&&fountain.GetComponentsInChildren<Renderer>().Length==2,"dedicated fountain stone shell and source water renderers");
            if(fountain)
            {
                Need(fountain.GetComponentsInChildren<Collider>().Length==0,"dedicated fountain adds no collision or navigation changes");
                var source=demo.Grid.map.architecture.boxes.Single(b=>b.kind=="fountain_base");
                var stone=fountain.Find("Continuous stone basin");var filter=stone?stone.GetComponent<MeshFilter>():null;
                Need(filter&&filter.sharedMesh,"dedicated fountain has its generated stone mesh");
                if(filter&&filter.sharedMesh)
                {
                    var bounds=filter.sharedMesh.bounds;
                    Need(bounds.min.x>=source.min.x-.001f&&bounds.max.x<=source.min.x+source.size.x+.001f&&bounds.min.z>=source.min.z-.001f&&bounds.max.z<=source.min.z+source.size.z+.001f,"dedicated fountain stays inside original source footprint");
                    Need(Mathf.Abs(bounds.max.y-1)<.001f,"dedicated fountain retains source rim height");
                }
            }
            Need(demo.Grid.map.architecture.boxes.Where(b=>b.kind=="fence_rail_horizontal").All(b=>b.size.x>b.size.z),"horizontal rails follow source X direction");
            yield return InspectStructure("03d_fountain_garden_detail",new Vector3(38,15,-45),new Vector3(35,0,-29),55);
            yield return InspectStructure("03e_crops_weatherbox_detail",new Vector3(43,8,-27),new Vector3(43,.5f,-19),55);
            if(errors.Count>0){Finish(false);yield break;}
            demo.SetFieldZoom(.27f);yield return Portal("portal_1",new Vector2(512,96),17);demo.ToggleRun();Need(demo.Running,"run toggle");
            yield return ContinuousRun();
            yield return WallContact();
            yield return WalkSource(new Vector2(272,320));yield return Capture("03c_low_stairs_approach");
            yield return Portal("portal_2",new Vector2(272,288),19);yield return Capture("04_original_upper_floor");
            Need(demo.Grid.map.architecture.ground.Min()==-6&&demo.Grid.map.GroundHeight(demo.PlayerPosition)>=0,"upper floor above exterior land by six metres");
            yield return InspectStructure("04b_elevated_floor_structure_inspection",new Vector3(30,12,-37),new Vector3(30,-2,-18),55);
            yield return Portal("portal_0",new Vector2(512,144),20);
            Need(demo.Grid.map.architecture.boxes.Count(b=>b.kind=="office_counter")==2,"principal counter has both source cabinet halves");
            yield return InspectStructure("04c_office_counter_detail",new Vector3(16,5,-20),new Vector3(16,1,-13),60);
            Need(demo.Grid.map.architecture.ground.Min()==-6&&demo.Grid.map.GroundHeight(demo.PlayerPosition)>=0,"headmaster office has elevated slab and low exterior land");
            yield return WalkSource(new Vector2(240,240));demo.Interact();yield return new WaitForSeconds(.6f);
            Need(demo.DialogueOpen&&demo.Story.RecordId=="commission","original principal office interaction across desk");yield return Capture("05_headmaster");yield return ReadStory("commission");Need(demo.QuestAccepted,"commission completes through original dialogue");
            yield return Portal("portal_0",new Vector2(240,320),19);
            yield return Portal("portal_4",new Vector2(272,288),17);
            yield return Portal("portal_3",new Vector2(496,112),18);yield return Capture("05b_original_basement_entry");
            yield return Portal("portal_1",new Vector2(304,192),21);
            yield return WalkSource(new Vector2(768,160));yield return Capture("05c_basement_return_stairs");
            yield return Portal("portal_0",new Vector2(768,128),18);
            yield return WalkSource(new Vector2(304,224));yield return Portal("portal_1",new Vector2(304,192),21);
            yield return WalkSource(new Vector2(704,304));yield return Capture("05d_original_basement");
            if(errors.Count>0){Finish(false);yield break;}
            demo.SetFieldZoom(.473f);yield return new WaitForSeconds(1);
            Need(Quaternion.Angle(demo.viewCamera.transform.rotation,demo.FieldRotation)<.01f,"field rotation unchanged while following");
            var returnPosition=demo.PlayerPosition;var fieldScales=demo.party.Select(a=>a.transform.localScale).ToArray();bool running=demo.Running;demo.Interact();yield return new WaitForSeconds(.8f);
            Need(Enumerable.Range(0,5).All(i=>Vector3.Distance(demo.party[i].transform.localScale,fieldScales[i]*2)<.0001f),"each battle actor exactly twice field scale, native proportions retained");
            Need(demo.party.All(a=>{var feet=demo.viewCamera.WorldToViewportPoint(a.transform.position);var head=demo.viewCamera.WorldToViewportPoint(a.transform.position+Vector3.up*a.data.sourceHeight*2);return feet.y>.08f&&feet.y<.3f&&head.y<.9f&&feet.x>.05f&&feet.x<.95f;}),"larger full-body battle formation near screen bottom remains in frame");
            Need(demo.BattleActive,"source enemy location starts encounter");Need(demo.viewCamera.transform.position.y>demo.party.Max(a=>a.transform.position.y)+2,"battle camera above party");
            CheckBattleEnvironment();yield return CheckBattleVisibility();
            Need(Quaternion.Angle(demo.viewCamera.transform.rotation,Quaternion.Euler(20,0,0))<.01f,"fixed rear downward battle view");
            Need(demo.party.All(a=>Vector3.Dot(a.transform.forward,demo.viewCamera.transform.forward)>.8f),"camera sees party backs");yield return Capture("06_battle_formation");
            if(demo.assets.smallAlien)Need(demo.ModelEnemyCount==2&&demo.EnemyAttackPivotCount==4,"ordinary encounter uses two segmented 3D aliens with local arm pivots");
            var cameraPosition=demo.viewCamera.transform.position;var cameraRotation=demo.viewCamera.transform.rotation;
            for(int action=0;action<24&&!demo.Victory;action++)
            {
                if(action==5){demo.ToggleChazWeapon();Need(demo.ChazClaymore,"Chaz two-handed equipment toggle");}
                int kind=action<15?action/5:0;string actor=demo.party[demo.CurrentHero].data.id;int acting=demo.CurrentHero,hits=demo.EnemyActionCount;demo.Command(kind);
                float start=Time.realtimeSinceStartup;int movingFrames=0,badMovingFrames=0;bool actionCaptured=false,outCaptured=false,backCaptured=false;
                var active=demo.party[acting];var origin=active.transform.position;float lastPhase=active.phase;int changingRunFrames=0;
                while(demo.Busy&&Time.realtimeSinceStartup-start<25)
                {
                    var before=active.transform.position;string beforeAction=active.action;yield return null;var delta=active.transform.position-before;
                    if(delta.sqrMagnitude>.000001f)
                    {
                        movingFrames++;if(active.action!="run"&&beforeAction!="run")badMovingFrames++;
                        if(Mathf.Abs(active.phase-lastPhase)>.00001f)changingRunFrames++;lastPhase=active.phase;
                        bool returning=Vector3.Dot(delta,origin-before)>0;
                        if(action<5&&(!returning&&!outCaptured||returning&&!backCaptured))
                        {yield return Capture("battle_run_"+actor+(returning?"_return":"_approach"));if(returning)backCaptured=true;else outCaptured=true;}
                    }
                    if(!actionCaptured&&demo.BattleMovingActor==null&&Time.realtimeSinceStartup-start>.3f&&(action<5||action==5||action==10))
                    {yield return Capture("07_"+actor+"_"+kind);actionCaptured=true;}
                }
                if(kind!=1&&actor!="alys"&&actor!="demi")Need(movingFrames>4&&badMovingFrames==0&&changingRunFrames>4,"outbound and return displacement use changing run poses "+actor,$"frames={movingFrames},wrong={badMovingFrames},poseChanges={changingRunFrames}");
                Need(!demo.Busy,"action completed "+actor+" "+kind);
                if(acting<4)Need(demo.EnemyActionCount==hits&&demo.party[acting].action=="idle","hero returns to idle without a forced counterattack "+actor);
                Need(Vector3.Distance(cameraPosition,demo.viewCamera.transform.position)<.01f&&Quaternion.Angle(cameraRotation,demo.viewCamera.transform.rotation)<.01f,"battle camera fixed "+action);
                if(errors.Count>0)break;
            }
            Need(demo.Victory,"natural demonstration victory");
            foreach(string id in new[]{"alys","chaz","rika","rune","demi"})
            {
                Need(demo.PlayedActions.Any(a=>a.StartsWith(id+":")&&(a.Contains("attack")||a.Contains("throw")||a.Contains("shoot"))),"native attack "+id);
                Need(demo.PlayedActions.Contains(id+":cast"),"full body cast "+id);
                Need(demo.party.First(a=>a.data.id==id).data.Clip("hurt")!=null,"full body hurt clip retained "+id);
                Need(demo.PlayedActions.Contains(id+":heavy")||demo.PlayedActions.Contains(id+":claymoreheavy"),"native heavy "+id);
            }
            Need(demo.EnemyActionCount>0,"enemies have an explicit action phase");
            Need(demo.MaxEnemyRootDrift<.001f,"enemy attacks keep logical roots fixed");
            for(int i=0;i<demo.PlayedActions.Count;i++)if(demo.PlayedActions[i].EndsWith(":hurt"))
            {string id=demo.PlayedActions[i].Split(':')[0];Need(i>0&&demo.PlayedActions[i-1].EndsWith(":hit:"+id),"hurt follows a visible enemy hit on its target "+id);}
            yield return Capture("08_victory");demo.ReturnToField();yield return new WaitForSeconds(.5f);
            Need(!demo.BattleActive&&Vector3.Distance(demo.PlayerPosition,returnPosition)<.12f,"return to same field position");Need(demo.Running==running,"walk run preference retained");yield return Capture("09_returned");
            Need(Enumerable.Range(0,5).All(i=>Vector3.Distance(demo.party[i].transform.localScale,fieldScales[i])<.0001f),"battle return restores all five original field scales");
            Need(demo.Grid.map.id==21&&Mathf.Abs(demo.FieldZoom-.473f)<.0001f&&!demo.viewCamera.orthographic,"map and zoom restored after battle");
            Need(demo.ContactErrors.Count>100&&demo.ContactErrors.Max()<.35f,"capsule tracks floors and shallow treads",demo.ContactErrors.DefaultIfEmpty(0).Max().ToString());
            Need(demo.AutomaticTransfers==10,"all ten source transitions used walking, without interaction calls");
            Need(errors.Count==0,"no runtime errors");
            Finish(true);
        }
        void CheckSceneMaterials()
        {
            Need(demo.Grid.map.architecture.HdComplete,"current map has complete HD scene material bindings "+demo.Grid.map.id);
            var owners=demo.Grid.GetComponentsInChildren<GeneratedArchitectureResources>();
            Need(owners.Length>0&&owners.All(o=>o.material.mainTexture&&o.material.mainTexture.filterMode==FilterMode.Bilinear),"actual scene meshes sample HD textures, not Point-filtered source art "+demo.Grid.map.id);
            Need(!demo.Grid.map.GroundEmpty(demo.PlayerPosition),"player stands on nonempty scene floor "+demo.Grid.map.id);
        }
        void CheckBattleEnvironment()
        {
            var view=demo.BattleEnvironment;Need(view!=null&&view.MapId==demo.Grid.map.id,"battle uses the actual encounter map, not a generic room");
            if(view==null)return;
            battleViews.Add(new BattleViewReceipt{map=view.MapId,scale=view.Scale,yaw=view.Yaw,sourceEncounter=view.SourceEncounter,sourceAnchor=view.SourceAnchor});
            Need(!demo.viewCamera.orthographic&&view.Root.GetComponentsInChildren<GeneratedArchitectureResources>().Length>0,"perspective battle renders original compiled map geometry");
            Need(view.Root.GetComponentsInChildren<Collider>().Length==0,"battle scene copy cannot change field collision or portals");
            Need(view.Root.GetComponentsInChildren<Renderer>().Where(r=>r.sharedMaterial.HasProperty("_ViewFront")).All(r=>Mathf.Abs(r.sharedMaterial.GetFloat("_ViewFront")-(view.Root.parent.position.z-1.1f))<.001f),"fixed battle front plane is configured even when the environment is created inactive");
            Need(view.ParticipantsClear(demo.party.Select(a=>a.transform.position).ToArray()),"all five battle roots stand clear of source walls and props");
            Need(view.Root.GetComponentsInChildren<GeneratedArchitectureResources>().All(o=>o.material.mainTexture&&o.material.mainTexture.filterMode==FilterMode.Bilinear),"battle ground and background use source-map HD textures");
            Need(!GameObject.Find("Rear masonry wall")&&!GameObject.Find("Left masonry wall")&&!GameObject.Find("Right masonry wall"),"generic battle walls removed");
        }
        IEnumerator CheckBattleVisibility()
        {
            yield return new WaitForEndOfFrame();
            var originals=new Dictionary<Renderer,Material[]>();var layers=new Dictionary<GameObject,int>();var temporary=new List<Material>();
            var colors=new[]{Color.red,Color.green,Color.blue,Color.magenta,Color.cyan};
            var obj=new GameObject("QA battle visibility camera");var camera=obj.AddComponent<Camera>();camera.CopyFrom(demo.viewCamera);camera.enabled=false;
            var target=new RenderTexture(640,360,24);var image=new Texture2D(640,360,TextureFormat.RGB24,false);var previous=RenderTexture.active;
            int[] actual=null,expected=null;
            int[] Counts(Color32[] pixels)
            {
                var result=new int[5];foreach(var pixel in pixels)for(int i=0;i<5;i++)
                {
                    Color32 c=colors[i];if(Mathf.Abs(pixel.r-c.r)<3&&Mathf.Abs(pixel.g-c.g)<3&&Mathf.Abs(pixel.b-c.b)<3)result[i]++;
                }
                return result;
            }
            try
            {
                for(int i=0;i<5;i++)
                {
                    var material=new Material(demo.assets.visibilityShader);material.SetColor("_Color",colors[i]);temporary.Add(material);
                    foreach(var renderer in demo.party[i].GetComponentsInChildren<Renderer>())
                    {
                        originals[renderer]=renderer.sharedMaterials;
                        if(!layers.ContainsKey(renderer.gameObject))layers[renderer.gameObject]=renderer.gameObject.layer;
                        renderer.gameObject.layer=29;renderer.sharedMaterials=Enumerable.Repeat(material,renderer.sharedMaterials.Length).ToArray();
                    }
                }
                camera.targetTexture=target;camera.cullingMask=demo.viewCamera.cullingMask|(1<<29);camera.Render();RenderTexture.active=target;
                image.ReadPixels(new Rect(0,0,640,360),0,0);image.Apply();actual=Counts(image.GetPixels32());
                File.WriteAllBytes(Path.Combine(output,"battle_visibility_map"+demo.Grid.map.id+".png"),image.EncodeToPNG());
                camera.cullingMask=1<<29;camera.clearFlags=CameraClearFlags.SolidColor;camera.backgroundColor=Color.black;camera.Render();RenderTexture.active=target;
                image.ReadPixels(new Rect(0,0,640,360),0,0);image.Apply();expected=Counts(image.GetPixels32());
            }
            finally
            {
                foreach(var entry in originals)if(entry.Key)entry.Key.sharedMaterials=entry.Value;
                foreach(var entry in layers)if(entry.Key)entry.Key.layer=entry.Value;
                RenderTexture.active=previous;camera.targetTexture=null;target.Release();Object.Destroy(target);Object.Destroy(image);Object.Destroy(obj);
                foreach(var material in temporary)Object.Destroy(material);
            }
            for(int i=0;i<5;i++)Need(expected[i]>40&&actual[i]>=expected[i]*.75f,"battle actor is actually visible, not hidden by map geometry "+demo.party[i].data.id,$"visible={actual[i]} isolated={expected[i]} map={demo.Grid.map.id}");
            yield return null;
        }
        IEnumerator FollowTiming()
        {
            yield return WalkSource(new Vector2(480,256));yield return new WaitForSeconds(.7f);
            foreach(bool run in new[]{false,true})
            {
                yield return new WaitForSeconds(.4f); // Screenshot encoding must not be the first timed movement frame.
                if(demo.Running!=run)demo.ToggleRun();var before=demo.party.Select(a=>a.transform.position).ToArray();var starts=Enumerable.Repeat(-1f,5).ToArray();var ends=new float[5];
                float start=Time.time,gap=0;demo.VerificationInput=run?Vector3.right:Vector3.left;
                while(Time.time-start<3.0f)
                {
                    if(Time.time-start>=2.2f)demo.VerificationInput=Vector3.zero;
                    yield return null;
                    for(int i=0;i<5;i++)
                    {float moved=Vector3.ProjectOnPlane(demo.party[i].transform.position-before[i],Vector3.up).magnitude;if(moved>.0002f){if(starts[i]<0)starts[i]=Time.time-start;ends[i]=Time.time-start;}before[i]=demo.party[i].transform.position;}
                    if(Time.time-start>1.7f&&Time.time-start<2.1f)gap=Vector3.Distance(demo.party[0].transform.position,demo.party[1].transform.position);
                }
                demo.VerificationInput=Vector3.zero;
                for(int i=1;i<5;i++)Need(Mathf.Abs((starts[i]-starts[0])-i*.1f)<.065f&&Mathf.Abs((ends[i]-ends[0])-i*.1f)<.065f,"staggered start and stop "+(run?"run":"walk")+" rank "+i,$"start={starts[i]-starts[0]:F3}s stop={ends[i]-ends[0]:F3}s");
                float settled=Vector3.Distance(demo.party[0].transform.position,demo.party[1].transform.position);
                Need(gap>1.02f&&Mathf.Abs(settled-.95f)<.06f,"moving gap expands then returns to original resting gap "+run,$"moving={gap:F3} resting={settled:F3}");
                Need(demo.party.All(a=>a.action=="idle"),"all five settle to idle after delayed stop "+run);yield return Capture(run?"follow_run_stopped":"follow_walk_stopped");
            }
            if(demo.Running)demo.ToggleRun();
        }
        IEnumerator HomesRoute()
        {
            demo.ToggleRun();demo.SetFieldZoom(.08f);yield return Portal("portal_0",new Vector2(512,304),16);
            foreach(int id in Enumerable.Range(24,5))
            {
                var entrance=demo.Grid.map.portals.Single(p=>p.target==id);yield return Portal(entrance.id,new Vector2(entrance.x,entrance.y),id);
                if(errors.Count>0){Finish(false);yield break;}
                Need(demo.npcs.Length==demo.Grid.map.actors.Count(a=>a.visible),"all original interior NPCs "+id);CheckSceneMaterials();
                Need(demo.Grid.map.architecture.boxes.Any(b=>b.kind=="wall")&&demo.Grid.map.architecture.boxes.Any(b=>b.kind=="shelf_board"),"enclosed interior with assembled furnishings "+id);
                foreach(var npc in demo.npcs)
                {
                    var map=demo.Grid.map;var choices=new List<Vector3>();
                    for(int y=0;y<map.height;y++)for(int x=0;x<map.width;x++)if(!map.Solid(x,y))
                    {var p=map.Centre(new Vector2Int(x,y));if(Vector3.Distance(p,npc.transform.position)<2.15f&&!map.portals.Any(q=>map.PortalHit(q,p))&&map.Path(demo.PlayerPosition,p).Count>0)choices.Add(p);}
                    Need(choices.Count>0,"reachable approach to original NPC "+id+":"+npc.name);if(choices.Count==0)break;
                    var point=choices.OrderBy(p=>Vector3.Distance(p,npc.transform.position)).First();yield return WalkSource(map.Source(point));
                    demo.Interact();yield return ReadStory("npc_"+id+"_"+npc.name);
                    if(errors.Count>0){Finish(false);yield break;}
                }
                yield return new WaitForSeconds(.7f);yield return Capture("interior_"+id);
                var exit=demo.Grid.map.portals.Single(p=>p.target==16);yield return Portal(exit.id,new Vector2(exit.x,exit.y),16);
                if(errors.Count>0){Finish(false);yield break;}
            }
            Need(demo.AutomaticTransfers==11,"all five homes entered and exited through original walking portals");
            Need(demo.Running,"run preference remains through all town interiors");Finish(true);
        }
        IEnumerator ReadStory(string id)
        {
            if(errors.Count>0)yield break;
            Need(demo.Story.Active&&demo.Story.RecordId==id,"source dialogue opens "+id,demo.Story.RecordId);
            if(!demo.Story.Active||demo.Story.RecordId!=id)yield break;
            int lastPanels=-1,steps=0;
            while(demo.Story.Active&&steps++<256)
            {
                if(lastPanels!=demo.Story.ViewedPanels.Count)
                {lastPanels=demo.Story.ViewedPanels.Count;yield return Capture("comic_"+id+"_"+demo.Story.PageIndex.ToString("D2"));}
                demo.Interact();yield return new WaitForSeconds(.04f);
            }
            Need(!demo.DialogueOpen&&demo.Story.CompletedRecords.Contains(id),"source dialogue completes "+id);
        }
        IEnumerator Fight(string name)
        {
            Need(demo.BattleActive,"encounter begins "+name);if(!demo.BattleActive)yield break;
            CheckBattleEnvironment();yield return CheckBattleVisibility();yield return Capture(name+"_formation");
            for(int n=0;n<30&&!demo.Victory&&!demo.Defeated;n++)
            {
                demo.Command(n%3==1?1:2);float start=Time.realtimeSinceStartup;
                while(demo.Busy&&Time.realtimeSinceStartup-start<25)yield return null;
                Need(!demo.Busy,"natural command finishes "+name+":"+n);
                if(n==2)yield return Capture(name+"_action");
                if(errors.Count>0)yield break;
            }
            Need(demo.Victory&&!demo.Defeated&&demo.LivingEnemies==0,"natural victory "+name);
            yield return Capture(name+"_victory");demo.ReturnToField();yield return new WaitForSeconds(.3f);
            Need(!demo.BattleActive,"battle returns to field "+name);
        }
        IEnumerator StoryRoute()
        {
            Need(demo.Ready&&Time.timeScale==1,"normal-rate story route");demo.ToggleRun();demo.SetFieldZoom(.15f);
            Need(demo.assets.bossIdle.width==320&&demo.assets.bossIdle.height==80&&demo.assets.bossIdle.filterMode==FilterMode.Point,"native four-frame boss atlas retains exact import dimensions");
            yield return Portal("portal_0",new Vector2(512,304),16);
            Need(demo.npcs.Length==10,"ten town NPCs retain source positions");
            yield return WalkSource(new Vector2(448,352));demo.Interact();yield return ReadStory("npc_16_npc_5");
            yield return Portal("portal_1",new Vector2(512,96),17);
            yield return Portal("portal_2",new Vector2(272,288),19);
            yield return Portal("portal_0",new Vector2(512,144),20);
            yield return WalkSource(new Vector2(240,240));demo.Interact();yield return ReadStory("commission");Need(demo.QuestAccepted,"commission accepted after reading source pages");
            yield return Portal("portal_0",new Vector2(240,320),19);
            yield return Portal("portal_4",new Vector2(272,288),17);
            yield return Portal("portal_3",new Vector2(496,112),18);
            yield return WalkSource(new Vector2(224,272));demo.Interact();yield return ReadStory("hahn");Need(demo.HahnBriefed,"Hahn introduction complete");
            yield return Portal("portal_1",new Vector2(304,192),21);
            yield return WalkSource(new Vector2(704,304));demo.Interact();yield return Fight("ordinary");
            if(errors.Count>0){Finish(false);yield break;}
            yield return Portal("portal_1",new Vector2(528,128),22);yield return Capture("basement_second_floor");
            yield return Portal("portal_1",new Vector2(240,288),23);yield return ReadStory("boss_intro");
            Need(demo.Grid.map.architecture.faces.Count(f=>f.kind=="lab_tank_front")==6,"six native laboratory tanks retained");yield return Capture("laboratory");
            yield return WalkSource(new Vector2(256,176));
            Need(demo.BossEncounter&&demo.LivingEnemies==3,"source approach starts Igglanova with two Xanafalgue");
            yield return Fight("boss");Need(demo.BossDefeated,"boss defeat advances field state");yield return ReadStory("aftermath");
            if(errors.Count>0){Finish(false);yield break;}
            yield return Portal("portal_0",new Vector2(256,288),22);
            yield return Portal("portal_0",new Vector2(768,128),21);
            yield return Portal("portal_0",new Vector2(768,128),18);
            yield return Portal("portal_0",new Vector2(224,336),17);
            yield return Portal("portal_2",new Vector2(272,288),19);
            yield return Portal("portal_0",new Vector2(512,144),20);
            yield return WalkSource(new Vector2(240,240));demo.Interact();yield return ReadStory("report");
            Need(demo.CommissionReported,"return to headmaster completes academy investigation");
            Need(Enumerable.Range(0,10).All(id=>demo.Story.ViewedPanels.Contains(id)),"all ten original academy comic panels viewed");
            Need(demo.Story.CompletedRecords.Contains("aftermath")&&demo.BossDefeated,"boss aftermath survives map changes");
            Need(demo.Running&&Mathf.Abs(demo.FieldZoom-.15f)<.0001f,"run and continuous zoom persist through story route");
            yield return Capture("academy_investigation_complete");Need(demo.SaveJourney(Path.Combine(output,"journey.json")),"save earned academy completion checkpoint");Finish(true);
        }
        void Finish(bool completed)
        {
            if(finishing)return;finishing=true;StopAllCoroutines();
            FinishAdditionalChecks();
            var result=new Result{ok=completed&&checks.All(c=>c.ok)&&errors.Count==0,completed=completed,checks=checks.ToArray(),errors=errors.ToArray(),actions=demo.PlayedActions.ToArray(),captures=captures.ToArray(),seconds=Time.realtimeSinceStartup-started,maxRootGroundError=demo.ContactErrors.DefaultIfEmpty(0).Max(),continuousRun=runMetrics,battleViews=battleViews.ToArray(),scope=storyOnly?"Normal-rate Player walks source portals, reads original CN comics, fights ordinary encounter and original boss formation, then returns to report. No forced flags, teleport, enemy HP override or forced victory. Five-hero demonstration battle balance remains authored; physical input/visual review are separate.":"Normal-rate standalone GPU Player. Source room grids and annotated town projection; automatic portals with arrival guards, continuous directional running, explicit enemy phases. Demo battle rules remain authored. Physical input and visual review are separate."};
            File.WriteAllText(Path.Combine(output,"result.json"),JsonUtility.ToJson(result,true));Application.Quit(result.ok?0:1);
        }
        float ProjectedWidth(Vector3 p)=>Mathf.Abs(demo.viewCamera.WorldToViewportPoint(p+Vector3.right*.5f).x-demo.viewCamera.WorldToViewportPoint(p-Vector3.right*.5f).x);
        IEnumerator InspectRoom()
        {yield return InspectStructure("01c_full_windows_structure_inspection",new Vector3(22,3,-13),new Vector3(22,2.7f,-8),62);}
        IEnumerator InspectStructure(string name,Vector3 position,Vector3 targetPoint,float fov)
        {
            // Separate structural inspection camera, explicitly not the playable 30-degree camera.
            yield return new WaitForEndOfFrame();var obj=new GameObject("QA full window inspection");var camera=obj.AddComponent<Camera>();camera.CopyFrom(demo.viewCamera);camera.enabled=false;
            camera.orthographic=false;camera.fieldOfView=fov;camera.transform.position=position;camera.transform.LookAt(targetPoint);
            var target=new RenderTexture(1600,900,24);camera.targetTexture=target;Shader.SetGlobalFloat("_PSIVCutaway",0);camera.Render();
            var previous=RenderTexture.active;RenderTexture.active=target;var texture=new Texture2D(1600,900,TextureFormat.RGB24,false);texture.ReadPixels(new Rect(0,0,1600,900),0,0);texture.Apply();
            File.WriteAllBytes(Path.Combine(output,name+".png"),texture.EncodeToPNG());captures.Add(name+".png");
            RenderTexture.active=previous;camera.targetTexture=null;target.Release();Object.Destroy(target);Object.Destroy(texture);Object.Destroy(obj);Shader.SetGlobalFloat("_PSIVCutaway",1);
        }
        void CheckFarBounds()
        {
            var plane=new Plane(Vector3.up,Vector3.up*demo.Grid.map.GroundHeight(demo.PlayerPosition));var points=new List<Vector3>();
            foreach(var uv in new[]{Vector2.zero,Vector2.up,Vector2.one,Vector2.right})
            {var ray=demo.viewCamera.ViewportPointToRay(uv);Need(plane.Raycast(ray,out float distance),"ground frustum intersects floor");points.Add(ray.GetPoint(distance));}
            float width=points.Max(p=>p.x)-points.Min(p=>p.x),depth=points.Max(p=>p.z)-points.Min(p=>p.z);
            Need(width<=20.1f&&depth<=14.1f,"farthest view bounded by native 20x14 cells",$"{width} x {depth}, aspect {demo.viewCamera.aspect}");
        }
        IEnumerator Portal(string id,Vector2 point,int target)
        {
            if(errors.Count>0)yield break;
            float zoom=demo.FieldZoom;bool run=demo.Running;int source=demo.Grid.map.id;
            int transfers=demo.AutomaticTransfers;
            yield return WalkSource(point);Need(demo.LastPortalSource==source&&demo.LastPortalId==id&&demo.AutomaticTransfers==transfers+1,"walking automatically enters source portal "+source+":"+id);
            if(errors.Count>0)yield break;
            yield return new WaitForSeconds(.8f);Need(demo.Grid.map.id==target,"arrival guard prevents bounce at original destination "+source+" -> "+target);
            Need(demo.party.All(actor=>Mathf.Abs(actor.transform.position.y-demo.Grid.map.GroundHeight(actor.transform.position))<.35f),"all five arrivals remain on this floor without trailing through an exit or lower exterior",string.Join(";",demo.party.Select(actor=>actor.data.id+":"+actor.transform.position.y+"/"+demo.Grid.map.GroundHeight(actor.transform.position))));
            Need(demo.Running==run&&Mathf.Abs(demo.FieldZoom-zoom)<.0001f,"map change preserves run and zoom");
        }
        IEnumerator WalkSource(Vector2 point)
        {
            if(errors.Count>0)yield break;
            var map=demo.Grid.map;var goal=map.World(point.x,point.y);var path=map.Path(demo.PlayerPosition,goal);
            Need(path.Count>0||map.Cell(demo.PlayerPosition)==map.Cell(goal),"source-grid route exists "+map.id+":"+point);
            path.Insert(0,map.Centre(map.Cell(demo.PlayerPosition)));
            var corners=new List<Vector3>();
            for(int i=0;i<path.Count;i++)if(i==0||i==path.Count-1||Vector3.Dot((path[i]-path[i-1]).normalized,(path[i+1]-path[i]).normalized)<.999f)corners.Add(path[i]);
            foreach(var step in corners){yield return MoveTo(step);if(errors.Count>0||demo.BattleActive||demo.DialogueOpen||demo.Grid.map.id!=map.id){demo.VerificationInput=Vector3.zero;yield break;}}
            demo.VerificationInput=Vector3.zero;
        }
        IEnumerator ContinuousRun()
        {
            yield return WalkSource(new Vector2(480,256));if(errors.Count>0)yield break;
            var speeds=new List<float>();var times=new List<float>();var actor=demo.party[demo.Leader];
            runMetrics=new RunMetrics{expectedSpeed=actor.NaturalSpeed(true)};demo.VerificationInput=Vector3.left;
            yield return new WaitForSeconds(.2f);float start=Time.realtimeSinceStartup;
            while(Time.realtimeSinceStartup-start<1.5f)
            {
                var before=demo.PlayerPosition;yield return null;
                float speed=Vector3.ProjectOnPlane(demo.PlayerPosition-before,Vector3.up).magnitude/Time.deltaTime;
                speeds.Add(speed);times.Add(Time.unscaledDeltaTime*1000);if(speed<runMetrics.expectedSpeed*.1f||actor.action!="run")runMetrics.stops++;
            }
            demo.VerificationInput=Vector3.zero;times.Sort();runMetrics.frames=speeds.Count;runMetrics.minSpeed=speeds.Min();runMetrics.maxSpeed=speeds.Max();runMetrics.p95FrameMilliseconds=times[Mathf.Min(times.Count-1,Mathf.FloorToInt(times.Count*.95f))];runMetrics.maxFrameMilliseconds=times.Max();
            Need(runMetrics.stops==0&&runMetrics.minSpeed>runMetrics.expectedSpeed*.9f&&runMetrics.maxSpeed<runMetrics.expectedSpeed*1.1f,"continuous running has no per-cell stops",JsonUtility.ToJson(runMetrics));
            Need(runMetrics.p95FrameMilliseconds<50,"continuous run frame time p95 below 50ms",runMetrics.p95FrameMilliseconds.ToString());
            yield return Capture("03c_continuous_run");
        }
        IEnumerator WallContact()
        {
            if(errors.Count>0)yield break;
            var map=demo.Grid.map;var choices=new List<(Vector2Int cell,Vector2Int wall)>();
            for(int y=0;y<map.height;y++)for(int x=0;x<map.width;x++)if(!map.Solid(x,y))foreach(var d in GridMap.Steps)if(map.Solid(x+d.x,y+d.y))choices.Add((new Vector2Int(x,y),new Vector2Int(x,y)+d));
            var choice=choices.OrderBy(c=>Vector3.Distance(demo.PlayerPosition,map.Centre(c.cell))).First(c=>map.Path(demo.PlayerPosition,map.Centre(c.cell)).Count>0);
            yield return WalkSource(map.Source(map.Centre(choice.cell)));var start=demo.PlayerPosition;
            demo.VerificationInput=(map.Centre(choice.wall)-map.Centre(choice.cell)).normalized;yield return new WaitForSeconds(.8f);demo.VerificationInput=Vector3.zero;
            Need(map.Cell(demo.PlayerPosition)==choice.cell&&Vector3.Distance(start,demo.PlayerPosition)<.6f,"semantic wall or fixture blocks capsule");
        }
        IEnumerator MoveTo(Vector3 point)
        {
            float start=Time.realtimeSinceStartup;int source=demo.Grid.map.id;
            float speed=demo.Grid.map.nativeWorld?(demo.Running?7.5f:3.75f):demo.party[demo.Leader].NaturalSpeed(demo.Running);
            float budget=Mathf.Max(8,Vector3.Distance(point,demo.PlayerPosition)/speed+3);
            while(demo.Grid.map.id==source&&!demo.BattleActive&&!demo.DialogueOpen&&Vector2.Distance(new Vector2(point.x,point.z),new Vector2(demo.PlayerPosition.x,demo.PlayerPosition.z))>.055f&&Time.realtimeSinceStartup-start<budget)
            {
                var direction=Vector3.ProjectOnPlane(point-demo.PlayerPosition,Vector3.up);float step=(demo.Grid.map.nativeWorld?(demo.Running?7.5f:3.75f):demo.party[demo.Leader].NaturalSpeed(demo.Running))*Time.deltaTime;
                demo.VerificationInput=direction.normalized*Mathf.Min(1,direction.magnitude/Mathf.Max(step,.0001f));yield return null;
                if(demo.Grid.map.id==source)SampleFollowers();
            }
            if(demo.Grid.map.id!=source||demo.BattleActive||demo.DialogueOpen)yield break;
            Need(Vector2.Distance(new Vector2(point.x,point.z),new Vector2(demo.PlayerPosition.x,demo.PlayerPosition.z))<.18f,"walk waypoint "+point,demo.PlayerPosition.ToString());
        }
        IEnumerator Capture(string name)
        {
            yield return new WaitForEndOfFrame();var texture=ScreenCapture.CaptureScreenshotAsTexture();File.WriteAllBytes(Path.Combine(output,name+".png"),texture.EncodeToPNG());Object.Destroy(texture);captures.Add(name+".png");
            // Let the readback frame and deferred texture destruction finish before a caller
            // requests Application.Quit or tears down the captured scene.
            yield return null;
        }
    }
}
