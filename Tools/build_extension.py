"""Mile/Zema exterior compilation from reviewed modules and local native patches."""
import json,math
from pathlib import Path
from input_manifest import project_path
from PIL import Image
from reconstruction_materials import digest
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'Assets/Demo/Source';SOURCE=project_path('SourceData/PSIV', ROOT)

def build_town(m,scene,hd):
    sid=m['id'];spec=json.loads((OUT/'towns_projection.json').read_text('utf8'))['towns'][str(sid)]
    planes={p:Image.new('RGBA',tuple(scene['size'])) for p in ['bg','fg']}
    for layer in sorted(scene['layers'],key=lambda l:l['z_index']):
        planes['bg' if '_bg_' in layer['texture'] else 'fg'].alpha_composite(Image.open(project_path(layer['texture'].removeprefix('res://'), SOURCE)).convert('RGBA'))
    cw=m['width']//2;tiles={p:{} for p in planes}
    for plane,key in [('bg','chunksBg'),('fg','chunksFg')]:
        for i,t in enumerate(m[key]):
            if t not in tiles[plane]:
                x=i%cw*32;y=i//cw*32;patch=planes[plane].crop((x,y,x+32,y+32));patch.info['source']={'map':sid,'plane':plane,'block':t,'rect':[x,y,32,32]};tiles[plane][t]=patch
    clean=planes['bg'].copy();atlas=Image.new('RGBA',(2048,2048));materials=[];lookup={};boxes=[];faces=[];domes=[];rounds=[]
    def material(name,image):
        key=digest(image)
        if key in lookup:return lookup[key]
        i=len(materials);x=i%32*64;y=i//32*64;assert image.width<=64 and image.height<=64 and y+image.height<=2048
        atlas.paste(image,(x,y));selected=hd.get(key,{})
        materials.append({'name':name,'x':x,'y':y,'width':image.width,'height':image.height,'hdAtlas':selected.get('hdAtlas',0),'hdTile':0,'hdRect':selected.get('hdRect',{}),'source':image.info.get('source',{'map':sid,'recipe':name}),'hdSource':selected.get('source',{}),'pixelSha256':key,'empty':image.getchannel('A').getextrema()[1]==0,'opaque':image.getchannel('A').getextrema()[0]==255});lookup[key]=i;return i
    object_dir=OUT/'HD/TownObjects';objects={r['name']:r for r in json.loads((object_dir/'manifest.json').read_text('utf8'))['patches']}
    def object_material(name):
        row=objects[name];image=Image.open(object_dir/f'patch_{row["quarter"]}_{row["slot"]}.png').convert('RGBA');image.info['source']=row['source'];return material(name,image)
    def vec(x,y,z):return {'x':round(x,4),'y':round(y,4),'z':round(z,4)}
    def box(kind,x,y,w,d,z,h,mat,top=None,collision=True,cutaway=False):
        boxes.append({'kind':kind,'min':vec(x,z,-y-d),'size':vec(w,h,d),'front':mat,'side':mat,'top':mat if top is None else top,'collision':collision,'cutaway':cutaway,'source':{'map':sid,'recipe':'reviewed_'+kind,'annotation':'towns_projection.json'}})
    def face(kind,x,y,w,h,z,mat):
        faces.append({'kind':kind,'min':vec(x,z,-y),'size':vec(w,h,0),'material':mat,'cutaway':False,'source':{'map':sid,'recipe':'native_'+kind}})
    sand=tiles['bg'][1];grass=tiles['bg'][8]
    brick=tiles['bg'][91].crop((0,0,32,16));stone=material('house_masonry',brick)
    roof_patch=tiles['fg'][63].crop((4,20,12,28));assert roof_patch.getchannel('A').getextrema()==(255,255);roof=Image.new('RGBA',(64,64))
    for x in range(0,64,8):
        for y in range(0,64,8):roof.paste(roof_patch,(x,y))
    roof_mat=material('roof_stone',roof)
    dormer=tiles['bg'][67].crop((16,8,32,24));origin=tiles['bg'][67].info['source'];rect=origin['rect'];dormer.info['source']=dict(origin,rect=[rect[0]+16,rect[1]+8,16,16]);dormer_mat=material('village_window',dormer)
    tree_mat=material('tree',Image.open(OUT/'tree.png').convert('RGBA'))
    # Existing source wood patch is shared only after its pixel identity was reviewed.
    timber=Image.open(OUT/'HD/SourceQuarters/quarter_1_native.png').convert('RGBA').crop((64,0,80,16));wood=material('timber',timber)
    for x,y,w,d in spec['erase']:
        for yy in range(y,y+d,2):
            for xx in range(x,x+w,2):clean.paste(grass if sid==29 else sand,(xx*16,yy*16))
    for x,front,size,dome in spec['modules']:
        for dx in range(0,size,2):
            for dy in range(0,size,2):
                for z in range(2):box('house_core',x+dx,front-size+dy,min(2,size-dx),min(2,size-dy),z,1,stone,roof_mat,cutaway=True)
        if dome:
            domes.append({'x':x+size/2,'y':front-size/2,'z':2,'width':size,'depth':size,'height':size*.4,'material':roof_mat,'source':{'map':sid,'recipe':'square_ellipsoid_module'}})
            box('dome_window_frame',x+1.4,front-.4,1.2,.35,2,.8,dormer_mat,roof_mat,collision=False);boxes[-1]['side']=stone
        else:box('house_flat_roof',x,front-size,size,size,2,.25,stone,roof_mat,cutaway=True)
        face('house_window',x+.4,front+.008,1,.9,.85,dormer_mat)
    placements=[]
    for x,y,target in spec['doors']:
        portal=next(p for p in m['portals'] if p['target']==target)
        placements.append({'id':portal['id'],'x':x,'y':y,'width':2,'depth':1,'target':target})
        door=material('door',tiles['bg'][90]);face('house_door',x,y+.012,2,2,0,door)
        sign={31:'weapon_sign',33:'item_sign',35:'inn_sign',38:'weapon_sign',39:'inn_sign',42:'item_sign'}.get(target)
        if sign:face('shop_sign_'+sign,x-.25,y+.03,1.5,1.125,2,object_material(sign))
    def fence(x,y,horizontal):
        box('fence_post',x,y,.25,.25,0,1,wood)
        for z in [.35,.7]:box('fence_rail_horizontal' if horizontal else 'fence_rail_vertical',x,y,2 if horizontal else .125,.125 if horizontal else 2,z,.125,wood)
    for i,t in enumerate(m['chunksBg']):
        x=i%cw*2;y=i//cw*2
        if t in spec['fenceHorizontal'] or t in spec['fenceVertical']:
            clean.paste(sand,(x*16,y*16));fence(x,y+.75,t in spec['fenceHorizontal'])
        if t in [25,26]:clean.paste(grass if t==25 else sand,(x*16,y*16))
        if t in spec['hedges']:
            clean.paste(grass,(x*16,y*16));leaves=material('hedge_'+str(t),tiles['bg'][t].crop((0,0,32,16)));box('hedge',x,y+.5,2,1.5,0,.65,leaves)
        if t in spec['crops']:
            box('crop_soil',x,y,2,2,0,.125,material('crop_'+str(t),tiles['bg'][t]),collision=False)
        if sid==29 and t in [150,151]:
            clean.paste(grass,(x*16,y*16))
            for dx,dy in ([(1,0),(1,1)] if t==150 else [(0,0)]):
                face('clay_pot',x+dx,y+dy+1,1,1,0,object_material('clay_pot'));box('prop_blocker',x+dx+.25,y+dy+.25,.5,.5,0,.8,stone)
        if sid==29 and t==146:
            clean.paste(grass,(x*16,y*16));box('well_base',x+.25,y+.5,1.5,1.5,0,.6,stone);face('complete_well',x,y+2,2,2.25,0,object_material('complete_well'))
        if sid==36 and t in [166,174]:clean.paste(tiles['bg'][13],(x*16,y*16))
    for i,t in enumerate(m['chunksFg']):
        if sid==36 and t in [165,175]:
            name='statue_left' if t==165 else 'statue_right';row=objects[name];ox,oy=row['source']['sourceOffset'];x=i%cw*2+ox/16;y=i//cw*2+(oy+row['height'])/16
            box('statue_plinth',x,y-.6,row['width']/16,.6,0,.3,stone);face('complete_statue',x,y+.006,row['width']/16,row['height']/16,0,object_material(name))
        if t==24:
            x=i%cw*2;y=i//cw*2;clean.paste(grass if sid==29 else sand,(x*16,y*16));face('tree_front',x,y+3,2,3,0,tree_mat);box('tree_trunk',x+.875,y+2.875,.25,.25,0,1.5,wood)
    if sid==36:
        def wall(x,y,w,d,h=2):
            for ix in range(math.ceil(w/2)):
                for iy in range(math.ceil(d/2)):
                    for z in range(math.ceil(h)):box('town_boundary',x+ix*2,y+iy*2,min(2,w-ix*2),min(2,d-iy*2),z,min(1,h-z),stone,roof_mat,cutaway=True)
        wall(15.5,10, .5,38);wall(48,10,.5,38);wall(16,47.5,13,.5);wall(32,47.5,16,.5)
        wall(27,10,.5,12);wall(34,10,.5,12);wall(27,21.5,3,.5);wall(32,21.5,2.5,.5)
        for x,y in [(15.5,10),(48,10),(15.5,47.5),(48,47.5),(29,47.5),(32,47.5),(27,21.5),(34,21.5)]:box('town_boundary_pillar',x-.2,y-.2,.9,.9,0,2.7,stone,roof_mat)
        cliff=material('cliff',tiles['bg'][142])
        for left,right in [(0,29.5),(32.5,64)]:
            for ix in range(math.ceil((right-left)/2)):
                for y in range(0,12,2):
                    for z in range(3):box('north_cliff',left+ix*2,y,min(2,right-left-ix*2),2,z,1,cliff)
        face('vertical_waterfall',18,12,2,3,0,object_material('vertical_waterfall'))
        gate=material('valley_entrance',tiles['bg'][147]);face('valley_entrance',29.5,12.01,3,3,0,gate)
        box('unavailable_portal_stop',29.5,10,3,.5,0,3,stone)
        # Wall projections become ground, except for native terrain and the two gate paths.
        for i,t in enumerate(m['chunksBg']):
            if t in [31,32,33,35,37,41,43,44,45,151,152,179,180]:
                x=i%cw*32;y=i//cw*32;clean.paste(sand,(x,y))
    ground_materials=[]
    for y in range(m['height']//2):
        for x in range(cw):
            patch=clean.crop((x*32,y*32,x*32+32,y*32+32));patch.info['source']={'map':sid,'plane':'clean_bg','rect':[x*32,y*32,32,32]};ground_materials.append(material(f'floor_{x}_{y}',patch))
    blocked=[]
    for y in range(m['height']):
        row=''
        for x in range(m['width']):
            px=x+.5;py=y+.5
            hit=any(b['collision'] and b['min']['y']<1.7 and b['min']['y']+b['size']['y']>.2 and b['min']['x']-.3<px<b['min']['x']+b['size']['x']+.3 and -b['min']['z']-b['size']['z']-.3<py<-b['min']['z']+.3 for b in boxes)
            t=m['chunksBg'][(y//2)*cw+x//2]
            native_terrain=sid==36 and t in [153,155,157,158,159,160,161,162,163,164,168,171,172,176,177,178] and m['rows'][y][x] in '89abc'
            if native_terrain:box('water_blocker',x,y,1,1,-.1,3,stone,collision=True)
            row+='8' if hit or native_terrain else '0'
        blocked.append(row)
    clean.save(OUT/f'clean_{sid}.png');atlas.save(OUT/f'materials_{sid}.png')
    return {'id':sid,'halfWidth':m['width']*2,'halfHeight':m['height']*2,'ground':[0.]*(m['width']*m['height']*4),'groundTiles':[2]*(m['width']*m['height']*4),'groundMaterials':ground_materials,'materials':materials,'boxes':boxes,'faces':faces,'domes':domes,'rounds':rounds,'blocked':blocked,'structuralCells':[],'portalPlacements':placements,'ramps':[]}
