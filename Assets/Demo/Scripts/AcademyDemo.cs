using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    public sealed class AcademyDemo:MonoBehaviour
    {
        public DemoAssets assets;
        public Camera viewCamera;
        public ActorView[] party{get;private set;}
        public ActorView[] npcs{get;private set;}
        public bool Ready{get;private set;}
        public bool BattleActive{get;private set;}
        public bool Busy{get;private set;}
        public bool Victory{get;private set;}
        public bool Defeated{get;private set;}
        public bool DialogueOpen{get;private set;}
        public bool QuestAccepted{get;private set;}
        public bool HahnBriefed{get;private set;}
        public bool BossDefeated{get;private set;}
        public bool CommissionReported{get;private set;}
        public bool BossEncounter{get;private set;}
        public bool BossReady=>QuestAccepted&&HahnBriefed&&!BossDefeated&&Grid.map.id==23;
        [Serializable] public sealed class HitReceipt
        {
            public string actor;public bool ranged;public int target,damage,hpBefore,hpAfter;
            public float launchedAt,arrivedAt,damagedAt,hiddenAt=-1;
        }
        public readonly List<HitReceipt> Hits=new List<HitReceipt>();
        public AcademyStory Story{get;private set;}
        public bool Running{get;private set;}
        public int CurrentHero{get;private set;}
        public int CompletedActions{get;private set;}
        public bool EnemyPhase{get;private set;}
        public int EnemyActionCount{get;private set;}
        public int NpcVisits{get;private set;}
        public int Leader{get;private set;}
        public bool ChazClaymore=>chazClaymore;
        public Vector3 PlayerPosition=>party[Leader].transform.position;
        public Quaternion FieldRotation=>Quaternion.Euler(30,0,0);
        public OriginalGrid Grid{get;private set;}
        public float FieldZoom{get;private set;}
        public Vector3 FieldFocus=>PlayerPosition+Vector3.up*(party[Leader].data.sourceHeight*.65f);
        public int MapVisits{get;private set;}
        public int LastPortalSource{get;private set;}
        public string LastPortalId{get;private set;}
        public int AutomaticTransfers{get;private set;}
        public void SetFieldZoom(float value){FieldZoom=Mathf.Clamp01(value);}
        public bool FullArchitecture{get;private set;}
        public bool LeaderOcclusionProtection=false;
        public void ToggleArchitecture(){FullArchitecture=!FullArchitecture;}
        string JourneyPath=>System.IO.Path.Combine(Application.persistentDataPath,"Journey25D","checkpoint.json");
        public bool SaveJourney(string path)
        {
            if(!CommissionReported||BattleActive||Busy||DialogueOpen)return false;
            JourneyCheckpoint.Write(path,new JourneyCheckpoint{map=Grid.map.id,leader=Leader,sourcePosition=Grid.map.Source(PlayerPosition),quest=QuestAccepted,hahn=HahnBriefed,boss=BossDefeated,reported=CommissionReported,ordinaryCleared=ordinaryCleared,running=Running,zoom=FieldZoom,completedRecords=Story.CompletedRecords.ToArray(),viewedPanels=Story.ViewedPanels.ToArray()});return true;
        }
        public bool LoadJourney(string path)
        {
            if(BattleActive||Busy||DialogueOpen||!System.IO.File.Exists(path))return false;
            JourneyCheckpoint state;
            try{state=JsonUtility.FromJson<JourneyCheckpoint>(System.IO.File.ReadAllText(path));if(state==null||!state.Valid(assets.maps))return false;}
            catch(Exception e){Debug.LogWarning("Journey checkpoint rejected: "+e.Message);return false;}
            QuestAccepted=state.quest;HahnBriefed=state.hahn;BossDefeated=state.boss;CommissionReported=state.reported;ordinaryCleared=state.ordinaryCleared;bossIntroSeen=true;
            Running=state.running;FieldZoom=state.zoom;Leader=state.leader;Story.CompletedRecords.Clear();Story.CompletedRecords.AddRange(state.completedRecords);Story.ViewedPanels.Clear();foreach(int id in state.viewedPanels)Story.ViewedPanels.Add(id);
            LoadMap(state.map,state.sourcePosition,4);return true;
        }
        float displayedZoom,noticeUntil;
        Vector3? encounterPosition;
        GameObject encounterObject;bool ordinaryCleared,bossIntroSeen,bossApproachArmed=true,fieldEncounter;
        public readonly List<string> PlayedActions=new List<string>();
        public readonly List<float> ContactErrors=new List<float>();
        public Vector3 VerificationInput{get;set;}
        public bool Checking{get;private set;}
        GameObject fieldRoot,battleRoot;
        NativeWorldView worldView;
        readonly HashSet<ActorView> petrifiedNpcs=new HashSet<ActorView>();
        BattleScene battleScene;
        public BattleScene BattleEnvironment=>battleScene;
        ActorView battleMovingActor;
        public ActorView BattleMovingActor=>battleMovingActor;
        CharacterController motor;
        readonly List<Vector3> trail=new List<Vector3>();
        struct MotionStamp{public float time,distance;public bool running;}
        readonly List<MotionStamp> motionHistory=new List<MotionStamp>();
        float leaderDistance,battleStartedAt;
        public const float FollowDelaySeconds=.1f;
        readonly HashSet<string> arrivalPortals=new HashSet<string>();
        Vector3[] fieldPositions,fieldScales;Quaternion[] fieldRotations;
        readonly Vector3 arena=new Vector3(0,0,65);
        EnemyView[] enemyFaces;string[] enemyNames;int[] enemyHp={135,135};int[] heroHp={50,50,50,50,50};
        public int ModelEnemyCount=>enemyFaces?.Count(e=>e&&e.Is3D)??0;
        public int EnemyAttackPivotCount=>enemyFaces?.Where(e=>e&&e.Is3D).Sum(e=>e.AttackPivotCount)??0;
        public float MaxEnemyRootDrift{get;private set;}
        public int LivingEnemies=>enemyHp.Count(h=>h>0);
        public int EnemyHealth(int index)=>enemyHp[index];
        public bool EnemyVisible(int index)=>enemyFaces[index].Renderers.Any(r=>r&&r.enabled&&r.gameObject.activeInHierarchy);
        int[] attackIndex=new int[5];bool chazClaymore;
        readonly int[] battleOrder={3,1,0,2,4};
        string message="与院长交谈，再调查地下入口。",dialogueSpeaker="",dialogueText="";
        Material shadowMaterial;
        Font font;GUIStyle label,small,title,button;
        Texture2D panel;

        void Start()
        {
            bool storyCheck=Array.IndexOf(Environment.GetCommandLineArgs(),"--story-check")>=0;
            Checking=storyCheck||Array.IndexOf(Environment.GetCommandLineArgs(),"--demo-check")>=0||Array.IndexOf(Environment.GetCommandLineArgs(),"--homes-check")>=0||Array.IndexOf(Environment.GetCommandLineArgs(),"--check-route")>=0;
            Application.runInBackground=true;QualitySettings.vSyncCount=1;
            viewCamera.nearClipPlane=.05f;viewCamera.farClipPlane=150;
            viewCamera.backgroundColor=new Color(.35f,.43f,.5f);viewCamera.clearFlags=CameraClearFlags.SolidColor;
            var light=new GameObject("Source character daylight").AddComponent<Light>();light.type=LightType.Directional;light.shadows=LightShadows.Soft;
            light.shadowStrength=.65f;light.shadowBias=.025f;light.shadowNormalBias=.15f;
            QualitySettings.shadows=ShadowQuality.All;QualitySettings.shadowResolution=ShadowResolution.High;QualitySettings.shadowDistance=80;QualitySettings.shadowCascades=4;
            var environment=new GameObject("Preserved native character lighting").AddComponent<MavuikaOriginalEnvironment>();environment.mainLight=light;environment.sourceHour=12;environment.Apply();
            Shader.SetGlobalFloat("_OutlineCorrectionWidth",1);Shader.SetGlobalFloat("_ES_AvatarRimWidthScale",1);
            shadowMaterial=new Material(assets.shadowShader);
            party=assets.party.Select(a=>CreateActor(a,Vector3.zero)).ToArray();
            Story=new AcademyStory(assets.story);
            LoadMap(17,new Vector2(496,288),4);
            BuildBattle();battleRoot.SetActive(false);
            font=Resources.Load<Font>("Fonts/NotoSansCJKsc-Regular");
            if(!font)throw new InvalidOperationException("Bundled CJK font is missing");
            panel=Texture2D.whiteTexture;
            Ready=true;UpdateCamera(true);
            var args=Environment.GetCommandLineArgs();int resume=Array.IndexOf(args,"--resume-journey");
            if(resume>=0&&(resume+1>=args.Length||!LoadJourney(args[resume+1])))throw new InvalidOperationException("Earned journey checkpoint could not be loaded");
            if(Checking)gameObject.AddComponent<DemoVerification>().demo=this;
        }
        ActorView CreateActor(Actor data,Vector3 position)
        {
            var root=new GameObject(data.label);root.transform.position=position;
            var actor=root.AddComponent<ActorView>();actor.Configure(data);
            var shadow=Quad("Contact shadow",root.transform,new Vector3(0,.018f,0),Quaternion.Euler(90,0,0),new Vector2(.8f,.65f),shadowMaterial);
            return actor;
        }
        void SetMotor()
        {
            if(motor)DestroyImmediate(motor);
            motor=party[Leader].gameObject.AddComponent<CharacterController>();motor.height=1.65f;motor.radius=.22f;motor.center=Vector3.up*.86f;
            motor.skinWidth=.025f;motor.stepOffset=.3f;motor.minMoveDistance=0;
        }
        void ResetTrail()
        {
            trail.Clear();trail.Add(PlayerPosition);var cell=Grid.map.Cell(PlayerPosition);var visited=new HashSet<Vector2Int>{cell};
            leaderDistance=0;motionHistory.Clear();motionHistory.Add(new MotionStamp{time=Time.time-1,distance=0,running=Running});
            motionHistory.Add(new MotionStamp{time=Time.time,distance=0,running=Running});
            for(int i=0;i<8;i++)
            {
                var next=GridMap.Steps.Select(d=>cell+d).FirstOrDefault(p=>!Grid.map.Solid(p.x,p.y)&&!visited.Contains(p)
                    &&Grid.map.CanStep(cell,p)
                    &&!Grid.map.portals.Any(portal=>Grid.map.PortalHit(portal,Grid.map.Centre(p))));
                if(next==Vector2Int.zero)break;visited.Add(next);cell=next;trail.Add(Grid.map.Centre(cell));
            }
        }
        public void ToggleRun(){Running=!Running;}
        public void ToggleChazWeapon(){chazClaymore=!chazClaymore;message="鲁迪："+(chazClaymore?"双手剑":"单手剑");}
        public void SwitchLeader()
        {
            if(BattleActive || Busy || DialogueOpen)return;
            var positions=Enumerable.Range(0,party.Length).Where(i=>i!=Leader).Select(i=>party[i].transform.position).ToArray();
            var rotations=Enumerable.Range(0,party.Length).Where(i=>i!=Leader).Select(i=>party[i].transform.rotation).ToArray();
            var old=PlayerPosition;var facing=party[Leader].transform.rotation;motor.enabled=false;Leader=(Leader+1)%party.Length;
            party[Leader].transform.SetPositionAndRotation(old,facing);int rank=0;
            for(int i=0;i<party.Length;i++)if(i!=Leader){party[i].transform.SetPositionAndRotation(positions[rank],rotations[rank]);rank++;}
            SetMotor();
        }
        void Update()
        {
            if(!Ready)return;
            if(Input.GetKeyDown(KeyCode.F7))ToggleChazWeapon();
            if(Input.GetKeyDown(KeyCode.F2)&&!Grid.map.nativeWorld)ToggleArchitecture();
            if(BattleActive)
            {
                if(BossEncounter){int frame=Mathf.FloorToInt(Time.time*5)%4;enemyFaces[1].SetAtlasRect(new Vector4(.25f,1,frame*.25f,0));}
                foreach(var actor in party)if(actor!=battleMovingActor)actor.Advance(Time.deltaTime);
                if(!Checking && !Busy)
                {
                    if((Victory||Defeated) && (Input.GetKeyDown(KeyCode.Return)||Input.GetKeyDown(KeyCode.E)))ReturnToField();
                    else if(!Victory&&!Defeated)
                    {
                        if(Input.GetKeyDown(KeyCode.J)||Input.GetKeyDown(KeyCode.Space))Command(0);
                        if(Input.GetKeyDown(KeyCode.K))Command(1);
                        if(Input.GetKeyDown(KeyCode.L))Command(2);
                    }
                }
                UpdateCamera(false);return;
            }
            foreach(var npc in npcs)if(!petrifiedNpcs.Contains(npc))npc.Advance(Time.deltaTime);
            if(!Checking)
            {
                if(Input.GetKeyDown(KeyCode.X)||Input.GetKeyDown(KeyCode.JoystickButton1))ToggleRun();
                if(Input.GetKeyDown(KeyCode.Tab))SwitchLeader();
                if(Input.GetKeyDown(KeyCode.F6)){message=SaveJourney(JourneyPath)?"旅程检查点已保存":"完成学院回报后才能保存检查点";noticeUntil=Time.time+4;}
                if(Input.GetKeyDown(KeyCode.F9)){message=LoadJourney(JourneyPath)?"旅程检查点已载入":"没有有效的旅程检查点";noticeUntil=Time.time+4;}
                if(Input.GetKeyDown(KeyCode.E)||Input.GetKeyDown(KeyCode.Return))Interact();
                if(Input.GetKeyDown(KeyCode.F5)&&!DialogueOpen)StartBattle();
                float held=(Input.GetKey(KeyCode.Equals)||Input.GetKey(KeyCode.KeypadPlus)?1:0)-(Input.GetKey(KeyCode.Minus)||Input.GetKey(KeyCode.KeypadMinus)?1:0);
                if(!Grid.map.nativeWorld)
                {
                    SetFieldZoom(FieldZoom+Input.mouseScrollDelta.y*.1f+held*Time.deltaTime*.6f);
                    if(Input.GetKeyDown(KeyCode.Home))SetFieldZoom(0);
                }
            }
            if(BattleActive)return;
            Vector3 input=VerificationInput;
            if(!Checking)
            {
                float x=(Input.GetKey(KeyCode.D)||Input.GetKey(KeyCode.RightArrow)?1:0)-(Input.GetKey(KeyCode.A)||Input.GetKey(KeyCode.LeftArrow)?1:0);
                float z=(Input.GetKey(KeyCode.W)||Input.GetKey(KeyCode.UpArrow)?1:0)-(Input.GetKey(KeyCode.S)||Input.GetKey(KeyCode.DownArrow)?1:0);
                var forward=Grid.map.nativeWorld?Vector3.forward:Vector3.ProjectOnPlane(viewCamera.transform.forward,Vector3.up).normalized;
                input=viewCamera.transform.right*x+forward*z;
            }
            Move(DialogueOpen?Vector3.zero:input);
            if(!DialogueOpen)CheckWalkPortal();
            if(!DialogueOpen&&!BattleActive&&Grid.map.id==23&&!BossDefeated)
            {
                bool inApproach=new Rect(232,160,32,17).Contains(Grid.map.Source(PlayerPosition));
                if(!inApproach)bossApproachArmed=true;else if(bossApproachArmed)StartBattle(true,true);
            }
            UpdateCamera(false);
        }
        void Move(Vector3 input)
        {
            var actor=party[Leader];var before=actor.transform.position;
            var direction=Vector3.ClampMagnitude(new Vector3(input.x,0,input.z),1);
            float speed=Grid.map.nativeWorld?(Running?7.5f:3.75f):actor.NaturalSpeed(Running);
            motor.Move((direction*speed+Vector3.down*3)*Time.deltaTime);
            var delta=Vector3.ProjectOnPlane(actor.transform.position-before,Vector3.up);
            if(delta.sqrMagnitude>.0000001f)actor.transform.rotation=Quaternion.Slerp(actor.transform.rotation,Quaternion.LookRotation(delta),1-Mathf.Exp(-12*Time.deltaTime));
            actor.Locomotion(delta.magnitude,Running);
            leaderDistance+=delta.magnitude;
            motionHistory.Add(new MotionStamp{time=Time.time,distance=leaderDistance,running=Running});
            while(motionHistory.Count>2&&motionHistory[1].time<Time.time-.6f)motionHistory.RemoveAt(0);
            if(Vector3.Distance(trail[0],PlayerPosition)>.014f)trail.Insert(0,PlayerPosition);
            if(trail.Count>900)trail.RemoveRange(900,trail.Count-900);
            int rank=0;
            for(int i=0;i<party.Length;i++)if(i!=Leader)
            {
                rank++;var delayed=DelayedMotion(Time.time-rank*FollowDelaySeconds);
                var target=TrailPoint(rank*.95f+Mathf.Max(0,leaderDistance-delayed.distance));var follower=party[i];var moved=target-follower.transform.position;
                follower.transform.position=target;
                var horizontal=Vector3.ProjectOnPlane(moved,Vector3.up);
                if(horizontal.sqrMagnitude>.0000001f)follower.transform.rotation=Quaternion.Slerp(follower.transform.rotation,Quaternion.LookRotation(horizontal),1-Mathf.Exp(-12*Time.deltaTime));
                follower.Locomotion(new Vector2(moved.x,moved.z).magnitude,delayed.running);
            }
            if(Checking && delta.magnitude>0)ContactErrors.Add(Mathf.Abs(PlayerPosition.y-Grid.map.GroundHeight(PlayerPosition)));
        }
        MotionStamp DelayedMotion(float at)
        {
            for(int i=1;i<motionHistory.Count;i++)if(motionHistory[i].time>=at)
            {
                var a=motionHistory[i-1];var b=motionHistory[i];
                return new MotionStamp{time=at,distance=Mathf.Lerp(a.distance,b.distance,Mathf.InverseLerp(a.time,b.time,at)),running=a.running};
            }
            return motionHistory[motionHistory.Count-1];
        }
        Vector3 TrailPoint(float distance)
        {
            var from=PlayerPosition;
            foreach(var point in trail){float step=Vector3.Distance(from,point);if(step>=distance)return Vector3.Lerp(from,point,distance/Mathf.Max(step,.0001f));distance-=step;from=point;}
            return from;
        }
        void UpdateCamera(bool instant)
        {
            if(!BattleActive&&Grid.map.nativeWorld)
            {
                float scale=Mathf.Min(Screen.width/320f,Screen.height/224f);if(scale>=1)scale=Mathf.Floor(scale);
                float width=320*scale/Screen.width,height=224*scale/Screen.height;
                viewCamera.rect=new Rect((1-width)*.5f,(1-height)*.5f,width,height);
                viewCamera.orthographic=true;viewCamera.orthographicSize=7;
                viewCamera.transform.SetPositionAndRotation(PlayerPosition+Vector3.up*50,Quaternion.Euler(90,0,0));
                foreach(var actor in party)foreach(Transform child in actor.transform)child.gameObject.SetActive(false);
                worldView.DrawParty(party);return;
            }
            viewCamera.rect=new Rect(0,0,1,1);
            Quaternion rotation=BattleActive?Quaternion.Euler(20,0,0):FieldRotation;
            Vector3 target=BattleActive?arena+new Vector3(0,1.5f,3.5f):FieldFocus;
            viewCamera.orthographic=false;viewCamera.fieldOfView=BattleActive?40:30;
            if(!BattleActive)displayedZoom=instant?FieldZoom:Mathf.Lerp(displayedZoom,FieldZoom,1-Mathf.Exp(-12*Time.deltaTime));
            float distance=18;
            if(!BattleActive)
            {
                float angle=FieldRotation.eulerAngles.x*Mathf.Deg2Rad,s=Mathf.Sin(angle),c=Mathf.Cos(angle),t=Mathf.Tan(viewCamera.fieldOfView*Mathf.Deg2Rad*.5f),h=target.y-Grid.map.GroundHeight(PlayerPosition);
                // Entire ground frustum fits inside the original 320x224 (20x14 cells) bounding rectangle.
                float widthFactor=2*viewCamera.aspect*t/(s-t*c),depthFactor=2*t/(s*s-t*t*c*c);
                float far=(Mathf.Min(20/widthFactor,14/depthFactor)-h)/s;
                float near=party[Leader].data.sourceHeight*.35f*(s+c/(2*t*.32f));
                distance=Mathf.Exp(Mathf.Lerp(Mathf.Log(Mathf.Max(near,far)),Mathf.Log(near),displayedZoom));
            }
            viewCamera.transform.rotation=rotation;
            Vector3 position=target-rotation*Vector3.forward*distance;
            viewCamera.transform.position=instant?position:Vector3.Lerp(viewCamera.transform.position,position,1-Mathf.Exp(-8*Time.deltaTime));
            Shader.SetGlobalVector("_PSIVFocus",new Vector4(target.x,target.y,target.z,BattleActive?0:Grid.map.GroundHeight(PlayerPosition)));
            Shader.SetGlobalFloat("_PSIVCutaway",BattleActive||FullArchitecture?0:1);
            Shader.SetGlobalFloat("_PSIVInterior",!BattleActive&&!Grid.map.exterior?1:0);
            Shader.SetGlobalFloat("_PSIVLeaderOcclusion",LeaderOcclusionProtection?1:0);
            float focusDepth=viewCamera.WorldToViewportPoint(target).z;
            foreach(var actor in party)
            {
                var at=viewCamera.WorldToViewportPoint(actor.transform.position+Vector3.up*actor.data.sourceHeight*.65f);
                bool visible=!LeaderOcclusionProtection||BattleActive||actor==party[Leader]||displayedZoom<.75f||at.z>=focusDepth||Mathf.Abs(at.x-.5f)>.24f;
                foreach(Transform child in actor.transform)child.gameObject.SetActive(visible);
            }
        }
        public void Interact()
        {
            if(BattleActive||Busy)return;
            if(DialogueOpen){if(Story.Active)Story.Advance();else DialogueOpen=false;foreach(var n in npcs)n.Play("idle",true);return;}
            var portal=Grid.map.portals.FirstOrDefault(p=>Grid.map.PortalHit(p,PlayerPosition));
            if(portal!=null)
            {
                if(assets.maps.Any(m=>m.id==portal.target))UsePortal(portal,false);
                else {DialogueOpen=true;dialogueSpeaker="本次开放范围";dialogueText=Grid.map.id==36?"生命之谷入口保留原位置；副本尚未接入。可继续探索玛依鲁、塞玛及两镇室内。":"此地点尚未接入。本次开放学院、玛依鲁、塞玛及三镇之间的原版蒙塔比亚地图。";}
                return;
            }
            var npc=npcs.OrderBy(n=>Vector3.Distance(n.transform.position,PlayerPosition)).FirstOrDefault();
            if(npc&&Vector3.Distance(npc.transform.position,PlayerPosition)<2.2f)
            {
                if(petrifiedNpcs.Contains(npc)){DialogueOpen=true;dialogueSpeaker="石化的居民";dialogueText="没有回应。塞玛的石化尚未解除。";NpcVisits++;return;}
                DialogueOpen=true;NpcVisits++;var toward=Vector3.ProjectOnPlane(PlayerPosition-npc.transform.position,Vector3.up);if(toward.sqrMagnitude>.000001f)npc.transform.rotation=Quaternion.LookRotation(toward);npc.Play("talk",true);
                bool head=npc.data.id=="headmaster";
                if(head)OpenStory(QuestAccepted&&HahnBriefed&&BossDefeated?"report":QuestAccepted?"commission_repeat":"commission",()=>{QuestAccepted=true;if(HahnBriefed&&BossDefeated)CommissionReported=true;});
                else if(Grid.map.id==18&&QuestAccepted&&!HahnBriefed)OpenStory("hahn",()=>HahnBriefed=true);
                else
                {
                    var binding=assets.story.bindings.FirstOrDefault(b=>b.map==Grid.map.id&&b.actor==npc.name);
                    if(binding!=null)OpenStory(binding.record);
                    else if(Grid.map.id==31||Grid.map.id==33){dialogueSpeaker="商店服务";dialogueText="原版这里打开买卖菜单。本次已接通建筑与商人，物品交易和金钱系统尚未接入。";}
                    else DialogueOpen=false;
                }
                return;
            }
            if(encounterPosition.HasValue&&Vector3.Distance(PlayerPosition,encounterPosition.Value)<1.8f)StartBattle(Grid.map.id==23,true);
        }
        void CheckWalkPortal()
        {
            // Same arrival-region guard as the source scene runtime: rearm after leaving every arrival exit.
            if(Grid.map.portals.Any(p=>arrivalPortals.Contains(p.id)&&Grid.map.PortalHit(p,PlayerPosition)))return;
            arrivalPortals.Clear();
            var portal=Grid.map.portals.FirstOrDefault(p=>Grid.map.PortalHit(p,PlayerPosition)&&assets.maps.Any(m=>m.id==p.target));
            if(portal!=null)UsePortal(portal,true);
        }
        void UsePortal(GridPortal portal,bool automatic)
        {
            if(portal.target==0&&!CommissionReported)
            {
                arrivalPortals.Add(portal.id);VerificationInput=Vector3.zero;DialogueOpen=true;dialogueSpeaker="学院调查";
                dialogueText=BossDefeated?"先返回院长室回报调查结果，再出发前往玛依鲁与塞玛。":"先完成学院的调查与实验室战斗。";return;
            }
            LastPortalSource=Grid.map.id;LastPortalId=portal.id;if(automatic)AutomaticTransfers++;
            VerificationInput=Vector3.zero;
            LoadMap(portal.target,new Vector2(portal.spawnX,portal.spawnY),portal.facing);
        }
        void OpenStory(string id,Action done=null)
        {DialogueOpen=true;VerificationInput=Vector3.zero;Story.Open(id,()=>{DialogueOpen=false;done?.Invoke();});}
        public void StartBattle(bool boss=false,bool fromField=false)
        {
            if(BattleActive||Busy||DialogueOpen)return;
            if(Grid.map.nativeWorld){DialogueOpen=true;dialogueSpeaker="蒙塔比亚";dialogueText="这里保留原版大地图。本次未接入大地图随机战斗；学院地下普通战与Boss战均可游玩。";return;}
            if(boss&&!BossReady)
            {
                bossApproachArmed=false;DialogueOpen=true;dialogueSpeaker="学院调查";
                dialogueText=BossDefeated?"实验室里的异形已经消灭。":!QuestAccepted?"先到院长室接受调查委托。":"先与地下入口的汉恩交谈，了解调查情况。";return;
            }
            var sourceEncounter=fromField&&encounterPosition.HasValue?encounterPosition.Value:PlayerPosition;
            ConfigureEnemies(boss);battleScene?.Dispose();
            battleScene=new BattleScene(Grid.map,battleRoot.transform,assets.gridShader,assets.architectureShader,sourceEncounter,enemyFaces.Select(e=>e.transform.localPosition).ToArray());
            fieldPositions=party.Select(a=>a.transform.position).ToArray();fieldRotations=party.Select(a=>a.transform.rotation).ToArray();fieldScales=party.Select(a=>a.transform.localScale).ToArray();battleStartedAt=Time.time;
            motor.enabled=false;fieldRoot.SetActive(false);foreach(var n in npcs)n.gameObject.SetActive(false);
            BossEncounter=boss;fieldEncounter=fromField;if(boss)bossApproachArmed=false;
            battleRoot.SetActive(true);BattleActive=true;Victory=false;Defeated=false;CurrentHero=0;CompletedActions=0;EnemyActionCount=0;EnemyPhase=false;heroHp=new[]{50,50,50,50,50};
            MaxEnemyRootDrift=0;
            foreach(var face in enemyFaces){face.gameObject.SetActive(true);face.SetTint(Color.white);face.ResetPose();}
            for(int rank=0;rank<5;rank++){int index=battleOrder[rank];var actor=party[index];actor.transform.localScale=fieldScales[index]*2;actor.transform.SetPositionAndRotation(arena+new Vector3((rank-2)*2.4f,0,-1.4f),Quaternion.identity);actor.Play("idle",true);}
            UpdateCamera(true);message=boss?"千手螺与小异形出现了！":"遭遇小异形！";
        }
        public void Command(int kind)
        {
            if(!BattleActive||Busy||Victory||Defeated)return;
            StartCoroutine(Act(kind));
        }
        IEnumerator Act(int kind)
        {
            Busy=true;var actor=party[CurrentHero];int target=Array.FindIndex(enemyHp,h=>h>0);var origin=actor.transform.position;var originRotation=actor.transform.rotation;
            string action=kind==1?"cast":kind==2?"heavy":"attack1";
            if(kind==0)
            {
                int count=actor.data.id=="rika"?4:5;
                if(actor.data.id=="alys")action="throw_right";
                else if(actor.data.id=="demi")action="shoot";
                else if(actor.data.id=="chaz"&&chazClaymore)action="claymore"+(attackIndex[CurrentHero]++%4+1);
                else action="attack"+(attackIndex[CurrentHero]++%count+1);
            }
            if(kind==2&&actor.data.id=="chaz"&&chazClaymore)action="claymoreheavy";
            bool melee=kind!=1&&actor.data.id!="alys"&&actor.data.id!="demi";
            if(melee)
            {
                Vector3 approach=enemyFaces[target].transform.position;approach.y=0;approach.z-=3.8f;
                yield return BattleRun(actor,approach);
                actor.transform.rotation=Quaternion.LookRotation(Vector3.ProjectOnPlane(enemyFaces[target].transform.position-actor.transform.position,Vector3.up));
            }
            actor.Play(action);PlayedActions.Add(actor.data.id+":"+action);
            message=actor.data.label+" · "+(kind==1?"施法":kind==2?"重击":"攻击");
            float duration=actor.Duration,start=Time.time;bool hit=false;int pending=0;
            void Launch()
            {
                hit=true;var receipt=new HitReceipt{actor=actor.data.id,target=target,hpBefore=enemyHp[target],damage=kind==0?14:kind==1?18:22,ranged=!melee,launchedAt=Time.time};Hits.Add(receipt);
                void Impact()
                {
                    receipt.arrivedAt=Time.time;receipt.hpBefore=enemyHp[target];
                    enemyHp[target]=Mathf.Max(0,enemyHp[target]-receipt.damage);
                    receipt.hpAfter=enemyHp[target];receipt.damagedAt=Time.time;
                    pending++;StartCoroutine(EnemyFlash(target,receipt,()=>pending--));
                    message=actor.data.label+" · "+receipt.damage+" 伤害";
                }
                if(melee)Impact();
                else
                {
                    pending++;StartCoroutine(Shot(actor,target,kind,false,()=>{Impact();pending--;}));
                    if(actor.data.id=="alys"&&kind==2){pending++;StartCoroutine(Shot(actor,target,kind,true,()=>pending--));}
                }
            }
            while(Time.time-start<duration)
            {
                if(!hit&&Time.time-start>=duration*.48f)Launch();
                yield return null;
            }
            if(!hit)Launch();
            while(pending>0)yield return null;
            if(action=="heavy"&&actor.data.Clip("heavyend")){actor.Play("heavyend");PlayedActions.Add(actor.data.id+":heavyend");yield return new WaitForSeconds(actor.Duration);}
            if(action=="claymoreheavy"&&actor.data.Clip("claymoreheavyend")){actor.Play("claymoreheavyend");yield return new WaitForSeconds(actor.Duration);}
            if(melee)yield return BattleRun(actor,origin);
            actor.transform.rotation=originRotation;actor.Play("idle",true);
            CompletedActions++;int previousHero=CurrentHero;
            do{CurrentHero=(CurrentHero+1)%party.Length;}while(heroHp[CurrentHero]<=0);
            if(enemyHp.All(h=>h<=0)){Victory=true;Busy=false;message="战斗胜利 · 按 E 返回场景";yield break;}
            if(CurrentHero<=previousHero)yield return EnemyTurn();
            Busy=false;
        }
        IEnumerator EnemyTurn()
        {
            EnemyPhase=true;
            for(int enemy=0;enemy<enemyHp.Length;enemy++)if(enemyHp[enemy]>0)
            {
                var alive=Enumerable.Range(0,party.Length).Where(i=>heroHp[i]>0).ToArray();if(alive.Length==0)break;
                int target=alive[EnemyActionCount%alive.Length];var actor=party[target];var face=enemyFaces[enemy];var origin=face.transform.position;
                message="敌方行动 · "+enemyNames[enemy]+" → "+actor.data.label;
                float start=Time.time;while(Time.time-start<.3f){face.AttackPose((Time.time-start)/.3f);MaxEnemyRootDrift=Mathf.Max(MaxEnemyRootDrift,Vector3.Distance(face.transform.position,origin));yield return null;}face.ResetPose();
                var mat=Surface(Texture2D.whiteTexture,new Rect(0,0,1,1),Vector2.one,new Color(.7f,1,.35f));
                var shot=GameObject.CreatePrimitive(PrimitiveType.Sphere);Destroy(shot.GetComponent<Collider>());shot.name="Enemy attack projectile";shot.transform.localScale=Vector3.one*.18f;shot.GetComponent<Renderer>().material=mat;
                var to=actor.transform.position+Vector3.up;start=Time.time;
                while(Time.time-start<.35f){shot.transform.position=Vector3.Lerp(origin,to,(Time.time-start)/.35f);yield return null;}
                int damage=BossEncounter&&enemy==1?4:2;
                Destroy(shot);Destroy(mat);EnemyActionCount++;heroHp[target]=Mathf.Max(0,heroHp[target]-damage);
                PlayedActions.Add("enemy"+enemy+":hit:"+actor.data.id);actor.Play("hurt");PlayedActions.Add(actor.data.id+":hurt");message=actor.data.label+" 受到攻击 · -"+damage;
                yield return new WaitForSeconds(actor.Duration);actor.Play("idle",true);
            }
            Defeated=heroHp.All(h=>h<=0);if(Defeated)message="队伍倒下了 · 按 E 返回";
            else while(heroHp[CurrentHero]<=0)CurrentHero=(CurrentHero+1)%party.Length;
            EnemyPhase=false;
        }
        IEnumerator BattleRun(ActorView actor,Vector3 to)
        {
            battleMovingActor=actor;actor.Play("run",true);
            float scale=Mathf.Abs(actor.transform.lossyScale.x),speed=actor.NaturalSpeed(true)*scale;
            actor.transform.rotation=Quaternion.LookRotation(Vector3.ProjectOnPlane(to-actor.transform.position,Vector3.up));
            while(Vector3.Distance(actor.transform.position,to)>.001f)
            {
                var before=actor.transform.position;actor.transform.position=Vector3.MoveTowards(before,to,speed*Time.deltaTime);
                // The distance curve is authored at native scale. Battle roots are twice as large.
                actor.Locomotion(Vector3.Distance(before,actor.transform.position)/scale,true);yield return null;
            }
            actor.transform.position=to;battleMovingActor=null;
        }
        IEnumerator EnemyFlash(int index,HitReceipt receipt,Action done)
        {
            var face=enemyFaces[index];face.SetTint(new Color(2, .45f,.45f));yield return new WaitForSeconds(.15f);
            face.SetTint(Color.white);if(enemyHp[index]<=0){face.gameObject.SetActive(false);receipt.hiddenAt=Time.time;}done();
        }
        IEnumerator Shot(ActorView actor,int target,int kind,bool left,Action arrived)
        {
            var point=actor.model.GetComponentsInChildren<Transform>(true).FirstOrDefault(t=>t.name.IndexOf("muzzle",StringComparison.OrdinalIgnoreCase)>=0);
            var hand=actor.model.GetComponentsInChildren<Transform>(true).FirstOrDefault(t=>t.name==(left?"Bip001 L Hand":"Bip001 R Hand"));
            Vector3 from=point&&actor.data.id=="demi"?point.position:hand?hand.position:actor.transform.position+Vector3.up*1.2f;
            Color tint=kind==1?new Color(.45f,.85f,1):new Color(1,.85f,.3f);
            Material mat=null;GameObject shot;
            if(actor.data.id=="alys"&&kind!=1)
            {
                var source=actor.model.GetComponentsInChildren<Transform>(true).First(t=>t.name==(left?"PSIV left slasher":"PSIV right slasher"));
                shot=Instantiate(source.gameObject);shot.SetActive(true);shot.transform.localScale=source.lossyScale;shot.name="Flying crescent slasher";
            }
            else
            {
                mat=Surface(Texture2D.whiteTexture,new Rect(0,0,1,1),Vector2.one,tint);
                shot=GameObject.CreatePrimitive(PrimitiveType.Sphere);Destroy(shot.GetComponent<Collider>());shot.name="Battle effect";shot.transform.localScale=Vector3.one*.12f;shot.GetComponent<Renderer>().material=mat;
            }
            Vector3 to=enemyFaces[target].transform.position;float start=Time.time;
            while(Time.time-start<.28f){float t=(Time.time-start)/.28f;shot.transform.position=Vector3.Lerp(from,to,t)+Vector3.up*Mathf.Sin(t*Mathf.PI)*.2f;if(actor.data.id=="alys")shot.transform.Rotate(Vector3.forward,720*Time.deltaTime,Space.Self);yield return null;}
            shot.transform.position=to;arrived();Destroy(shot);if(mat)Destroy(mat);
        }
        public void ReturnToField()
        {
            if(!BattleActive||Busy||!Victory&&!Defeated)return;
            BattleActive=false;battleRoot.SetActive(false);fieldRoot.SetActive(true);foreach(var n in npcs)n.gameObject.SetActive(true);
            for(int i=0;i<party.Length;i++){party[i].transform.localScale=fieldScales[i];party[i].transform.SetPositionAndRotation(fieldPositions[i],fieldRotations[i]);party[i].Play("idle",true);}
            for(int i=0;i<motionHistory.Count;i++){var stamp=motionHistory[i];stamp.time+=Time.time-battleStartedAt;motionHistory[i]=stamp;}
            motor.enabled=true;message="已返回"+Grid.map.title+"。可继续探索，F5 再次试演战斗。";UpdateCamera(true);
            if(Victory&&BossEncounter){BossDefeated=true;encounterPosition=null;if(encounterObject)encounterObject.SetActive(false);OpenStory("aftermath");}
            else if(Victory&&fieldEncounter&&Grid.map.id==21){ordinaryCleared=true;encounterPosition=null;if(encounterObject)encounterObject.SetActive(false);}
        }
        Material Surface(Texture2D texture,Rect pixels,Vector2 tiles,Color? tint=null)
        {
            var mat=new Material(assets.surfaceShader);mat.mainTexture=texture;
            mat.SetVector("_Rect",new Vector4(pixels.width/texture.width,pixels.height/texture.height,pixels.x/texture.width,1-(pixels.y+pixels.height)/texture.height));
            mat.SetVector("_Tiles",new Vector4(tiles.x,tiles.y,0,0));mat.SetColor("_Tint",tint??Color.white);return mat;
        }
        GameObject Quad(string name,Transform parent,Vector3 position,Quaternion rotation,Vector2 size,Material material)
        {
            var obj=GameObject.CreatePrimitive(PrimitiveType.Quad);obj.name=name;DestroyImmediate(obj.GetComponent<Collider>());obj.transform.SetParent(parent,false);
            obj.transform.localPosition=position;obj.transform.localRotation=rotation;obj.transform.localScale=new Vector3(size.x,size.y,1);obj.GetComponent<Renderer>().sharedMaterial=material;return obj;
        }
        void LoadMap(int id,Vector2 spawn,int facing)
        {
            var map=assets.maps.First(m=>m.id==id);
            if(map.nativeWorld)map.architecture=null;
            if(fieldRoot){fieldRoot.SetActive(false);Destroy(fieldRoot);}
            fieldRoot=new GameObject(map.title);Grid=fieldRoot.AddComponent<OriginalGrid>();
            var material=new Material(map.nativeWorld?assets.nativeWorldShader:assets.gridShader){mainTexture=map.texture};Grid.Build(map,material,assets.architectureShader);
            worldView=null;if(map.nativeWorld){worldView=fieldRoot.AddComponent<NativeWorldView>();worldView.Configure(party,assets.worldParty,assets.nativeWorldShader,assets.worldFrameSeconds,assets.worldOffsets);}
            if(motor)motor.enabled=false;
            party[Leader].transform.position=map.World(spawn.x,spawn.y);ResetTrail();
            arrivalPortals.Clear();foreach(var portal in map.portals)if(map.PortalHit(portal,PlayerPosition))arrivalPortals.Add(portal.id);
            int rank=0;foreach(var actor in party)
            {
                if(actor!=party[Leader])actor.transform.position=TrailPoint(++rank*.95f);
                actor.transform.rotation=Facing(facing);actor.Play("idle",true);
            }
            SetMotor();var residents=new List<ActorView>();var occupied=new HashSet<Vector2Int>();encounterPosition=null;encounterObject=null;petrifiedNpcs.Clear();
            foreach(var source in map.actors)
            {
                if(!source.visible)continue;var position=map.World(source.x,source.y);
                if(source.enemy)
                {
                    if(map.id==21&&ordinaryCleared||map.id==23&&BossDefeated)continue;
                    encounterPosition=position;
                    bool boss=map.id==23;float size=boss?2.4f:1.6f;
                    if(!boss&&assets.smallAlien)
                    {
                        encounterObject=EnemyView.FromModel(assets.smallAlien,fieldRoot.transform,position+Vector3.up*(size*.5f),size,assets.surfaceShader).gameObject;encounterObject.name="Source enemy "+source.id;continue;
                    }
                    encounterObject=Quad("Source enemy "+source.id,fieldRoot.transform,position+Vector3.up*(size*.5f),Quaternion.identity,Vector2.one*size,Surface(boss?assets.bossIdle:assets.enemy,boss?new Rect(0,0,assets.bossIdle.width*.25f,assets.bossIdle.height):assets.enemyRect,Vector2.one));continue;
                }
                if(!occupied.Add(map.Cell(position)))continue;
                var npc=CreateActor(assets.npcs[source.principal?0:1],position);npc.name=source.id;
                npc.transform.SetParent(fieldRoot.transform,true);npc.transform.rotation=Facing(source.facing);residents.Add(npc);
                if(source.petrified)
                {
                    petrifiedNpcs.Add(npc);var stone=new Material(assets.stoneShader);stone.color=new Color(.46f,.46f,.43f);
                    foreach(var renderer in npc.model.GetComponentsInChildren<Renderer>(true))renderer.sharedMaterials=renderer.sharedMaterials.Select(_=>stone).ToArray();
                    npc.gameObject.AddComponent<NativeWorldMaterial>().material=stone;
                }
            }
            npcs=residents.ToArray();MapVisits++;UpdateCamera(true);
            if(id==23&&!bossIntroSeen&&QuestAccepted&&HahnBriefed){bossIntroSeen=true;OpenStory("boss_intro");}
        }
        static Quaternion Facing(int value)=>Quaternion.Euler(0,value==4?0:value==8?90:value==12?270:180,0);
        void BuildBattle()
        {
            battleRoot=new GameObject("Source-map battle view");battleRoot.transform.position=arena;
            ConfigureEnemies(false);
        }
        void ConfigureEnemies(bool boss)
        {
            if(enemyFaces!=null)foreach(var face in enemyFaces)if(face){face.gameObject.SetActive(false);Destroy(face.gameObject);}
            enemyHp=boss?assets.story.boss.Select(e=>e.hp).ToArray():new[]{135,135};
            enemyNames=boss?assets.story.boss.Select(e=>e.name).ToArray():new[]{"小异形 A","小异形 B"};
            enemyFaces=new EnemyView[enemyHp.Length];
            for(int i=0;i<enemyFaces.Length;i++)
            {
                bool large=boss&&i==1;float size=large?4.6f:3.1f;
                float x=boss?(assets.story.boss[i].sourceX-288)/22f:(i==0?-2.6f:2.6f);
                float z=boss&&assets.story.boss[i].back?8:7;
                var centre=new Vector3(x,size*.5f,z);
                enemyFaces[i]=large||!assets.smallAlien?EnemyView.FromSprite(Quad(enemyNames[i],battleRoot.transform,centre,Quaternion.identity,Vector2.one*size,Surface(large?assets.bossIdle:assets.enemy,large?new Rect(0,0,assets.bossIdle.width*.25f,assets.bossIdle.height):assets.enemyRect,Vector2.one)))
                    :EnemyView.FromModel(assets.smallAlien,battleRoot.transform,centre,size,assets.surfaceShader);
                enemyFaces[i].name=enemyNames[i];
            }
        }
        Rect EnemyStatusRect(int index)
        {
            var renderers=enemyFaces[index].Renderers;
            var bounds=renderers[0].bounds;
            foreach(var renderer in renderers.Skip(1))bounds.Encapsulate(renderer.bounds);
            float highest=0;
            for(int corner=0;corner<8;corner++)
            {
                var point=new Vector3((corner&1)==0?bounds.min.x:bounds.max.x,
                    (corner&2)==0?bounds.min.y:bounds.max.y,(corner&4)==0?bounds.min.z:bounds.max.z);
                highest=Mathf.Max(highest,viewCamera.WorldToViewportPoint(point).y);
            }
            float centre=viewCamera.WorldToViewportPoint(bounds.center).x*1600;
            return new Rect(centre-95,(1-highest)*900-12-65,190,65);
        }
        void OnGUI()
        {
            if(!Ready)return;
            GUI.matrix=Matrix4x4.TRS(Vector3.zero,Quaternion.identity,new Vector3(Screen.width/1600f,Screen.height/900f,1));
            if(Grid.map.nativeWorld)
            {
                var r=viewCamera.rect;GUI.color=Color.black;
                foreach(var bar in new[]{new Rect(0,0,r.x*1600,900),new Rect(r.xMax*1600,0,(1-r.xMax)*1600,900),new Rect(0,0,1600,(1-r.yMax)*900),new Rect(0,(1-r.y)*900,1600,r.y*900)})GUI.DrawTexture(bar,panel);
                GUI.color=Color.white;
            }
            if(label==null)
            {
                label=new GUIStyle(GUI.skin.label){font=font,fontSize=24,wordWrap=true,normal={textColor=new Color(.94f,.96f,1)}};
                small=new GUIStyle(label){fontSize=19};title=new GUIStyle(label){fontSize=30,fontStyle=FontStyle.Bold};
                button=new GUIStyle(GUI.skin.button){font=font,fontSize=23};
            }
            if(Grid.map.nativeWorld)
            {
                Box(new Rect(20,16,1560,72));GUI.Label(new Rect(42,28,800,50),Grid.map.title,title);
                GUI.Label(new Rect(1030,35,520,40),(Checking?"自动验收 · ":"")+(Time.time<noticeUntil?message:(Running?"跑步":"步行")+" · "+party[Leader].data.label+" · 原版地图"),small);
            }
            else
            {
                Box(new Rect(24,20,BattleActive?540:440,58),.76f);
                GUI.Label(new Rect(42,27,BattleActive?510:410,44),BattleActive?Grid.map.title+" · 战斗":Grid.map.title,title);
                if(BattleActive||Time.time<noticeUntil)
                {
                    Box(new Rect(978,24,598,48),.68f);GUI.Label(new Rect(995,33,565,38),message,small);
                }
                else
                {
                    Box(new Rect(1230,26,346,44),.64f);GUI.Label(new Rect(1248,33,310,36),(Running?"跑步":"步行")+" · "+party[Leader].data.label+(FullArchitecture?" · 完整墙":""),small);
                }
            }
            if(BattleActive)
            {
                for(int i=0;i<enemyHp.Length;i++)if(enemyHp[i]>0)
                {
                    Rect status=EnemyStatusRect(i);
                    Box(status);GUI.Label(new Rect(status.x+15,status.y+6,180,56),enemyNames[i]+"\nHP "+enemyHp[i],small);
                }
                for(int rank=0;rank<5;rank++)
                {
                    int index=battleOrder[rank];float x=28+rank*314;Box(new Rect(x,770,300,52),.78f);GUI.Label(new Rect(x+16,780,280,40),party[index].data.label+"  HP "+heroHp[index]+" / 50",label);
                }
                if(Victory||Defeated){if(GUI.Button(new Rect(610,838,380,48),Victory?"战斗胜利 · 返回场景  E":"队伍倒下 · 返回  E",button))ReturnToField();}
                else if(!Busy)
                {
                    GUI.Label(new Rect(32,844,400,40),"轮到 "+party[CurrentHero].data.label,label);
                    if(GUI.Button(new Rect(430,838,240,48),"攻击  J",button))Command(0);
                    if(GUI.Button(new Rect(680,838,240,48),"施法  K",button))Command(1);
                    if(GUI.Button(new Rect(930,838,240,48),"重击  L",button))Command(2);
                    GUI.Label(new Rect(1210,846,370,30),"F7 鲁迪："+(chazClaymore?"双手剑":"单手剑"),small);
                }
                else GUI.Label(new Rect(32,842,1200,40),message,label);
            }
            else
            {
                Box(new Rect(20,Grid.map.nativeWorld?820:842,1560,Grid.map.nativeWorld?64:42),Grid.map.nativeWorld?.91f:.55f);GUI.Label(new Rect(42,Grid.map.nativeWorld?834:848,1520,40),Grid.map.nativeWorld?"WASD 移动   X/B 走跑   Tab 领队   E 检查入口   原版固定视窗   F6 保存旅程   F9 载入":"WASD 移动   门/楼梯自动   X/B 走跑   Tab 领队   E 交谈   滚轮 缩放   F2 墙   F5 试战   F6 保存旅程   F9 载入",small);
                if(DialogueOpen&&!Story.Active)
                {
                    Box(new Rect(200,602,1200,195));GUI.Label(new Rect(230,618,1100,42),dialogueSpeaker,title);GUI.Label(new Rect(230,666,1110,100),dialogueText+"\n\nE / Enter 继续",label);
                }
                else if(!Story.Active)
                {
                    string prompt=Grid.map.portals.Any(p=>Grid.map.PortalHit(p,PlayerPosition))?"入口自动传送 · 离开入口后可再次进入":npcs.Any(n=>Vector3.Distance(n.transform.position,PlayerPosition)<2.2f)?"E 交谈":encounterPosition.HasValue&&Vector3.Distance(PlayerPosition,encounterPosition.Value)<1.8f?"E 调查异形":CommissionReported?(Grid.map.id==16?"学院调查完成 · 南门出城前往玛依鲁":Grid.map.nativeWorld?"北方玛依鲁 · 东北塞玛":"F6 保存旅程 · 原入口返回大地图"):BossDefeated?"返回院长室询问真相":QuestAccepted?"前往学院地下室调查":"沿楼梯前往院长室交谈";
                    if(Grid.map.nativeWorld){Box(new Rect(20,105,540,56));GUI.Label(new Rect(38,117,515,42),prompt,small);}
                    else {Box(new Rect(24,92,540,46),.64f);GUI.Label(new Rect(40,100,510,38),prompt,small);}
                }
            }
            Story.Draw(font);
        }
        void Box(Rect rect,float opacity=.91f){GUI.color=new Color(.035f,.085f,.17f,opacity);GUI.DrawTexture(rect,panel);GUI.color=Color.white;}
    }
}
