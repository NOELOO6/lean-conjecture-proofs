"""Package checked imports and balance the independent lower-sieve arithmetic files."""
import argparse
import json
import math
import os
from pathlib import Path
import re
import statistics
import tarfile
import time
import subprocess


def package(directories, names, generated, destination):
    seen = set()
    with tarfile.open(destination, 'w:gz', compresslevel=2) as archive:
        def add(path):
            if path.name not in seen:
                archive.add(path, arcname=path.name, recursive=False)
                seen.add(path.name)
        for module in names:
            if not re.fullmatch(r'[A-Za-z0-9_]+', module):
                raise ValueError(f'Unexpected module name {module!r}')
            folder = next((p for p in directories if (p/(module+'.olean')).is_file()), None)
            if folder is None:
                raise FileNotFoundError(module)
            for suffix in ['.olean', '.olean.private', '.olean.server', '.ir']:
                path = folder / (module + suffix)
                if path.is_file():
                    add(path)
        for path in generated:
            add(path)
    print(f'Packaged {len(seen)} files in {destination.stat().st_size} bytes', flush=True)


def generate_plan(ns, label, work):
    modules=Path(f'{ns}-{label}-checks.txt').read_text().split()
    if not modules: raise ValueError(f'Empty {label} family')
    # All pilots certify genuine theorem files. Distribute their interfaces to avoid rechecking.
    sample={0,len(modules)//4,len(modules)//2,3*len(modules)//4,len(modules)-1}
    if ns=="SharedLower16" and label=="Grid":
        index={m:i for i,m in enumerate(modules)}
        sample.update(index[ns+label+"Part"+str(j)] for j in (244736,244800,244864,244928))
    if ns=="SharedLower14" and label=="Grid":
        index={m:i for i,m in enumerate(modules)}
        sample.update(index[ns+label+"Part"+str(j)] for j in (5632,5696,5760,5824))
    times=[]
    for i in sorted(sample):
        begin=time.monotonic()
        subprocess.run(['python3','check_narrow_module.py',modules[i]],check=True)
        secs=time.monotonic()-begin
        times.append(secs);print(f'{modules[i]} checked in {secs:.3f}s',flush=True)
    remaining=len(modules)-len(sample)
    duration=max(max(times)*0.75,statistics.median(times))*1.6
    parts=min(192,max(1,math.ceil(remaining*duration/(110*60))))
    parts=min(parts,len(modules))
    plan={'family':label,'modules':len(modules),'samples':dict(zip([modules[i] for i in sorted(sample)],times)),
          'shards':parts}
    (work / f'{label}-plan.json').write_text(json.dumps(plan,indent=2)+'\n')
    output=os.environ.get('GITHUB_OUTPUT')
    if output:
        with open(output,'a') as f:
            f.write('matrix='+json.dumps(list(range(parts)))+'\n')
            f.write(f'nparts={parts}\n')
    return [p for i in sorted(sample) for p in (Path(modules[i]+'.olean'),*Path('.').glob(modules[i]+'Slice*.olean'))]


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('label',choices=['Leaf','Rank','Grid','Gap'])
    parser.add_argument('work',type=Path)
    parser.add_argument('--ns',default='SharedLower16')
    parser.add_argument('--dirs',default='.')
    args=parser.parse_args()
    ns,label,work=args.ns,args.label,args.work.resolve()
    work.mkdir(parents=True,exist_ok=True)
    samples=generate_plan(ns,label,work)
    names=(work/(label+'-modules.txt')).read_text().split()
    generated=[*Path('.').glob(ns+label+'*.lean'),*Path('.').glob(ns+'-'+label+'-*.txt'),*samples]
    package([Path(p) for p in args.dirs.split(':')],names,generated,work/(label+'-inputs.tgz'))
