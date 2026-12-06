"""Extract four source quarters. AI outputs are reviewed separately, never synthesized here."""
import hashlib, json
from pathlib import Path
from input_manifest import project_path
from PIL import Image, ImageDraw

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'Assets/Demo/Source'
ART=OUT/'HD/SourceQuarters'
SOURCE=project_path('SourceData/PSIV', ROOT)

def digest(image):
    return hashlib.sha256(str(image.size).encode()+image.convert('RGBA').tobytes()).hexdigest()

def prepare():
    scenes=json.loads((SOURCE/'content/scenes.json').read_text('utf-8'))['scenes']
    # Reviewed on native contact sheets. Each quadrant retains 16 distinct native blocks.
    groups=[
        [(16,'bg',t) for t in [1,8,11,12,13,14,88,131,136,142,143,152,153,169]]+[(19,'bg',165),(17,'bg',1)],
        [(17,'bg',t) for t in [62,64,69,73,74,81,82,84,85,88,90,95,126]]+[(20,'bg',t) for t in [98,99,96]],
        [(16,'bg',t) for t in [64,65,70,71,66,67,111,141,113,123,171,172,179,180,175,177]],
        [(24,'bg',t) for t in [76,77,79,96,97,99,109,149]]+[(27,'bg',t) for t in [33,162,182,186,187]]+[(16,'fg',t) for t in [170,173,174]]]
    planes={};manifest={'schema':'psiv.source-quarters.v1','grid':[4,4],'patches':[],'outputs':[]}
    ART.mkdir(parents=True,exist_ok=True)
    for quarter,items in enumerate(groups):
        atlas=Image.new('RGBA',(128,128));labels=Image.new('RGB',(640,704),'#222831');draw=ImageDraw.Draw(labels)
        for slot,(sid,plane,tile) in enumerate(items):
            scene=scenes[str(sid)];key=(sid,plane)
            if key not in planes:
                im=Image.new('RGBA',tuple(scene['size']))
                for layer in sorted(scene['layers'],key=lambda x:x['z_index']):
                    if ('_bg_' in layer['texture'])==(plane=='bg'):im.alpha_composite(Image.open(project_path(layer['texture'].removeprefix('res://'), SOURCE)).convert('RGBA'))
                planes[key]=im
            rows=scene['gameplay_tiles']['planes'][plane]['rows']
            x,y=next((x,y) for y,row in enumerate(rows) for x,t in enumerate(row) if t==tile)
            rect=[x*32,y*32,32,32];patch=planes[key].crop((x*32,y*32,x*32+32,y*32+32))
            atlas.paste(patch,(slot%4*32,slot//4*32))
            labels.paste(patch.resize((152,152),Image.Resampling.NEAREST),(slot%4*160,slot//4*176))
            draw.text((slot%4*160,slot//4*176+154),f'{sid} {plane} {tile}',fill='white')
            manifest['patches'].append({'quarter':quarter,'slot':slot,'map':sid,'plane':plane,'block':tile,'rect':rect,'sha256_pixels':digest(patch)})
        atlas.save(ART/f'quarter_{quarter}_native.png')
        atlas.resize((1024,1024),Image.Resampling.NEAREST).save(ART/f'quarter_{quarter}_reference.png')
        labels.save(ART/f'quarter_{quarter}_labels.png')
        manifest['outputs'].append(f'Assets/Demo/Source/HD/SourceQuarters/quarter_{quarter}_hd.png')
    (ART/'manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps({'quarters':4,'native_blocks':64,'path':str(ART)}))

def hd_lookup():
    path=ART/'manifest.json'
    if not path.exists():return {}
    data=json.loads(path.read_text('utf-8'));result={}
    review=json.loads((ART/'generation.json').read_text('utf-8'))['review']['approvedSlots'] if (ART/'generation.json').exists() else {}
    for entry in data['patches']:
        q,s=entry['quarter'],entry['slot']
        if s not in review.get(str(q),[]):continue
        # No file means an explicit native fallback, not an invented HD replacement.
        if not (ART/f'quarter_{q}_hd.png').exists():continue
        raw=Image.open(ART/f'quarter_{q}_native.png').convert('RGBA').crop((s%4*32,s//4*32,s%4*32+32,s//4*32+32))
        rects={(0,0,32,32),(0,0,32,24),(0,0,24,32),(0,0,32,16),(0,16,32,16),(0,0,16,24),(0,0,16,16),(0,8,16,16),(4,20,8,8),(4,8,8,8)}
        # Projected facades use all four source quadrants, not only the top-left crop.
        for w,h in [(16,16),(16,24),(24,16),(16,32),(32,16)]:
            rects.update((x,y,w,h) for x in range(0,33-w,8) for y in range(0,33-h,8))
        for x,y,w,h in sorted(rects):
            im=raw.crop((x,y,x+w,y+h))
            if im.getchannel('A').getextrema()[1]==0:continue
            result[digest(im)]={'hdAtlas':q+4,'hdRect':{'x':(s%4+x/32)/4,'y':1-(s//4+(y+h)/32)/4,'width':w/128,'height':h/128},'source':dict(entry,crop=[x,y,w,h])}
        if q==3 and s==14 and 15 in review['3']:
            pair=Image.open(ART/'quarter_3_native.png').convert('RGBA').crop((64,96,128,128))
            result[digest(pair)]={'hdAtlas':7,'hdRect':{'x':.5,'y':0,'width':.5,'height':.25},'source':{'map':16,'plane':'fg','blocks':[173,174],'rect':[480,448,64,32]}}
    detail=OUT/'HD/DetailQuarters'
    if (detail/'generation.json').exists():
        more=json.loads((detail/'manifest.json').read_text('utf8'));approved=json.loads((detail/'generation.json').read_text('utf8'))['review']['approvedSlots']
        for entry in more['patches']:
            q,s=entry['quarter'],entry['slot']
            if s in approved.get(str(q),[]) and (detail/f'quarter_{q}_hd.png').exists():
                result[entry['sha256_pixels']]={'hdAtlas':q+8,'hdRect':{'x':s%4/4,'y':1-(s//4+1)/4,'width':.25,'height':.25},'source':entry}
    complete=OUT/'HD/CompletionQuarters'
    if (complete/'generation.json').exists():
        manifest=json.loads((complete/'manifest.json').read_text('utf8'));review=json.loads((complete/'generation.json').read_text('utf8'))
        approved=review['review']['approvedSlots']
        for entry in manifest['patches']:
            q,s=entry['quarter'],entry['slot']
            if s in approved.get(str(q),[]) and (complete/f'quarter_{q}_hd.png').exists():
                result[entry['sha256_pixels']]={'hdAtlas':q+12,'hdRect':{'x':s%4/4,'y':1-(s//4+1)/4,'width':.25,'height':.25},'source':entry}
        for n,entry in enumerate(manifest['flatColours']):
            result[entry['pixelSha256']]={'hdAtlas':12+len(manifest['outputs']),'hdRect':{'x':n*.5,'y':0,'width':.5,'height':1},'source':{'kind':'uniform_colour','rgba':entry['rgba']}}
    extension=OUT/'HD/ExtensionQuarters'
    if (extension/'generation.json').exists():
        manifest=json.loads((extension/'manifest.json').read_text('utf8'));review=json.loads((extension/'generation.json').read_text('utf8'))['review']
        catalog=json.loads((OUT/'HD/atlas_catalog.json').read_text('utf8'))['atlases']
        for entry in manifest['patches']:
            q,s=entry['quarter'],entry['slot'];name=f'ExtensionQuarters/quarter_{q}_hd'
            if s in review.get('approvedSlots',{}).get(str(q),[]) and (OUT/'HD'/(name+'.png')).exists():
                result[entry['sha256_pixels']]={'hdAtlas':catalog.index(name)+1,'hdRect':{'x':s%4/4,'y':1-(s//4+1)/4,'width':.25,'height':.25},'source':entry}
                raw=Image.open(extension/f'patch_{q}_{s}.png').convert('RGBA')
                for w,h in [(16,16),(16,24),(24,16),(16,32),(32,16)]:
                    for x in range(0,raw.width-w+1,8):
                        for y in range(0,raw.height-h+1,8):
                            patch=raw.crop((x,y,x+w,y+h))
                            if patch.getchannel('A').getextrema()[1]:result.setdefault(digest(patch),{'hdAtlas':catalog.index(name)+1,'hdRect':{'x':(s%4+x/raw.width)/4,'y':1-(s//4+(y+h)/raw.height)/4,'width':w/raw.width/4,'height':h/raw.height/4},'source':dict(entry,crop=[x,y,w,h])})
        for n,entry in enumerate(manifest['flatColours']):
            count=len(manifest['flatColours'])
            result[entry['pixelSha256']]={'hdAtlas':catalog.index('ExtensionQuarters/flat_colours')+1,'hdRect':{'x':n/count,'y':0,'width':1/count,'height':1},'source':{'kind':'uniform_colour','rgba':entry['rgba']}}
    for folder in ['TownObjects','SurfaceCorrections']:
        objects=OUT/'HD'/folder
        if (objects/'generation.json').exists():
            manifest=json.loads((objects/'manifest.json').read_text('utf8'));review=json.loads((objects/'generation.json').read_text('utf8'))['review']
            catalog=json.loads((OUT/'HD/atlas_catalog.json').read_text('utf8'))['atlases']
            for entry in manifest['patches']:
                q,s=entry['quarter'],entry['slot'];name=f'{folder}/quarter_{q}_hd'
                if s in review['approvedSlots'].get(str(q),[]):result[entry['sha256_pixels']]={'hdAtlas':catalog.index(name)+1,'hdRect':{'x':s%4/4,'y':1-(s//4+1)/4,'width':.25,'height':.25},'source':entry}
    return result

if __name__=='__main__':prepare()
