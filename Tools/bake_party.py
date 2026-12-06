"""Validate source-addressed actor caches serially; preserve every previous bake."""
import argparse,json,subprocess,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--prefix',default='bake_verified29');p.add_argument('--unity',help='Installed Unity executable; otherwise use UNITY_EDITOR');a=p.parse_args()
for actor in ['alys','chaz','rika','rune','demi','headmaster','resident']:
    attempt=1;label=f'{a.prefix}_{actor}_{attempt:02d}'
    while (ROOT/'Evidence'/label).exists():
        attempt+=1;label=f'{a.prefix}_{actor}_{attempt:02d}'
    print('VERIFY/BAKE '+actor,flush=True)
    command=[sys.executable,'-B','-X','utf8',str(ROOT/'Tools/run_unity.py'),label,'--method','BuildDemo.BakeActor','--actor',actor]
    if a.unity:command+=['--unity',a.unity]
    subprocess.run(command,cwd=ROOT,check=True)
    result=json.loads((ROOT/'Evidence'/label/'actor.json').read_text())
    assert result['ok'] and result['sourceFingerprint'] and result['outputsFingerprint']
