"""Restore selected Lean modules from the exact hosted sieve checks, one archive at a time."""
from fnmatch import fnmatchcase
from pathlib import Path
import json, hashlib, time
import shutil
import subprocess
import sys
import tarfile
import tempfile
import zipfile


def modules_from_tar(stream, destination):
    """Only proof modules, source and join manifests are needed by the parent audit."""
    kept = 0
    with tarfile.open(fileobj=stream, mode='r|gz') as tar:
        for member in tar:
            name = member.name.removeprefix('./')
            if not member.isfile() or Path(name).name != name:
                continue
            if not (name.endswith(('.lean', '.olean', '.olean.server', '.olean.private', '.ir')) or
                    name.startswith('LedgerMath15-') and name.endswith('.txt')):
                continue
            out = destination/name
            with tar.extractfile(member) as source, out.open('wb') as target:
                shutil.copyfileobj(source, target, 1 << 20)
            kept += 1
    return kept


def restore(repo, run, wanted, destination):
    api = ['gh', 'api']
    endpoint = f'repos/{repo}/actions'
    pages = json.loads(subprocess.check_output([*api, '--paginate', '--slurp',
        f'{endpoint}/runs/{run}/artifacts?per_page=100']))
    assets = [a for page in pages for a in page['artifacts'] if not a['expired']]
    chosen = []
    for pattern, expected in wanted:
        matches = [a for a in assets if fnmatchcase(a['name'], pattern)]
        if len(matches) != expected:
            raise RuntimeError(f'Run {run}, pattern {pattern}: expected {expected} verified artifacts, found {len(matches)}')
        chosen.extend(matches)
    for artifact in chosen:
        with tempfile.TemporaryFile() as temp:
            for attempt in range(4):
                temp.seek(0)
                temp.truncate()
                response = subprocess.run([*api, f'{endpoint}/artifacts/{artifact["id"]}/zip'], stdout=temp)
                temp.seek(0)
                digest = 'sha256:'+hashlib.file_digest(temp, 'sha256').hexdigest()
                if response.returncode == 0 and digest == artifact['digest']:
                    break
                time.sleep(2**attempt)
            else:
                raise RuntimeError("Could not verify the archive for " + artifact["name"])
            temp.seek(0)
            with zipfile.ZipFile(temp) as archive:
                files = [p for p in archive.infolist() if p.filename.endswith('.tgz')]
                if len(files) != 1:
                    raise RuntimeError(f'Expected a single archive in {artifact["name"]}')
                with archive.open(files[0]) as src:
                    kept = modules_from_tar(src, destination)
        if not kept:
            raise RuntimeError(f'No proof modules in {artifact["name"]}')
        print(f'{run} {artifact["name"]} {kept} modules or sources', flush=True)


if __name__ == '__main__':
    repo, manifest = sys.argv[1:]
    for run, wanted in json.loads(Path(manifest).read_text()):
        restore(repo, run, wanted, Path.cwd())
