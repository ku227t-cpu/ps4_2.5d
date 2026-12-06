using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.Rendering;

namespace PSIV25D
{
    [Serializable] public struct SourceRect{public float x,y,width,height;}
    [Serializable] public sealed class AtlasPatch{public string name;public float x,y,width,height;public int hdAtlas,hdTile;public SourceRect hdRect;public bool empty,opaque;}
    [Serializable] public sealed class ArchitectureSurface
    {public string id,kind;public Vector3 a,b,c,d;public int material;public SourceRect uv;public float shade,code;public bool cutaway;}
    [Serializable] public sealed class ArchitectureRound
    {public string kind;public float x,y,z,radius,height;public int material;}
    [Serializable] public sealed class ArchitectureBox
    {public string kind;public Vector3 min,size;public int front,top,side;public bool collision,cutaway;}
    [Serializable] public sealed class ArchitectureFace
    {public string kind;public Vector3 min,size;public int material;public bool cutaway;}
    [Serializable] public sealed class PortalPlacement
    {public string id;public float x,y,width,depth;public bool Hit(Vector3 p)=>new Rect(x,y,width,depth).Contains(new Vector2(p.x,-p.z));}
    [Serializable] public sealed class GroundRamp
    {
        public float x,y,width,depth,start,end;
        public bool Contains(float worldX,float worldZ)=>new Rect(x,y,width,depth).Contains(new Vector2(worldX,-worldZ));
        public float Height(float worldZ)=>Mathf.Lerp(start,end,(-worldZ-y)/depth);
    }
    [Serializable] public sealed class ArchitectureDome
    {public float x,y,z,width,depth,height;public int material;}
    public sealed class GeneratedArchitectureResources:MonoBehaviour
    {
        public Mesh mesh;public Material material;
        void OnDestroy(){if(mesh)Destroy(mesh);if(material)Destroy(material);}
    }
    [Serializable] public sealed class ArchitectureMap
    {
        public int id,halfWidth,halfHeight,removedCoplanarPieces;public float[] ground;public string[] blocked;public int[] structuralCells,groundTiles,groundMaterials;
        public ArchitectureBox[] boxes;public ArchitectureFace[] faces;public AtlasPatch[] materials;
        public PortalPlacement[] portalPlacements;
        public GroundRamp[] ramps;
        public ArchitectureDome[] domes;
        public ArchitectureRound[] rounds;
        public ArchitectureSurface[] surfaces;
        public ArchitectureSurface[] groundBoundarySurfaces;
        public Texture2D cleanTexture,atlasTexture;
        public Texture2D[] hdTextures;
        [NonSerialized] ArchitectureBox[] stairCache;
        public IEnumerable<int> UsedMaterials()=>groundMaterials.Concat(surfaces.Select(s=>s.material)).Concat(groundBoundarySurfaces.Select(s=>s.material)).Concat(domes.Select(d=>d.material)).Concat((rounds??Array.Empty<ArchitectureRound>()).Select(r=>r.material)).Distinct();
        public bool HdComplete=>UsedMaterials().All(i=>materials[i].empty||materials[i].hdAtlas>0&&materials[i].hdAtlas<=hdTextures.Length);
        public ArchitectureBox[] Stairs=>stairCache??(stairCache=boxes.Where(b=>b.kind=="stairs_up"||b.kind=="stairs_down").ToArray());
        public bool StairAt(float x,float z)=>Stairs.Any(b=>x>=b.min.x&&x<b.min.x+b.size.x&&z>=b.min.z&&z<b.min.z+b.size.z);
        public float HeightAt(float x,float z)
        {
            foreach(var b in Stairs)if(x>=b.min.x&&x<b.min.x+b.size.x&&z>=b.min.z&&z<b.min.z+b.size.z)return b.min.y+b.size.y;
            if(ramps!=null)foreach(var ramp in ramps)if(ramp.Contains(x,z))return ramp.Height(z);
            return ground[Mathf.Clamp(Mathf.FloorToInt(-z*2),0,halfHeight-1)*halfWidth+Mathf.Clamp(Mathf.FloorToInt(x*2),0,halfWidth-1)];
        }
    }
    [Serializable] public sealed class ArchitectureCatalog{public ArchitectureMap[] maps;}

