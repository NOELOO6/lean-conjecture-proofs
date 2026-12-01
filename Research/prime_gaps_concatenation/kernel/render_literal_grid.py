"""Generate bounded proofs of real partial-sieve sums at literal coordinates."""
from bisect import bisect_right
from pathlib import Path
import json,mmap,re,sys
from render_frozen import prime_counts
from render_ranges import paired
from render_forest import emit

def render(out,raw,e,begin,end,chunk=16):
    out,raw=Path(out),Path(raw)
    ns='SharedLower'+str(e)
    atlas='Atlas5' if e==5 else 'DirectAtlasGrid1000'
    primes='Lmo'+str({5:5,14:15,16:16}[e])
    bound={5:184,14:400000,16:861772}[e]
    sm=primes+('.smallRank' if e==5 else '.numericRank')
    deps=['Loss5Input'] if e==5 else ['Quick'+str({14:15,16:16}[e])+'Rank',primes+'Index']
    dims=json.loads((raw/'linked-dimensions.json').read_text())
    initial=dims['square']+dims['cube']
    assert 0<=begin<end<=dims['grid']
    qs=[n for n,flag in enumerate(prime_counts(bound)) if flag]
    label=f'LiteralGrid{e}From{begin}To{end}By{chunk}'
    work=[];links=[];selected=[]
    with (raw/'deletions.bin').open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as data:
        for i in range(begin,end):
            offset=21*(initial+i);row=data[offset:offset+21]
            raw_fields=[int.from_bytes(row[a:b],'little') for a,b in [(0,7),(7,10),(10,13),(13,20),(20,21)]]
            x,a,b,value,kind=raw_fields
            assert kind==2
            start=bisect_right(qs,a);terms=bisect_right(qs,b)-start
            assert terms>0
            expr=f'gridTerms {atlas}.cache {primes}.atPrime {x}'
            parts=[]
            for j in range(0,terms,chunk):
                n=min(chunk,terms-j);val=f'value{i}At{j}';h=f'part{i}At{j}'
                total=f'optionalSum ({expr}) {start+j} {n}'
                work += [f'def {val} : ℕ := eval% (({total}).getD 0)',f'theorem {h} : {total}=some {val} := by decide +kernel']
                parts.append((j,j+n,val,h))
            def combine(l,r):
                a,b,v,h=l;bb,c,ww,hh=r;assert b==bb
                val=f'joined{i}At{a}To{c}';name=f'sum{i}At{a}To{c}'
                work.extend([f'def {val} : ℕ := {v}+{ww}',f'theorem {name} : optionalSum ({expr}) {start+a} {c-a}=some {val} := optional_sum_append_some (left:={b-a}) (right:={c-b}) {h} {hh}'])
                return a,c,val,name
            _,_,val,h=paired(parts,combine)
            work += [f'theorem total{i} : optionalSum ({expr}) {start} {terms}=some {value} := {h}.trans (by decide +kernel)']
            links += [f'theorem original{i} : gridTest {i} = true := grid_checked_at (d:=deletions ({initial}+{i})) (x:={x}) (start:={start}) (count:={terms}) (value:={value}) (by decide +kernel) {label}.total{i}']
            selected.append((i,x,start,terms,value))
    emit(out,label+'Numbers',label,['LiteralGridDeletion',atlas+'Table',*deps],work)
    emit(out,label+'Original',ns,[label+'Numbers',ns+'GridTest'],links)
    with (out/(label+'Original.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.original{end-1}\n')
    print(label,len(selected),sum(t for _,_,_,t,_ in selected),'genuine grid queries in these rows',flush=True)
    return label

if __name__=='__main__':render(*sys.argv[1:3],*map(int,sys.argv[3:]))
