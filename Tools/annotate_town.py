"""Source-image annotations: projected (u,v), ground (X,Y), and vertical layer Z."""
import base64,json,hashlib,math
from collections import deque
from pathlib import Path
from PIL import Image,ImageDraw,ImageFont

ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'Evidence/town_projection03';OUT.mkdir(parents=True,exist_ok=True)
src=ROOT/'Assets/Demo/Source';m=next(m for m in json.loads((src/'maps.json').read_text())['maps'] if m['id']==16)
rules=json.loads((src/'architecture_rules.json').read_text())['town']
role={t:k for k,ids in rules.items() if not k.endswith('_foreground') for t in ids}
structural={'front_brick','wall_top_or_roof','left_wall','right_wall','column','door_void','wall_window','foundation'}
remaining={(i%32,i//32) for i,t in enumerate(m['chunksBg']) if role.get(t) in structural};groups=[]
while remaining:
    p=min(remaining,key=lambda a:(a[1],a[0]));remaining.remove(p);q=deque([p]);cells={p}
    while q:
        x,y=q.popleft()
        for n in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)]:
            if n in remaining:remaining.remove(n);cells.add(n);q.append(n)
    groups.append(cells)
owners={c:i for i,g in enumerate(groups) for c in g}
roof_caps={}
for i,t in enumerate(m['chunksFg']):
    if t not in [62,63,68,69,81,82]:continue
    x,y=i%32,i//32;owner=owners.get((x,y+1))
    if owner is not None and owner>0 and (x,y) not in owners:
        owners[(x,y)]=owner;groups[owner].add((x,y));roof_caps[(x,y)]=t
names=['academy','northwest_house','east_house','west_house','shop','southwest_house','southwest_boundary','southeast_boundary']
# Each native dome is a square room module. Joined modules retain the source door/front edges.
houses=[{'id':'northwest_rear','group':'northwest_house','x':16,'y':16,'size':4,'dome':True},
        {'id':'northwest_front','group':'northwest_house','x':16,'y':20,'size':4,'dome':True},
        {'id':'northwest_right','group':'northwest_house','x':20,'y':18,'size':4,'dome':True},
        {'id':'east_left','group':'east_house','x':40,'y':24,'size':4,'dome':True},
        {'id':'east_right','group':'east_house','x':44,'y':24,'size':4,'dome':True},
        {'id':'west_left','group':'west_house','x':16,'y':28,'size':4,'dome':True},
        {'id':'west_right','group':'west_house','x':20,'y':28,'size':4,'dome':True},
        {'id':'shop','group':'shop','x':44,'y':34,'size':4,'dome':False},
        {'id':'southwest_house','group':'southwest_house','x':16,'y':36,'size':4,'dome':True}]
