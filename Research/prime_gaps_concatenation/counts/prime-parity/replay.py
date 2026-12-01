"""Rebuild the pilot and selected actual ten-to-the-fifteenth divisor sums from sources."""
from pathlib import Path
import hashlib,json,os,subprocess as sp,sys,tempfile
from restore_sources import restore
root=Path(__file__).resolve().parent
repo=Path(sp.check_output(['git','-C',str(root),'rev-parse','--show-toplevel'],text=True).strip())
with tempfile.TemporaryDirectory() as temp:
    build=Path(temp)/'kernel'
    restore(root,'divisor-parity',build)
    env=dict(os.environ)
    env['LEAN_PATH']=str(build)+os.pathsep+os.pathsep.join(str((repo/p).resolve()) for p in env['LEAN_PATH'].split(os.pathsep))
    def run(*cmd):sp.run(cmd,cwd=build,env=env,check=True)
    run('g++','-O3','-Wall','-Wextra','-std=c++20','parity_group_hints.cpp','-o','parity-hints')
    for exponent in [5,15]:
        run('./parity-hints',str(10**exponent-1),f'hints{exponent}.txt')
        run(sys.executable,'render_parity_ledger.py',str(exponent),f'hints{exponent}.txt','.')
    run(sys.executable,'render_power_columns.py','5')
    targets=['DivisorParity5End',*root.joinpath('verified-high-samples.txt').read_text().splitlines()]
    modules=sp.check_output([sys.executable,'parity_source_order.py',*targets],cwd=build,text=True).splitlines()
    hashes=json.loads((root/'verified-lean-sha256.json').read_text())
    for name in modules:
        if hashlib.sha256((build/(name+'.lean')).read_bytes()).hexdigest()!=hashes[name]:
            raise ValueError(f'Unexpected Lean source for {name}')
        print(f'Checking {name}',flush=True)
        run('lean','-j1','-M','5000','-s','65536','-o',name+'.olean',name+'.lean')
