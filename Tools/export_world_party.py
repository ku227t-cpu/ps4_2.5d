"""Copy native four-direction party pixels for the unchanged Motavia map."""
import hashlib,json
from pathlib import Path
from input_manifest import project_path
from PIL import Image
ROOT=Path(__file__).resolve().parents[1];SOURCE=project_path('SourceData/PSIV', ROOT);OUT=ROOT/'Assets/Demo/Source'
scenes=json.loads((SOURCE/'content/scenes.json').read_text('utf8'))['scenes']
animation_data=json.loads((SOURCE/'content/actor_animations.json').read_text('utf8'));animations=animation_data['animations'];frame_seconds=[]
atlas=Image.new('RGBA',(256,160));records=[]
for actor_index,actor in enumerate(['alys','chaz','rika','rune','demi']):
    animation=animations[scenes['0']['party_animations'][actor]]
    ticks={f['duration_ticks'] for direction in animation['directions'].values() for f in direction['frames']};assert len(ticks)==1
    frame_seconds.append(next(iter(ticks))/animation_data['tick_rate'])
    for direction_index,direction in enumerate([0,4,8,12]):
        frames=animation['directions'][str(direction)]['frames']
        assert len(frames)==4
        for frame_index,frame in enumerate(frames):
            path=project_path(frame['texture'].removeprefix('res://'), SOURCE);image=Image.open(path).convert('RGBA')
            assert image.size==(16,32)
            x=(direction_index*4+frame_index)*16;y=actor_index*32;atlas.paste(image,(x,y))
            records.append({'actor':actor,'direction':direction,'frame':frame_index,'source':path.relative_to(ROOT).as_posix(),'sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'rect':[x,y,16,32],'sourceOffset':frame['offset']})
offsets=[{'x':(row['sourceOffset'][0]+8-8)/16,'y':(scenes['0']['collision']['origin_y']+8-row['sourceOffset'][1]-16)/16} for row in records]
(OUT/'world_party.json').write_text(json.dumps({'frameSeconds':frame_seconds,'offsets':offsets,'sourceTickHz':animation_data['tick_rate']},indent=2)+'\n',encoding='utf8')
atlas.save(OUT/'world_party.png')
(ROOT/'Evidence/development29/world_party_sources.json').write_text(json.dumps({'scope':'Unmodified native pixels, copied into an atlas; no HD generation or RGB resampling.','animation_catalog':(SOURCE/'content/actor_animations.json').relative_to(ROOT).as_posix(),'animation_catalog_sha256':hashlib.sha256((SOURCE/'content/actor_animations.json').read_bytes()).hexdigest(),'frame_config_sha256':hashlib.sha256((OUT/'world_party.json').read_bytes()).hexdigest(),'atlas_sha256':hashlib.sha256((OUT/'world_party.png').read_bytes()).hexdigest(),'frames':records},indent=2)+'\n',encoding='utf8')
print('Copied 80 native world-party frames')
