"""List local Lean imports in dependency order, omitting externally supplied Mathlib."""
import re,sys
from pathlib import Path
w=Path(__file__).parent
seen=set()
def visit(name):
    if name in seen:return
    seen.add(name)
    for m in re.findall(r'^import (\w+)\s*$',(w/(name+'.lean')).read_text(),re.M):
        visit(m)
    print(name)
for name in sys.argv[1:]:visit(name)
