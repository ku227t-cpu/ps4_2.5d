"""Check rendered material coverage and opaque walkable home floors independently of route success."""
import collections,hashlib,json
from pathlib import Path
from input_manifest import project_path
from PIL import Image
from verify_helpers import portal_hit

ROOT=Path(__file__).resolve().parents[1];SOURCE=ROOT/'Assets/Demo/Source'


def check(data):
    maps={m['id']:m for m in json.loads((SOURCE/'maps.json').read_text('utf8'))['maps']};catalog_path=SOURCE/'HD/atlas_catalog.json'
    catalog=json.loads(catalog_path.read_text('utf8'))['atlases'] if catalog_path.exists() else []
    errors=[];results=[];starts={24:(45,30),25:(41,35),26:(27,37),27:(33,35),28:(33,37)}
    for sid,src in maps.items():
        if sid>=31 and not src.get('exterior'):
            entry=next(p for parent in maps.values() for p in parent['portals'] if p['target']==sid)
            starts[sid]=(int(entry['spawnX']//16),int((entry['spawnY']+src['originY'])//16))
    for m in data['maps']:
        image=Image.open(SOURCE/f'materials_{m["id"]}.png').convert('RGBA');used=set(m['groundMaterials'])
        used.update(s['material'] for s in m.get('surfaces',[])+m.get('groundBoundarySurfaces',[])+m.get('domes',[])+m.get('rounds',[]))
        missing=[];alphas={}
        for i,p in enumerate(m['materials']):
            alpha=image.crop((p['x'],p['y'],p['x']+p['width'],p['y']+p['height'])).getchannel('A').getextrema();alphas[i]=alpha
            if bool(p.get('empty'))!=(alpha[1]==0):errors.append(f'Wrong empty-material classification: {m["id"]}:{i}')
            if i not in used or alpha[1]==0:continue
            if not 1<=p['hdAtlas']<=len(catalog):missing.append({'index':i,'name':p['name'],'source':p['source']})
            elif not (SOURCE/'HD'/(catalog[p['hdAtlas']-1]+'.png')).is_file():errors.append(f'Missing HD image: {m["id"]}:{i}')
        if missing:errors.append({'map':m['id'],'nativeMaterialFallbacks':missing})
        holes=[];seen=set()
        if m['id'] in starts:
            src=maps[m['id']];seed=starts[m['id']];queue=collections.deque([seed]);seen.add(seed)
            while queue:
                x,y=queue.popleft();material=m['groundMaterials'][(y//2)*(src['width']//2)+x//2]
                if alphas[material][0]<255:holes.append([x,y,material])
                for nx,ny in [(x+1,y),(x-1,y),(x,y+1),(x,y-1)]:
                    if not (0<=nx<src['width'] and 0<=ny<src['height']) or (nx,ny) in seen or m['blocked'][ny][nx] in '89abc':continue
                    if any(portal_hit(p,nx*16,ny*16-src['originY']) for p in src['portals']):continue
                    seen.add((nx,ny));queue.append((nx,ny))
            if holes:errors.append({'map':m['id'],'transparentWalkableFloor':holes[:20],'count':len(holes)})
        results.append({'map':m['id'],'usedMaterials':len(used),'nativeFallbacks':len(missing),'walkableFloorCellsChecked':len(seen),'transparentWalkableFloorCells':len(holes)})
    complete=SOURCE/'HD/CompletionQuarters/generation.json'
    if complete.exists():
        for row in json.loads(complete.read_text('utf8'))['outputs']:
            p=project_path(row['file'])
            if hashlib.sha256(p.read_bytes()).hexdigest()!=row['sha256']:errors.append('Reviewed HD atlas changed: '+row['file'])
    else:errors.append('Missing completion atlas visual-review receipt')
    extension=SOURCE/'HD/ExtensionQuarters/generation.json'
    if any(m['id'] in [29,36] for m in data['maps']):
        if not extension.exists():errors.append('Missing reviewed extension atlas receipt')
        else:
            for row in json.loads(extension.read_text('utf8'))['outputs']:
                p=project_path(row['file'])
                if not p.exists() or hashlib.sha256(p.read_bytes()).hexdigest()!=row['sha256']:errors.append('Reviewed extension atlas changed: '+row['file'])
    for folder in ['TownObjects','SurfaceCorrections']:
        objects=SOURCE/'HD'/folder/'generation.json'
        if any(m['id']==29 for m in data['maps']):
            if not objects.exists():errors.append('Missing reviewed surface atlas '+folder)
            else:
                for row in json.loads(objects.read_text('utf8'))['outputs']:
                    if hashlib.sha256(project_path(row['file']).read_bytes()).hexdigest()!=row['sha256']:errors.append('Reviewed surface atlas changed: '+row['file'])
    return {'ok':not errors,'scope':'Every nonempty material referenced by compiled scene geometry must bind HD; playable home floors must be opaque. Original comics and enemy sprites are not scene materials. This is not a substitute for camera-view visual review.','maps':results,'errors':errors}


def main():
    import argparse,datetime
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path);args=parser.parse_args()
    result=check(json.loads((SOURCE/'architecture.json').read_text('utf8')))
    out=args.output.resolve() if args.output else ROOT/'Evidence'/('hd_audit_'+datetime.datetime.now().strftime('%Y%m%d_%H%M%S_%f')+'.json')
    if not out.is_relative_to(ROOT/'Evidence'):parser.error('Output must be inside this project Evidence directory')
    out.parent.mkdir(parents=True,exist_ok=True)
    with out.open('x',encoding='utf8') as stream:stream.write(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
    print(json.dumps(result,ensure_ascii=False));raise SystemExit(0 if result['ok'] else 1)


if __name__=='__main__':main()
