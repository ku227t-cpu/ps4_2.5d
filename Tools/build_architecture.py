"""Deproject original art roles into half-cell masonry and furniture recipes."""
import json,hashlib,math
from collections import deque
from pathlib import Path
from input_manifest import project_path
from PIL import Image
from reconstruction_materials import digest,hd_lookup

ROOT=Path(__file__).resolve().parents[1];SOURCE=project_path('SourceData/PSIV', ROOT);OUT=ROOT/'Assets/Demo/Source'
rules=json.loads((OUT/'architecture_rules.json').read_text('utf-8'))
if (OUT/'extension_rules.json').exists():rules['homeLayouts'].update(json.loads((OUT/'extension_rules.json').read_text('utf8'))['homeLayouts'])
scenes=json.loads((SOURCE/'content/scenes.json').read_text('utf-8'))['scenes']
maps=json.loads((OUT/'maps.json').read_text('utf-8'))['maps'];all_maps=[];receipts=[]
town_projection=json.loads((OUT/'town_projection.json').read_text('utf-8'))
annotations=json.loads((OUT/'spatial_annotations.json').read_text('utf-8'));hd_patches=hd_lookup()
def vector(x,y,z):return {'x':round(x,4),'y':round(y,4),'z':round(z,4)}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def source_planes(s):
    planes={p:Image.new('RGBA',tuple(s['size'])) for p in ['bg','fg']}
    for layer in sorted(s['layers'],key=lambda l:l['z_index']):
        plane='bg' if '_bg_' in layer['texture'] else 'fg'
        planes[plane].alpha_composite(Image.open(project_path(layer['texture'].removeprefix('res://'), SOURCE)).convert('RGBA'))
    return planes

reference_scene=scenes['19'];reference_bg=source_planes(reference_scene)['bg'];reference_rows=reference_scene['gameplay_tiles']['planes']['bg']['rows']
wx,wy=next((x,y) for y,r in enumerate(reference_rows) for x,t in enumerate(r) if t==119)
complete_window=reference_bg.crop((wx*32,wy*32,wx*32+32,wy*32+32))
def reference_tile(block):
    x,y=next((x,y) for y,r in enumerate(reference_rows) for x,t in enumerate(r) if t==block)
    return reference_bg.crop((x*32,y*32,x*32+32,y*32+32))
pure_brick=reference_tile(165);shadow_brick=reference_tile(9)
wood_reference=source_planes(scenes['17'])['bg'].crop((320,96,336,112))
wood_reference.info['source']={'map':17,'plane':'bg','block':69,'rect':[320,96,16,16]}
basement_reference=scenes['21'];basement_plane=source_planes(basement_reference)['bg']
fx,fy=next((x,y) for y,r in enumerate(basement_reference['gameplay_tiles']['planes']['bg']['rows']) for x,t in enumerate(r) if t==1)
basement_floor=basement_plane.crop((fx*32,fy*32,fx*32+32,fy*32+32))
home_reference=scenes['24'];home_plane=source_planes(home_reference)['bg'];home_rows=home_reference['gameplay_tiles']['planes']['bg']['rows']
bx,by=next((x,y) for y,row in enumerate(home_rows) for x,t in enumerate(row) if t==84)
blue_floor=home_plane.crop((bx*32,by*32,bx*32+32,by*32+32));blue_floor.info['source']={'map':24,'plane':'bg','block':84,'rect':[bx*32,by*32,32,32]}

