using System;
using System.IO;
using System.Collections;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    public sealed partial class DemoVerification
    {
        string routeName="";
        bool prematureDamage,prematureHide;
        int followerSamples;readonly Collider[] followerProbe=new Collider[16];readonly System.Collections.Generic.HashSet<string> followerObstructions=new System.Collections.Generic.HashSet<string>();
        void SampleFollowers()
        {
            if(demo.BattleActive||demo.DialogueOpen)return;
            foreach(var actor in demo.party.Where(a=>a!=demo.party[demo.Leader]))
            {
                followerSamples++;
                int count=Physics.OverlapSphereNonAlloc(actor.transform.position+Vector3.up*.8f,.18f,followerProbe,~0,QueryTriggerInteraction.Ignore);
                for(int i=0;i<count;i++)if(followerProbe[i]&&followerProbe[i].transform.IsChildOf(demo.Grid.transform))followerObstructions.Add(demo.Grid.map.id+":"+actor.data.id+":"+actor.transform.position+":"+followerProbe[i].name);
            }
        }
        void Update()
        {
            if(finishing)return;
            if(fatalException&&demo!=null&&demo.Ready){Finish(false);return;}
            if(demo==null||!demo.BattleActive)return;
            foreach(var hit in demo.Hits.Where(h=>h.ranged&&h.arrivedAt==0))
            {
                prematureDamage|=demo.EnemyHealth(hit.target)!=hit.hpBefore;
                prematureHide|=!demo.EnemyVisible(hit.target);
            }
        }
        [Serializable] sealed class HitAudit{public bool ok;public AcademyDemo.HitReceipt[] hits;}
        void FinishAdditionalChecks()
        {
            if(followerSamples>0)Need(followerObstructions.Count==0,"follower torso probes remain clear through measured turns and narrow doors","samples="+followerSamples+" obstructions="+string.Join(";",followerObstructions.Take(12)));
            if(demo.Hits.Count>0)
            {
                Need(!prematureDamage&&!prematureHide,"in-flight projectiles do not damage or hide their target");
                Need(demo.Hits.All(h=>h.arrivedAt>=h.launchedAt&&h.damagedAt>=h.arrivedAt&&(!h.ranged||h.arrivedAt-h.launchedAt>=.275f)),"every damage event follows actual projectile arrival or melee impact");
                Need(demo.Hits.All(h=>h.hpAfter==Mathf.Max(0,h.hpBefore-h.damage)&& (h.hiddenAt<0||h.hiddenAt>=h.damagedAt+.14f)),"one damage application per action; lethal hide follows impact feedback");
                File.WriteAllText(Path.Combine(output,"hit_timing.json"),JsonUtility.ToJson(new HitAudit{ok=!prematureDamage&&!prematureHide,hits=demo.Hits.ToArray()},true));
            }
            if(routeName!="")File.WriteAllText(Path.Combine(output,"route.txt"),routeName+"\nNormal-rate movement through original portals. Any resume uses the checkpoint earned by preceding runtime routes, not injected quest flags.\n");
        }
        IEnumerator LeaderCycle()
        {
            demo.VerificationInput=Vector3.zero;yield return new WaitForSeconds(.7f);int initial=demo.Leader;
            var footprint=demo.party.Select(a=>a.transform.position).ToArray();var front=demo.PlayerPosition;
            for(int n=0;n<5;n++)
            {
                demo.SwitchLeader();yield return new WaitForSeconds(.12f);
                Need(Vector3.Distance(front,demo.PlayerPosition)<.08f,"leader cycle preserves front position "+n);
                Need(demo.party.All(a=>footprint.Any(p=>Vector3.Distance(p,a.transform.position)<.12f)),"leader cycle preserves occupied trail slots without follower jumps "+n);
                Need(demo.party.All(a=>!demo.Grid.map.Solid(demo.Grid.map.Cell(a.transform.position).x,demo.Grid.map.Cell(a.transform.position).y)),"leader cycle leaves every actor on navigable trail "+n);
            }
            Need(demo.Leader==initial,"full Tab cycle restores original leader");
        }
        IEnumerator NpcVisit(ActorView npc,bool stone=false)
        {
            var map=demo.Grid.map;var choices=Enumerable.Range(0,map.width*map.height).Select(i=>map.Centre(new Vector2Int(i%map.width,i/map.width)))
                .Where(p=>!map.Solid(map.Cell(p).x,map.Cell(p).y)&&Vector3.Distance(p,npc.transform.position)<2.15f&&!map.portals.Any(q=>map.PortalHit(q,p)))
                .OrderBy(p=>Vector3.Distance(p,npc.transform.position)).ToArray();
            var viable=choices.Where(p=>map.Cell(p)==map.Cell(demo.PlayerPosition)||map.Path(demo.PlayerPosition,p).Count>0).ToArray();
            Need(viable.Length>0,"reachable resident "+map.id+":"+npc.name);if(viable.Length==0)yield break;
            yield return WalkSource(map.Source(viable[0]));if(errors.Count>0)yield break;
            demo.Interact();yield return null;
            if(stone){Need(demo.DialogueOpen&&!demo.Story.Active,"petrified resident does not speak post-cure dialogue "+map.id+":"+npc.name);demo.Interact();}
            else
            {
                var binding=demo.assets.story.bindings.FirstOrDefault(b=>b.map==map.id&&b.actor==npc.name);
                if(binding==null&&(map.id==31||map.id==33))
                {Need(demo.DialogueOpen&&!demo.Story.Active,"unmigrated native shop handler is explicitly disclosed "+map.id+":"+npc.name);yield return Capture("shop_scope_"+map.id+"_"+npc.name);demo.Interact();}
                else
                {
                    Need(binding!=null,"native dialogue binding exists "+map.id+":"+npc.name);
                    if(binding!=null)yield return ReadStory(binding.record);
                }
            }
        }
        IEnumerator Into(int target)
        {
            if(errors.Count>0)yield break;
            var map=demo.Grid.map;
            Vector2 Point(GridPortal p){var v=new Vector2(p.x,p.y);if(p.kind=="axis_boundary"){v=map.Source(demo.PlayerPosition);v[p.axis]=p.axis==0?p.x:p.y;}return v;}
            var portal=map.portals.FirstOrDefault(p=>p.target==target&&(map.Path(demo.PlayerPosition,map.World(Point(p).x,Point(p).y)).Count>0||map.Cell(demo.PlayerPosition)==map.Cell(map.World(Point(p).x,Point(p).y))));
            Need(portal!=null,"reachable source portal to "+target);if(portal==null)yield break;
            yield return Portal(portal.id,Point(portal),target);
        }
        IEnumerator ExpansionRoute(string route)
        {
            Need(demo.Ready&&Time.timeScale==1,"normal-rate expansion route "+route);
            if(!demo.Running)demo.ToggleRun();demo.SetFieldZoom(.08f);
            if(route=="guards"){yield return GuardRoute();Finish(errors.Count==0);yield break;}
            Need(demo.QuestAccepted&&demo.HahnBriefed&&demo.BossDefeated&&demo.CommissionReported,"resume contains earned complete academy progression");
            if(errors.Count>0){Finish(false);yield break;}
            if(route=="journey")
            {
                Need(demo.Grid.map.id==20,"journey resumes at actual report location");
                yield return Into(19);yield return Portal("portal_4",new Vector2(272,288),17);yield return Portal("portal_0",new Vector2(512,304),16);
                yield return Portal("portal_0",new Vector2(496,752),0);yield return WalkSource(new Vector2(736,2352));CheckWorld();yield return Capture("motavia_original_piata");
                yield return Into(29);CheckSceneMaterials();yield return Capture("mile_arrival");
            }
            else if(route=="mile"||route=="zema")
            {
                int town=route=="mile"?29:36;Need(demo.Grid.map.id==town,"resume at target town "+town);CheckSceneMaterials();
                yield return WalkSource(town==29?new Vector2(608,480):new Vector2(496,576));yield return Capture(route+"_centre");
                yield return InspectStructure(route+"_structure_inspection",town==29?new Vector3(35,32,-66):new Vector3(32,36,-67),town==29?new Vector3(35,0,-32):new Vector3(32,0,-29),55);
                foreach(var npc in demo.npcs.ToArray())
                {
                    var source=demo.Grid.map.actors.First(a=>a.id==npc.name);yield return NpcVisit(npc,source.petrified);
                    if(errors.Count>0){Finish(false);yield break;}
                }
                int[] interiors=town==29?new[]{31,32,33,34,35}:new[]{37,38,39,40,42};
                foreach(int id in interiors)
                {
                    yield return Into(id);if(errors.Count>0){Finish(false);yield break;}CheckSceneMaterials();
                    Need(demo.Grid.map.architecture.boxes.Any(b=>b.kind=="wall"),"new room has real thin-wall geometry "+id);
                    foreach(var npc in demo.npcs.ToArray())
                    {yield return NpcVisit(npc,demo.Grid.map.actors.First(a=>a.id==npc.name).petrified);if(errors.Count>0){Finish(false);yield break;}}
                    yield return Capture("interior_"+id);
                    if(id==40)
                    {
                        yield return Into(41);if(errors.Count>0){Finish(false);yield break;}CheckSceneMaterials();
                        foreach(var npc in demo.npcs.ToArray()){yield return NpcVisit(npc);if(errors.Count>0){Finish(false);yield break;}}
                        yield return Capture("interior_41_refugees");yield return Into(40);
                    }
                    yield return Into(town);if(errors.Count>0){Finish(false);yield break;}
                }
                yield return LeaderCycle();
            }
            else if(route=="to-zema")
            {
                Need(demo.Grid.map.id==29,"depart Mile after its room route");yield return Portal("portal_2",new Vector2(320,784),0);CheckWorld();yield return Capture("motavia_original_mile");
                yield return Into(36);CheckSceneMaterials();yield return Capture("zema_petrified_arrival");
            }
            else if(route=="return")
            {
                Need(demo.Grid.map.id==36,"depart Zema after its room route");yield return Portal("portal_0",new Vector2(496,784),0);CheckWorld();yield return Capture("motavia_original_zema");
                yield return Into(16);yield return Capture("return_to_piata");Need(demo.CommissionReported&&demo.BossDefeated,"academy completion survives two-town round trip");
            }
            else Need(false,"known expansion route",route);
            if(errors.Count==0)Need(demo.SaveJourney(Path.Combine(output,"journey.json")),"save earned route checkpoint "+route);
            Finish(errors.Count==0);
        }
        void CheckWorld()
        {
            Need(demo.Grid.map.id==0&&demo.Grid.map.nativeWorld&&demo.Grid.map.architecture==null,"Motavia is a native world, not rebuilt 2.5D architecture");
            Need(demo.Grid.map.texture.width==4096&&demo.Grid.map.texture.height==4096&&demo.Grid.map.texture.filterMode==FilterMode.Point,"native 4096px Motavia art retained without HD substitution");
            Need(demo.viewCamera.orthographic&&Mathf.Abs(demo.viewCamera.orthographicSize-7)<.01f,"native top-down 20 by 14 world viewport");
            Need(Quaternion.Angle(demo.viewCamera.transform.rotation,Quaternion.Euler(90,0,0))<.01f,"native world keeps its original 90 degree camera during the field 30 degree trial");
            Need(demo.party.All(a=>!a.model.activeSelf),"world uses original party sprites, not 3D models");
            Need(demo.Grid.map.portals.Length==29,"all native world portal metadata retained");
            if(errors.Count==0)Need(demo.SaveJourney(Path.Combine(output,"world_checkpoint.json")),"save actually reached world position for OS-input verification");
        }
        IEnumerator GuardRoute()
        {
            Need(!demo.QuestAccepted&&!demo.HahnBriefed&&!demo.BossDefeated,"fresh unsatisfied story state");
            yield return Portal("portal_0",new Vector2(512,304),16);yield return WalkSource(new Vector2(496,752));
            Need(demo.Grid.map.id==16&&demo.DialogueOpen,"world exit blocked before earned academy report");if(errors.Count>0)yield break;yield return Capture("world_exit_requires_report");demo.Interact();
            yield return WalkSource(new Vector2(496,704));yield return Portal("portal_1",new Vector2(512,96),17);
            yield return Portal("portal_3",new Vector2(496,112),18);yield return Into(21);yield return Into(22);yield return Into(23);
            Need(!demo.Story.Active,"boss introduction withheld before commission and Hahn");yield return WalkSource(new Vector2(256,176));
            Need(!demo.BattleActive&&!demo.BossDefeated&&demo.DialogueOpen,"actual laboratory approach rejects missing commission");if(errors.Count>0)yield break;yield return Capture("boss_requires_commission");demo.Interact();
            yield return WalkSource(new Vector2(256,208));yield return Into(22);yield return Into(21);yield return Into(18);yield return Into(17);
            yield return Portal("portal_2",new Vector2(272,288),19);yield return Into(20);yield return WalkSource(new Vector2(240,240));demo.Interact();yield return ReadStory("commission");
            demo.Interact();yield return ReadStory("commission_repeat");Need(!demo.CommissionReported,"headmaster cannot report before boss defeat");
            yield return Into(19);yield return Portal("portal_4",new Vector2(272,288),17);yield return Into(18);yield return Into(21);yield return Into(22);yield return Into(23);
            yield return WalkSource(new Vector2(256,176));Need(demo.QuestAccepted&&!demo.HahnBriefed&&!demo.BattleActive&&demo.DialogueOpen,"actual laboratory approach rejects missing Hahn introduction");if(errors.Count>0)yield break;
            yield return Capture("boss_requires_hahn");demo.Interact();
        }
    }
}
