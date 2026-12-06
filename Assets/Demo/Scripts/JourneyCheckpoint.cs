using System;
using System.IO;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    [Serializable] public sealed class JourneyCheckpoint
    {
        public int schema=1,map,leader;
        public Vector2 sourcePosition;
        public bool quest,hahn,boss,reported,ordinaryCleared,running;
        public float zoom;
        public string[] completedRecords;
        public int[] viewedPanels;
        public bool Valid(GridMap[] maps)
        {
            if(schema!=1||!quest||!hahn||!boss||!reported||leader<0||leader>=5||completedRecords==null||viewedPanels==null)return false;
            if(!new[]{"commission","hahn","aftermath","report"}.All(completedRecords.Contains))return false;
            var target=maps.FirstOrDefault(m=>m.id==map);if(target==null)return false;
            if(!float.IsFinite(sourcePosition.x)||!float.IsFinite(sourcePosition.y)||!float.IsFinite(zoom)||zoom<0||zoom>1)return false;
            var cell=target.Cell(target.World(sourcePosition.x,sourcePosition.y));return !target.Solid(cell.x,cell.y);
        }
        public static void Write(string path,JourneyCheckpoint value)
        {
            Directory.CreateDirectory(Path.GetDirectoryName(path));
            string json=JsonUtility.ToJson(value,true);
            if(File.Exists(path))
            {
                string previous=File.ReadAllText(path);if(previous==json)return;
                File.Copy(path,path+"."+DateTime.UtcNow.ToString("yyyyMMddHHmmssfffffff")+".backup");
            }
            string temporary=path+"."+Guid.NewGuid().ToString("N")+".tmp";
            File.WriteAllText(temporary,json);
            if(File.Exists(path))File.Replace(temporary,path,null);else File.Move(temporary,path);
        }
    }
}
