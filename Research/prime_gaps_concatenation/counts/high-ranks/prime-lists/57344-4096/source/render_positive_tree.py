"""Squeeze exact prime counts in two levels, with bounded Lean import sets."""
import json
from pathlib import Path
from render_census_bounds import points

def write(w,lo,hi,total,table,anchor='PrimeCensusAnchors15End',anchor_ns='FiroozCount.PrimeCensusAnchors15',
          base=11603927040,span=122880,packet=64):
    w=Path(w)
    rows=sorted((r for f in w.glob('PositiveBatch*.json') for r in json.loads(f.read_text()) if lo<=r[0] and r[1]<=hi),key=lambda r:r[0])
    assert rows and rows[0][0]==lo and rows[-1][1]==hi and all(a[1]==b[0] for a,b in zip(rows,rows[1:]))
    coord=[lo]+[r[1] for r in rows];rank=[total]
    for r in rows:rank.append(rank[-1]+r[2])
    desired={r[2]:r for r in points(table) if lo<=r[2]<=hi}
    assert desired and desired.keys()<=set(coord)
    ns=f'ConfirmedCensus{lo}To{hi}'
    cuts=list(range(0,len(rows),packet))+[len(rows)]
    stages={'bounds':[],'anchors':[],'points':[],'terminal':[]}
    def emit(suffix,imports,body,stage,modern=False,reexport=False):
        mod=ns+suffix
        links=['module','public import PrimeBatchCensus'] if modern else ['import PrimeBatchCensus']
        links+=[('public import ' if modern and reexport else 'import ')+m for m in sorted(set(imports))]
        links+=['set_option maxHeartbeats 0','set_option maxRecDepth 100000','open FiroozCount.PrimeBatch','namespace '+ns]
        if modern:links.insert(-1,'public section')
        lines=links+body+['end '+ns]
        (w/(mod+'.lean')).write_text('\n'.join(lines)+'\n')
        stages[stage].append(mod)
        return mod
    def prop(a,b):
        return f'Nat.count Nat.Prime {coord[a]}+{rank[b]-rank[a]} ≤ Nat.count Nat.Prime {coord[b]}'
    def exact(a):
        return f'Nat.count Nat.Prime {coord[a]}={rank[a]}'
    class Tree:
        def __init__(self):self.body=[];self.children={}
        def join(self,vertices,leaf):
            if len(vertices)==2:return leaf(*vertices)
            mid=len(vertices)//2;a,m,b=vertices[0],vertices[mid],vertices[-1]
            l=self.join(vertices[:mid+1],leaf);r=self.join(vertices[mid:],leaf)
            name=f'b{a}_{b}';self.children[a,b]=(m,l,r)
            self.body.append(f'theorem {name} : {prop(a,b)} :=\n  join_positive_delta (a:={coord[a]}) (b:={coord[m]}) (c:={coord[b]}) (u:={rank[m]-rank[a]}) (v:={rank[b]-rank[m]}) (w:={rank[b]-rank[a]}) {l} {r} (by decide)')
            return name
        def exacts(self,a,b,out):
            if (a,b) not in self.children:return
            m,l,r=self.children[a,b]
            out.append(f'theorem c{m} : {exact(m)} :=\n  positive_midpoint (a:={coord[a]}) (b:={coord[m]}) (c:={coord[b]}) (lo:={rank[a]}) (mid:={rank[m]}) (hi:={rank[b]}) (u:={rank[m]-rank[a]}) (v:={rank[b]-rank[m]}) {l} {r} c{a} c{b} (by decide) (by decide)')
            self.exacts(a,m,out);self.exacts(m,b,out)
    trees={};total_bounds={}
    for j,(a,b) in enumerate(zip(cuts,cuts[1:])):
        t=Tree()
        # Copy the single-step lemmas. Points modules can import just this block.
        leafnames={}
        for i in range(a,b):
            leafnames[i]=f'delta{i}'
            t.body.append(f'theorem delta{i} : {prop(i,i+1)} := {rows[i][3]}')
        total_bounds[a,b]=t.join(list(range(a,b+1)),lambda i,_:leafnames[i])
        trees[a,b]=t
        emit('Bounds'+str(j),[r[3].split('.')[0] for r in rows[a:b]],t.body,'bounds',True)
    outer=Tree();outer.join(cuts,lambda a,b:total_bounds[a,b])
    for i in [0,len(rows)]:
        tile,rem=divmod(coord[i]-base,span);assert rem==0
        outer.body.append(f'theorem c{i} : {exact(i)} := {anchor_ns}.tile{tile}')
    outer.exacts(0,len(rows),outer.body)
    # The historical anchor modules use Lean's classic import format.
    am=emit('Boundaries',[anchor,*stages['bounds']],outer.body,'anchors')
    for j,(a,b) in enumerate(zip(cuts,cuts[1:])):
        body=[];trees[a,b].exacts(a,b,body)
        for i in range(a,b+(b==len(rows))):
            if coord[i] in desired:
                p,_,_,v,_=desired[coord[i]];assert v==rank[i]
                body.append(f'theorem rank{p} : ({coord[i]-1}:ℕ).primeCounting={v} := c{i}')
        emit('Points'+str(j),[am,stages['bounds'][j]],body,'points')
    mod=emit('',stages['points'],[],'terminal')
    with (w/(mod+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.rank{desired[max(desired)][0]}\n')
    for step,modules in stages.items():(w/(ns+'-'+step+'.txt')).write_text('\n'.join(modules)+'\n')
    print(len(rows),'bounds,',len(desired),'exact quotient ranks in',len(trees),'bounded joins',flush=True)
    return ns
