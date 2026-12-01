"""Distribute verified modules by the amount of division and sieve work in their source."""
from pathlib import Path
import json
import sys
mode=sys.argv[1]
manifests=[json.loads(Path(f'parity-{e}-modules.json').read_text()) for e in (14,15)]
combined=[item for m in manifests for item in m['leaves']]
gate=[]
for m in manifests:
    subsets=[v[0] for v in m['leaves'] if 'Groups' in v[0]]
    gate.extend([m['leaves'][0][0],subsets[0],subsets[len(subsets)//2],subsets[-1]])
if mode=='gate':print('\n'.join(gate))
elif mode=='part':
    total,part=map(int,sys.argv[2:])
    bins=[[] for _ in range(total)];mass=[0]*total
    for name,weight in sorted(combined,key=lambda r:(-r[1],r[0])):
        if name in gate:continue
        i=min(range(total),key=lambda j:(mass[j],j))
        bins[i].append(name);mass[i]+=weight
    print('\n'.join(bins[part]))
elif mode=='joins':print('\n'.join(name for m in manifests for name in m['joins']))
elif mode=='final':print('\n'.join(name for m in manifests for name in m['final']))
else:raise ValueError(mode)
