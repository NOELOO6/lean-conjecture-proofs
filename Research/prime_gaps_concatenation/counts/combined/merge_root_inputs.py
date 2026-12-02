"""Combine certified dependency closures only when common compiled interfaces have the same digest."""
from pathlib import Path
import hashlib,shutil,sys,tarfile

dest=Path(sys.argv[1]);dest.mkdir(parents=True,exist_ok=True)
seen={}
for arg in sys.argv[2:]:
    path=Path(arg)
    with tarfile.open(path,'r:gz') as archive:
        manifest=archive.extractfile(path.stem+'.sha256')
        if manifest is None:raise ValueError(path)
        entries=[line.decode().strip().split() for line in manifest]
        for digest,name in entries:
            if Path(name).name!=name:raise ValueError(name)
            if name in seen:
                if seen[name][0]!=digest:
                    raise ValueError(f'Incompatible {name} in {seen[name][1]} and {path.name}.')
                continue
            dst=dest/name
            with archive.extractfile(name) as src, dst.open('wb') as out:
                shutil.copyfileobj(src,out)
            with dst.open('rb') as src:actual=hashlib.file_digest(src,'sha256').hexdigest()
            if actual!=digest:raise ValueError(f'Hash mismatch for {name} in {path.name}')
            seen[name]=(digest,path.name)
    print(f'{path.name}: {len(entries)} checked entries, {len(seen)} distinct so far.',flush=True)
