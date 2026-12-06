"""Conservative project input closure, separate from regenerated build outputs."""
import hashlib
from pathlib import Path, PureWindowsPath

ROOT = Path(__file__).resolve().parents[1]
GENERATED_OUTPUTS = {
    'Assets/Demo/Generated/DemoAssets.asset',
    'Assets/Demo/Generated/DemoAssets.asset.meta',
    'Assets/Demo/Scenes/Academy25D.unity',
    'Assets/Demo/Scenes/Academy25D.unity.meta',
    'ProjectSettings/EditorBuildSettings.asset',
}


def sha(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(4 * 1024 * 1024), b''):
            digest.update(block)
    return digest.hexdigest()


def project_path(name, root=ROOT):
    """Resolve a recorded relative resource without allowing an outside file or link."""
    root = Path(root).resolve()
    name = str(name).replace('\\', '/')
    if not name or Path(name).is_absolute() or PureWindowsPath(name).drive or '://' in name:
        raise ValueError('Resource path must be relative: ' + name)
    path = (root / name).resolve()
    if not path.is_relative_to(root):
        raise ValueError('Resource path leaves its root: ' + name)
    return path


def project_inputs(root=ROOT):
    root = Path(root).resolve()
    paths = []
    for folder in ('Assets', 'Packages', 'ProjectSettings', 'Tools', 'SourceData'):
        project_path(folder, root)
        for path in (root / folder).rglob('*'):
            if '__pycache__' in path.parts:
                continue
            project_path(path.relative_to(root), root)
            if path.is_file():
                paths.append(path)
    return {p.relative_to(root).as_posix(): sha(project_path(p.relative_to(root), root)) for p in sorted(paths)
            if p.relative_to(root).as_posix() not in GENERATED_OUTPUTS}


def generated_outputs(root=ROOT):
    return {name: sha(root / name) for name in sorted(GENERATED_OUTPUTS)
            if (root / name).is_file()}


def save_bytes(data, path):
    import os,tempfile
    path=Path(path)
    if path.exists() and path.read_bytes()==data:return
    staging=ROOT/'Evidence/generated_staging';staging.mkdir(parents=True,exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=staging,prefix=path.name+'.',suffix='.tmp',delete=False) as stream:
        temporary=Path(stream.name);stream.write(data)
    os.replace(temporary,path)


def save_text(text, path):
    save_bytes(text.encode('utf8'),path)


def save_image(image, path):
    import io
    buffer=io.BytesIO();image.save(buffer,format='PNG');save_bytes(buffer.getvalue(),path)


def differences(before, after):
    return sorted(name for name in before.keys() | after.keys()
                  if before.get(name) != after.get(name))
