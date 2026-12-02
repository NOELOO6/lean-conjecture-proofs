"""Generate interval certificates that import the two endpoint proofs only in the final wrapper."""
from pathlib import Path
import re
from render_positive_tree import write as write_tree

def write(w,lo,hi,total,table,anchor,anchor_ns,base=11603927040,span=122880,packet=64):
    w=Path(w)
    ns=write_tree(w,lo,hi,total,table,anchor,anchor_ns,base,span,packet)
    bounds=w/(ns+'Boundaries.lean')
    s=bounds.read_text()
    endcases=re.findall(r'^theorem (c\d+) : (Nat.count Nat.Prime \d+=\d+) := ([\w.]+)$',s,re.M)
    assert len(endcases)==2
    inputs=' '.join(f'(h{i} : {ty})' for i,(_,ty,_) in enumerate(endcases))
    def parameterize(s):
        s=re.sub(r'^theorem (c\d+) :',lambda m:'theorem '+m[1]+' '+inputs+' :',s,flags=re.M)
        # Each midpoint uses two earlier count identities, both evaluated at the same endpoints.
        s=re.sub(r' (c\d+) (c\d+) \(by decide\)',lambda m:f' ({m[1]} h0 h1) ({m[2]} h0 h1) (by decide)',s)
        return s
    def modern(s):
        return 'module\npublic import Mathlib.NumberTheory.PrimeCounting\n'+s.replace('import PrimeBatchCensus\n','public import PrimeBatchCensus\n',1).replace('namespace '+ns,'public section\nnamespace '+ns,1)
    s=s.replace('import '+anchor+'\n','')
    for i,(name,ty,tag) in enumerate(endcases):
        s=s.replace(f'theorem {name} : {ty} := {tag}',f'theorem {name} : {ty} := h{i}')
    bounds.write_text(modern(parameterize(s)))
    pointnames=(w/(ns+'-points.txt')).read_text().splitlines()
    wrappers=[]
    for i,m in enumerate(pointnames):
        f=w/(m+'.lean')
        text=parameterize(f.read_text())
        rank=re.findall(r'^theorem (rank\d+) : (.*?) := (c\d+)$',text,re.M)
        for r,ty,c in rank:
            text=text.replace(f'theorem {r} : {ty} := {c}\n',f'theorem {r}FromCounts {inputs} : {ty} := {c} h0 h1\n')
        f.write_text(modern(text))
        wrapper=ns+'Rank'+str(i)
        lines=['import '+m,'import '+anchor,'set_option maxHeartbeats 0','namespace '+ns]
        lines.extend(f'theorem {r} : {ty} := {r}FromCounts {endcases[0][2]} {endcases[1][2]}' for r,ty,c in rank)
        lines+=['end '+ns]
        (w/(wrapper+'.lean')).write_text('\n'.join(lines)+'\n')
        wrappers.append(wrapper)
    (w/(ns+'-wrappers.txt')).write_text('\n'.join(wrappers)+'\n')
    final=w/(ns+'.lean')
    terminal=final.read_text()
    for m,wrapper in zip(pointnames,wrappers):
        terminal=terminal.replace('import '+m+'\n','import '+wrapper+'\n')
    final.write_text(terminal)
    return ns
