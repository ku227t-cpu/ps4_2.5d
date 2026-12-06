"""Reviewed room envelopes and town module placement from native source images."""
import json,math
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'Assets/Demo/Source'
def room(x,y,w,d,door):
    return {'walls':[[x,y,w,False],[x,y,d,True],[x+w-.5,y,d,True],[x,y+d-.5,w,False]],'doors':[[door,y+d-.5,2,.5]] if door is not None else [],'floorRects':[[int(x),int(y)-1,int(w)+1,math.ceil(d)+1]]}
homes={31:room(20.5,27.5,23,12.5,31),32:room(26.5,27.5,11,10.5,33),33:room(26.5,23.5,11,14.5,33),34:room(24.5,27.5,15,12.5,33),38:room(20.5,27.5,23,12.5,31),41:room(26.5,29.5,11,10.5,None)}
homes[35]={'walls':[[16.5,25.5,31,False],[16.5,25.5,20,True],[47,25.5,12,True],[27,37.5,20.5,False],[27,37.5,8,True],[16.5,45.5,11,False],[26.5,25.5,8,True],[37,25.5,8,True],[26.5,33.5,21,False]],'doors':[[21,45.5,2,.5],[32,33.5,2,.5],[42,33.5,2,.5]],'floorRects':[[16,24,32,14],[16,38,12,8]]}
homes[37]={'walls':[[26.5,23.5,11,False],[26.5,23.5,6,True],[37,23.5,6,True],[18.5,29.5,27,False],[18.5,29.5,10,True],[45,29.5,10,True],[18.5,39.5,27,False],[34.5,29.5,5,True]],'doors':[[30,29.5,2,.5],[31,39.5,2,.5]],'floorRects':[[26,22,12,8],[18,28,28,12]]}
homes[39]=room(22.5,25.5,25,14.5,33)
homes[39]['walls'] += [[31,25.5,8,True],[36.5,25.5,8,True],[22.5,33.5,9,False],[36.5,33.5,11,False]]
homes[39]['doors'] += [[26,33.5,2,.5],[40,33.5,2,.5]]
homes[40]={'walls':[[26.5,21.5,11,False],[26.5,21.5,8,True],[37,21.5,8,True],[18.5,29.5,27,False],[18.5,29.5,10,True],[45,29.5,10,True],[18.5,39.5,27,False]],'doors':[[30,29.5,2,.5],[31,39.5,2,.5]],'floorRects':[[26,20,12,10],[18,28,28,12]]}
homes[42]={'walls':[[20.5,23.5,11,False],[20.5,23.5,16,True],[31,23.5,8,True],[31,31.5,10.5,False],[41,31.5,8,True],[20.5,39.5,21,False]],'doors':[[27,39.5,2,.5]],'floorRects':[[20,22,12,10],[20,30,22,10]]}
# Missing local plain wall tiles use the explicitly shared home-atlas wall in the compiler.
# The native basement has a dark floor palette and a staircase, not an exterior doorway.
homes[41]['baseFloorBlock']=8;homes[41]['baseWallBlock']=10
result={'schema':'psiv.extension-reviewed.v1','review':'Native map PNGs and block coordinates reviewed by Root, 2026-11-11. Dimensions use the existing half-metre room rules; source grids and portal coordinates are unchanged.','homeLayouts':{str(k):v for k,v in homes.items()},'homes':[31,32,33,34,35,37,38,39,40,41,42]}
(OUT/'extension_rules.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
# [x,frontY,size,dome]: each roof module retains a square 4m footprint; source projected strips are removed separately.
towns={
 '29':{'modules':[[30,24,4,True],[34,24,4,True],[42,24,4,True],[32,30,4,True],[32,34,4,True],[40,34,4,True],[36,40,4,True],[40,42,4,True],[36,44,4,True]],'erase':[[30,18,8,6],[42,18,4,6],[32,26,4,8],[40,28,4,6],[36,36,8,8]],'doors':[[32,24,31],[44,24,32],[34,34,33],[42,34,34],[38,44,35]],'fenceHorizontal':[48,49,50,53,56,140,143,147],'fenceVertical':[51,52,54,59,61,148],'hedges':[113,116,123],'crops':[141],'rockBoundary':False},
 '36':{'modules':[[40,24,4,False],[44,24,4,False],[22,32,4,True],[26,30,4,True],[26,32,4,False],[34,32,4,True],[38,32,2,False],[20,44,4,True],[24,44,2,False],[38,40,4,True],[38,44,4,True],[42,44,4,True]],'erase':[[40,18,8,6],[22,26,8,6],[34,26,6,6],[20,38,6,6],[38,36,8,8]],'doors':[[44,24,37],[26,32,38],[36,32,39],[22,44,40],[42,44,42]],'fenceHorizontal':[],'fenceVertical':[],'hedges':[116,123],'crops':[111],'rockBoundary':True}}
(OUT/'towns_projection.json').write_text(json.dumps({'review':'Authored against original_29/original_36 native layouts. FrontY includes the source wall foot; ordinary 4x4m ellipsoid modules retain house grouping.','towns':towns},indent=2)+'\n',encoding='utf8')
print('Reviewed two towns and eleven room envelopes')
