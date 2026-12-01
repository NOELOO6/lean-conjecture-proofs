"""Generate equal old and indexed kernel tests on exactly the same real cubic rows."""
from pathlib import Path
import struct
import sys
from random import Random
root=sys.argv[1]
table=Path(root+'Table.lean').read_text()
line=next(v for v in table.splitlines() if v.startswith('def test := gridNode '))
_,quick,cache,gate,pc,primes,limit,bound,_=line.removeprefix('def test := ').split()
data=Path(root+'.bin').read_bytes()
indices=[i for i in range(len(data)//28) if struct.unpack_from('<I',data,28*i+24)[0]==4294967294]
assert indices
chosen=sorted(Random(617).sample(indices,min(224,len(indices))))
for label,fn in [('Legacy','cubicJumpTest'),('Indexed','indexedCubeTest')]:
    for offset in range(0,len(chosen),56):
        lines=['import '+root+'Table','import IndexedGridCubes','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount.'+root]
        for i in range(offset,min(offset+56,len(chosen)),8):
            checks=[f'{fn} {quick} {pc} {primes} {limit} {bound} rows {v}' for v in chosen[i:i+8]]
            lines.append('private theorem sample'+str(i)+' : ('+' && '.join(checks)+')=true := by decide +kernel')
        lines+=['end FiroozCount.'+root]
        Path('CubicBenchmark'+label+str(offset)+'.lean').write_text('\n'.join(lines)+'\n')
print(f'{len(chosen)} identical real cubic rows sampled from {len(indices)}',flush=True)
