"""Export this slice's CN dialogue pages, original comic panels and boss formation."""
import json,hashlib,shutil
from pathlib import Path
from input_manifest import project_path
from PIL import Image

ROOT=Path(__file__).resolve().parents[1];SOURCE=project_path('SourceData/PSIV', ROOT);OUT=ROOT/'Assets/Demo/Source'
art=OUT/'Story';art.mkdir(exist_ok=True)
def read(name):return json.loads(project_path(name, SOURCE).read_text('utf-8'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
sources={};files=[]
def load(name):
    sources[name]=sha(project_path(name, SOURCE));return read(name)
records={}
for name in ['dialogue','school_dialogue','map_dialogue']:
    records.update(load('content/'+name+'.json').get('records',{}))
scenes=load('content/scenes.json')['scenes'];panels=load('content/native_panels.json')['panels'];portraits=load('content/native_portraits.json')['portraits'];hd=load('assets/hd/catalog.json')
def copy(path,name,crop=None):
    source=project_path(path.removeprefix('res://'), SOURCE);target=art/name
    if crop:
        x,y,w,h=crop;Image.open(source).crop((x,y,x+w,y+h)).save(target)
    else:shutil.copyfile(source,target)
    files.append({'source':source.relative_to(ROOT).as_posix(),'source_sha256':sha(source),'output':target.relative_to(ROOT).as_posix(),'sha256':sha(target),'crop':crop})
    return target.relative_to(ROOT).as_posix()

used_panels=set();used_portraits=set();stories=[]
def record_pages(key,source_id):
    r=records[source_id];text=r['text'];events=r['events']
    boundaries={0,len(text)}
    boundaries.update(i+1 for i,c in enumerate(text) if c=='\f')
    boundaries.update(e['text_offset'] for e in events if e['kind'] in ['portrait','return_to_caller_after_buffer'])
    points=sorted(boundaries);stack=[];portrait=0;cursor=0;pages=[]
    for a,b in zip(points,points[1:]):
        while cursor<len(events) and events[cursor].get('text_offset',0)<=a:
            e=events[cursor];cursor+=1
            if e['kind']=='portrait':portrait=e['portrait_id']
            elif e['kind']=='game_action':
                action=e['action_id']
                if action==0:
                    args=e['parameters'];stack.append(args[1]*256+args[2])
                elif action==1 and stack:stack.pop()
                elif action==2:stack.clear()
        body=text[a:b].strip('\f\n')
        if not body:continue
        used_panels.update(stack)
        if portrait>0:used_portraits.add(portrait)
        lines=[line[i:i+16] for line in body.split('\n') for i in range(0,len(line),16)]
        for i in range(0,len(lines),2):
            pages.append({'text':'\n'.join(lines[i:i+2]),'portrait':portrait,'panels':list(stack),'sourceStart':a,'sourceEnd':b})
    assert pages,(key,source_id)
    stories.append({'id':key,'sourceRecord':source_id,'pages':pages})

for key,number in [('commission',23),('hahn',17),('boss_intro',15),('aftermath',18),('report',19),('commission_repeat',24)]:
    record_pages(key,f'cn_39b7b3_{number}_1')
bindings=[]
for sid in [*range(16,21),*range(24,30),*range(31,43)]:
    for actor in scenes[str(sid)]['actors']:
        if not actor.get('visible',True) or actor.get('render_kind')=='invisible_source_blocker':continue
        if sid==20 and actor['id']=='npc_0':continue
        source_id=actor.get('dialogue_ids',{}).get('1');r=records.get(source_id,{})
        if not r.get('text','').strip():continue
        key=f"npc_{sid}_{actor['id']}";record_pages(key,source_id)
        bindings.append({'map':sid,'actor':actor['id'],'record':key})

panel_art=[]
for pid in sorted(used_panels):
    p=panels[str(pid)];path=copy(p['image'],f'panel_{pid:03}.png')
    panel_art.append({'id':pid,'path':path,'x':p['x_tile']*8,'y':p['y_tile']*8,'width':p['width_tiles']*8,'height':p['height_tiles']*8})
portrait_art=[];hero_for_id={1:'chaz',2:'alys',3:'hahn',4:'rune',6:'rika',7:'demi'}
for pid in sorted(used_portraits):
    p=portraits[str(pid)];hero=hero_for_id.get(pid);crop=None;source=p['path']
    if hero:
        entry=hd['assets'][hd['portraits'][hero]['neutral']];source=entry['path'];crop=entry['rect']
    path=copy(source,f'portrait_{pid:02}.png',crop)
    portrait_art.append({'id':pid,'path':path,'x':p['position'][0],'y':p['position'][1],'width':p['size'][0],'height':p['size'][1]})

formation=load('assets/data/event_battles.json')['0'];stats=load('assets/data/battle_content.json')['enemies']
copy('res://assets/battle/igglanova.png','boss_idle.png');copy('res://assets/battle/xana.png','xana_idle.png')
enemies=[]
for entry in formation['enemies']:
    e=stats[str(entry['enemy_id'])]
    enemies.append({'id':entry['enemy_id'],'name':e['name_cn'],'hp':e['hp'],'attack':e['attack'],'back':entry['back'],'sourceX':entry['x']})
data={'records':stories,'bindings':bindings,'panels':panel_art,'portraits':portrait_art,'boss':enemies,
      'scope':'Original CN dialogue and panel stack/anchors. Existing HD portrait crops. Five-hero Unity presentation slice; no original party/economy/save migration.'}
(OUT/'academy_story.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
proof={'ok':True,'sources':sources,'assets':files,'story_sha256':sha(OUT/'academy_story.json'),'records':len(stories),'pages':sum(len(s['pages']) for s in stories),'original_panels':len(panel_art),'boss_formation_id':0,'scope':data['scope']}
(ROOT/'Evidence/academy_story_sources.json').write_text(json.dumps(proof,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print({k:proof[k] for k in ['records','pages','original_panels','boss_formation_id']})
