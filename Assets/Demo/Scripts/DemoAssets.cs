using System;
using UnityEngine;

namespace PSIV25D
{
    [Serializable] public sealed class Motion
    {
        public string id;
        public AnimationClip clip;
    }
    [Serializable] public sealed class Actor
    {
        public string id,label;
        public GameObject prefab;
        public Motion[] motions;
        public float floorLift,walkDistance,runDistance,sourceHeight;
        public float[] walkPhase,runPhase;
        public AnimationClip Clip(string id)
        {
            foreach(var motion in motions)if(motion.id==id)return motion.clip;
            return null;
        }
    }
    public sealed class DemoAssets:ScriptableObject
    {
        public Actor[] party,npcs;
        public GridMap[] maps;
        public GameObject smallAlien;
        public Texture2D academy,town,basement,tree,enemy,battleWall,bossIdle,hdSurfaces,worldParty;
        public Shader nativeWorldShader,stoneShader;
        public float[] worldFrameSeconds;
        public Vector2[] worldOffsets;
        public StoryCatalog story;
        public Rect enemyRect;
        public Shader surfaceShader,shadowShader,gridShader,architectureShader,visibilityShader;
    }
}
