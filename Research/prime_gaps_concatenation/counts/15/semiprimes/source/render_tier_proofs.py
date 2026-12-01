"""Combine certified sector outputs at a symbolic offset before inserting large numerals."""
from pathlib import Path
import re
from render_ranges import paired


def replace(directory, e):
    w = Path(directory)
    pre = f'Word{e}'
    base = (w / (pre+'Base.lean')).read_text()
    tiers = sorted(map(int,re.findall(r'^def tier(\d+) :',base,re.M)))
    assert tiers == list(range(len(tiers))) and tiers
    lines = [f'import {pre}Base', 'import FarPanel', 'set_option maxHeartbeats 0',
             'set_option maxRecDepth 100000', f'namespace FiroozCount.WordCert{e}', 'open Wheel30']
    for t in tiers:
        names = [f'v{j}' for j in range(t+1)]
        ors = lambda a,b:f'({a} ||| {b})'
        symbol = paired([f'(sector{j}.bad b)' for j in range(t+1)],ors)
        values = paired(names,ors)
        congr = paired([f'h{j}' for j in range(t+1)],lambda a,b:f'(maskJoin {a} {b})')
        lines += [f'theorem tier_join{t} (b z {" ".join(names)} : ℕ)',
                  '    '+' '.join(f'(h{j} : sector{j}.bad b=v{j})' for j in range(t+1)),
                  f'    (sum_ok : {values}=z) : tier{t}.bad b=z :=',
                  f'  calc tier{t}.bad b={symbol} := rfl',
                  f'       _={values} := {congr}',
                  '       _=z := sum_ok']
    lines.append(f'end FiroozCount.WordCert{e}')
    (w/(pre+'TierJoin.lean')).write_text('\n'.join(lines)+'\n')
    count=0
    for path in w.glob(pre+'Mask*.lean'):
        text=path.read_text()
        m=re.search(r'theorem bad_ok(\d+) : tier(\d+)\.bad (\d+)=marked\1 :=\n  [^\n]+',text)
        if not m:raise ValueError(path.name)
        label=m[1];t=int(m[2]);offset=int(m[3])
        vs=[f'part{label}_{j}' for j in range(t+1)]
        replacement=(f'theorem bad_ok{label} : tier{t}.bad {offset}=marked{label} :=\n'
                     f'  tier_join{t} {offset} marked{label} '+' '.join(vs)+' '+
                     ' '.join('ok_'+v for v in vs)+f' sum_ok{label}')
        text=text[:m.start()]+replacement+text[m.end():]
        path.write_text(f'import {pre}TierJoin\n'+text)
        count+=1
    print(f'{pre}: {len(tiers)} symbolic joining theorems, {count} concrete masks.',flush=True)


if __name__=='__main__':
    import sys
    replace(Path.cwd(),int(sys.argv[1]))
