"""Verify original dialogue content, panels and copied/cropped assets for this slice."""
import hashlib,json
from pathlib import Path
from input_manifest import project_path
from PIL import Image

ROOT=Path(__file__).resolve().parents[1];SOURCE=project_path('SourceData/PSIV', ROOT)
def read(p):return json.loads(p.read_text('utf-8'))
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
proof=read(ROOT/'Evidence/academy_story_sources.json');data=read(ROOT/'Assets/Demo/Source/academy_story.json')
assert sha(ROOT/'Assets/Demo/Source/academy_story.json')==proof['story_sha256']
for name,digest in proof['sources'].items():assert sha(project_path(name, SOURCE))==digest,name
records={}
for name in ['dialogue','school_dialogue','map_dialogue']:records.update(read(SOURCE/f'content/{name}.json').get('records',{}))
for record in data['records']:
    original=records[record['sourceRecord']]['text'].replace('\n','').replace('\f','')
    exported=''.join(p['text'].replace('\n','') for p in record['pages'])
    assert original==exported,record['id']
    assert all(len(line)<=16 for p in record['pages'] for line in p['text'].split('\n'))
for asset in proof['assets']:
    source=project_path(asset['source']);target=project_path(asset['output'])
    assert sha(source)==asset['source_sha256'] and sha(target)==asset['sha256']
    if asset['crop']:
        x,y,w,h=asset['crop'];expected=Image.open(source).crop((x,y,x+w,y+h));actual=Image.open(target)
        assert expected.mode==actual.mode and expected.tobytes()==actual.tobytes()
    else:assert source.read_bytes()==target.read_bytes()
assert {p['id'] for p in data['panels']}==set(range(10))
assert [e['id'] for e in data['boss']]==[9,12,9] and [e['hp'] for e in data['boss']]==[16,300,16]
result={'ok':True,'records':len(data['records']),'pages':sum(len(r['pages']) for r in data['records']),'panels':10,'assets':len(proof['assets']),'story_sha256':proof['story_sha256'],'scope':'Original CN text, original panel PNG bytes, exact existing HD portrait crops and source boss formation. Runtime and visual acceptance are separate.'}
(ROOT/'Evidence/academy_story_checks.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8');print(json.dumps(result))
