"""Reconstruct one numerical build stage from the self-contained source bundle."""
import hashlib
import json
from pathlib import Path
import sys

def restore(root,revision,directory):
    entries=json.loads((root/'sources.json').read_text())[revision]
    directory.mkdir(parents=True,exist_ok=False)
    for name,(src,digest) in entries.items():
        data=(root/src).read_bytes()
        header=b'blob '+str(len(data)).encode()+b'\0'
        if hashlib.sha1(header+data).hexdigest()!=digest:
            raise ValueError(f'Changed source {src} at revision {revision}')
        destination=directory/name
        destination.parent.mkdir(exist_ok=True,parents=True)
        destination.write_bytes(data)

if __name__=='__main__':
    restore(Path(__file__).resolve().parent,sys.argv[1],Path(sys.argv[2]))
