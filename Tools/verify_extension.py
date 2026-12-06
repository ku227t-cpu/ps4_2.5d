"""Independent connectivity/enclosure checks for the two new town groups."""
import argparse,collections,json,math
from pathlib import Path
from verify_helpers import portal_hit
ROOT=Path(__file__).resolve().parents[1];SOURCE=ROOT/'Assets/Demo/Source'
def check(data=None):
    maps={m['id']:m for m in json.loads((SOURCE/'maps.json').read_text('utf8'))['maps']}
    architecture={m['id']:m for m in (data if data is not None else json.loads((SOURCE/'architecture.json').read_text('utf8')))['maps']}
    errors=[];results=[]
    def point(m,x,y):
        px=x/16+.5;py=(y+m['originY'])/16+.5
        a=architecture.get(m['id'],{})
        for p in m['portals']:
            if portal_hit(p,x,y):
                q=next((q for q in a.get('portalPlacements',[]) if q['id']==p['id']),None)
                if q:py=q['y']+.5
                break
        return int(px),int(py)
    def solid(m,p):
        x,y=p
        if not 0<=x<m['width'] or not 0<=y<m['height']:return True
        a=architecture.get(m['id'])
        if not a:return m['rows'][y][x] in '89abc'
        material=a['materials'][a['groundMaterials'][(y//2)*(m['width']//2)+x//2]]
        return a['blocked'][y][x] in '89abc' or material['empty']
    def flood(m,seed,close=False):
        seen={seed};q=collections.deque([seed])
        if solid(m,seed):return set()
        while q:
            x,y=q.popleft()
            for n in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)]:
                if n in seen or solid(m,n):continue
                if close and any(portal_hit(p,n[0]*16,n[1]*16-m['originY']) for p in m['portals']):continue
                seen.add(n);q.append(n)
        return seen
    ids=[29,31,32,33,34,35,36,37,38,39,40,41,42]
    for sid in ids:
        m=maps[sid];entries=[p for src in maps.values() for p in src['portals'] if p['target']==sid]
        if sid in [29,36]:
            a=architecture[sid]
            count=lambda kind:sum(f['kind']==kind for f in a['faces'])
            if sum(f['kind'].startswith('shop_sign_') for f in a['faces'])!=3:errors.append({'map':sid,'missingNativeShopSigns':True})
            if len(a['domes'])!=(9 if sid==29 else 7):errors.append({'map':sid,'roofModuleCount':len(a['domes'])})
            if sid==29:
                expected=sum(2 if t==150 else 1 if t==151 else 0 for t in m['chunksBg'])
                if count('clay_pot')!=expected or count('complete_well')!=1 or count('sand_ridge')!=0:errors.append({'map':sid,'landmarkCounts':{'pots':count('clay_pot'),'expectedPots':expected,'well':count('complete_well')}})
            elif count('complete_statue')!=sum(t in [165,175] for t in m['chunksFg']) or count('vertical_waterfall')!=1:errors.append({'map':sid,'missingCompleteStatuesOrWaterfall':True})
        seed=point(m,entries[0]['spawnX'],entries[0]['spawnY']);seen=flood(m,seed)
        if not seen:errors.append({'map':sid,'blockedEntry':seed})
        for p in entries:
            cell=point(m,p['spawnX'],p['spawnY'])
            if cell not in seen:errors.append({'map':sid,'disconnectedArrival':cell})
        for p in m['portals']:
            if p['target'] not in maps:continue
            if not any(portal_hit(p,x*16,y*16-m['originY']) if not any(q['id']==p['id'] for q in architecture[sid]['portalPlacements']) else any(q['id']==p['id'] and q['x']<=x+.5<q['x']+q['width'] and q['y']<=y+.5<q['y']+q['depth'] for q in architecture[sid]['portalPlacements']) for x,y in seen):errors.append({'map':sid,'unreachablePortal':p['id'],'target':p['target']})
        for actor in m['actors']:
            if not actor['visible'] or actor['enemy']:continue
            x,y=point(m,actor['x'],actor['y'])
            if not any(math.hypot(x-nx,y-ny)<2.15 for nx,ny in seen):errors.append({'map':sid,'unreachableNpc':actor['id'],'cell':[x,y]})
        holes=[];outside=[]
        if not m['exterior']:
            enclosed=flood(m,seed,True)
            layout=json.loads((SOURCE/'extension_rules.json').read_text('utf8'))['homeLayouts'][str(sid)]
            for x,y in enclosed:
                a=architecture[sid];p=a['materials'][a['groundMaterials'][(y//2)*(m['width']//2)+x//2]]
                if not p['opaque']:holes.append([x,y])
                if not any(rx<=x<rx+rw and ry<=y<ry+rd for rx,ry,rw,rd in layout['floorRects']):outside.append([x,y])
            if holes:errors.append({'map':sid,'transparentInterior':holes[:8],'count':len(holes)})
            if outside:errors.append({'map':sid,'roomLeak':outside[:8],'count':len(outside)})
        results.append({'map':sid,'seed':seed,'reachableCells':len(seen),'transparentCells':len(holes),'roomLeakCells':len(outside)})
    world=maps[0]
    for start,target in [(16,29),(29,36),(36,16)]:
        exit=next(p for p in maps[start]['portals'] if p['target']==0);seen=flood(world,point(world,exit['spawnX'],exit['spawnY']))
        entry=next(p for p in world['portals'] if p['target']==target)
        ok=any(portal_hit(entry,x*16,y*16-world['originY']) for x,y in seen)
        if not ok:errors.append({'worldRoute':[start,target],'reachable':len(seen)})
    return {'ok':not errors,'maps':results,'errors':errors,'scope':'Original world walking connectivity, all town arrivals/exits/NPC approaches, opaque and enclosed interiors. GPU and input verification are separate.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();result=check();Path(a.output).write_text(json.dumps(result,indent=2)+'\n',encoding='utf8');print(json.dumps(result));raise SystemExit(0 if result['ok'] else 1)
