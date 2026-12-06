"""Small source-path check; uses temporary fixtures and never starts Unity."""
import importlib.util
import json
import os
import re
from pathlib import Path
import shutil
import tempfile

TOOLS=Path(__file__).resolve().parent


def check_tool_references(root=TOOLS.parent):
    tools=root/'Tools'
    consumers=[root/'README.md',*tools.glob('*.py'),*(root/'Assets/Demo').rglob('*.cs')]
    for consumer in consumers:
        for name in re.findall(r'Tools[/\\]([A-Za-z_0-9]+\.py)',consumer.read_text(encoding='utf-8-sig')):
            assert (tools/name).is_file(),f'{consumer.relative_to(root)} requires missing Tools/{name}'


def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    return module


def rejected(action):
    try:
        action()
    except ValueError:
        return
    raise AssertionError('Outside resource was accepted')


def check(root):
    (root/'Tools').mkdir(parents=True)
    for name in ('input_manifest.py','reconstruct_scene.py','build_architecture.py','reconstruction_materials.py','verify_hd_materials.py'):
        shutil.copyfile(TOOLS/name,root/'Tools'/name)
    manifest=load('fixture_manifest',root/'Tools/input_manifest.py')
    assert manifest.ROOT==root.resolve()
    (root/'README.md').write_text('',encoding='utf8')
    (root/'Tools'/'consumer.py').write_text("required='Tools/annotate_town.py'",encoding='utf8')
    try:
        check_tool_references(root)
    except AssertionError as error:
        assert 'annotate_town.py' in str(error)
    else:
        raise AssertionError('Missing annotation script was not detected')
    (root/'Tools/annotate_town.py').write_text('# fixture',encoding='utf8')
    check_tool_references(root)
    source=root/'Assets/Demo/Source';source.mkdir(parents=True)
    for name in ('architecture_rules.json','spatial_annotations.json','town_projection.json','tree.png'):
        (source/name).write_bytes(b'fixture')
    (source/'maps.json').write_text(json.dumps({'maps':[{'id':16}]}),encoding='utf8')
    for sid in (16,17,19,21,23,24):
        (source/f'map_{sid}.png').write_bytes(b'fixture image')
    upstream=root/'SourceData/PSIV';(upstream/'content/assets/layers').mkdir(parents=True)
    (upstream/'content/assets/layers/one.png').write_bytes(b'original fixture')
    catalog={'scenes':{str(sid):{'layers':[{'texture':'res://content/assets/layers/one.png'}]} for sid in (16,17,19,21,24)}}
    catalog_path=upstream/'content/scenes.json';catalog_path.write_text(json.dumps(catalog),encoding='utf8')
    (root/'Evidence').mkdir();(root/'Evidence/original_grids.json').write_text('{}',encoding='utf8')

    assert manifest.project_path('SourceData/PSIV/content/scenes.json')==catalog_path
    assert 'SourceData/PSIV/content/scenes.json' in manifest.project_inputs()
    rejected(lambda:manifest.project_path('../outside.png'))
    rejected(lambda:manifest.project_path(str(root.parent/'outside.png')))
    rejected(lambda:manifest.project_path(chr(90)+':/outside.png'))
    rejected(lambda:manifest.project_path('https://example.invalid/image.png'))

    reconstruction=load('fixture_reconstruction',root/'Tools/reconstruct_scene.py')
    inputs=reconstruction.inputs()
    assert 'SourceData/PSIV/content/scenes.json' in inputs
    assert 'SourceData/PSIV/content/assets/layers/one.png' in inputs
    assert all(not Path(name).is_absolute() and not name.startswith('../') for name in inputs)
    catalog['scenes']['16']['layers'][0]['texture']='res://../../../outside.png'
    catalog_path.write_text(json.dumps(catalog),encoding='utf8')
    rejected(reconstruction.inputs)


if __name__=='__main__':
    check_tool_references()
    for path in TOOLS.glob('*.py'):
        compile(path.read_text(encoding='utf-8-sig'),str(path),'exec')
    old_cwd=Path.cwd()
    with tempfile.TemporaryDirectory(prefix='psiv_portable_') as folder:
        try:
            os.chdir(folder)
            check(Path(folder)/'first clone')
            check(Path(folder)/'另一目录'/'second clone')
        finally:
            os.chdir(old_cwd)
    print('PASS: tool references, Python syntax, two relocated roots, SourceData binding and outside-resource rejection; no engine run')
