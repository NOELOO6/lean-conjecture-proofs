"""Pack interface closures with byte hashes for a subsequent common-root replay."""
from pathlib import Path
import hashlib
import re
import sys
import tarfile
base,names,out=map(Path,sys.argv[1:4])
files=[]
for module in names.read_text().split():
    if not re.fullmatch('[A-Za-z0-9_]+',module):raise ValueError(module)
    olean=base/(module+'.olean')
    if not olean.is_file():raise FileNotFoundError(olean)
    files.extend(p for suffix in ('.olean','.olean.private','.olean.server','.ir')
                 if (p:=base/(module+suffix)).is_file())
manifest=out.with_suffix('.sha256')
with manifest.open('w') as stream,tarfile.open(out,'w:gz',compresslevel=2) as archive:
    for source in files:
        with source.open('rb') as src:sha=hashlib.file_digest(src,'sha256').hexdigest()
        stream.write(f'{sha}  {source.name}\n')
        archive.add(source,arcname=source.name,recursive=False)
    stream.flush()
    archive.add(manifest,arcname=manifest.name)
print(f'{len(files)} verified interface files, {out.stat().st_size} compressed bytes')
