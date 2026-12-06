"""Copy production CN grids and composite original layers; never infer layouts from screenshots."""
import hashlib,json
from pathlib import Path
from input_manifest import project_path
from PIL import Image

ROOT=Path(__file__).resolve().parents[1]
SOURCE=project_path('SourceData/PSIV', ROOT)
OUT=ROOT/'Assets/Demo/Source'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
catalog=SOURCE/'content/scenes.json'
source=json.loads(catalog.read_text('utf-8'))
titles={0:'蒙塔比亚',16:'皮亚塔',17:'皮亚塔学院',18:'学院地下入口',19:'学院楼上',20:'院长室',21:'学院地下室',22:'学院地下二层',23:'学院地下实验室',24:'学院宿舍',25:'皮亚塔旅馆',26:'皮亚塔民居一',27:'皮亚塔道具店',28:'皮亚塔民居二',29:'玛依鲁',31:'玛依鲁武器店',32:'玛依鲁民居一',33:'玛依鲁道具店',34:'玛依鲁民居二',35:'玛依鲁旅馆',36:'塞玛',37:'塞玛民居一',38:'塞玛武器店',39:'塞玛旅馆',40:'塞玛民居二',41:'塞玛民居地下室',42:'塞玛道具店'}
maps=[];proof=[]
for scene_id,title in titles.items():
    row=source['scenes'][str(scene_id)];collision=row['collision'];tiles=row['gameplay_tiles']
    assert collision['cell_size']==16 and tiles['cell_size']==32
    canvas=Image.new('RGBA',tuple(row['size']));layers=[]
    for layer in sorted(row['layers'],key=lambda l:l['z_index']):
        path=project_path(layer['texture'].removeprefix('res://'), SOURCE);im=Image.open(path).convert('RGBA')
        assert im.size==canvas.size and layer['offset']==[0,0]
        canvas.alpha_composite(im);layers.append({'path':path.relative_to(ROOT).as_posix(),'sha256':sha(path),'z':layer['z_index']})
    target=OUT/f'map_{scene_id}.png';canvas.save(target)
    portals=[]
    for p in row['portals']:
        shape=p['shape'];portals.append({'id':p['id'],'x':p['position'][0],'y':p['position'][1],
            'kind':shape['kind'],'width':shape.get('size',[1,1])[0],'height':shape.get('size',[1,1])[1],
            'axis':shape.get('axis',0),'less':shape.get('comparison')=='less_equal',
            'target':p['target_id'],'spawnX':p['spawn'][0],'spawnY':p['spawn'][1],'facing':p['facing']})
    actors=[{'id':a['id'],'x':a['position'][0],'y':a['position'][1],'facing':a['facing'],
             'principal':scene_id==20 and a['id']=='npc_0','enemy':scene_id in [21,23],
             'visible':a.get('visible',True) and a.get('render_kind')!='invisible_source_blocker'} for a in row['actors']]
    if scene_id>=29:
        hidden={i for c in row.get('conditions',[]) if c['domain']=='story' and c['when_set']==False for i in c['hide_actor_indices']}
        for index,actor in enumerate(actors):
            actor['visible']=actor['visible'] and index not in hidden
            actor['petrified']=scene_id in [36,37,38,39,40,42]
    record={'id':scene_id,'title':title,'label':row['label'],'width':row['size'][0]//16,'height':row['size'][1]//16,
            'nativeWorld':scene_id==0,'exterior':scene_id in [0,16,29,36],
            'cellPixels':16,'originY':collision['origin_y'],'rows':collision['rows'],'portals':portals,'actors':actors,
            'chunksBg':[c for r in tiles['planes']['bg']['rows'] for c in r],
            'chunksFg':[c for r in tiles['planes']['fg']['rows'] for c in r]}
    assert len(record['rows'])==record['height'] and all(len(r)==record['width'] for r in record['rows'])
    maps.append(record);proof.append({'scene_id':scene_id,'label':row['label'],'source_record_cn':row['source_record_cn'],
        'source_size_px':row['size'],'grid_size':[record['width'],record['height']],
        'collision_rows_sha256':hashlib.sha256('\n'.join(record['rows']).encode()).hexdigest(),
        'solid_cells':sum(c in '89abc' for r in record['rows'] for c in r),'layers':layers,
        'texture':target.relative_to(ROOT).as_posix(),'texture_sha256':sha(target)})
data={'nativeWidth':320,'nativeHeight':224,'maps':maps}
(OUT/'maps.json').write_text(json.dumps(data,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
receipt={'ok':True,'source_catalog':catalog.relative_to(ROOT).as_posix(),'source_sha256':sha(catalog),'source_rom_sha256':source['source_rom_sha256'],
    'grid_metres':1,'native_cell_pixels':16,'layout_resized':False,'extra_rooms_or_corridors':False,
    'coordinate_rule':'World cell = floor(source x/16), floor((source y+originY)/16); standing anchors use cell centre. Inverse retains fractional movement.',
    'height_rule':'Presentation-only 1 metre extrusion for source solid handlers 8..12. Height is authored, horizontal layout and collision are original.',
    'maps':proof}
(ROOT/'Evidence/original_grids.json').write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'ok':True,'maps':len(maps),'grid_cells':sum(m['width']*m['height'] for m in maps),'solid_cells':sum(p['solid_cells'] for p in proof)}))
