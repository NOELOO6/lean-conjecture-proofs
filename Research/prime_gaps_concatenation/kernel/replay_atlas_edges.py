"""Use the existing checked trace bytes and keep failed edge diagnostics small."""
from pathlib import Path
import re

def prepare(w, e):
    w=Path(w)
    data=w/f'Dag{e}Table.lean'
    src=data.read_text().replace(f'import Dag{e}GapResult',f'import Dag{e}GapBase\nimport HintRoot')
    cap=int(re.search(r'def quick := instantPhi \S+ pc (\d+)',src)[1])
    y=92832 if e==14 else 46
    src=src.replace(f'instantPhi Atlas{e}.cache pc {cap}',
        f'knownQuick Atlas{e}.cache pc Lmo{e}.primeBit {cap} {y}')
    src=src.replace(f'instantPhi_sound Atlas{e}.valid ranks h',
        f'known_quick_ok Atlas{e}.valid ranks Lmo{e}.primeBit_ok h')
    src=src.replace('linkedNode quick gate rows',f'hintNode quick gate pc {cap} rows')
    assert 'knownQuick' in src and 'hintNode quick' in src
    data.write_text(src)
    end=w/f'Dag{e}Phi.lean'
    end.write_text(f'import Dag{e}GapResult\n'+end.read_text().replace('phi_dag_root','hint_root'))
    atlas=w/f'Atlas{e}Table.lean'
    src='import HintedTrace\n'+atlas.read_text()
    if e==14:
        for name,lim in [('Grid50',50380800),('Extra13',300000000)]:
            src=src.replace(name+'.cache',f'(guardedCache {lim} {name}.cache)').replace(name+'.valid',f'(guarded_cache_ok {lim} {name}.valid)')
    atlas.write_text(src)
    check=(w/f'dag{e}-checks.txt').read_text().splitlines()[-1]
    sample=(w/(check+'.lean')).read_text()
    ranges=[(int(l),int(k)) for l,k in re.findall(r'batchCheck test (\d+) (\d+)=true',sample)]
    points=[ranges[0][0],ranges[-1][0]+ranges[-1][1]-1]
    diag=[f'import Dag{e}Table','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.D{e}']
    for i in points:
        diag+= [f'example : test {i}=true := by decide +kernel']
    diag.append(f'end FiroozCount.D{e}')
    (w/f'Dag{e}Edges.lean').write_text('\n'.join(diag)+'\n')

if __name__=='__main__':
    import sys
    prepare('.',int(sys.argv[1]))
