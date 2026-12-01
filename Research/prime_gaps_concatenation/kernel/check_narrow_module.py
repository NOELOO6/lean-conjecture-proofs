"""Recheck a high-memory theorem in smaller files while keeping its exported interval statement."""
from pathlib import Path
import re
import subprocess as sp
import sys
import tempfile

def compile_one(module):
    with tempfile.TemporaryFile(mode='w+') as log:
        proc=sp.run(['lean','-j1','-M','11500','-s','65536','-o',module+'.olean',module+'.lean'],stdout=log,stderr=sp.STDOUT)
        log.seek(0)
        tail=log.read()[-1800:]
    if tail:print(tail,flush=True)
    return proc.returncode,tail

def verify(module):
    code,reason=compile_one(module)
    if not code:return
    if not ('memory_exception' in reason or 'excessive memory' in reason or code==-9):
        raise SystemExit(code if code>0 else 1)
    original=Path(module+'.lean')
    lines=original.read_text().splitlines()
    atoms=[s for s in lines if s.startswith('theorem ') and ':= batchCheck_ok' in s]
    if len(atoms)<2:raise RuntimeError('One decision exceeded the available memory in '+module)
    body=next(i for i,s in enumerate(lines) if s.startswith('theorem '))
    intro=lines[:body]
    end=next(s for s in lines if s.startswith('end '))
    def split(group,tag):
        helper=module+'Slice'+tag
        Path(helper+'.lean').write_text('\n'.join([*intro,*group,end])+'\n')
        code,log=compile_one(helper)
        if not code:return [helper]
        if len(group)<=1 or not ('memory_exception' in log or 'excessive memory' in log or code==-9):
            raise RuntimeError(f'{helper} failed: {log[-300:]}')
        cut=len(group)//2
        return split(group[:cut],tag+'L')+split(group[cut:],tag+'R')
    children=[]
    for i in range(0,len(atoms),8):children+=split(atoms[i:i+8],str(i))
    other=[s for s in lines[body:] if s not in set(atoms)]
    repl='\n'.join(['import '+m for m in children]+intro+other)+'\n'
    original.write_text(repl)
    code,_=compile_one(module)
    if code:raise RuntimeError('Failed final join in '+module)
    print(f'{module} checked with {len(children)} bounded helpers',flush=True)

if __name__=='__main__':verify(sys.argv[1])
