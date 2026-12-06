using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace PSIV25D
{
    [Serializable] public sealed class GridPortal
    {
        public string id,kind;
        public float x,y,width,height,spawnX,spawnY;
        public int axis,target,facing;
        public bool less;
        public bool Hit(Vector2 p)
        {
            if(kind=="axis_boundary")return less?p[axis]<=new Vector2(x,y)[axis]:p[axis]>=new Vector2(x,y)[axis];
            if(kind=="exact")return p==new Vector2(x,y);
            return new Rect(x,y,width,height).Contains(p);
        }
    }
    [Serializable] public sealed class GridActor
    {
        public string id;public float x,y;public int facing;public bool principal,enemy,visible,petrified;
    }
    [Serializable] public sealed class GridMap
    {
        public int id,width,height,cellPixels,originY;
        public bool nativeWorld,exterior;
        public string title,label;public string[] rows;public int[] chunksBg,chunksFg;
        public GridPortal[] portals;public GridActor[] actors;public Texture2D texture;public ArchitectureMap architecture;
        public bool Solid(int x,int y)=>x<0||y<0||x>=width||y>=height||GroundEmpty(new Vector3(x+.5f,0,-y-.5f))||"89abc".IndexOf((!nativeWorld&&architecture!=null?architecture.blocked:rows)[y][x])>=0;
        public bool GroundEmpty(Vector3 p)
        {
            // Unity inline serialization can turn a null class into an empty instance.
            if(nativeWorld||architecture==null)return false;int x=Mathf.FloorToInt(p.x/2),y=Mathf.FloorToInt(-p.z/2);
            return x<0||y<0||x>=width/2||y>=height/2||architecture.materials[architecture.groundMaterials[y*(width/2)+x]].empty;
        }
        public Vector3 World(float x,float y)
        {
            var p=new Vector3(x/cellPixels+.5f,0,-((y+originY)/cellPixels+.5f));
            var native=Array.Find(portals,entry=>entry.Hit(new Vector2(x,y)));
            var placement=native==null?null:Array.Find(architecture?.portalPlacements??Array.Empty<PortalPlacement>(),entry=>entry.id==native.id);
            if(placement!=null)p.z=-placement.y-.5f;
            p.y=GroundHeight(p);return p;
        }
        public bool PortalHit(GridPortal portal,Vector3 point)
        {
            var placement=Array.Find(architecture?.portalPlacements??Array.Empty<PortalPlacement>(),entry=>entry.id==portal.id);
            return placement!=null?placement.Hit(point):portal.Hit(CellSource(point));
        }
        public float GroundHeight(Vector3 p)=>nativeWorld?0:architecture?.HeightAt(p.x,p.z)??0;
        public Vector2 Source(Vector3 p)=>new Vector2((p.x-.5f)*cellPixels,(-p.z-.5f)*cellPixels-originY);
        public Vector2 CellSource(Vector3 p){var c=Cell(p);return new Vector2(c.x*cellPixels,c.y*cellPixels-originY);}
        public Vector2Int Cell(Vector3 p)=>new Vector2Int(Mathf.FloorToInt(p.x),Mathf.FloorToInt(-p.z));
        public Vector3 Centre(Vector2Int p){var v=new Vector3(p.x+.5f,0,-p.y-.5f);v.y=GroundHeight(v);return v;}
        [NonSerialized] Dictionary<long,bool> stepCache;
        public bool CanStep(Vector2Int from,Vector2Int to)
        {
            if(Solid(from.x,from.y)||Solid(to.x,to.y)||Mathf.Abs(from.x-to.x)+Mathf.Abs(from.y-to.y)!=1)return false;
            int a=from.y*width+from.x,b=to.y*width+to.x;long key=((long)Mathf.Min(a,b)<<32)|(uint)Mathf.Max(a,b);
            if(stepCache==null)stepCache=new Dictionary<long,bool>();if(stepCache.TryGetValue(key,out bool known))return known;
            var start=Centre(from);var end=Centre(to);
            bool clear=Mathf.Abs(start.y-end.y)<=.501f;
            if(clear&&!nativeWorld&&architecture!=null)
            {
                float x0=start.x,y0=-start.z,dx=end.x-start.x,dy=start.z-end.z;
                foreach(var box in architecture.boxes)
                {
                    if(!box.collision||box.kind.StartsWith("stairs_"))continue;
                    float enter=0,exit=1;
                    bool Clip(float origin,float direction,float min,float max)
                    {
                        if(Mathf.Abs(direction)<.00001f)return origin>min&&origin<max;
                        float left=(min-origin)/direction,right=(max-origin)/direction;if(left>right){float swap=left;left=right;right=swap;}
                        enter=Mathf.Max(enter,left);exit=Mathf.Min(exit,right);return exit>enter+.00001f;
                    }
                    if(!Clip(x0,dx,box.min.x-.3f,box.min.x+box.size.x+.3f)||!Clip(y0,dy,-box.min.z-box.size.z-.3f,-box.min.z+.3f))continue;
                    for(int sample=0;sample<3;sample++)
                    {
                        float t=Mathf.Lerp(enter,exit,sample*.5f),floor=GroundHeight(new Vector3(x0+dx*t,0,-y0-dy*t));
                        if(box.min.y<floor+1.7f&&box.min.y+box.size.y>floor+.2f){clear=false;break;}
                    }
                    if(!clear)break;
                }
            }
            stepCache[key]=clear;return clear;
        }
        public static readonly Vector2Int[] Steps={Vector2Int.up,Vector2Int.right,Vector2Int.down,Vector2Int.left};
        public List<Vector3> Path(Vector3 from,Vector3 to)
        {
            var start=Cell(from);var goal=Cell(to);var queue=new Queue<Vector2Int>();var previous=new Dictionary<Vector2Int,Vector2Int>();
            var intended=new HashSet<string>();foreach(var portal in portals)if(PortalHit(portal,to))intended.Add(portal.id);
            if(Solid(start.x,start.y)||Solid(goal.x,goal.y))return new List<Vector3>();
            queue.Enqueue(start);previous[start]=start;
            while(queue.Count>0&&!previous.ContainsKey(goal))
            {
                var p=queue.Dequeue();foreach(var step in Steps)
                {
                    var n=p+step;if(Solid(n.x,n.y)||previous.ContainsKey(n)||!CanStep(p,n))continue;
                    // A route inside this map must not accidentally walk through another map's entrance.
                    if(Array.Exists(portals,portal=>PortalHit(portal,Centre(n))&&!intended.Contains(portal.id)))continue;
                    previous[n]=p;queue.Enqueue(n);
                }
            }
            var path=new List<Vector3>();if(!previous.ContainsKey(goal))return path;
            for(var p=goal;p!=start;p=previous[p])path.Add(Centre(p));path.Reverse();return path;
        }
    }
    [Serializable] public sealed class GridCatalog{public int nativeWidth,nativeHeight;public GridMap[] maps;}

    public sealed class OriginalGrid:MonoBehaviour
    {
        public GridMap map{get;private set;}
        public int solidCells{get;private set;}
        public int halfFloorCells{get;private set;}
        public void Build(GridMap data,Material material,Shader structureShader)
        {
            map=data;name=data.label+" · semantic half-cell structure";
            foreach(var row in data.rows)foreach(char kind in row)if("89abc".IndexOf(kind)>=0)solidCells++;
            if(data.nativeWorld)NativeWorldView.Ground(data,transform,material);
            else halfFloorCells=ArchitectureGeometry.Build(data,transform,material,structureShader);
            foreach(var bounds in new[]{new Vector4(-.5f,-data.height*.5f,1,data.height+2),new Vector4(data.width+.5f,-data.height*.5f,1,data.height+2),new Vector4(data.width*.5f,.5f,data.width,1),new Vector4(data.width*.5f,-data.height-.5f,data.width,1)})
            {var collider=gameObject.AddComponent<BoxCollider>();collider.center=new Vector3(bounds.x,1.5f,bounds.y);collider.size=new Vector3(bounds.z,3,bounds.w);}
        }
    }
}
