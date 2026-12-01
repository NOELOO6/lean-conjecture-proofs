"""Repartition a numerical proof without changing its test, index range, or final theorem."""
from pathlib import Path
import re
import sys
import tempfile
from render_revealed import checks

def repartition(work,ns,label,tile,packet):
    original=(work/f'{ns}{label}Done.lean').read_text()
    m=re.search(r'theorem all'+label+r' \(i : ℕ\) \(h : i<(\d+)\) : (\w+) i=true',original)
    if not m:raise ValueError('Missing closed interval theorem')
    count,fn=int(m[1]),m[2]
    node=ns+label+'Test'
    with tempfile.TemporaryDirectory(dir=work) as directory:
        out=Path(directory)
        checks(out,ns,label,fn,count,[node],tile=tile,packet=packet)
        done=(out/(ns+label+'Done.lean')).read_text()
        assert m[0] in done
        for manifest in work.glob(ns+'-'+label+'-join*.txt'):
            if not (out/manifest.name).exists():manifest.unlink()
        for src in out.iterdir():src.replace(work/src.name)
    print(f'{label}: {count} original indices, {tile} per file, {packet} per kernel decision.',flush=True)

if __name__=='__main__':
    ns,label,tile,packet=sys.argv[1:]
    repartition(Path.cwd(),ns,label,int(tile),int(packet))
