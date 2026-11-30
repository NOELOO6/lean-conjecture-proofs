from pathlib import Path
import gzip
from verify import cube_sum,cube_root,require
w=d=Path(__file__).parent
def gz(p,v): (d/p).write_bytes(gzip.compress(v,mtime=0))
packed=bytearray()
with (w/'cube-pairs-tail.txt').open() as f:
 for expected,line in enumerate(f,10001):
  n,k,a,b,c,u,v=map(int,line.split());require(n==expected,n)
  if n>=500000:break
  hi=cube_root(cube_sum(n+1)-1)+1
  t=cube_root((k**3-cube_sum(n-22)-2*(n-21)**3)//20)
  packed.extend([hi-k,t-a,b-(n-21),c-(n-21),v//a])
gz('paired.bin.gz',bytes(packed))
