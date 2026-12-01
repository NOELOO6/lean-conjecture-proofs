"""Measure checked-trace dimensions separately in each range of the prime index."""
from bisect import bisect_right
from pathlib import Path
from tempfile import TemporaryDirectory
import sys
from render_forest import generate,settings
from render_frozen import prime_counts
e=int(sys.argv[1]);binary=Path(sys.argv[2]).resolve()
x,y,a,p,*_=settings(e)
ps=[q for q,b in enumerate(prime_counts(y)) if b]
first=bisect_right(ps,a);pivot=bisect_right(ps,p)
for lo in sorted(set([first,pivot//4,pivot-32,2*pivot,len(ps)//3,len(ps)-64])):
    with TemporaryDirectory() as t:generate(Path(t),e,binary,lo,lo+64,True)
