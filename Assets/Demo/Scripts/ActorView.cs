using System;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    // One preserved native skeleton for all views. No sprite frames or body rescaling.
    public sealed class ActorView:MonoBehaviour
    {
        public Actor data;
        public GameObject model;
        public string action{get;private set;}="";
        public float phase{get;private set;}
        public int samples{get;private set;}
        Transform[] bones;
        Vector3[] oldPositions,oldScales;
        Quaternion[] oldRotations;
        AnimationClip current;
        float elapsed,blendAt,travel;
        bool loop;
        public void Configure(Actor actor)
        {
            data=actor;name=actor.label;
            model=Instantiate(actor.prefab,transform);model.name=actor.id+"_NativeModel";
            model.transform.localPosition=Vector3.up*actor.floorLift;model.transform.localRotation=Quaternion.identity;model.transform.localScale=Vector3.one;
            foreach(var controller in model.GetComponentsInChildren<Animator>(true))DestroyImmediate(controller);
            foreach(var controller in model.GetComponentsInChildren<Animation>(true))DestroyImmediate(controller);
            foreach(var collider in model.GetComponentsInChildren<Collider>(true))DestroyImmediate(collider);
            foreach(var r in model.GetComponentsInChildren<SkinnedMeshRenderer>(true))r.updateWhenOffscreen=true;
            bones=model.GetComponentsInChildren<Transform>(true).Where(t=>t!=model.transform).ToArray();
            oldPositions=new Vector3[bones.Length];oldScales=new Vector3[bones.Length];oldRotations=new Quaternion[bones.Length];
            Play("idle",true,0);
        }
        public float Duration=>current?current.length:0;
        public float NaturalSpeed(bool running)
        {
            var clip=data.Clip(running?"run":"walk");
            return (running?data.runDistance:data.walkDistance)/clip.length;
        }
        public void Play(string next,bool looping=false,float start=0)
        {
            var clip=data.Clip(next);if(!clip)throw new InvalidOperationException(data.id+" motion missing: "+next);
            for(int i=0;i<bones.Length;i++){oldPositions[i]=bones[i].localPosition;oldRotations[i]=bones[i].localRotation;oldScales[i]=bones[i].localScale;}
            current=clip;action=next;elapsed=start;loop=looping;blendAt=Time.time;
            Sample();
        }
        public void Locomotion(float moved,bool running)
        {
            string next=moved>.0001f?(running?"run":"walk"):"idle";
            if(action!=next){Play(next,true);travel=0;}
            if(next=="idle")elapsed+=Time.deltaTime;
            else
            {
                var steps=running?data.runPhase:data.walkPhase;travel=Mathf.Repeat(travel+moved,steps[steps.Length-1]);
                int index=Array.BinarySearch(steps,travel);if(index<0)index=~index-1;
                index=Mathf.Clamp(index,0,steps.Length-2);
                elapsed=(index+Mathf.InverseLerp(steps[index],steps[index+1],travel))/(steps.Length-1)*current.length;
            }
            Sample();
        }
        public void Advance(float seconds)
        {
            elapsed+=seconds;Sample();
        }
        void Sample()
        {
            if(!current)return;
            float time=loop?Mathf.Repeat(elapsed,current.length):Mathf.Min(elapsed,current.length);
            current.SampleAnimation(model,time);phase=time/current.length;samples++;
            float blend=Mathf.Clamp01((Time.time-blendAt)/.12f);
            if(blend<1)for(int i=0;i<bones.Length;i++)
            {
                bones[i].localPosition=Vector3.Lerp(oldPositions[i],bones[i].localPosition,blend);
                bones[i].localRotation=Quaternion.Slerp(oldRotations[i],bones[i].localRotation,blend);
                bones[i].localScale=Vector3.Lerp(oldScales[i],bones[i].localScale,blend);
            }
        }
    }
}
