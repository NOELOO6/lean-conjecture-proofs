"""Compare three kernel paths on one fixed sample of original sieve quotient arguments."""
from pathlib import Path
from random import Random
import sys
from render_frozen import prime_counts

out,src,stem,size=Path(sys.argv[1]),Path(sys.argv[2]),sys.argv[3],int(sys.argv[4])
points=list(map(int,src.read_text().split()))
points=[p for p in points if p<=size]
rng=Random(617)
pairs=rng.sample(points,min(len(points),4096))
sieve=prime_counts(max(pairs)); ranks={}; a=0
for p in sorted(set(pairs)):
    ranks[p]=ranks.get(a,0)+sum(sieve[a+1:p+1]); a=p
for source,pc in [('Existing','(preferDense Lmo16.numericRank WordCert14.pc 861772)'),('Packed',stem+'.pc')]:
    modules=[]
    for i in range(0,len(pairs),256):
        name='MeasureByte'+source+str(i);modules.append(name)
        lines=['import '+stem+'Table','import Quick16Rank','import Word14Table','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount']
        for j in range(i,min(i+256,len(pairs)),16):
            eqs=[f'decide ({pc} {p}={ranks[p]})' for p in pairs[j:j+16]]
            lines.append('private theorem values'+str(j)+' : ('+' && '.join(eqs)+')=true := by decide +kernel')
        lines.append('end FiroozCount')
        (out/(name+'.lean')).write_text('\n'.join(lines)+'\n')
    (out/('measure-'+source+'.txt')).write_text('\n'.join(modules)+'\n')
print(f'Comparing {len(pairs)} original rank reads, each with independently generated target values.')
