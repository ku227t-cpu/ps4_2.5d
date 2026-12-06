using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    // Encounter centre stays fixed; only the imported attack pivots move.
    public sealed class EnemyView:MonoBehaviour
    {
        public bool Is3D{get;private set;}
        public Renderer[] Renderers{get;private set;}=Array.Empty<Renderer>();
        public int AttackPivotCount=>attackPivots.Length;

        readonly List<Material> materials=new List<Material>();
        readonly List<Color> sourceColors=new List<Color>();
        Transform[] attackPivots=Array.Empty<Transform>();
        Quaternion[] restRotations=Array.Empty<Quaternion>();
        Vector3[] attackAxes=Array.Empty<Vector3>();
        float[] attackSigns=Array.Empty<float>();

        // Takes ownership of the fresh Quad's runtime Surface materials, never asset materials.
        public static EnemyView FromSprite(GameObject plane)
        {
            if(!plane)throw new ArgumentNullException(nameof(plane));
            if(plane.GetComponent<EnemyView>())throw new InvalidOperationException("Sprite already has an enemy view");
            var renderers=plane.GetComponentsInChildren<Renderer>(true);
            if(renderers.Length==0)throw new InvalidOperationException("Enemy sprite has no renderer");
            var view=plane.AddComponent<EnemyView>();view.Renderers=renderers;
            foreach(var renderer in renderers)foreach(var material in renderer.sharedMaterials)
                if(material&&!view.materials.Contains(material))view.Own(material,SourceColor(material));
            return view;
        }

        public static EnemyView FromModel(GameObject prefab,Transform parent,Vector3 localCentre,float height,Shader surfaceShader)
        {
            if(!prefab)throw new ArgumentNullException(nameof(prefab));
            if(!surfaceShader)throw new ArgumentNullException(nameof(surfaceShader));
            if(height<=0||float.IsNaN(height)||float.IsInfinity(height))throw new ArgumentOutOfRangeException(nameof(height));
            var root=new GameObject(prefab.name+" encounter");root.transform.SetParent(parent,false);root.transform.localPosition=localCentre;
            var view=root.AddComponent<EnemyView>();view.Is3D=true;
            try
            {
                var holder=new GameObject("Normalized model");holder.transform.SetParent(root.transform,false);
                // FBX front is provisionally +Z; encounter enemies face the party at -Z.
                holder.transform.localRotation=Quaternion.Euler(0,180,0);
                var model=Instantiate(prefab,holder.transform,false);
                foreach(var animator in model.GetComponentsInChildren<Animator>(true)){animator.applyRootMotion=false;animator.enabled=false;}
                foreach(var animation in model.GetComponentsInChildren<Animation>(true))animation.enabled=false;
                foreach(var collider in model.GetComponentsInChildren<Collider>(true))DestroyImmediate(collider);
                view.Renderers=model.GetComponentsInChildren<Renderer>(true);
                if(view.Renderers.Length==0)throw new InvalidOperationException("Enemy model has no renderers: "+prefab.name);

                // Convert the actual renderer bounds to the logical root's coordinates.
                var bounds=new Bounds();bool first=true;
                foreach(var renderer in view.Renderers)
                {
                    var world=renderer.bounds;
                    for(int corner=0;corner<8;corner++)
                    {
                        var point=root.transform.InverseTransformPoint(new Vector3(
                            (corner&1)==0?world.min.x:world.max.x,
                            (corner&2)==0?world.min.y:world.max.y,
                            (corner&4)==0?world.min.z:world.max.z));
                        if(first){bounds=new Bounds(point,Vector3.zero);first=false;}else bounds.Encapsulate(point);
                    }
                }
                if(bounds.size.y<=.00001f||float.IsNaN(bounds.size.y)||float.IsInfinity(bounds.size.y))
                    throw new InvalidOperationException("Enemy model has no finite height: "+prefab.name);
                float scale=height/bounds.size.y;holder.transform.localScale=Vector3.one*scale;
                holder.transform.localPosition=new Vector3(-bounds.center.x*scale,-height*.5f-bounds.min.y*scale,-bounds.center.z*scale);

                foreach(var renderer in view.Renderers)
                {
                    var originals=renderer.sharedMaterials;var owned=new Material[originals.Length];
                    for(int i=0;i<owned.Length;i++)
                    {
                        var color=SourceColor(originals[i]);var material=new Material(surfaceShader){mainTexture=Texture2D.whiteTexture};
                        material.SetColor("_Tint",color);view.Own(material,color);owned[i]=material;
                    }
                    renderer.sharedMaterials=owned;
                }
                view.attackPivots=model.GetComponentsInChildren<Transform>(true).Where(t=>t.name=="PSIV_Alien_LeftArm"||t.name=="PSIV_Alien_RightArm").ToArray();
                view.restRotations=view.attackPivots.Select(t=>t.localRotation).ToArray();
                view.attackAxes=view.attackPivots.Select(t=>t.parent.InverseTransformDirection(root.transform.up).normalized).ToArray();
                view.attackSigns=view.attackPivots.Select(t=>root.transform.InverseTransformPoint(t.position).x>=0?1f:-1f).ToArray();
                return view;
            }
            catch{DestroyImmediate(root);throw;}
        }

        static Color SourceColor(Material material)
        {
            if(!material)return Color.white;
            foreach(string property in new[]{"_BaseColor","_Color","_Tint"})
                if(material.HasProperty(property))return material.GetColor(property);
            return Color.white;
        }

        void Own(Material material,Color color){materials.Add(material);sourceColors.Add(color);}

        // White restores each part's original colour after the shared hit flash.
        public void SetTint(Color tint)
        {
            for(int i=0;i<materials.Count;i++)if(materials[i])materials[i].SetColor("_Tint",sourceColors[i]*tint);
        }

        public void SetAtlasRect(Vector4 rect)
        {
            if(Is3D)return;
            foreach(var material in materials)if(material&&material.HasProperty("_Rect"))material.SetVector("_Rect",rect);
        }

        // Normalized phase: rest at 0/1, inward swing at .5 around logical root Y.
        public void AttackPose(float phase)
        {
            if(phase<=0||phase>=1){ResetPose();return;}
            float swing=Mathf.Sin(phase*Mathf.PI);
            for(int i=0;i<attackPivots.Length;i++)if(attackPivots[i])
            {
                attackPivots[i].localRotation=Quaternion.AngleAxis(attackSigns[i]*55*swing,attackAxes[i])*restRotations[i];
            }
        }

        public void ResetPose()
        {
            for(int i=0;i<attackPivots.Length;i++)if(attackPivots[i])attackPivots[i].localRotation=restRotations[i];
        }

        void OnDisable(){ResetPose();}
        void OnDestroy(){foreach(var material in materials)if(material)Destroy(material);}
    }
}
