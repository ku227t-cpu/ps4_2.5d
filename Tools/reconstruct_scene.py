"""Reviewed 2D -> 3D compiler. Commands: build, audit, report (no LLM/network dependency)."""
import argparse, collections, gzip, hashlib, json, math, subprocess, sys
from pathlib import Path
from input_manifest import project_path
from PIL import Image, ImageDraw
from input_manifest import save_text

ROOT=Path(__file__).resolve().parents[1];SOURCE=ROOT/'Assets/Demo/Source';EVIDENCE=None

def read(name):return json.loads((SOURCE/name).read_text('utf-8'))
def save(path,obj):path.write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def inputs():
    from input_manifest import sha
    upstream=project_path('SourceData/PSIV', ROOT)
    paths={SOURCE/name for name in ['architecture_rules.json','spatial_annotations.json','town_projection.json','maps.json','tree.png','map_16.png','map_23.png']}
    paths.update(ROOT/'Tools'/name for name in ['reconstruct_scene.py','build_architecture.py','reconstruction_materials.py','input_manifest.py','verify_hd_materials.py'])
    paths.add(ROOT/'Evidence/original_grids.json')
    paths.update(p for p in (SOURCE/'HD').rglob('*') if p.suffix in ['.json','.png'])
    catalog=upstream/'content/scenes.json';paths.add(catalog)
    scenes=json.loads(catalog.read_text('utf-8'))['scenes']
    ids={m['id'] for m in read('maps.json')['maps']}|{17,19,21,24}
    for sid in ids:
        paths.add(SOURCE/f'map_{sid}.png')
        paths.update(project_path(layer['texture'].removeprefix('res://'), upstream) for layer in scenes[str(sid)]['layers'])
    for name in ['towns_projection.json','extension_rules.json']:
        if (SOURCE/name).exists():paths.add(SOURCE/name)
    for name in ['build_extension.py','prepare_extension_rules.py','verify_extension.py','verify_helpers.py']:
        if (ROOT/'Tools'/name).exists():paths.add(ROOT/'Tools'/name)
    return {p.relative_to(ROOT).as_posix() if p.is_relative_to(ROOT) else p.as_posix():sha(p) for p in sorted(paths)}
def vec(p):return dict(zip(('x','y','z'),[round(n,5) for n in p]))
def xyz(v):return [v[k] for k in ('x','y','z')]
def subtract(p,r):
    x0,y0,x1,y1=max(p[0],r[0]),max(p[1],r[1]),min(p[2],r[2]),min(p[3],r[3])
    if x1-x0<1e-6 or y1-y0<1e-6:return [p]
    return [a for a in [(p[0],p[1],x0,p[3]),(x1,p[1],p[2],p[3]),(x0,p[1],x1,y0),(x0,y1,x1,p[3])] if a[2]-a[0]>1e-6 and a[3]-a[1]>1e-6]

class Coverage:
    def __init__(self):self.buckets=collections.defaultdict(list);self.removed=0
    def claim(self,axis,sign,plane,rect):
        keys=[(axis,sign,round(plane,5),x,y) for x in range(math.floor(rect[0]),math.ceil(rect[2])) for y in range(math.floor(rect[1]),math.ceil(rect[3]))]
        seen=set(r for k in keys for r in self.buckets[k]);parts=[rect]
        for r in sorted(seen):
            new=[n for p in parts for n in subtract(p,r)]
            if new!=parts:self.removed+=1
            parts=new
            if not parts:break
        for k in keys:self.buckets[k].append(tuple(rect))
        return parts

def material_uv(m,index,width=0,height=0,phase=0,vertical=0):
    p=m['materials'][index];w=min(p['width'],width*16) if width else p['width'];h=min(p['height'],height*16) if height else p['height']
    x=(math.floor(phase*16/w)*w)%p['width'] if width else 0;y=(math.floor(vertical*16/h)*h)%p['height'] if height else 0
    # A partial span need not divide the source patch; its crop cannot wrap into another atlas slot.
    x=min(x,p['width']-w);y=min(y,p['height']-h)
    return (x/p['width'],1-(y+h)/p['height'],w/p['width'],h/p['height'])

