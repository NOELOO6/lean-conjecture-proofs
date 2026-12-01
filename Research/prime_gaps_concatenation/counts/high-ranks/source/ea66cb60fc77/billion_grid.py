"""Generate just the individual tiles assigned to one certificate shard."""
from pathlib import Path
import sys
from grid_packets import materialize
from render_grid_blocks import blocks
def make(packet,op):
    w=Path('.');source=w/'billion-part.bin'
    if op=='extremes':
        src=Path(packet);chosen={1640,8187}
    else:
        chosen=materialize(packet,source);src=source
    blocks(w,src,'Grid1000','SegmentRough',prior=('Grid200',1640),
           family_origin='Grid50',selected=chosen,tests_per_module=384)
    (w/'billion-tiles.txt').write_text(''.join(f'{j}\n' for j in sorted(chosen)))
if __name__=='__main__':make(sys.argv[1],sys.argv[2])
