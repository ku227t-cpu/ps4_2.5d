def portal_hit(p,x,y):
    if p['kind']=='axis_boundary':
        v=[x,y][p['axis']];limit=[p['x'],p['y']][p['axis']]
        return v<=limit if p['less'] else v>=limit
    if p['kind']=='exact':return x==p['x'] and y==p['y']
    return p['x']<=x<p['x']+p['width'] and p['y']<=y<p['y']+p['height']
