from pathlib import Path
import re,sys
from render_census_tree import write
offset,count=map(int,sys.argv[1:3])
lo=11603927040+122880*offset;hi=lo+count*122880
source=Path('PrimeCensusAnchors15End.lean').read_text()
m=re.search(r'theorem tile'+str(offset)+r' : \([0-9]+:ℕ\)\.primeCounting=([0-9]+)',source)
if not m:raise ValueError(f'Missing certified left endpoint at tile {offset}')
write(Path.cwd(),lo,hi,int(m[1]),Path(sys.argv[3]),positive=True)
