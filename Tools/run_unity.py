"""Run only this project's owned Unity/Player process with a bounded lifetime."""
import argparse,json,subprocess,time,hashlib,os
from pathlib import Path
from input_manifest import project_inputs, generated_outputs, differences
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('label');p.add_argument('--method');p.add_argument('--actor');p.add_argument('--player',action='store_true');p.add_argument('--story',action='store_true');p.add_argument('--homes',action='store_true');p.add_argument('--route',choices=['guards','journey','mile','to-zema','zema','return']);p.add_argument('--resume');p.add_argument('--quit-check',action='store_true');p.add_argument('--build-folder',default='PSIV25D');p.add_argument('--unity',default=os.environ.get('UNITY_EDITOR'),help='Installed Unity executable; alternatively set UNITY_EDITOR. Not needed for --player.');a=p.parse_args()
assert Path(a.build_folder).name==a.build_folder and '..' not in a.build_folder
assert Path(a.label).name==a.label and '..' not in a.label
if not a.player:
    if not a.method:p.error('Specify --method for an Editor run, or use --player')
    if not a.unity:p.error('Specify --unity or set UNITY_EDITOR to your installed Unity executable')
    unity=Path(a.unity).expanduser().resolve()
    if not unity.is_file():p.error('Unity executable does not exist: '+str(unity))
if a.method=='BuildDemo.Build':assert not (ROOT/'Builds'/a.build_folder).exists(),'Use a new build folder; preserve existing binaries'

def binary_manifest():
    folder=ROOT/'Builds'/a.build_folder
    return {str(path.relative_to(ROOT)):hashlib.sha256(path.read_bytes()).hexdigest() for path in sorted(folder.rglob('*')) if path.is_file()}

out=ROOT/'Evidence'/a.label;out.mkdir(parents=True,exist_ok=False)
if a.method in ['BuildDemo.Build','BuildDemo.PrepareBuild']:subprocess.run([__import__('sys').executable,'-B','-X','utf8',str(ROOT/'Tools/reconstruct_scene.py'),'audit','--evidence',str(out/'reconstruction_audit')],cwd=ROOT,check=True)
if a.player:
    cmd=[str(ROOT/'Builds'/a.build_folder/'PSIV25D.exe'),'-force-d3d11','-screen-width','1600','-screen-height','900','-screen-fullscreen','0','--story-check' if a.story else '--homes-check' if a.homes else '--demo-check','--evidence',str(out),'-logFile',str(out/'player.log')]
    if a.quit_check:cmd+=['--quit-check']
    if a.route:cmd+=['--check-route',a.route]
    if a.resume:
        resume=Path(a.resume);resume=(resume if resume.is_absolute() else ROOT/resume).resolve();assert resume.is_relative_to(ROOT/'Evidence') and resume.is_file()
        cmd+=['--resume-journey',str(resume)]
else:
    cmd=[str(unity),'-batchmode','-force-d3d11','-projectPath',str(ROOT),'-executeMethod',a.method,'-logFile',str(out/'editor.log'),'--evidence',str(out)]
    if a.actor:cmd+=['--actor',a.actor]
    cmd+=['--build-folder',a.build_folder]
bound=project_inputs()
resume_input={'file':str(resume),'sha256':hashlib.sha256(resume.read_bytes()).hexdigest()} if a.resume else None
before_outputs=generated_outputs()
binaries=binary_manifest() if a.player else {}
start=time.monotonic();proc=subprocess.Popen(cmd,cwd=ROOT,creationflags=subprocess.CREATE_NO_WINDOW)
timeout=False
while proc.poll() is None:
    if time.monotonic()-start>285:
        timeout=True;proc.kill();proc.wait();break
    time.sleep(.2)
process_seconds=round(time.monotonic()-start,3)
after=project_inputs();changed=differences(bound,after)
if a.resume and hashlib.sha256(resume.read_bytes()).hexdigest()!=resume_input['sha256']:changed.append(str(resume))
outputs=generated_outputs();changed_outputs=differences(before_outputs,outputs) if a.player else []
finished_binaries=binary_manifest();changed_binaries=[name for name in set(binaries)|set(finished_binaries) if binaries.get(name)!=finished_binaries.get(name)] if a.player else []
data={'pid':proc.pid,'exit':proc.returncode,'seconds':process_seconds,'recording_seconds':round(time.monotonic()-start-process_seconds,3),'timeout':timeout,'command':cmd,'normal_rate':True,'changed_inputs':changed,'inputs':bound,'generated_outputs':outputs,'changed_outputs':changed_outputs,'input_policy':'All files in Assets (including meta and derived actors), Packages, ProjectSettings and Tools; explicitly regenerated build outputs recorded separately.','binary_inputs':binaries if a.player else finished_binaries,'changed_binaries':sorted(changed_binaries)}
preparation=a.method in ['BuildDemo.PrepareBuild','BuildDemo.Configure','BuildDemo.BakeActor','CharacterReview.BuildRepairs']
data['resume_input']=resume_input
if preparation:data['prepared_inputs']=after
(out/'engine.json').write_text(json.dumps(data,indent=2),encoding='utf-8');print(json.dumps({k:v for k,v in data.items() if k not in ['inputs','prepared_inputs','generated_outputs','binary_inputs']}))
raise SystemExit(1 if timeout or proc.returncode or (changed and not preparation) or changed_binaries or changed_outputs else 0)
