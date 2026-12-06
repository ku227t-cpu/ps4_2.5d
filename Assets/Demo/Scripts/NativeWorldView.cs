using UnityEngine;

namespace PSIV25D
{
    public sealed class NativeWorldView:MonoBehaviour
    {
        Renderer[] figures;
        Material[] materials;
        float[] elapsed,frameSeconds;Vector2[] offsets;
        public void Configure(ActorView[] party,Texture2D atlas,Shader shader,float[] seconds,Vector2[] positions)
        {
            elapsed=new float[party.Length];frameSeconds=seconds;offsets=positions;
            figures=new Renderer[party.Length];materials=new Material[party.Length];
            for(int i=0;i<party.Length;i++)
            {
                var obj=GameObject.CreatePrimitive(PrimitiveType.Quad);DestroyImmediate(obj.GetComponent<Collider>());
                obj.name="Original world sprite "+party[i].data.id;obj.transform.SetParent(transform,false);
                obj.transform.rotation=Quaternion.Euler(90,0,0);obj.transform.localScale=new Vector3(1,2,1);
                figures[i]=obj.GetComponent<Renderer>();materials[i]=new Material(shader){mainTexture=atlas};figures[i].sharedMaterial=materials[i];
            }
        }
        public void DrawParty(ActorView[] party)
        {
            for(int i=0;i<party.Length;i++)
            {
                var actor=party[i];var forward=actor.transform.forward;
                int direction=Mathf.Abs(forward.x)>Mathf.Abs(forward.z)?(forward.x>0?2:3):(forward.z>0?1:0);
                elapsed[i]=actor.action=="idle"?0:elapsed[i]+Time.deltaTime;
                int frame=Mathf.FloorToInt(elapsed[i]/frameSeconds[i])%4;
                materials[i].SetVector("_Rect",new Vector4(1f/16,1f/5,(direction*4+frame)/16f,1-(i+1)/5f));
                var offset=offsets[i*16+direction*4+frame];
                figures[i].transform.position=new Vector3(actor.transform.position.x+offset.x,.05f-actor.transform.position.z*.0001f+i*.000001f,actor.transform.position.z+offset.y);
            }
        }
        void OnDestroy(){if(materials!=null)foreach(var material in materials)Destroy(material);}
        public static void Ground(GridMap map,Transform parent,Material material)
        {
            var obj=GameObject.CreatePrimitive(PrimitiveType.Quad);DestroyImmediate(obj.GetComponent<Collider>());
            obj.name="Original unmodified Motavia pixels";obj.transform.SetParent(parent,false);
            obj.transform.localPosition=new Vector3(map.width*.5f,0,-map.height*.5f);obj.transform.localRotation=Quaternion.Euler(90,0,0);obj.transform.localScale=new Vector3(map.width,map.height,1);
            obj.GetComponent<Renderer>().sharedMaterial=material;
            var cleanup=obj.AddComponent<NativeWorldMaterial>();cleanup.material=material;
            var floor=parent.gameObject.AddComponent<BoxCollider>();floor.center=new Vector3(map.width*.5f,-.1f,-map.height*.5f);floor.size=new Vector3(map.width,.2f,map.height);
            for(int y=0;y<map.height;y++)for(int x=0;x<map.width;x++)if(map.Solid(x,y))
            {
                int start=x;while(x+1<map.width&&map.Solid(x+1,y))x++;
                var wall=parent.gameObject.AddComponent<BoxCollider>();wall.center=new Vector3((start+x+1)*.5f,1,-y-.5f);wall.size=new Vector3(x-start+1,2,1);
            }
        }
    }
    public sealed class NativeWorldMaterial:MonoBehaviour
    {
        public Material material;
        void OnDestroy(){if(material)Destroy(material);}
    }
}