    public static class ArchitectureGeometry
    {
        public static int RemovedCoplanarPieces{get;private set;}
        // Coplanar ownership and UV clipping are compiled and audited in reconstruct_scene.py.
        sealed class Builder
        {
            readonly bool opaqueAlpha;public Builder(bool opaque=false){opaqueAlpha=opaque;}
            readonly List<Vector3> vertices=new List<Vector3>();readonly List<Vector2> uv=new List<Vector2>();
            readonly List<Color> colors=new List<Color>();readonly List<int> triangles=new List<int>();
            public void Face(Vector3 a,Vector3 b,Vector3 c,Vector3 d,Rect r,float shade=1,bool cutaway=false,float sectionCode=1)
            {
                int n=vertices.Count;vertices.AddRange(new[]{a,b,c,d});
                uv.AddRange(new[]{new Vector2(r.xMin,r.yMin),new Vector2(r.xMin,r.yMax),new Vector2(r.xMax,r.yMax),new Vector2(r.xMax,r.yMin)});
                for(int i=0;i<4;i++)colors.Add(new Color(shade,shade,shade,opaqueAlpha?1:cutaway?sectionCode:0));triangles.AddRange(new[]{n,n+1,n+2,n,n+2,n+3});
            }
            public bool Empty=>vertices.Count==0;
            public Mesh Mesh(string name)
            {
                var mesh=new Mesh{name=name,indexFormat=IndexFormat.UInt32};mesh.SetVertices(vertices);mesh.SetUVs(0,uv);mesh.SetColors(colors);mesh.SetTriangles(triangles,0);mesh.RecalculateNormals();mesh.RecalculateBounds();return mesh;
            }
        }
        static GameObject MeshObject(string name,Transform parent,Mesh mesh,Material material)
        {
            var obj=new GameObject(name);obj.transform.SetParent(parent,false);obj.AddComponent<MeshFilter>().sharedMesh=mesh;obj.AddComponent<MeshRenderer>().sharedMaterial=material;
            var owned=obj.AddComponent<GeneratedArchitectureResources>();owned.mesh=mesh;owned.material=material;return obj;
        }
        public static int Build(GridMap map,Transform parent,Material groundMaterial,Shader structureShader,bool colliders=true)
        {
            var data=map.architecture;var floors=Enumerable.Range(0,data.hdTextures.Length+1).Select(_=>new Builder(true)).ToArray();int tiles=0;
            Rect HD(int tile,Texture2D texture)
            {float px=1f/texture.width,py=1f/texture.height;return new Rect(tile%4*.25f+px,1-(tile/4+1)*.5f+py,.25f-2*px,.5f-2*py);}
            Texture2D Texture(int index)=>data.materials[index].hdAtlas==0?data.atlasTexture:data.hdTextures[data.materials[index].hdAtlas-1];
            Rect Patch(int index)
            {
                var p=data.materials[index];
                if(p.hdAtlas==0)return new Rect((p.x+.1f)/data.atlasTexture.width,1-(p.y+p.height-.1f)/data.atlasTexture.height,(p.width-.2f)/data.atlasTexture.width,(p.height-.2f)/data.atlasTexture.height);
                if(p.hdAtlas<4)return HD(p.hdTile,Texture(index));
                // Insets prevent adjacent source fragments bleeding through bilinear sampling.
                var r=p.hdRect;float px=.5f/Texture(index).width,py=.5f/Texture(index).height;
                return new Rect(r.x+px,r.y+py,r.width-2*px,r.height-2*py);
            }
            Rect FloorPatch(int material,int x,int y)
            {
                var patch=Patch(material);
                return new Rect(patch.x+patch.width*(x%4)/4,patch.y+patch.height*(3-y%4)/4,patch.width/4,patch.height/4);
            }
            float H(int x,int y)=>x<0||y<0||x>=data.halfWidth||y>=data.halfHeight?0:data.ground[y*data.halfWidth+x];
            float EdgeHeight(int x,int y,float z)
            {
                if(x<0||y<0||x>=data.halfWidth||y>=data.halfHeight)return 0;
                if(data.ramps!=null)foreach(var ramp in data.ramps)if(ramp.Contains(x*.5f+.25f,-y*.5f-.25f))return ramp.Height(z);
                return H(x,y);
            }
            for(int y=0;y<data.halfHeight;y++)for(int x=0;x<data.halfWidth;x++)
            {
                float xx=x*.5f,zz=-y*.5f,north=EdgeHeight(x,y,zz),south=EdgeHeight(x,y,zz-.5f);if(data.StairAt(xx+.25f,zz-.25f))continue;
                int tile=data.groundMaterials[(y/4)*(data.halfWidth/4)+x/4];if(data.materials[tile].empty)continue;
                var floor=floors[data.materials[tile].hdAtlas];var rect=FloorPatch(tile,x,y);
                floor.Face(new Vector3(xx,south,zz-.5f),new Vector3(xx,north,zz),new Vector3(xx+.5f,north,zz),new Vector3(xx+.5f,south,zz-.5f),rect);tiles++;
            }
            foreach(var s in data.groundBoundarySurfaces)
            {
                if(data.materials[s.material].empty)continue;var p=Patch(s.material);var r=new Rect(p.x+p.width*s.uv.x,p.y+p.height*s.uv.y,p.width*s.uv.width,p.height*s.uv.height);
                floors[data.materials[s.material].hdAtlas].Face(s.a,s.b,s.c,s.d,r);
            }
            for(int i=0;i<floors.Length;i++)
            {
                if(floors[i].Empty)continue;
                var material=i==0?groundMaterial:new Material(groundMaterial);material.mainTexture=i==0?data.atlasTexture:data.hdTextures[i-1];
                var terrain=MeshObject("HD half-cell floors "+i,parent,floors[i].Mesh("0.5m floor modules"),material);
                if(colliders)terrain.AddComponent<MeshCollider>().sharedMesh=terrain.GetComponent<MeshFilter>().sharedMesh;
            }
            var structures=Enumerable.Range(0,floors.Length).Select(_=>new Builder()).ToArray();RemovedCoplanarPieces=data.removedCoplanarPieces;var wallColliders=new Dictionary<Vector4,Bounds>();
            foreach(var s in data.surfaces)
            {
                if(AcademyLandmarks.ReplacesSurface(map,s))continue;
                if(data.materials[s.material].empty)continue;var p=Patch(s.material);var r=new Rect(p.x+p.width*s.uv.x,p.y+p.height*s.uv.y,p.width*s.uv.width,p.height*s.uv.height);
                structures[data.materials[s.material].hdAtlas].Face(s.a,s.b,s.c,s.d,r,s.shade,s.cutaway,s.code);
            }
            foreach(var b in data.boxes)
            {
                Vector3 a=b.min;
                if(!colliders||!b.collision)continue;
                if(b.kind=="wall"||b.kind=="foundation")
                {var key=new Vector4(a.x,a.z,b.size.x,b.size.z);var bounds=new Bounds(a+b.size*.5f,b.size);if(wallColliders.TryGetValue(key,out var old)){old.Encapsulate(bounds);wallColliders[key]=old;}else wallColliders.Add(key,bounds);}
                else {var collider=parent.gameObject.AddComponent<BoxCollider>();collider.center=a+b.size*.5f;collider.size=b.size;}
            }
            foreach(var bounds in wallColliders.Values){var collider=parent.gameObject.AddComponent<BoxCollider>();collider.center=bounds.center;collider.size=bounds.size;}
            for(int i=0;i<structures.Length;i++)if(!structures[i].Empty)MeshObject("Walls and furniture material "+i,parent,structures[i].Mesh("Non-overlapping source semantic geometry"),new Material(structureShader){mainTexture=i==0?data.atlasTexture:data.hdTextures[i-1]});
            if(data.domes!=null)foreach(var dome in data.domes)
            {
                if(data.materials[dome.material].empty)continue;
                var obj=MeshObject("Ellipsoid house roof",parent,Dome(dome,Patch(dome.material)),new Material(structureShader){mainTexture=Texture(dome.material)});
                if(colliders)obj.AddComponent<MeshCollider>().sharedMesh=obj.GetComponent<MeshFilter>().sharedMesh;
            }
            if(data.rounds!=null)foreach(var round in data.rounds)if(!data.materials[round.material].empty)MeshObject(round.kind,parent,Round(round,Patch(round.material)),new Material(structureShader){mainTexture=Texture(round.material)});
            AcademyLandmarks.Build(map,parent,structureShader,Texture,Patch);
            if(map.id>=16&&map.id<=28)
                foreach(var renderer in parent.GetComponentsInChildren<Renderer>(true))
                    foreach(var material in renderer.sharedMaterials)
                        if(material&&material.HasProperty("_SceneTone"))
                            material.SetVector("_SceneTone",material.shader.name=="PSIV25D/OriginalGrid"?new Vector4(.78f,.94f,.90f,.25f):new Vector4(.86f,.97f,.94f,.25f));
            if(floors[0].Empty)UnityEngine.Object.Destroy(groundMaterial);
            return tiles;
        }
        static Mesh Round(ArchitectureRound r,Rect patch)
        {
            var vertices=new List<Vector3>();var uv=new List<Vector2>();var indices=new List<int>();
            Vector3 Point(float t,float z)=>new Vector3(r.x+Mathf.Cos(t)*r.radius,z,-r.y+Mathf.Sin(t)*r.radius);
            Vector2 UV(float t)=>new Vector2(patch.center.x+Mathf.Cos(t)*patch.width*.5f,patch.center.y+Mathf.Sin(t)*patch.height*.5f);
            for(int i=0;i<24;i++)
            {
                float t=i*Mathf.PI/12,u=(i+1)*Mathf.PI/12;int n=vertices.Count;
                vertices.AddRange(new[]{new Vector3(r.x,r.z+r.height,-r.y),Point(u,r.z+r.height),Point(t,r.z+r.height),Point(t,r.z),Point(t,r.z+r.height),Point(u,r.z+r.height),Point(u,r.z)});
                uv.AddRange(new[]{patch.center,UV(u),UV(t),new Vector2(patch.xMin,patch.yMin),new Vector2(patch.xMin,patch.yMax),new Vector2(patch.xMax,patch.yMax),new Vector2(patch.xMax,patch.yMin)});
                indices.AddRange(new[]{n,n+1,n+2,n+3,n+4,n+5,n+3,n+5,n+6});
            }
            var mesh=new Mesh{name="24 sided circular furniture"};mesh.SetVertices(vertices);mesh.SetUVs(0,uv);mesh.SetColors(Enumerable.Repeat(new Color(1,1,1,0),vertices.Count).ToArray());mesh.SetTriangles(indices,0);mesh.RecalculateNormals();mesh.RecalculateBounds();return mesh;
        }
        static Mesh Dome(ArchitectureDome d,Rect patch)
        {
            const int rings=16,segments=40;var vertices=new List<Vector3>();var normals=new List<Vector3>();var uv=new List<Vector2>();var colors=new List<Color>();var indices=new List<int>();
            var light=new Vector3(-.4f,1,-.6f).normalized;
            for(int ring=0;ring<=rings;ring++)for(int segment=0;segment<=segments;segment++)
            {
                float v=ring/(float)rings,u=segment/(float)segments,theta=v*Mathf.PI*.5f,phi=u*Mathf.PI*2;
                float sx=Mathf.Sin(theta)*Mathf.Cos(phi),sy=Mathf.Cos(theta),sz=Mathf.Sin(theta)*Mathf.Sin(phi);
                vertices.Add(new Vector3(d.x+d.width*.5f*sx,d.z+d.height*sy,-d.y+d.depth*.5f*sz));
                var normal=new Vector3(sx/(d.width*.5f),sy/d.height,sz/(d.depth*.5f)).normalized;normals.Add(normal);
                float shade=.65f+.35f*Mathf.Max(0,Vector3.Dot(normal,light));colors.Add(new Color(shade,shade,shade,1));
                // Planar stone mapping avoids the polar swirl/stretching at the dome crown.
                uv.Add(new Vector2(Mathf.Lerp(patch.xMin,patch.xMax,sx*.5f+.5f),Mathf.Lerp(patch.yMin,patch.yMax,sz*.5f+.5f)));
                if(ring<rings&&segment<segments){int a=ring*(segments+1)+segment,b=a+segments+1;indices.AddRange(new[]{a,a+1,b,b,a+1,b+1});}
            }
            var mesh=new Mesh{name="True ellipsoid half-shell"};mesh.SetVertices(vertices);mesh.SetNormals(normals);mesh.SetUVs(0,uv);mesh.SetColors(colors);mesh.SetTriangles(indices,0);mesh.RecalculateBounds();return mesh;
        }
    }
}
