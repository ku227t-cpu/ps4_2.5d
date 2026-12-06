"""Check source wall coverage and room enclosure before starting Unity."""
import json,hashlib
from collections import deque
from pathlib import Path
from input_manifest import project_path

ROOT=Path(__file__).resolve().parents[1]
source={m['id']:m for m in json.loads((ROOT/'Assets/Demo/Source/maps.json').read_text())['maps']}
maps=json.loads((ROOT/'Assets/Demo/Source/architecture.json').read_text())['maps']
projection=json.loads((ROOT/'Assets/Demo/Source/town_projection.json').read_text())
assert len(projection['cells'])==4096 and len({(a['u'],a['v']) for a in projection['cells']})==4096
assert all(a['v']==a['y']-a['z']-1 for a in projection['facades'] if not a.get('approximateProjection'))
assert all(a['y']==15 for a in projection['facades'] if a['kind']=='column')
assert max(a['z'] for a in projection['facades'] if a['object']=='academy')==14
assert projection['foundation'][0]['y']==0 and projection['foundation'][0]['depth']==15
assert projection['foundation'][2]['y']==0 and projection['foundation'][2]['depth']==11
assert projection['ramps']==[{'x':30,'y':10,'width':4,'depth':2,'start':1,'end':0}]
assert projection['perimeterWalls'][0]=={'x':13,'fromY':7,'toY':47,'height':1}
assert projection['sourceSha256']==hashlib.sha256(project_path(projection['source']).read_bytes()).hexdigest()
starts={17:(31,19),18:(14,21),19:(17,21),20:(15,16),21:(44,20),22:(48,8),23:(16,18),24:(45,30),25:(41,35),26:(27,37),27:(33,35),28:(33,37)}

def portal_hit(p,x,y):
    if p['kind']=='axis_boundary':
        v=[x,y][p['axis']];limit=[p['x'],p['y']][p['axis']]
        return v<=limit if p['less'] else v>=limit
    if p['kind']=='exact':return x==p['x'] and y==p['y']
    return p['x']<=x<p['x']+p['width'] and p['y']<=y<p['y']+p['height']

results=[]
for m in maps:
    src=source[m['id']];w,h=src['width'],src['height']
    missing=[c for c in m['structuralCells'] if m['blocked'][c//w][c%w]!='8']
    assert not missing,(m['id'],'wall gaps',missing)
    stairs=[b for b in m['boxes'] if b['kind'].startswith('stairs_')]
    assert all(b['size']['y']<=.45 for b in stairs),(m['id'],'tall stairs')
    if m['id'] in [19,20]:
        assert set(m['ground'])=={-6,0},'Upstairs rooms need exterior land a storey below'
        sx,sy=starts[m['id']];assert m['ground'][sy*2*m['halfWidth']+sx*2]==0
    elif m['id']!=16:assert set(m['ground'])=={0},'Indoor floor should have independent local zero'
    else:
        assert m['portalPlacements']==projection['portals']
        assert m['ramps']==projection['ramps']
        assert len(m['domes'])==8
        assert all(d['width']==d['depth']==4 and d['height']==1.6 and d['z']==2 for d in m['domes'])
        assert all(b['size']['x']==b['size']['z']==4 for b in m['boxes'] if b['kind']=='house_core')
        pillars=[b for b in m['boxes'] if b['kind']=='town_pillar']
        assert {b['min']['x'] for b in pillars}=={14,15,24,25,38,39,48,49}
        assert all(b['size']['z']==2 and b['min']['z']==-15 for b in pillars)
        for p in projection['portals']:
            native=next(q for q in src['portals'] if q['id']==p['id'])
            assert (p['sourceX'],p['sourceY'],p['target'])==(native['x'],native['y'],native['target'])
            assert m['blocked'][int(p['y'])][int(p['x'])]=='0',('town entrance blocked',p)
    escaped=[];seen=set()
    if m['id'] in starts:
        queue=deque([starts[m['id']]]);seen.add(queue[0])
        while queue:
            x,y=queue.popleft()
            tile=src['chunksBg'][(y//2)*(w//2)+x//2]
            void=[0,180,181,194,158,179,131,214] if m['id']>=24 else [0,50,55,116]
            if tile in void:escaped.append([x,y,tile])
            for nx,ny in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)]:
                if not(0<=nx<w and 0<=ny<h) or (nx,ny) in seen or m['blocked'][ny][nx]=='8':continue
                # Closing only source transfer regions must isolate indoor rooms from exterior/void.
                if any(portal_hit(p,nx*16,ny*16-src['originY']) for p in src['portals']):continue
                seen.add((nx,ny));queue.append((nx,ny))
        assert not escaped,(m['id'],'unsealed room reaches outdoor/void cells',escaped[:8])
    results.append({'map':m['id'],'source_wall_cells':len(m['structuralCells']),'missing_wall_cells':missing,'reachable_interior_cells_with_portals_closed':len(seen),'escaped_outdoor_cells':escaped,'shallow_tread_count':len(stairs)})
bound=['Assets/Demo/Source/maps.json','Assets/Demo/Source/architecture.json','Assets/Demo/Source/architecture_rules.json','Assets/Demo/Source/town_projection.json','Tools/annotate_town.py','Tools/build_architecture.py','Tools/verify_architecture.py','Tools/verify_helpers.py']
receipt={'ok':True,'scope':'Static source wall coverage and indoor enclosure with only native transfer regions closed. Does not replace Player movement or visual verification.','inputs':{name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in bound},'maps':results}
(ROOT/'Evidence/architecture_checks02.json').write_text(json.dumps(receipt,indent=2)+'\n',encoding='utf-8')
print(json.dumps(receipt))