def compile_map(m):
    coverage=Coverage();out=[];owners=[]
    def face(owner,side,points,mat,uv,shade=1,cutaway=False,code=1):
        a,b,c,d=points;ab=[b[i]-a[i] for i in range(3)];ac=[c[i]-a[i] for i in range(3)]
        normal=[ab[1]*ac[2]-ab[2]*ac[1],ab[2]*ac[0]-ab[0]*ac[2],ab[0]*ac[1]-ab[1]*ac[0]]
        axis=max(range(3),key=lambda i:abs(normal[i]));sign=1 if normal[axis]>0 else -1;u=(axis+1)%3;v=(axis+2)%3
        area=(min(a[u],c[u]),min(a[v],c[v]),max(a[u],c[u]),max(a[v],c[v]));eu=[d[i]-a[i] for i in range(3)];ev=[b[i]-a[i] for i in range(3)]
        def dot(p,q):return sum(x*y for x,y in zip(p,q))
        for n,part in enumerate(coverage.claim(axis,sign,a[axis],area)):
            points2=[]
            for p in points:
                q=list(p);q[u]=part[0] if p[u]<(area[0]+area[2])/2 else part[2];q[v]=part[1] if p[v]<(area[1]+area[3])/2 else part[3];points2.append(q)
            aa,bb,cc,dd=points2;delta=[aa[i]-a[i] for i in range(3)]
            r={'x':uv[0]+uv[2]*dot(delta,eu)/dot(eu,eu),'y':uv[1]+uv[3]*dot(delta,ev)/dot(ev,ev),'width':uv[2]*dot([dd[i]-aa[i] for i in range(3)],eu)/dot(eu,eu),'height':uv[3]*dot([bb[i]-aa[i] for i in range(3)],ev)/dot(ev,ev)}
            out.append({'id':f'{owner["id"]}/{side}/{n}','owner':owner['id'],'kind':owner['kind'],'orientation':side,'a':vec(aa),'b':vec(bb),'c':vec(cc),'d':vec(dd),'material':mat,'uv':r,'shade':shade,'cutaway':cutaway,'code':code,'source':owner.get('source',{})})
    # Detail faces own their exact coplanar region before structural backing.
    for n,f in enumerate(m['faces']):
        owner=dict(f,id=f'{m["id"]}/face/{n}');owners.append(owner);x,y,z=xyz(f['min']);w,h,_=xyz(f['size'])
        face(owner,'front',[(x,y,z),(x,y+h,z),(x+w,y+h,z),(x+w,y,z)],f['material'],(0,0,1,1),cutaway=f['cutaway'])
    ranked=sorted(enumerate(m['boxes']),key=lambda p:0 if p[1]['kind']=='arch' else 1 if p[1]['kind'].startswith('town_') else 2 if p[1]['kind']=='wall' else 3)
    for n,b in ranked:
        owner=dict(b,id=f'{m["id"]}/box/{n}');owners.append(owner)
        if b['kind'] in ['tree_trunk','water_blocker','unavailable_portal_stop','prop_blocker']:continue
        x,y,z=xyz(b['min']);w,h,d=xyz(b['size']);X,Y,Z=x+w,y+h,z+d;brick=b['kind'] in ['wall','arch','foundation','town_boundary','north_cliff','house_core'];code=.75 if b['kind']=='arch' else 1
        front=material_uv(m,b['front'],w if brick else 0,h if brick else 0,x,math.floor(y));side=material_uv(m,b['side'],d if brick else 0,h if brick else 0,z,math.floor(y));top=material_uv(m,b['top'],w if brick else 0,d if brick else 0,x,z)
        for name,pts,mat,uv,shade in [
            ('front',[(x,y,z),(x,Y,z),(X,Y,z),(X,y,z)],b['front'],front,1),
            ('back',[(X,y,Z),(X,Y,Z),(x,Y,Z),(x,y,Z)],b['front'],front,1),
            ('left',[(x,y,Z),(x,Y,Z),(x,Y,z),(x,y,z)],b['side'],side,1),
            ('right',[(X,y,z),(X,Y,z),(X,Y,Z),(X,y,Z)],b['side'],side,1),
            ('top',[(x,Y,z),(x,Y,Z),(X,Y,Z),(X,Y,z)],b['top'],top,1),
            ('bottom',[(X,y,z),(X,y,Z),(x,y,Z),(x,y,z)],b['top'],top,1)]:face(owner,name,pts,mat,uv,shade,b['cutaway'],code)
    m['surfaces']=out;m['removedCoplanarPieces']=coverage.removed
    floors=[];boundaries=[];w=m['halfWidth'];chunkw=w//4
    def height(x,y,z):
        if not 0<=x<w or not 0<=y<m['halfHeight']:return 0
        for r in m['ramps']:
            if r['x']<=x*.5+.25<r['x']+r['width'] and r['y']<=y*.5+.25<r['y']+r['depth']:return r['start']+(r['end']-r['start'])*((-z-r['y'])/r['depth'])
        return m['ground'][y*w+x]
    stairs=[b for b in m['boxes'] if b['kind'].startswith('stairs_')]
    def cliff(x,y,side,a,b,c,d):
        count=max(1,math.ceil(max(b[1]-a[1],c[1]-d[1])*2))
        for n in range(count):
            def lerp(p,q,t):return [p[i]+(q[i]-p[i])*t for i in range(3)]
            aa,bb,cc,dd=lerp(a,b,n/count),lerp(a,b,(n+1)/count),lerp(d,c,(n+1)/count),lerp(d,c,n/count)
            h=max(bb[1]-aa[1],cc[1]-dd[1]);horizontal=a[0] if abs(d[0]-a[0])>.1 else a[2]
            boundaries.append({'id':f'{m["id"]}/ground/{x}/{y}/{side}/{n}','kind':'height_boundary','a':vec(aa),'b':vec(bb),'c':vec(cc),'d':vec(dd),'material':0,'uv':{'x':(horizontal%2)/2,'y':(aa[1]%2)/2,'width':.25,'height':h/2},'shade':1,'source':{'map':m['id'],'recipe':'ground_height_difference','gridXY':[x*.5,y*.5]}})
    for y in range(m['halfHeight']):
        for x in range(w):
            if any(b['min']['x']<=x*.5+.25<b['min']['x']+b['size']['x'] and b['min']['z']<=-y*.5-.25<b['min']['z']+b['size']['z'] for b in stairs):continue
            xx=x*.5;zz=-y*.5;north=height(x,y,zz);south=height(x,y,zz-.5)
            floors.append([x,y,south,north,m['groundMaterials'][(y//4)*chunkw+x//4]])
            low=height(x,y+1,zz-.5)
            if south>low:cliff(x,y,'south',(xx,low,zz-.5),(xx,south,zz-.5),(xx+.5,south,zz-.5),(xx+.5,low,zz-.5))
            low=height(x,y-1,zz)
            if north>low:cliff(x,y,'north',(xx+.5,low,zz),(xx+.5,north,zz),(xx,north,zz),(xx,low,zz))
            near=min(north,height(x-1,y,zz));far=min(south,height(x-1,y,zz-.5))
            if north>near or south>far:cliff(x,y,'west',(xx,near,zz),(xx,north,zz),(xx,south,zz-.5),(xx,far,zz-.5))
            near=min(north,height(x+1,y,zz));far=min(south,height(x+1,y,zz-.5))
            if north>near or south>far:cliff(x,y,'east',(xx+.5,far,zz-.5),(xx+.5,south,zz-.5),(xx+.5,north,zz),(xx+.5,near,zz))
    m['groundBoundarySurfaces']=boundaries
    report={'schema':'psiv.surface-ledger.v1','map':m['id'],'coordinateSystem':'Unity XYZ=(map X,height Z,-map Y)','floorColumns':['halfX','halfY','southZ','northZ','material'],'floorUV':'u=(halfX%4)/4, v=(3-halfY%4)/4, width=height=1/4','floorSurfaces':floors,'objects':owners,'surfaces':out,'materials':m['materials'],'curvedSurfaces':[dict(d,kind='ellipsoid',rings=16,segments=40,uvMapping='planar XZ inside material patch') for d in m['domes']]+[dict(r,segments=24,uvMapping='radial top, linear side inside material patch') for r in m.get('rounds',[])],'heightBoundarySurfaces':boundaries}
    with gzip.open(EVIDENCE/f'map_{m["id"]}_surfaces.json.gz','wt',encoding='utf-8') as f:json.dump(report,f,ensure_ascii=False,separators=(',',':'))
    return {'map':m['id'],'objects':len(owners),'surfaces':len(out),'floorFaces':len(floors),'heightBoundaryFaces':len(boundaries),'removedCoplanarPieces':coverage.removed,'curvedObjects':len(report['curvedSurfaces'])}

def audit(data):
    errors=[];maps=[]
    if data.get('reconstructionInputs')!=inputs():errors.append('Reconstruction inputs changed; run build before audit or Player build.')
    for m in data['maps']:
        check=Coverage();area=0
        for s in m.get('surfaces',[]):
            a,b,c,d=[xyz(s[k]) for k in 'abcd'];ab=[b[i]-a[i] for i in range(3)];ac=[c[i]-a[i] for i in range(3)];n=[ab[1]*ac[2]-ab[2]*ac[1],ab[2]*ac[0]-ab[0]*ac[2],ab[0]*ac[1]-ab[1]*ac[0]];axis=max(range(3),key=lambda i:abs(n[i]));u=(axis+1)%3;v=(axis+2)%3
            rect=(min(a[u],c[u]),min(a[v],c[v]),max(a[u],c[u]),max(a[v],c[v]));before=check.removed;check.claim(axis,1 if n[axis]>0 else -1,a[axis],rect)
            if before!=check.removed:errors.append('coplanar overlap '+s['id'])
            if not 0<=s['material']<len(m['materials']):errors.append('missing material '+s['id'])
            if not all(math.isfinite(n) for p in [a,b,c,d] for n in p):errors.append('invalid vertex '+s['id'])
            r=s['uv']
            if r['width']<=0 or r['height']<=0 or min(r['x'],r['y'])<-.0001 or r['x']+r['width']>1.0001 or r['y']+r['height']>1.0001:errors.append('invalid UV '+s['id'])
            area+=(rect[2]-rect[0])*(rect[3]-rect[1])
        if len(m['ground'])!=m['halfWidth']*m['halfHeight'] or len(m['groundMaterials'])*16!=len(m['ground']):errors.append('floor coverage '+str(m['id']))
        for s in m.get('groundBoundarySurfaces',[]):
            if s['uv']['width']<=0 or s['uv']['height']<=0:errors.append('height boundary UV '+s['id'])
        maps.append({'map':m['id'],'surfaceCount':len(m.get('surfaces',[])),'area':round(area,3),'overlapCount':check.removed,'nativeMaterials':sum(p['hdAtlas']==0 for p in m['materials']),'sourceQuarterMaterials':sum(p['hdAtlas']>=4 for p in m['materials'])})
    # Independent source occurrence checks for the user-reported missing categories.
    town=next(m for m in data['maps'] if m['id']==16);native=next(m for m in read('maps.json')['maps'] if m['id']==16)
    for ids,kind in [([171],'weather_box'),([111,141],'crop_soil'),([113,115,116,123],'hedge')]:
        expected=sum(t in ids for t in native['chunksBg']);actual=sum(b['kind']==kind for b in town['boxes'])
        if expected!=actual:errors.append(f'{kind}: source {expected}, emitted {actual}')
    for b in town['boxes']:
        if b['kind']=='fence_rail_horizontal' and not b['size']['x']>b['size']['z']:errors.append('horizontal fence rotated')
    office=next(m for m in data['maps'] if m['id']==20)
    if sum(b['kind']=='office_counter' for b in office['boxes'])!=2:errors.append('office counter must preserve both native halves')
    from verify_hd_materials import check as check_hd
    hd=check_hd(data)
    if any(m['id']==29 for m in data['maps']):
        from verify_extension import check as check_extension
        extension=check_extension(data);errors.extend({'extension':e} for e in extension['errors'])
    errors.extend({'hd':e} for e in hd['errors'])
    result={'ok':not errors,'errors':errors,'maps':maps,'hdComplete':hd['ok'],'hdMaps':hd['maps'],'scope':'Geometric/material consistency, complete HD scene bindings, opaque active home floors and listed native object counts. Does not certify every source object is semantically understood or every camera view visually accepted.'}
    save(EVIDENCE/'audit.json',result);return result

def report(data):
    for m in data['maps']:
        im=Image.open(SOURCE/f'map_{m["id"]}.png').convert('RGB');draw=ImageDraw.Draw(im)
        seen=set()
        for b in m['boxes']:
            s=b.get('source',{});r=s.get('rect')
            if not r or tuple(r) in seen or s.get('recipe') in ['ground','reviewed_room_boundary']:continue
            seen.add(tuple(r));x,y,w,h=r;draw.rectangle((x,y,x+w-1,y+h-1),outline='#ff5bda',width=1)
            z=b['min']['y'];label=f'{b["kind"]} Z{z:g}'
            draw.text((x,y),label,fill='white',stroke_width=1,stroke_fill='black')
        im.save(EVIDENCE/f'map_{m["id"]}_annotations.png')
    save(EVIDENCE/'inputs.json',{'inputs':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in [SOURCE/'architecture_rules.json',SOURCE/'spatial_annotations.json',SOURCE/'town_projection.json',SOURCE/'maps.json',Path(__file__),ROOT/'Tools/build_architecture.py']},'review':'Visual semantics assigned by Root; no colour-average material classifier or external LLM service is used.'})

def main():
    global EVIDENCE
    p=argparse.ArgumentParser();p.add_argument('command',choices=['build','audit','report','inspect']);p.add_argument('--evidence');p.add_argument('--map',type=int);p.add_argument('--x',type=float);p.add_argument('--y',type=float);p.add_argument('--kind');p.add_argument('--limit',type=int,default=8);a=p.parse_args()
    if a.command!='inspect':
        from datetime import datetime
        EVIDENCE=Path(a.evidence).resolve() if a.evidence else ROOT/'Evidence'/('reconstruction_'+datetime.now().strftime('%Y%m%d_%H%M%S_%f'))
        if not EVIDENCE.is_relative_to(ROOT/'Evidence'):p.error('Evidence must be inside this project Evidence directory')
        EVIDENCE.mkdir(parents=True,exist_ok=False)
    if a.command=='build':subprocess.run([sys.executable,'-B','-X','utf8',str(ROOT/'Tools/build_architecture.py')],cwd=ROOT,check=True)
    data=read('architecture.json')
    if a.command=='inspect':
        if a.map is None:p.error('inspect requires --map')
        m=next(m for m in data['maps'] if m['id']==a.map);selected=[]
        for s in m['surfaces']:
            r=s.get('source',{}).get('rect')
            if a.kind and a.kind not in s['kind']:continue
            if a.x is not None and (not r or not r[0]<=a.x*16<r[0]+r[2]):continue
            if a.y is not None and (not r or not r[1]<=a.y*16<r[1]+r[3]):continue
            selected.append(s)
        print(json.dumps({'map':a.map,'matches':len(selected),'returned':selected[:max(1,a.limit)],'materialSources':{s['material']:m['materials'][s['material']] for s in selected[:max(1,a.limit)]}},ensure_ascii=False,indent=2));return
    if a.command=='build':
        counts=[compile_map(m) for m in data['maps']]
        data['reconstructionInputs']=inputs()
        data['reconstructionEvidence']=EVIDENCE.relative_to(ROOT).as_posix()
        save_text(json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n',SOURCE/'architecture.json');save(EVIDENCE/'compile.json',{'maps':counts});report(data)
    result=audit(data)
    if a.command=='report':report(data)
    print(json.dumps({'ok':result['ok'],'errors':result['errors'][:20],'maps':len(result['maps']),'surfaces':sum(m['surfaceCount'] for m in result['maps'])}))
    raise SystemExit(0 if result['ok'] else 1)

if __name__=='__main__':main()