for m in maps:
    if m.get('nativeWorld'):continue
    if m['id'] in [29,36]:
        from build_extension import build_town
        all_maps.append(build_town(m,scenes[str(m['id'])],hd_patches));continue
    sid=m['id'];s=scenes[str(sid)];family='town' if sid==16 else 'home' if sid>=24 else 'academy';recipe=rules[family]
    role={i:k for k,ids in recipe.items() if not k.endswith('_foreground') for i in ids}
    if sid==40:role[43]='stairs_down'
    if sid==41:role[42]='stairs_up'
    planes=source_planes(s);cw=m['width']//2;ch=m['height']//2;tiles={p:{} for p in ['bg','fg']}
    for plane,key in [('bg','chunksBg'),('fg','chunksFg')]:
        for i,t in enumerate(m[key]):
            if t not in tiles[plane]:
                x=i%cw*32;y=i//cw*32;tiles[plane][t]=planes[plane].crop((x,y,x+32,y+32));tiles[plane][t].info['source']={'map':sid,'plane':plane,'block':t,'rect':[x,y,32,32]}
    atlas=Image.new('RGBA',(2048,2048) if sid==16 else (1024,1024));materials=[];material_names={};material_pixels={}
    def material(name,image,hd=None):
        if name in material_names:return material_names[name]
        key=digest(image)
        if key in material_pixels:material_names[name]=material_pixels[key];return material_pixels[key]
        index=len(materials);columns=atlas.width//64;x=index%columns*64;y=index//columns*64;assert y+image.height<=atlas.height
        # Exact source-pixel match only. Generic category substitution lost important details.
        selected=hd_patches.get(key,{})
        provenance=dict(image.info.get('source',{}))
        if provenance.get('block') in tiles.get(provenance.get('plane'),{}):
            raw=tiles[provenance['plane']][provenance['block']]
            offsets=[(xx,yy) for yy in range(33-image.height) for xx in range(33-image.width) if raw.crop((xx,yy,xx+image.width,yy+image.height)).tobytes()==image.tobytes()]
            if offsets:
                xx,yy=offsets[0];r=provenance['rect'];provenance['rect']=[r[0]+xx,r[1]+yy,image.width,image.height]
        if not provenance:provenance={'map':sid,'recipe':'derived_source_patch','name':name}
        atlas.paste(image,(x,y));materials.append({'name':name,'x':x,'y':y,'width':image.width,'height':image.height,'hdAtlas':selected.get('hdAtlas',0),'hdTile':0,'hdRect':selected.get('hdRect',{}),'source':provenance,'hdSource':selected.get('source',{}),'pixelSha256':key,'empty':image.getchannel('A').getextrema()[1]==0,'opaque':image.getchannel('A').getextrema()[0]==255});material_names[name]=index;material_pixels[key]=index;return index
    def bg(t,fallback=None):return tiles['bg'].get(t,fallback if fallback is not None else tiles['bg'][next(iter(tiles['bg']))])
    floor=bg(1,bg(2));sand=bg(1 if sid==16 else 50,floor);brick=bg(142 if sid==16 else 9,sand)
    if family=='home':
        layout=rules['homeLayouts'][str(sid)]
        floor_id=layout.get('baseFloorBlock',rules['homeBaseFloorBlock'])
        assert floor_id in tiles['bg'],('Explicit plain home floor missing',sid,floor_id)
        floor=tiles['bg'][floor_id];sand=floor
        wall_id=layout.get('baseWallBlock',next((t for t in recipe['front_brick'] if t in tiles['bg']),None))
        if wall_id is not None:brick=tiles['bg'][wall_id]
        else:
            # The shop omits a plain wall block. Use the same home atlas, never BG0 or a floor.
            wall_scene=scenes['24'];wall_rows=wall_scene['gameplay_tiles']['planes']['bg']['rows']
            wx,wy=next((x,y) for y,row in enumerate(wall_rows) for x,t in enumerate(row) if t==9)
            brick=source_planes(wall_scene)['bg'].crop((wx*32,wy*32,wx*32+32,wy*32+32))
            brick.info['source']={'map':24,'plane':'bg','block':9,'rect':[wx*32,wy*32,32,32]}
        assert floor.getchannel('A').getextrema()[0]==255 and brick.getchannel('A').getextrema()[1]>0,('Opaque home base required',sid)
    if sid==23:floor=basement_floor
    if family=='academy':
        # 9 includes the contact shadow; 165 is the repeatable masonry. Preserve each scene's palette.
        palette={a:b for a,b in zip(shadow_brick.getdata(),bg(9,shadow_brick).getdata())}
        brick=pure_brick.copy();brick.putdata([palette.get(c,c) for c in pure_brick.getdata()])
    cap=tiles['fg'].get(81 if sid==16 else 8,brick).crop((0,16,32,32))
    # Small texture patches retain original colour pixels, without carrying the floor or cast shadow onto a side face.
    mat_brick=material('brick',brick,(3,4) if family=='home' else (1,0));mat_cap=material('cap',cap);mat_base=material('foundation',bg(153 if sid==16 else 15,brick).crop((0,8,16,24)))
    mat_wood=material('wood',wood_reference)
    # In the home atlas, 69 is carpet and 81 is a tree: never use academy IDs as wood/tabletops.
    materials[mat_wood]['hdAtlas']=1;materials[mat_wood]['hdTile']=6
    mat_top=material('tabletop',bg(77 if family=='home' else 81,bg(73,brick)).crop((0,0,32,16)))
    tree=Image.open(OUT/'tree.png').convert('RGBA');mat_tree=material('tree',tree)
    mat_window=material('complete_window',bg(14,bg(185,complete_window)).crop((8,16,24,32)) if family=='home' else bg(143 if sid==16 else 119,complete_window))
    boxes=[];faces=[];domes=[];rounds=[];walls=set();classified={};unclassified=set();context={'map':sid,'recipe':'structure'}
    halfw=m['width']*2;halfh=m['height']*2;ground=[0.]*(halfw*halfh);ground_tiles=[2]*(halfw*halfh)
    clean=planes['bg'].copy()
    def paint(i,image):
        x=i%cw*32;y=i//cw*32;clean.paste(image,(x,y))
    def height_rect(x,y,w,d,value):
        for hy in range(max(0,round(y*2)),min(halfh,round((y+d)*2))):
            for hx in range(max(0,round(x*2)),min(halfw,round((x+w)*2))):ground[hy*halfw+hx]=value
    def terrain(x,y):
        hx=max(0,min(halfw-1,int(x*2)));hy=max(0,min(halfh-1,int(y*2)));return ground[hy*halfw+hx]
    def floor_tile(x,y,tile):
        for hy in range(int(y*2),min(halfh,int(y*2)+4)):
            for hx in range(int(x*2),min(halfw,int(x*2)+4)):ground_tiles[hy*halfw+hx]=tile
    # Indoor maps use their own local floor; the exterior plinth is not a shared world elevation.
    base=0
    structural_roles={'front_brick','front_left','front_right','left_wall','right_wall','wall_top_or_roof','column','wall_panel','bookshelf','cupboard','wall_window'}
    structural_cells=set();foundation_cells=set()
    indoor=set(sum((rules['academy'].get(k,[]) for k in ['floor','front_brick','front_left','front_right','left_wall','right_wall','wall_top_or_roof','wall_panel','bookshelf','cupboard','table_horizontal','table_vertical','stool','office_desk','office_desk_right','carpet','carpet_chair','stairs_up','stairs_down','statue','instrument','wall_window']),[]))
    for i,t in enumerate(m['chunksBg']):
        x=i%cw*2;y=i//cw*2;k=role.get(t,'ground');classified[k]=classified.get(k,0)+1
        tile=3 if sid==16 and t in [6,8,9,22,23,113,115,116,123,131] else 2
        if family=='academy' and k not in ['ground','foundation','fence','tree_trunk_grass','tree_trunk_sand','small_tree']:tile=5 if sid>=21 else 1
        if family=='home' and k not in ['ground','small_tree','hedge']:tile=8
        if family=='home':
            if any(rx<=x<rx+rw and ry<=y<ry+rd for rx,ry,rw,rd in rules['homeLayouts'][str(sid)]['floorRects']):tile=8
            if t in [84,86,92]:tile=10
        if k in ['carpet','carpet_chair']:tile=9
        if k=='rug':tile=10
        if family=='home' and t==181:tile=7
        if sid==16 and k=='foundation':tile=4
        floor_tile(x,y,tile)
        if family=='academy' and t in indoor:height_rect(x,y,2,2,base)
        if family=='home' and t in rules['homeBlueFloorBlocks']:paint(i,blue_floor)
        elif k in ['floor','table_horizontal','table_vertical','stool','bookshelf','cupboard','wall_panel','instrument','stairs_up','stairs_down','statue','office_desk','office_desk_right']:
            paint(i,floor)
        elif k in ['carpet','carpet_chair'] and family=='academy':paint(i,bg(102,floor))
        elif family=='home' and k in ['bed_head','bed_side','bed_foot','stove','hedge']:paint(i,floor)
        elif k in ['front_brick','front_left','front_right','left_wall','right_wall','wall_top_or_roof','column','wall_window']:
            paint(i,floor if family=='academy' else sand)
        elif k=='foundation':paint(i,bg(152,sand) if sid==16 else sand)
        elif k=='door_void':paint(i,sand)
        elif k in ['tree_trunk_sand','small_tree','fence']:paint(i,sand)
        elif k=='tree_trunk_grass':paint(i,bg(8 if sid==16 else 46,sand))
        elif sid==23 and t in [112,113,155,156,158,159,161,162]:paint(i,floor)
        elif k=='ground':unclassified.add(t)
    if sid==16:
        for a in town_projection['cells']:
            if a['surface'] in ['front','ellipsoid_roof','flat_roof','terrace_top']:
                patch=planes['bg'].crop((a['u']*16,a['v']*16,a['u']*16+16,a['v']*16+16)) if a['layer']=='fg' else sand.crop((0,0,16,16))
                clean.paste(patch,(a['u']*16,a['v']*16))
            elif a['surface']=='platform_top':clean.paste(planes['bg'].crop((a['u']*16,a['v']*16,a['u']*16+16,a['v']*16+16)),(int(a['x']*16),int(a['y']*16)))
        for slab in town_projection['foundation']:
            height_rect(slab['x'],slab['y'],slab['width'],slab['depth'],slab['height'])
            foundation_cells.update((x,y) for x in range(slab['x'],slab['x']+slab['width']) for y in range(slab['y'],slab['y']+slab['depth']))
        for ramp in town_projection['ramps']:
            for n in range(round(ramp['depth']*2)):
                h=ramp['start']+(ramp['end']-ramp['start'])*((n+.5)*.5/ramp['depth'])
                height_rect(ramp['x'],ramp['y']+n*.5,ramp['width'],.5,h)
    wall_half=set();indoor_end=annotations.get('activeInteriorYMax',{}).get(str(sid),{17:24,18:24,19:24,20:22,21:32}.get(sid,m['height']))
    def wall_line(x,y,length,vertical=False):
        for n in range(round(length*2)):
            hx=round(x*2)+(0 if vertical else n);hy=round(y*2)+(n if vertical else 0)
            if 0<=hx<halfw and 0<=hy<indoor_end*2:wall_half.add((hx,hy))
    if family=='home':
        layout=rules['homeLayouts'][str(sid)]
        for x,y,length,vertical in layout['walls']:wall_line(x,y,length,vertical)
        for x,y,w,d in layout['doors']:
            for hy in range(round(y*2),round((y+d)*2)):
                for hx in range(round(x*2),round((x+w)*2)):wall_half.discard((hx,hy))
        structural_cells={(hx//2,hy//2) for hx,hy in wall_half}
    elif sid!=16 and sid!=23:
        for i,t in enumerate(m['chunksBg']):
            x=i%cw*2;y=i//cw*2;k=role.get(t,'ground')
            if y>=indoor_end:continue
            below=role.get(m['chunksBg'][i+cw],'ground') if i+cw<len(m['chunksBg']) and y+2<indoor_end else 'ground'
            if k in ['front_brick','wall_window']:
                if below not in ['front_brick','wall_window']:wall_line(x,y+1.5,2)
                above=role.get(m['chunksBg'][i-cw],'ground') if i>=cw else 'ground'
                if above in ['left_wall','right_wall']:wall_line(x+(.5 if above=='left_wall' else 1),y,2,True)
            elif k in ['wall_panel','bookshelf','cupboard']:wall_line(x,y+1.5,2)
            elif k=='left_wall':wall_line(x+.5,y,2,True)
            elif k=='right_wall':wall_line(x+1,y,2,True)
            elif k in ['front_left','front_right']:
                cols=[xx for xx in [0,1] if all(m['rows'][yy][x+xx] in '89abc' for yy in [y,y+1])]
                left=cols==[0] or (len(cols)==2 and t==131)
                right=cols==[1] or (len(cols)==2 and t==130)
                if left:
                    wall_line(x+.5,y,2,True);wall_line(x if cols==[0] else x+.5,y+1.5,1 if cols==[0] else 1.5)
                elif right:
                    wall_line(x+1,y,2,True);wall_line(x+1 if cols==[1] else x,y+1.5,1 if cols==[1] else 1.5)
            elif t in [19,22]:wall_line(x+.5 if t==19 else x,y+1.5,1.5)
            elif k=='column':
                above=role.get(m['chunksBg'][i-cw],'ground') if i>=cw else 'ground'
                if above in ['left_wall','right_wall']:
                    left=above=='left_wall';wall_line(x+.5 if left else x+1,y,2,True);wall_line(x+.5 if left else x,y+1.5,1.5)
            elif k=='instrument' or t in [79,80]:
                if x>0 and m['chunksBg'][i-1] in [0,50]:wall_line(x+.5,y,2,True)
        if sid==19:
            # The central roof projection joins the two upper room backs. Fold it onto their
            # shared rear boundary, leaving usable floor in front of the headmaster doorway.
            wall_line(26,7.5,12)
        structural_cells={(hx//2,hy//2) for hx,hy in wall_half}
    elif sid==23:
        # Lab room: tank artwork covers its side-wall source tiles; retain the true single boundary.
        wall_line(12.5,7.5,7);wall_line(12.5,23.5,7)
        wall_line(12.5,7.5,16,True);wall_line(19,7.5,16,True)
        structural_cells={(hx//2,hy//2) for hx,hy in wall_half}

    def box(kind,x,y,w,d,z,h,front=mat_brick,top=mat_cap,side=None,collision=True,cutaway=False):
        if w<=0 or d<=0 or h<=0:return
        boxes.append({'kind':kind,'min':vector(x,z,-y-d),'size':vector(w,h,d),'front':front,'top':top,'side':front if side is None else side,'collision':collision,'cutaway':cutaway,'source':dict(context)})
    def face(kind,x,y,w,h,z,mat,cutaway=False):
        faces.append({'kind':kind,'min':vector(x,z,-y),'size':vector(w,h,0),'material':mat,'cutaway':cutaway,'source':dict(context)})
    def dimension(name,fallback):
        spec=next((r for r in annotations['rules'] if r['family']==family and r['plane']==context.get('plane') and context.get('block') in r['blocks']),{})
        return spec.get(name,fallback)
    def round_part(kind,x,y,r,z,h,mat):
        rounds.append({'kind':kind,'x':x,'y':y,'z':z,'radius':r,'height':h,'material':mat,'source':dict(context)})
    def arch(x,y,width,depth=.5):
        level=terrain(x+width*.5,y+depth*.5)
        for n in range(round(width*2)):
            edge=min(n,round(width*2)-1-n);bottom=rules['doorClearHeightMetres']+(.25 if edge>0 else 0)
            box('arch',x+n*.5,y,.5,depth,level+bottom,rules['archTopMetres']-bottom,mat_brick,mat_cap,cutaway=True)
            box('door_header',x+n*.5,y,.5,depth,level+rules['archTopMetres'],rules['wallHeightMetres']-rules['archTopMetres'],mat_brick,mat_cap,cutaway=True)
    def stool(x,y):
        round_part('stool_seat',x,y,.3,base+.5,.125,mat_top)
        for dx in [-.25,.125]:
            for dy in [-.25,.125]:box('stool_leg',x+dx,y+dy,.125,.125,base,.5,mat_wood,mat_wood)
    def table(x,y,w,d,top_material=mat_top):
        box('table_top',x,y,w,d,base+.9,.15,mat_wood,top_material)
        for dx in [0,w-.25]:
            for dy in [0,d-.25]:box('table_leg',x+dx,y+dy,.25,.25,base,.9,mat_wood,mat_wood)
    def shelf(x,y,mat):
        depth=dimension('depth',.75);height=dimension('height',2.5)
        box('shelf_back',x,y,2,depth,base,height,mat,mat_top,mat_wood)
        for dx in [0,1.875]:box('shelf_side',x+dx,y,.125,depth,base,height,mat_wood,mat_wood)
        for level in [0,height*.3,height*.6,height-.125]:box('shelf_board',x,y,2,depth,base+level,.125,mat_wood,mat_top,collision=False)
    def counter(x,y,t,kind='shop_counter'):
        height=dimension('height',1);depth=dimension('depth',.75)
        front=material('counter_front_'+str(t),bg(t).crop((0,16,32,32)))
        top=material('counter_top_'+str(t),bg(t).crop((0,0,32,16)))
        box(kind,x,y,2,depth,base,height-.2,front,mat_wood,mat_wood)
        box(kind+'_top',x,y,2,depth,base+height-.2,.2,mat_wood,top,mat_wood)
    def fence_at(x,y,horizontal,corner=False):
        box('fence_post',x,y,.25,.25,0,1,mat_base,mat_cap)
        if horizontal:
            for z in [.35,.7]:box('fence_rail_horizontal',x,y,2,.125,z,.125,mat_wood,mat_wood)
        if not horizontal or corner:
            for z in [.35,.7]:box('fence_rail_vertical',x,y,.125,2,z,.125,mat_wood,mat_wood)
    def tree_at(x,y,h=3):
        box('tree_trunk',x-.125,y-.125,.25,.25,terrain(x,y),h*.5,mat_wood,mat_wood)
        face('tree_front',x-1,y+.14,2,h,terrain(x,y),mat_tree)
    def stairs(x,y,up):
        # Three shallow treads indicate the entrance. Source portals perform the actual floor change.
        count=rules['stairRisers'];rise=rules['stairRiserMetres']
        for n in range(count):
            top=(count-n)*rise
            box('stairs_up' if up else 'stairs_down',x,y+.5+n*.5,2,.5,base,top,mat_base,mat_cap)
    for i,t in enumerate(m['chunksBg']):
        x=i%cw*2;y=i//cw*2;k=role.get(t,'ground')
        context={'map':sid,'plane':'bg','block':t,'rect':[x*16,y*16,32,32],'recipe':k}
        if family=='home' and k in ['bookshelf','cupboard']:
            mat=material('furniture_'+str(t),bg(t));shelf(x,y+1.5,mat)
        elif family=='home' and k=='bed_head':
            blanket=material('bed_blanket',bg(t),(3,3));pillow=material('bed_pillow',bg(t),(3,6))
            box('bed_frame',x+.2,y+.25,1.6,3.4,0,.35,mat_wood,mat_wood)
            box('bed_mattress',x+.25,y+.3,1.5,3.25,.35,.3,blanket,blanket)
            box('bed_pillow',x+.35,y+.35,1.3,.65,.65,.12,pillow,pillow)
        elif family=='home' and k=='bed_side':
            blanket=material('bed_blanket',bg(t),(3,3));pillow=material('bed_pillow',bg(t),(3,6))
            box('bed_frame',x+.2,y+.25,3.4,1.6,0,.35,mat_wood,mat_wood)
            box('bed_mattress',x+.25,y+.3,3.25,1.5,.35,.3,blanket,blanket)
            box('bed_pillow',x+2.85,y+.4,.6,1.3,.65,.12,pillow,pillow)
        elif family=='home' and k=='stove':
            mat=material('stove',bg(t),(3,7));box('stove',x,y+1.5,2,1,0,1.1,mat,mat)
        elif family=='home' and k=='counter':
            counter(x,y+.35,t);paint(i,floor)
        elif family=='home' and t in [186,187]:
            counter(x,y+.35,t);paint(i,floor)
        elif family=='home' and k=='hedge':
            face('hedge_front',x+.25,y+1.8,1.5,1.1,0,material('hedge',bg(t),(2,6)))
        elif k in ['bookshelf','cupboard']:
            mat=material('furniture_'+str(t),bg(t));shelf(x,y+2,mat)
        elif k=='table_horizontal':
            if family=='home' and t in [96,97]:
                mat=material('round_table_'+str(t),bg(t).crop((0,0,32,24)))
                round_part('round_table',x+1,y+1,.85,.9,.15,mat)
                box('table_leg',x+.75,y+.75,.5,.5,0,.9,mat_wood,mat_wood)
            else:
                mat=material('table_'+str(t),bg(t).crop((0,0,32,16)));table(x,y+.5,2,1,mat)
                if t==81:stool(x+1,y+1.85)
        elif k=='table_vertical':
            mat=material('table_'+str(t),bg(t).crop((0,0,24,32)));table(x+.25,y,1.5,2,mat)
        elif k=='stool':
            for dx,dy in annotations['stoolOffsets'].get(str(t),[[1,1.5]]):stool(x+dx,y+dy)
        elif k in ['office_desk','office_desk_right']:counter(x,y+1,t,'office_counter')
        elif k=='carpet_chair':
            stool(x+1,y+1.5);box('chair_back',x+.75,y+1,.5,.125,base+.5,.6,mat_wood,mat_wood)
        elif k in ['stairs_up','stairs_down']:stairs(x,y,k=='stairs_up')
        elif k=='entrance_steps':
            paint(i,bg(t) if sid==16 else bg(7,sand));j=i+1
            if j<len(m['chunksBg']):paint(j,bg(m['chunksBg'][j]) if sid==16 else bg(7,sand))
        elif k=='statue':
            box('statue_plinth',x+.5,y+1,1,.5,base,.5,mat_base,mat_cap)
            face('statue_front',x+.5,y+1.51,1,1.5,base+.5,material('statue',bg(t)))
        elif k=='small_tree':tree_at(x+1,y+2,2.5)
        elif k=='fence':
            horizontal=sid==16 and t in [172,179,180,182]
            fence_at(x if horizontal else x+.75,y+(.75 if horizontal else 0),horizontal,t in [172,182] and sid==16)
        elif k=='instrument':
            table(x,y+1,1,1);box('instrument_tube',x-.5,y+.75,2.5,.25,base+1.25,.25,mat_cap,mat_cap,collision=False)
        elif family=='academy' and k=='wall_window' and t not in [121,145]:
            root=y+(4 if t in [120,144] else 2)
            face('full_window',x,root+.006,2,2,terrain(x,root-.5)+2.5,mat_window,True)
        if sid==16 and t==171:
            paint(i,sand)
            front=material('weather_box_front',bg(t).crop((0,0,16,24)))
            box('weather_box',x,y+.75,1,.5,.65,1.1,front,mat_cap,mat_wood)
            for dx in [0,.75]:box('weather_box_leg',x+dx,y+.75,.25,.5,0,.65,mat_wood,mat_wood)
        elif sid==16 and t in [111,141]:
            paint(i,sand)
            box('crop_soil',x,y,2,2,0,.125,material('crop_soil',sand),material('crop_soil',sand),collision=False)
            # Each native block shows two rows. Its exact leaf art remains distinct for seedlings.
            crop=bg(t).crop((0,0,32,16));alpha=crop.getchannel('A')
            for py in range(crop.height):
                for px in range(crop.width):
                    r,g,b,a=crop.getpixel((px,py));alpha.putpixel((px,py),255 if g>r*1.1 and g>b*1.2 else 0)
            crop.putalpha(alpha)
            for dy in [.6,1.6]:face('crop_row',x,y+dy,2,.65 if t==111 else .4,.125,material('crop_'+str(t),crop))
        elif sid==16 and t in [113,115,116,123]:
            paint(i,bg(8,sand));hedge=material('hedge_leaves_'+str(t),bg(t).crop((0,0,32,16)))
            box('hedge',x,y+.5,2,1.5,0,.65,hedge,hedge,hedge)
    if family=='home':
        for x,y,w,d in rules['homeLayouts'][str(sid)]['doors']:arch(x,y,w,d)
        for i,t in enumerate(m['chunksBg']):
            if t in [14,185]:
                x=i%cw*2;y=i//cw*2;face('home_window',x+.5,y+1.506,1,1.5,1.5,mat_window,True)
    for i,t in enumerate(m['chunksFg']):
        x=i%cw*2;y=i//cw*2
        context={'map':sid,'plane':'fg','block':t,'rect':[x*16,y*16,32,32],'recipe':'foreground'}
        if t in recipe.get('arch_foreground',[]) and y+3.5<indoor_end:arch(x,y+3.5,2)
        elif t in recipe.get('wide_arch_foreground',[]) and y+3.5<indoor_end:arch(x+1,y+3.5,2)
        elif t in recipe.get('tree_foreground',[]):
            clean.paste(sand,(i%cw*32,i//cw*32));tree_at(x+1,y+3)
        elif family=='academy' and t in [60,68]:
            face('full_window',x,y+4.006,2,2,base+2.5,mat_window,True)
        elif t in recipe.get('flowers_foreground',[]):
            box('flower_planter',x,y+.5,2,1,0,.5,mat_base,mat_cap)
            face('flowers_front',x,y+1.01,2,1,.5,material('flowers',tiles['fg'][t]))
        elif sid==16 and t in [34,36]:fence_at(x,y+2,True)
        elif sid==23 and t in [110,111,153,154]:paint(i,floor)
    if sid==23:
        for n,(px,py) in enumerate([(240,96),(208,128),(272,128),(208,192),(272,192),(208,256)]):
            context={'map':sid,'plane':'composite','rect':[px,py,32,64],'recipe':'native_lab_tank'}
            im=Image.open(OUT/'map_23.png').convert('RGBA').crop((px,py,px+32,py+64))
            # Original front illustration on a shallow volume; its glass/creature pixels remain intact.
            material_id=material('native_lab_tank_'+str(n),im)
            x=px/16;y=(py+64)/16
            box('lab_tank_base',x,y-1,2,1,0,.5,mat_base,mat_cap)
            for dx in [0,1.75]:box('lab_tank_side',x+dx,y-1,.25,1,.5,2.25,mat_base,mat_cap)
            face('lab_tank_front',x,y+.006,2,3,0,material_id)
    if sid==16:
        context={'map':16,'plane':'composite','rect':[480,448,64,96],'recipe':'town_fountain'}
        for gx in range(30,34,2):
            for gy in range(28,34,2):clean.paste(sand,(gx*16,gy*16))
        rim=material('fountain_rim',bg(177).crop((0,0,32,16)))
        water=material('fountain_water',bg(175).crop((12,16,32,32)))
        box('fountain_base',30,31,4,3,0,.5,rim,rim)
        box('fountain_water',30.25,31.25,3.5,2.5,.5,.125,water,water,collision=False)
        for x,y,w,d in [(30,31,4,.25),(30,33.75,4,.25),(30,31.25,.25,2.5),(33.75,31.25,.25,2.5)]:box('fountain_rim',x,y,w,d,.5,.5,rim,rim)
        statue=Image.new('RGBA',(64,32));statue.paste(tiles['fg'][173],(0,0));statue.paste(tiles['fg'][174],(32,0))
        face('fountain_centre',30.5,32.5,3,1.5,1,material('fountain_centre',statue))
        context={'map':16,'recipe':'reviewed_town_projection','annotation':'town_projection.json'}
        native=Image.open(OUT/'map_16.png').convert('RGBA')
        # Unseen backs use the same reviewed stone as the visible facade, not a one-pixel colour.
        backing=mat_brick
        roof_tile=tiles['fg'][63].crop((4,20,12,28))
        if roof_tile.getchannel('A').getextrema()!=(255,255):roof_tile=bg(152).crop((4,8,12,16))
        roof_texture=Image.new('RGBA',(64,64))
        for tx in range(0,64,8):
            for ty in range(0,64,8):roof_texture.paste(roof_tile,(tx,ty))
        roof_material=material('original_roof_stone',roof_texture)
        for house in town_projection['houses']:
            size=house['size'];box('house_core',house['x'],house['y'],size,size,0,2,backing,roof_material,backing,cutaway=True)
            if house['dome']:
                domes.append({'x':house['x']+size/2,'y':house['y']+size/2,'z':2,'width':size,'depth':size,'height':size*.4,'material':roof_material,'source':dict(context)})
                # A recessed dormer opening belongs to the curved roof, above the house wall.
                window=material('dome_window',bg(70).crop((16,16,32,32)))
                box('dome_window_frame',house['x']+1.4,house['y']+size-.4,1.2,.35,2,.8,window,roof_material,mat_brick,collision=False)
            else:box('house_flat_roof',house['x'],house['y'],size,size,2,.25,backing,roof_material,backing,cutaway=True)
        for solid in town_projection['cores']:
            box('building_core',solid['x'],solid['y'],solid['width'],solid['depth'],solid['z'],solid['height'],backing,backing,backing,cutaway=True)
        for slab in town_projection['platforms']:
            for dx in range(math.ceil(slab['width'])):
                for dy in range(math.ceil(slab['depth'])):
                    box('roof_platform',slab['x']+dx,slab['y']+dy,min(1,slab['width']-dx),min(1,slab['depth']-dy),slab['z'],slab['height'],mat_brick,material('terrace_top',bg(169).crop((0,0,16,16))),mat_brick,cutaway=True)
        for a in town_projection['facades']:
            context={'map':16,'plane':a['layer'],'rect':[a['u']*16,a['v']*16,16,16],'recipe':a['kind'],'annotation':'town_projection.json'}
            patch=(planes['fg'] if a['layer']=='fg' else native).crop((a['u']*16,a['v']*16,a['u']*16+16,a['v']*16+16))
            mat=material('projected_'+str(a['u'])+'_'+str(a['v']),patch,(1,4 if a['kind'] in ['column','wall_top_or_roof','foundation'] else 0))
            door=next((p for p in town_projection['portals'] if p['y']==a['y'] and p['x']<=a['x']<p['x']+p['width'] and p['floor']<=a['z']<p['floor']+2),None)
            if a['kind']=='roof_cap':face('roof_cap',a['x'],a['y']+.006,a['width'],1,a['z'],mat,True)
            elif door:
                mat=material('door_wood',patch,(1,6))
                face('academy_gate' if door['target']==17 else 'house_door',a['x'],a['y']+.006,a['width'],1,a['z'],mat,True)
            elif a['kind']=='column':
                box('town_pillar',a['x'],a['y']-a['depth'],a['width'],a['depth'],a['z'],1,mat,mat_cap,mat_brick,cutaway=True)
            else:box('town_wall',a['x'],a['y']-a['depth'],a['width'],a['depth'],a['z'],1,mat,mat_cap,mat_brick,cutaway=True)
            # Window fragments already occupy their annotated facade faces. No generic overlay.
        context={'map':16,'plane':'bg','blocks':[155,156],'recipe':'entrance_steps','annotation':'town_projection.json'}
        for n in range(8):
            # Decorative treads follow the continuous traversable ramp; no extra collider.
            box('entrance_tread',30,10+n*.25,4,.25,1-(n+1)*.125,.125,mat_base,mat_cap,collision=False)
    # One half-metre boundary strip replaces projected wall depth. Room space behind it stays usable.
    context={'map':sid,'recipe':'reviewed_room_boundary','annotation':'architecture_rules.json'}
    for x,y in annotations.get('wallJoints',{}).get(str(sid),[]):
        assert not any(b['kind']=='arch' and b['min']['x']<=x<b['min']['x']+b['size']['x'] and -b['min']['z']-b['size']['z']<=y<-b['min']['z'] for b in boxes),'Reviewed joint would obstruct a doorway'
        wall_half.add((round(x*2),round(y*2)))
        structural_cells.add((int(x),int(y)))
    for hx,hy in sorted(wall_half):
        for course in range(int(rules['wallHeightMetres'])):box('wall',hx*.5,hy*.5,.5,.5,course,1,mat_brick,mat_cap,cutaway=True)
    # Do not punch holes for unreachable event-bank records: physical door gaps come from source collision.
    # Original-cell navigation derives from actual half-cell fixtures. Source collision rows stay intact.
    blocked=[]
    for gy in range(m['height']):
        row=''
        for gx in range(m['width']):
            px=gx+.5;py=gy+.5;floor_y=terrain(px,py)
            clearance=rules.get('navigationClearanceMetres',.3)
            hit=any(b['collision'] and not b['kind'].startswith('stairs_') and b['min']['y']+b['size']['y']>floor_y+.2 and b['min']['y']<floor_y+1.7 and b['min']['x']-clearance<px<b['min']['x']+b['size']['x']+clearance and -b['min']['z']-b['size']['z']-clearance<py<-b['min']['z']+clearance for b in boxes)
            row+='8' if hit else '0'
        blocked.append(row)
    if sid in [19,20]:
        # The playable floor remains local zero. Outside land is one storey below it.
        # Flood the room footprint with doors temporarily closed, then include its wall strip.
        from verify_helpers import portal_hit
        seed=(17,21) if sid==19 else (15,16);inside={seed};queue=deque([seed])
        while queue:
            x,y=queue.popleft()
            for nx,ny in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)]:
                if not(0<=nx<m['width'] and 0<=ny<m['height']) or (nx,ny) in inside or blocked[ny][nx]=='8':continue
                if any(portal_hit(p,nx*16,ny*16-m['originY']) for p in m['portals']):continue
                inside.add((nx,ny));queue.append((nx,ny))
        # Include furniture/walls surrounded by the interior and only the adjacent doorway apron.
        footprint=inside|structural_cells
        for b in boxes:
            if not b['kind'].startswith(('tree','fence')):
                for gx in range(math.floor(b['min']['x']),math.ceil(b['min']['x']+b['size']['x'])):
                    for gy in range(math.floor(-b['min']['z']-b['size']['z']),math.ceil(-b['min']['z'])):footprint.add((gx,gy))
        footprint|={(x+dx,y+dy) for x,y in inside for dx,dy in [(0,1),(0,-1),(1,0),(-1,0)]}
        for hy in range(halfh):
            for hx in range(halfw):
                if (hx//2,hy//2) not in footprint:ground[hy*halfw+hx]=-6;ground_tiles[hy*halfw+hx]=3 if ground_tiles[hy*halfw+hx]==3 else 2
        for b in boxes:
            if b['kind'].startswith(('tree','fence')):b['min']['y']+=terrain(b['min']['x'], -b['min']['z'])
        for f in faces:
            if f['kind']=='tree_front':f['min']['y']+=terrain(f['min']['x']+1,-f['min']['z'])
    # One material per original 32px block, sampled in four-by-four half-cell pieces.
    # Keep every unclassified source pixel until a visual annotation explicitly relocates it.
    ground_materials=[]
    for gy in range(ch):
        for gx in range(cw):
            im=clean.crop((gx*32,gy*32,gx*32+32,gy*32+32));im.info['source']={'map':sid,'plane':'clean_bg','rect':[gx*32,gy*32,32,32]}
            ground_materials.append(material(f'floor_{gx}_{gy}',im))
    from input_manifest import save_image
    clean_path=OUT/f'clean_{sid}.png';atlas_path=OUT/f'materials_{sid}.png';save_image(clean,clean_path);save_image(atlas,atlas_path)
    all_maps.append({'id':sid,'halfWidth':halfw,'halfHeight':halfh,'ground':ground,'groundTiles':ground_tiles,'groundMaterials':ground_materials,'boxes':boxes,'faces':faces,'domes':domes,'rounds':rounds,'materials':materials,'blocked':blocked,'structuralCells':[y*m['width']+x for x,y in sorted(structural_cells)],'portalPlacements':town_projection['portals'] if sid==16 else [],'ramps':town_projection['ramps'] if sid==16 else []})
    counts={k:sum(b['kind']==k for b in boxes) for k in sorted({b['kind'] for b in boxes})}
    receipts.append({'scene':sid,'source_label':m['label'],'classifications':classified,'unmodified_ground_block_ids':sorted(unclassified),
        'box_counts':counts,'front_only_trees':sum(f['kind']=='tree_front' for f in faces),'complete_windows':sum(f['kind']=='full_window' for f in faces),'wall_courses':rules['wallHeightMetres'],'maximum_arch_height_above_floor':rules['archTopMetres'],'interior_section_height':rules['interiorCutHeightMetres'],
        'source_structural_cells':len(structural_cells),'exterior_foundation_cells':len(foundation_cells),'exterior_foundation_height':rules['exteriorFoundationMetres'] if sid==16 else 0,'independent_indoor_floor':sid!=16,'stair_risers':rules['stairRisers'],'maximum_stair_rise':rules['stairRiserMetres']*rules['stairRisers'],
        'projected_facade_cells':len(town_projection['facades']) if sid==16 else 0,'town_projection_sha256':sha(OUT/'town_projection.json') if sid==16 else None,
        'ground_half_cells':len(ground),'floor_subdivision_per_original_cell':4,'clean_sha256':sha(clean_path),'atlas_sha256':sha(atlas_path)})
from input_manifest import save_text
save_text(json.dumps({'maps':all_maps},ensure_ascii=False,separators=(',',':'))+'\n',OUT/'architecture.json')
(ROOT/'Evidence/architecture_source_02.json').write_text(json.dumps({'ok':True,'rules_sha256':sha(OUT/'architecture_rules.json'),'source_grids_sha256':sha(OUT/'maps.json'),'generator_sha256':sha(Path(__file__)),'maps':receipts,'scope':'Single half-metre indoor wall strips; 2m normal display, 2m door opening plus .5m arch, full 5m model retained. Academy full 1m foundation, continuous entrance ramp and four 2x2m pillars. Town houses use square modules with true ellipsoid roofs. Interior local floor is zero, linked by source automatic portals; three shallow treads indicate floor changes.'},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'maps':len(all_maps),'boxes':sum(len(m['boxes']) for m in all_maps),'faces':sum(len(m['faces']) for m in all_maps)}))
