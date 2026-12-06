using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace PSIV25D
{
    [Serializable] public sealed class StoryPage{public string text;public int portrait;public int[] panels;public int sourceStart,sourceEnd;}
    [Serializable] public sealed class StoryRecord{public string id,sourceRecord;public StoryPage[] pages;}
    [Serializable] public sealed class StoryBinding{public int map;public string actor,record;}
    [Serializable] public sealed class StoryArt{public int id;public string path;public float x,y,width,height;public Texture2D texture;}
    [Serializable] public sealed class StoryEnemy{public int id,hp,attack,sourceX;public string name;public bool back;}
    [Serializable] public sealed class StoryCatalog
    {public StoryRecord[] records;public StoryBinding[] bindings;public StoryArt[] panels,portraits;public StoryEnemy[] boss;}

    // Only exported presentation pages live here. Original panel stack and 320x224 anchors are preserved.
    public sealed class AcademyStory
    {
        readonly StoryCatalog data;Action finished;StoryRecord record;int index;
        public string RecordId=>record?.id??"";
        public int PageIndex=>index;
        public bool Active=>record!=null;
        public readonly HashSet<int> ViewedPanels=new HashSet<int>();
        public readonly List<string> CompletedRecords=new List<string>();
        GUIStyle textStyle;
        public AcademyStory(StoryCatalog catalog){data=catalog;}
        public void Open(string id,Action onFinished)
        {record=data.records.First(r=>r.id==id);index=0;finished=onFinished;RegisterPanels();}
        void RegisterPanels(){foreach(int id in record.pages[index].panels)ViewedPanels.Add(id);}
        public void Advance()
        {
            if(!Active)return;
            if(++index<record.pages.Length){RegisterPanels();return;}
            CompletedRecords.Add(record.id);record=null;var callback=finished;finished=null;callback?.Invoke();
        }
        public void Draw(Font font)
        {
            if(!Active)return;
            var page=record.pages[index];const float scale=3.5f,ox=240,oy=52;
            Rect R(float x,float y,float w,float h)=>new Rect(ox+x*scale,oy+y*scale,w*scale,h*scale);
            GUI.color=new Color(.015f,.025f,.045f,page.panels.Length>0?1:.86f);GUI.DrawTexture(R(0,0,320,224),Texture2D.whiteTexture);GUI.color=Color.white;
            foreach(int id in page.panels)
            {var art=data.panels.First(p=>p.id==id);GUI.DrawTexture(R(art.x,art.y,art.width,art.height),art.texture,ScaleMode.StretchToFill,true);}
            var portrait=data.portraits.FirstOrDefault(p=>p.id==page.portrait);
            if(portrait!=null)GUI.DrawTexture(R(portrait.x,portrait.y,portrait.width,portrait.height),portrait.texture,ScaleMode.StretchToFill,true);
            GUI.color=new Color(.45f,.6f,.75f);GUI.DrawTexture(R(30,166,260,56),Texture2D.whiteTexture);
            GUI.color=new Color(.025f,.055f,.11f);GUI.DrawTexture(R(31,167,258,54),Texture2D.whiteTexture);GUI.color=Color.white;
            if(textStyle==null)textStyle=new GUIStyle(GUI.skin.label){font=font,fontSize=49,wordWrap=false,normal={textColor=Color.white}};
            // Source text uses 16px cells, two lines, 24px baseline spacing.
            var lines=page.text.Split('\n');for(int row=0;row<lines.Length;row++)for(int col=0;col<lines[row].Length;col++)
                GUI.Label(R(32+col*16,169+row*24,18,24),lines[row][col].ToString(),textStyle);
            var hint=new GUIStyle(textStyle){fontSize=18};GUI.Label(new Rect(1210,838,180,30),"E / Enter 继续",hint);
        }
    }
}
