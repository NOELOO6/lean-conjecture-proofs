"""Generate Lean totals on the genuine bit planes, with a freshly certified prime mask."""
import argparse
from pathlib import Path
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('input',type=Path);p.add_argument('out',type=Path)
p.add_argument('--prime-limit',type=int,default=10000)
p.add_argument('--group',type=int,default=12)
p.add_argument('--selection',choices=['sample','all'],default='all')
args=p.parse_args()
out=args.out;out.mkdir(parents=True,exist_ok=True)
width,pages,top,c,v=map(int,(args.input/'dimensions.txt').read_text().split())
assert width==32768 and pages==(top+width)//width and pages*width<=(args.prime_limit+1)**2
totals=dict(tuple(map(int,s.split())) for s in (args.input/'pages.txt').read_text().splitlines())
assert set(totals)==set(range(pages)) and (sum(totals.values())+c)%11==v
ns='FiroozCount.PrimeWeights.Packed'+str(top)
root='PrimePlane'+str(top)
def save(name,imports,body):
    content=['import '+i for i in imports]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns,'open Finset','open scoped BigOperators',*body,'end '+ns]
    (out/(name+'.lean')).write_text('\n'.join(content)+'\n')
def profile_base():
    y=args.prime_limit
    return [f'def ps : List ℕ := eval% fastList {y}',
        f'theorem ps_ok : ps=fastList {y} := by decide +kernel',
        f'def rows := eval% ps.map (rowOf {width})',f'theorem rows_ok : ps.map (rowOf {width})=rows := by decide +kernel',
        'def smallMask := eval% flags ps','theorem small_ok : flags ps=smallMask := by decide +kernel',
        f'def primeMask (s : ℕ) := primeBits {width} s rows smallMask',
        f'theorem primeMask_ok (s i : ℕ) (inside : i<{width}) (bound : s+i<({y}+1)^2) :',
        '    (primeMask s).testBit i = true ↔ (s+i).Prime := by',
        f'  apply buffer_bits (w:={width}) (base:=s) ps_ok _ (by decide) inside bound',
        '  rw [rows_ok,small_ok];rfl']
save(root+'Base',['PrimeWeightPages','BigBuffers'],profile_base())
groups=[]
def pair(rows):
    if len(rows)==1:return rows[0]
    split=len(rows)//2
    return '(joinPages '+pair(rows[:split])+' '+pair(rows[split:])+')'
def cap(lo,count,total):
    return f'PageCertificate {width} {lo*width} {count} {total}'
joins=[]

size=width//8
selected=list(range(pages)) if args.selection=='all' else sorted({0,pages//4,pages//2,3*pages//4,pages-1})
with (args.input/'planes.bin').open('rb') as raw:
    for at in range(0,len(selected),args.group):
        subset=selected[at:at+args.group];name=f'{root}Pages{subset[0]}';groups.append(name)
        body=[]
        for j in subset:
            raw.seek(4*size*(pages-1-j));record=raw.read(4*size)
            assert len(record)==4*size
            for lane,L in enumerate('abcd'):
                word=int.from_bytes(record[lane*size:(lane+1)*size],'little')
                body.append(f'def {L}{j} : ℕ := {hex(word)}')
            start=j*width
            body+= [f'def mask{j} := eval% primeMask {start}',f'theorem raw{j} : primeMask {start} = mask{j} := by decide +kernel',
                f'def weight{j} := planeValue a{j} b{j} c{j} d{j}',
                f'theorem total{j} : (∑ i ∈ range {width}, if ({start}+i).Prime then weight{j} i else 0) = {totals[j]} := by',
                f'  change (∑ i ∈ range {width}, if ({start}+i).Prime then planeValue a{j} b{j} c{j} d{j} i else 0) = _',
                f'  rw [sum_planes {start} {width} (mask{j}) _ _ _ _ (fun i hi => by rw [←raw{j}];exact primeMask_ok _ _ hi (by omega)) (by decide)]',
                '  decide +kernel']
        if args.selection=='all':
            group_name='band'+str(subset[0])
            group_total=sum(totals[j] for j in subset)
            body.append(f'def {group_name} : {cap(subset[0],len(subset),group_total)} := '+
                        pair([f'(singletonPage weight{j} total{j})' for j in subset]))
            joins.append(group_name)
        save(name,[root+'Base'],body)
        with (out/(name+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.total{subset[-1]}\n')
if args.selection=='all':
    total=sum(totals.values())
    join_lines=[f'def full : {cap(0,pages,total)} := '+pair(joins),
        f'theorem absolute_sum : evalPages {width} 0 full.pages = {total} := full.checked',
        f'theorem residue : ({c}+evalPages {width} 0 full.pages)%11 = {v} := (congrArg (fun z => ({c}+z)%11) absolute_sum).trans (by decide)']
    save(root+'Total',groups,join_lines)
    with (out/(root+'Total.lean')).open('a') as f:f.write(f'#print axioms {ns}.residue\n')
(out/'prime-plane-groups.txt').write_text('\n'.join(groups)+'\n')
print(f'{pages} possible pages; selected {len(selected)} in {len(groups)} files. Full numerical sum {sum(totals.values())} plus {c} modulo 11 gives {v}.')
