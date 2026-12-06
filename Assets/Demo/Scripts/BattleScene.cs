using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using Object=UnityEngine.Object;

namespace PSIV25D
{
    // A rendering-only copy of the encounter map. Source geometry and field collision stay unchanged.
    public sealed class BattleScene
    {
        public Transform Root{get;private set;}
        public int MapId{get;private set;}
        public Vector3 SourceEncounter{get;private set;}
        public Vector3 SourceAnchor{get;private set;}
        public float Scale{get;private set;}
        public float Yaw{get;private set;}
        struct Layout{public Vector3 anchor;public float scale,yaw,cost;}
        readonly GridMap map;
        readonly bool[] occupied;
        readonly int width,height;
        readonly Vector3[] enemies;

        public BattleScene(GridMap source,Transform parent,Shader floorShader,Shader structureShader,Vector3 encounter,Vector3[] enemyPositions)
        {
            map=source;MapId=source.id;SourceEncounter=encounter;enemies=enemyPositions;
            width=source.width*4;height=source.height*4;occupied=new bool[width*height];
            foreach(var box in source.architecture.boxes)
            {
                if(!box.collision||box.kind.StartsWith("stairs_"))continue;
                int x0=Mathf.Max(0,Mathf.FloorToInt(box.min.x*4)),x1=Mathf.Min(width,Mathf.CeilToInt((box.min.x+box.size.x)*4));
                int y0=Mathf.Max(0,Mathf.FloorToInt((-box.min.z-box.size.z)*4)),y1=Mathf.Min(height,Mathf.CeilToInt(-box.min.z*4));
                for(int y=y0;y<y1;y++)for(int x=x0;x<x1;x++)
                {
                    float ground=map.GroundHeight(new Vector3((x+.5f)/4,0,-(y+.5f)/4));
                    if(box.min.y<ground+1.65f&&box.min.y+box.size.y>ground+.25f)occupied[y*width+x]=true;
                }
            }
            var layout=FindLayout(encounter);SourceAnchor=layout.anchor;Scale=layout.scale;Yaw=layout.yaw;
            Root=new GameObject("Encounter environment · "+source.id+" · "+source.title).transform;Root.SetParent(parent,false);
            ArchitectureGeometry.Build(source,Root,new Material(floorShader){mainTexture=source.architecture.atlasTexture},structureShader,false);
            Root.localRotation=Quaternion.Euler(0,Yaw,0);Root.localScale=Vector3.one*Scale;
            Root.localPosition=new Vector3(0,0,7)-Root.localRotation*(SourceAnchor*Scale);
            // The camera enters through a fixed open front, not through a leader-following wall hole.
            foreach(var renderer in Root.GetComponentsInChildren<Renderer>(true))
                if(renderer.sharedMaterial.HasProperty("_ViewFront"))renderer.sharedMaterial.SetFloat("_ViewFront",parent.position.z-1.1f);
        }
        Layout FindLayout(Vector3 encounter)
        {
            var candidates=new List<Layout>();
            foreach(float scale in new[]{2f,2.5f,3f,3.5f,4f,4.5f})
                foreach(float yaw in new[]{0f,90f,270f,180f})
                    for(int y=-9;y<=9;y++)for(int x=-9;x<=9;x++)
                    {
                        var anchor=encounter+new Vector3(x*.5f,0,y*.5f);anchor.y=map.GroundHeight(anchor);
                        candidates.Add(new Layout{anchor=anchor,scale=scale,yaw=yaw,cost=new Vector2(x,y).magnitude*.5f+(scale-2)*2+(yaw==0?0:8)});
                    }
            foreach(var candidate in candidates.OrderBy(c=>c.cost))if(Fits(candidate))return candidate;
            throw new InvalidOperationException("No clear source-map battle view near encounter on map "+MapId);
        }
        Vector3 SourcePoint(Layout layout,Vector3 local)
        {return layout.anchor+Quaternion.Inverse(Quaternion.Euler(0,layout.yaw,0))*(new Vector3(local.x,0,local.z-7)/layout.scale);}
        bool Clear(Layout layout,Vector3 local)
        {
            var point=SourcePoint(layout,local);float radius=.5f/layout.scale;
            if(map.GroundEmpty(point)||map.architecture.StairAt(point.x,point.z)||Mathf.Abs(map.GroundHeight(point)-layout.anchor.y)>.06f)return false;
            float x=point.x*4,y=-point.z*4,r=radius*4;
            return CellClear(x,y)&&CellClear(x+r,y)&&CellClear(x-r,y)&&CellClear(x,y+r)&&CellClear(x,y-r);
        }
        bool CellClear(float xx,float yy)
        {
            int x=Mathf.FloorToInt(xx),y=Mathf.FloorToInt(yy);
            return x>=0&&y>=0&&x<width&&y<height&&!occupied[y*width+x];
        }
        bool Fits(Layout layout)
        {
            foreach(var enemy in enemies)if(!Clear(layout,enemy))return false;
            for(int rank=-2;rank<=2;rank++)
            {
                var origin=new Vector3(rank*2.4f,0,-1.4f);if(!Clear(layout,origin))return false;
                foreach(var enemy in enemies)
                {
                    var target=new Vector3(enemy.x,0,enemy.z);
                    for(int n=1;n<=24;n++)if(!Clear(layout,Vector3.Lerp(origin,target,n/24f)))return false;
                }
            }
            // Keep the staged action in the same reachable part of the actual encounter map.
            return Vector3.Distance(SourceEncounter,layout.anchor)<.2f||map.Path(SourceEncounter,layout.anchor).Count>0;
        }
        public bool ParticipantsClear(Vector3[] worldPositions)
        {
            var layout=new Layout{anchor=SourceAnchor,scale=Scale,yaw=Yaw};
            return worldPositions.All(p=>Clear(layout,Root.parent.InverseTransformPoint(p)));
        }
        public void Dispose()
        {if(Root){Root.gameObject.SetActive(false);Object.Destroy(Root.gameObject);}}
    }
}
