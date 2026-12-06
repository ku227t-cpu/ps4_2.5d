using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    public static class AcademyLandmarks
    {
        const int CornerSteps=8;
        public static bool ReplacesSurface(GridMap map,ArchitectureSurface surface)
        {
            return map.id==16&&(surface.kind=="fountain_base"||surface.kind=="fountain_rim"||surface.kind=="fountain_water");
        }

        // Rendering only. ArchitectureGeometry still builds every source collider.
        public static int Build(GridMap map,Transform parent,Shader shader,Func<int,Texture2D> texture,Func<int,Rect> patch)
        {
            if(map.id!=16)return 0;
            var data=map.architecture;
            var basis=data.boxes.Single(b=>b.kind=="fountain_base");
            var water=data.boxes.Single(b=>b.kind=="fountain_water");
            var rims=data.boxes.Where(b=>b.kind=="fountain_rim").ToArray();
            if(rims.Length!=4)throw new InvalidOperationException("Source town_fountain requires four rim sides");
            float top=rims.Max(b=>b.min.y+b.size.y);
            if(basis.size.x<=.6f||basis.size.z<=.6f||water.size.y<=0||top<=water.min.y+water.size.y
                ||data.materials[basis.front].empty||data.materials[water.top].empty)
                throw new InvalidOperationException("Source town_fountain geometry/material contract changed");

            var root=new GameObject("Source landmark town_fountain");root.transform.SetParent(parent,false);
            var centre=basis.min+basis.size*.5f;
            float floor=basis.min.y+basis.size.y;
            // Inferred stone edge treatment remains inside the reviewed 4x3m footprint.
            var profile=new[]{
                new Vector2(0,basis.min.y),new Vector2(0,basis.min.y+.08f),
                new Vector2(.08f,basis.min.y+.15f),new Vector2(.08f,floor),
                new Vector2(.03f,floor),new Vector2(0,top-.06f),
                new Vector2(.06f,top),new Vector2(.30f,top),
                new Vector2(.25f,top-.06f),new Vector2(.25f,floor)
            };
            Add("Continuous stone basin",root.transform,Basin(centre,basis.size,profile,patch(basis.front)),shader,texture(basis.front));
            var waterCentre=water.min+water.size*.5f;waterCentre.y=water.min.y+water.size.y;
            Add("Inset source water",root.transform,Water(waterCentre,water.size,patch(water.top)),shader,texture(water.top));
            return 2;
        }

        static void Add(string name,Transform parent,Mesh mesh,Shader shader,Texture2D texture)
        {
            var obj=new GameObject(name);obj.transform.SetParent(parent,false);
            var material=new Material(shader){mainTexture=texture};
            obj.AddComponent<MeshFilter>().sharedMesh=mesh;obj.AddComponent<MeshRenderer>().sharedMaterial=material;
            var owned=obj.AddComponent<GeneratedArchitectureResources>();owned.mesh=mesh;owned.material=material;
        }

        static Vector3 Corner(Vector3 centre,Vector3 size,float inset,float height,int corner,float angle)
        {
            const float radius=.06f;
            float halfX=size.x*.5f-inset,halfZ=size.z*.5f-inset;
            float x=centre.x+(corner==0||corner==3?1:-1)*(halfX-radius);
            float z=centre.z+(corner<2?1:-1)*(halfZ-radius);
            return new Vector3(x+Mathf.Cos(angle)*radius,height,z+Mathf.Sin(angle)*radius);
        }

        static Vector3[] Sector(Vector3 centre,Vector3 size,float inset,float height,int sector)
        {
            var points=new Vector3[CornerSteps+2];float start=sector*Mathf.PI*.5f;
            for(int i=0;i<=CornerSteps;i++)points[i]=Corner(centre,size,inset,height,sector,start+i*Mathf.PI*.5f/CornerSteps);
            points[CornerSteps+1]=Corner(centre,size,inset,height,(sector+1)%4,start+Mathf.PI*.5f);
            return points;
        }

        static Mesh Basin(Vector3 centre,Vector3 size,Vector2[] profile,Rect patch)
        {
            var vertices=new List<Vector3>();var uv=new List<Vector2>();var triangles=new List<int>();
            int columns=CornerSteps+2;
            for(int sector=0;sector<4;sector++)
            {
                int first=vertices.Count;
                for(int ring=0;ring<profile.Length;ring++)
                {
                    var points=Sector(centre,size,profile[ring].x,profile[ring].y,sector);
                    float length=0;for(int i=1;i<columns;i++)length+=Vector3.Distance(points[i-1],points[i]);
                    float distance=0;
                    for(int i=0;i<columns;i++)
                    {
                        if(i>0)distance+=Vector3.Distance(points[i-1],points[i]);
                        vertices.Add(points[i]);uv.Add(new Vector2(patch.xMin+patch.width*distance/length,Mathf.Lerp(patch.yMin,patch.yMax,ring/(float)(profile.Length-1))));
                        if(ring==0||i==0)continue;
                        int a=first+(ring-1)*columns+i-1,b=a+columns;
                        triangles.AddRange(new[]{a,b,b+1,a,b+1,a+1});
                    }
                }
            }
            Cap(vertices,uv,triangles,centre,size,profile[0].x,profile[0].y,patch,false);
            var last=profile[profile.Length-1];Cap(vertices,uv,triangles,centre,size,last.x,last.y,patch,true);
            return Finish("town_fountain continuous bevelled stone shell",vertices,uv,triangles);
        }

        static Mesh Water(Vector3 centre,Vector3 size,Rect patch)
        {
            var vertices=new List<Vector3>();var uv=new List<Vector2>();var triangles=new List<int>();
            Cap(vertices,uv,triangles,centre,size,0,centre.y,patch,true);
            return Finish("town_fountain source-height water surface",vertices,uv,triangles);
        }

        static void Cap(List<Vector3> vertices,List<Vector2> uv,List<int> triangles,Vector3 centre,Vector3 size,float inset,float height,Rect patch,bool upward)
        {
            int start=vertices.Count;vertices.Add(new Vector3(centre.x,height,centre.z));uv.Add(patch.center);
            var perimeter=new List<Vector3>();
            for(int sector=0;sector<4;sector++)perimeter.AddRange(Sector(centre,size,inset,height,sector).Take(CornerSteps+1));
            foreach(var point in perimeter)
            {
                vertices.Add(point);uv.Add(new Vector2(patch.xMin+patch.width*((point.x-centre.x)/(size.x-inset*2)+.5f),patch.yMin+patch.height*((point.z-centre.z)/(size.z-inset*2)+.5f)));
            }
            for(int i=0;i<perimeter.Count;i++)
            {
                int a=start+1+i,b=start+1+(i+1)%perimeter.Count;
                triangles.AddRange(upward?new[]{start,b,a}:new[]{start,a,b});
            }
        }

        static Mesh Finish(string name,List<Vector3> vertices,List<Vector2> uv,List<int> triangles)
        {
            var mesh=new Mesh{name=name};mesh.SetVertices(vertices);mesh.SetUVs(0,uv);
            mesh.SetColors(Enumerable.Repeat(new Color(1,1,1,0),vertices.Count).ToArray());
            mesh.SetTriangles(triangles,0);mesh.RecalculateNormals();mesh.RecalculateBounds();return mesh;
        }
    }
}
