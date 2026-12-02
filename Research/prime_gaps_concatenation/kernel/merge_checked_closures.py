"""Merge hosted Lean closures in one sequential pass per compressed archive."""
import hashlib
import sys
import tarfile
from pathlib import Path

def merge(target, archives, temp_inputs=None):
    target.mkdir(exist_ok=True)
    seen = {}
    for archive in archives:
        remote = None
        if archive.name=='lower16.tgz' and not archive.exists() and temp_inputs is not None:
            from fetch_lower import fetch
            remote = fetch(archive)
        found = {}
        expected = None
        with (remote if remote is not None else archive.open("rb")) as stream, tarfile.open(fileobj=stream, mode="r|gz") as tar:
            for item in tar:
                name = item.name
                if not item.isfile() or name != Path(name).name:
                    raise ValueError(f"Unexpected archive member {name}")
                with tar.extractfile(item) as source:
                    if name == archive.stem + ".sha256":
                        if expected is not None:
                            raise ValueError("Duplicate hash manifest")
                        expected = {}
                        for line in source:
                            digest, key = line.decode().split()
                            if key in expected:
                                raise ValueError(f"Duplicate digest for {key}")
                            expected[key] = digest
                        continue
                    if not name.endswith((".olean", ".olean.private", ".olean.server", ".ir")) or name in found:
                        raise ValueError(f"Unexpected or duplicate module {name}")
                    digest = hashlib.sha256()
                    if name in seen:
                        for data in iter(lambda: source.read(1<<20), b""):
                            digest.update(data)
                        if seen[name][0] != digest.hexdigest():
                            raise ValueError(f"Incompatible {name} in {seen[name][1]} and {archive.name}")
                    else:
                        with (target / name).open("xb") as output:
                            for data in iter(lambda: source.read(1<<20), b""):
                                digest.update(data)
                                output.write(data)
                        seen[name] = (digest.hexdigest(), archive.name)
                    found[name] = digest.hexdigest()
        if not found or found != expected:
            raise ValueError(f"Module hash manifest mismatch in {archive}")
        if temp_inputs is not None:
            if archive.resolve().parent != temp_inputs or not archive.name.endswith('.tgz'):
                raise ValueError("Archive outside temporary runner inputs")
            if remote is None: archive.unlink()
        print(f"{archive.name}: {len(found)} checked entries, {len(seen)} distinct", flush=True)

if __name__ == "__main__":
    import os
    temp_inputs = None
    if os.environ.get('RELEASE_RUNNER_INPUTS') == '1':
        if os.environ.get('GITHUB_ACTIONS') != 'true':
            raise RuntimeError('Releasing inputs is limited to a temporary Actions workspace')
        temp_inputs = Path(os.environ['RUNNER_TEMP']).resolve() / 'inputs'
    merge(Path(sys.argv[1]), map(Path, sys.argv[2:]), temp_inputs)