annotations=[];facades=[]
for v in range(64):
    for u in range(64):
        chunk=(u//2,v//2);t=m['chunksBg'][chunk[1]*32+chunk[0]];kind=role.get(t,'ground');owner=owners.get(chunk)
        if chunk in roof_caps:kind='roof_cap'
        a={'u':u,'v':v,'block':t,'foregroundBlock':roof_caps.get(chunk,0),'layer':'fg' if chunk in roof_caps else 'bg','kind':kind,'object':names[owner] if owner is not None else '',
           'x':u,'y':v,'z':0,'width':1,'height':0,'depth':1,'surface':'ground'}
        if owner is not None:
            if owner==0:
                if u<26 or u>=38:anchor=15
                else:anchor=9
                if v<anchor:
                    a.update(y=anchor,z=anchor-v-1,height=1,surface='front')
                    if kind=='column':a.update(x=u,width=1,depth=2)
                    elif u<26 or u>=38:
                        if v<2:a.update(y=13,z=12-v,depth=.5)
                        elif v==2:a.update(y=13,z=11,height=0,surface='terrace_top')
                        elif v==13:a.update(y=14,z=1,height=0,surface='platform_top')
                        elif v<13:a.update(y=14,z=13-v,depth=.5)
                    elif kind!='foundation':a['depth']=.5
                elif kind=='foundation':
                    a.update(y=v+1,z=1,surface='platform_top')
                    if v==10 and 26<=u<38:a.update(y=11,z=0,height=1,surface='front')
            else:
                anchor=max(y for x,y in groups[owner] if x==chunk[0])*2+2
                a.update(y=anchor,z=anchor-v-1,height=1,surface='front')
                candidates=[h for h in houses if h['group']==a['object'] and h['x']<=u<h['x']+h['size']]
                if candidates:
                    house=min(candidates,key=lambda h:abs(v-(h['y']+h['size']/2-3)))
                    a['approximateProjection']=True
                    if a['z']<2:a.update(depth=.5)
                    else:
                        radius=house['size']/2;rise=radius*.8;cx=house['x']+radius;cy=house['y']+radius
                        z=2
                        if house['dome']:
                            qa=1/radius**2+1/rise**2;qb=2*(v+.5-cy)/radius**2-4/rise**2
                            qc=((u+.5-cx)**2+(v+.5-cy)**2)/radius**2+4/rise**2-1;disc=qb*qb-4*qa*qc
                            if disc>=0:z=max(2,min(2+rise,(-qb+math.sqrt(disc))/(2*qa)))
                        a.update(y=round(v+z,3),z=round(z,3),height=0,surface='ellipsoid_roof' if house['dome'] else 'flat_roof',roofId=house['id'])
        if kind=='entrance_steps' or kind=='entrance_steps_right':a.update(y=v,z=.75 if v%2==0 else .25,surface='ramp')
        if kind in ['tree_trunk_grass','tree_trunk_sand']:a.update(y=chunk[1]*2+2,z=1-v%2,height=1,surface='tree_front')
        if kind=='fence':
            a.update(z=0,height=1,surface='fence')
            if 12<=u<14 and 7<=v<=47:a.update(x=13,surface='perimeter_side',object='west_town_wall')
        a['baseX']=a['x'];a['baseY']=a['y']-a['depth'] if a['surface']=='front' else a['y']
        annotations.append(a)
        if a['surface']=='front':facades.append(a)

portals=[]
for p in m['portals']:
    if p['kind'] not in ['exact','rectangle']:continue
    u=int(p['x']//16);v=int((p['y']+m['originY'])//16)
    a=annotations[v*64+u];anchor=a['y']
    portals.append({'id':p['id'],'sourceX':p['x'],'sourceY':p['y'],'x':u,'y':anchor,'width':2 if p['kind']=='rectangle' else 1,'depth':1,'floor':1 if p['target']==17 else 0,'target':p['target']})
data={'schema':'psiv.town-projection.v3','cellPixels':16,'cellMetres':1,
      'coordinateRule':'u/v are source image cells. baseX/baseY are occupied ground cells. For a front face, y is the front boundary (baseY+depth), not the whole foundation footprint. Exact vertical cells satisfy v=y-z-1; approximateProjection explicitly marks house roof inference. Horizontal terrace cells satisfy v=y-z. Unity uses (X,Z,-Y).',
      'source':'Assets/Demo/Source/map_16.png','sourceSha256':hashlib.sha256((src/'map_16.png').read_bytes()).hexdigest(),
      'notes':['User section correction: solid foundation fills Y=0..15 under wings and Y=0..11 under the recessed centre, with the courtyard cut out. Its height is one metre.',
               'Entrance is a true slope from (Y=10,Z=1) to (Y=12,Z=0). The west town wall is X=13,Y=7..47.',
               'Four columns occupy X14..16,24..26,38..40,48..50 and Y13..15. Side-wing wall occupies Y13.5..14; foundation Y14..15 stays exposed. The inferred terrace height is Z11 after this setback correction; upper wall steps back to front boundary 13.',
               'User-approved approximation for houses: each native dome covers a square 4x4m room, with 2m walls and an ellipsoid half-shell 1.6m high. Joined modules retain native door/front boundaries. Roof depth is not treated as vertical height; original projection inconsistencies are explicitly approximate. The shop retains its flat roof.',
               'Facade, horizontal terrace and foundation footprint are distinct data. Indoor maps remain separate portal destinations.'],
      'objects':[{'id':names[i],'chunkBounds':[min(x for x,y in g),min(y for x,y in g),max(x for x,y in g)+1,max(y for x,y in g)+1]} for i,g in enumerate(groups)],
      'cells':annotations,'facades':facades,'portals':portals,
      'foundation':[{'x':14,'y':0,'width':12,'depth':15,'height':1},{'x':38,'y':0,'width':12,'depth':15,'height':1},{'x':26,'y':0,'width':12,'depth':11,'height':1},{'x':26,'y':11,'width':1,'depth':4,'height':1},{'x':37,'y':11,'width':1,'depth':4,'height':1}],
      'platforms':[{'x':16,'y':0,'width':8,'depth':13.99,'z':10.75,'height':.25},{'x':40,'y':0,'width':8,'depth':13.99,'z':10.75,'height':.25}],
      'cores':[{'x':14,'y':0,'width':12,'depth':13.5,'z':1,'height':9.75},{'x':38,'y':0,'width':12,'depth':13.5,'z':1,'height':9.75},{'x':26,'y':0,'width':12,'depth':8.5,'z':1,'height':8},{'x':16,'y':0,'width':8,'depth':12.5,'z':11,'height':2},{'x':40,'y':0,'width':8,'depth':12.5,'z':11,'height':2}],
      'houses':houses,
      'ramps':[{'x':30,'y':10,'width':4,'depth':2,'start':1,'end':0}],
      'perimeterWalls':[{'x':13,'fromY':7,'toY':47,'height':1}]}
(src/'town_projection.json').write_text(json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n',encoding='utf-8')
native=Image.open(src/'map_16.png').convert('RGB');font=ImageFont.truetype(str(ROOT/'Assets/Resources/Fonts/NotoSansCJKsc-Regular.otf'),12)
def sheet(bounds,path):
    x0,y0,x1,y1=bounds;scale=4;im=native.crop((x0*16,y0*16,x1*16,y1*16)).resize(((x1-x0)*64,(y1-y0)*64),Image.Resampling.NEAREST);d=ImageDraw.Draw(im)
    for a in annotations:
        if not(x0<=a['u']<x1 and y0<=a['v']<y1):continue
        x=(a['u']-x0)*64;y=(a['v']-y0)*64
        color=(255,90,80) if a['surface']=='front' else (90,220,255)
        d.rectangle((x,y,x+63,y+63),outline=color,width=1)
        if a['surface'] in ['front','terrace_top','platform_top','ramp']:
            d.rectangle((x+1,y+1,x+62,y+29),fill=(12,20,28))
            d.text((x+2,y+1),f"{a['baseX']:g},{a['baseY']:g}",font=font,fill='white')
            d.text((x+2,y+14),f"Z{a['z']:g} F{a['y']:g}",font=font,fill=(255,220,80))
    im.save(OUT/path)
sheet((14,0,50,16),'academy_xy_z.png');sheet((14,16,50,40),'houses_xy_z.png')
overview=native.resize((2048,2048),Image.Resampling.NEAREST);d=ImageDraw.Draw(overview)
for a in facades:
    x=a['u']*32;y=a['v']*32;d.rectangle((x,y,x+31,y+31),outline=(255,100,60),width=1)
    d.text((x+1,y+1),str(a['z']),font=font,fill='white',stroke_width=1,stroke_fill='black')
overview.save(OUT/'town_z_overview.png')
cn=ImageFont.truetype(str(ROOT/'Assets/Resources/Fonts/NotoSansCJKsc-Regular.otf'),22);small=ImageFont.truetype(str(ROOT/'Assets/Resources/Fonts/NotoSansCJKsc-Regular.otf'),17)
section=Image.new('RGB',(1600,860),(20,29,42));d=ImageDraw.Draw(section)
d.text((35,20),'学院剖面标注：地基占地、外墙立面、上层平台和柱子分别记录',font=cn,fill='white')
def profile(ox,title):
    d.text((ox,65),title,font=cn,fill=(240,216,157))
    def p(y,z):return (ox+y*40,780-z*40)
    for y in range(18):d.line((p(y,0),p(y,16)),fill=(52,66,82));d.text((p(y,0)[0]-5,790),str(y),font=small,fill='white')
    for z in range(17):d.line((p(0,z),p(17,z)),fill=(52,66,82));d.text((ox-25,p(0,z)[1]-10),str(z),font=small,fill='white')
    d.text((ox+630,820),'地面 Y',font=small,fill='white');d.text((ox-20,115),'Z',font=small,fill='white')
    return p
p=profile(55,'两翼：完整地基 + 二楼屋顶平台 + 后退一格的上层墙')
d.polygon([p(0,0),p(15,0),p(15,1),p(0,1)],fill=(176,137,81))
d.polygon([p(13.5,1),p(14,1),p(14,11),p(13.5,11)],fill=(222,195,140))
d.polygon([p(0,10.75),p(14,10.75),p(14,11),p(0,11)],fill=(79,184,190))
d.polygon([p(12.5,11),p(13,11),p(13,13),p(12.5,13)],fill=(194,178,143))
d.line([p(13,1),p(13,15),p(15,15),p(15,1)],fill=(255,143,62),width=4)
d.text((65,170),'橙线：柱截面，基座不变，延伸至原图上沿',font=small,fill=(255,170,90))
d.text((65,235),'平台 Z=11 为墙体后退后按可见层数推定的初值',font=small,fill=(110,223,225))
d.text((65,270),'侧翼墙 Y=13.5…14；Y=14…15 保留地基表面',font=small,fill='white')
d.text((65,720),'地基填满 Y=0…15，高1格',font=small,fill='white')
p=profile(865,'中央入口：地基到 Y=11，坡面从 (10,1) 到 (12,0)')
d.polygon([p(0,0),p(12,0),p(10,1),p(0,1)],fill=(176,137,81))
d.polygon([p(8,1),p(9,1),p(9,9),p(8,9)],fill=(222,195,140))
d.line([p(10,1),p(12,0)],fill=(255,116,86),width=5)
for y,z in [(10,1),(11,.5),(12,0)]:
    at=p(y,z);d.ellipse((at[0]-5,at[1]-5,at[0]+5,at[1]+5),fill='white');d.text((at[0]-35,at[1]-35),f'({y},{z:g})',font=small,fill='white')
d.text((875,320),'该剖面穿过坡道；坡道外的中央地基前沿为Y=11',font=small,fill='white')
d.text((875,365),'左右翼之间保留凹入庭院；室内仍用独立地图传送',font=small,fill='white')
section.save(OUT/'academy_section.png')
plan=Image.new('RGB',(1320,680),(20,29,42));d=ImageDraw.Draw(plan)
def xy(x,y):return (55+(x-12)*30,75+y*30)
d.text((35,18),'学院地基平面：土黄色为Z=1实体；红色为入口斜坡',font=cn,fill='white')
for slab in data['foundation']:
    d.rectangle((*xy(slab['x'],slab['y']),*xy(slab['x']+slab['width'],slab['y']+slab['depth'])),fill=(176,137,81))
for x in range(12,53):d.line((xy(x,0),xy(x,18)),fill=(60,75,90));d.text((xy(x,0)[0]-8,53),str(x),font=small,fill='white')
for y in range(19):d.line((xy(12,y),xy(52,y)),fill=(60,75,90));d.text((20,xy(12,y)[1]-10),str(y),font=small,fill='white')
d.rectangle((*xy(30,10),*xy(34,12)),fill=(209,92,66));d.text(xy(30,10.5),'1 → 0',font=small,fill='white')
for x in [14,24,38,48]:d.rectangle((*xy(x,13),*xy(x+2,15)),fill=(255,162,70))
for x in [16,40]:d.rectangle((*xy(x,13.5),*xy(x+8,14)),fill=(222,195,140))
d.line((xy(13,7),xy(13,18)),fill=(124,224,234),width=5)
d.text((35,640),'青线：X=13城镇围墙，沿Y=7…47继续；橙色：四根柱子的固定基座',font=small,fill='white')
plan.save(OUT/'academy_foundation_plan.png')
encoded=base64.b64encode((src/'map_16.png').read_bytes()).decode()
html='''<!doctype html><meta charset="utf-8"><title>皮亚塔逐格 XY / Z 标注</title><style>body{margin:0;background:#121b28;color:#edf1f7;font:15px system-ui}header{padding:14px;position:sticky;top:0;background:#17253c;z-index:2}button,input{margin:0 8px}main{display:flex;align-items:flex-start}#view{overflow:auto;max-height:85vh;flex:1}canvas{image-rendering:pixelated}aside{width:290px;padding:18px;position:sticky;top:80px}pre{white-space:pre-wrap}h3{margin-top:0}</style><header>皮亚塔逐格标注 · 每格16px = 1大格 = 1m <label>缩放<input id="zoom" type="range" min="1" max="6" value="2"></label><label><input id="labels" type="checkbox" checked>XY / Z</label><button id="reset">取消选中</button>点击一格查看；相同基座的立面层会高亮。</header><main><div id="view"><canvas id="map"></canvas></div><aside><h3>坐标含义</h3><p>u,v：原图投影格。<br>X,Y：地面落点。<br>Z：这一块的底部高度。</p><p>大楼左右翼落在Y=15，中央凹进部分落在Y=9。越靠原图上方，Z越高，基座XY保持一致。</p><pre id="details">点选一个图块。</pre><p>红格：立面；青格：地面/其它。立面厚度暂用1m，室内通过原入口另图连接。</p></aside></main><script>const data=DATA;const img=new Image();img.src='data:image/png;base64,IMAGE';const canvas=document.querySelector('#map'),ctx=canvas.getContext('2d');let selected=null;function paint(){let scale=+zoom.value,cell=16*scale;canvas.width=canvas.height=1024*scale;ctx.imageSmoothingEnabled=false;ctx.drawImage(img,0,0,canvas.width,canvas.height);for(const a of data.cells){let x=a.u*cell,y=a.v*cell,front=a.surface==='front';ctx.strokeStyle=front?'#ff6f57':'#55ccee44';ctx.strokeRect(x,y,cell,cell);if(selected&&a.surface==='front'&&a.x===selected.x&&a.y===selected.y){ctx.fillStyle='#ffcc0066';ctx.fillRect(x,y,cell,cell);}if(labels.checked&&front&&scale>=3){ctx.fillStyle='#101827df';ctx.fillRect(x+1,y+1,cell-2,28);ctx.font='11px monospace';ctx.fillStyle='white';ctx.fillText(a.x+','+a.y,x+2,y+12);ctx.fillStyle='#ffe16a';ctx.fillText('Z'+a.z,x+2,y+25);}}}img.onload=paint;zoom.oninput=labels.onchange=paint;reset.onclick=()=>{selected=null;paint()};canvas.onclick=e=>{let r=canvas.getBoundingClientRect(),u=Math.floor((e.clientX-r.left)*canvas.width/r.width/(16*zoom.value)),v=Math.floor((e.clientY-r.top)*canvas.height/r.height/(16*zoom.value));selected=data.cells[v*64+u];details.textContent=JSON.stringify(selected,null,2);paint()};</script>'''
html=html.replace('X,Y：地面落点。','baseX/baseY：占地格；x/y：面边界。').replace('大楼左右翼落在Y=15，中央凹进部分落在Y=9。越靠原图上方，Z越高，基座XY保持一致。','两翼地基铺满Y=0…15，中央到Y=11。墙、平台、柱分开。坡面从(10,1)到(12,0)。').replace("a.x+','+a.y","a.baseX+','+a.baseY")
html=html.replace('立面厚度暂用1m，室内通过原入口另图连接。','侧翼墙厚0.5m，四柱各2×2m。民居由正方形圆顶单元拼接，门口保留原落点；屋顶曲面是明确的近似。室内通过原入口另图连接。')
html=html.replace('DATA',json.dumps(data,ensure_ascii=False,separators=(',',':'))).replace('IMAGE',encoded)
(OUT/'index.html').write_text(html,encoding='utf-8')
receipt={'ok':True,'cells':len(annotations),'facade_cells':len(facades),'objects':data['objects'],'source_sha256':data['sourceSha256'],'annotation_sha256':hashlib.sha256((src/'town_projection.json').read_bytes()).hexdigest(),'scope':'Source projection annotation, not Player or reconstructed-town visual acceptance.'}
(OUT/'result.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'cells':len(annotations),'facade_cells':len(facades),'portals':portals}))
