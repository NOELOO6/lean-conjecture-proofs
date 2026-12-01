"""Generate self-contained interval rank certificates and independently checkable sums."""
import math,sys
from pathlib import Path
from render_frozen import prime_counts
w=Path(__file__).parent

def paired(names, combine):
    if len(names)==1:return names[0]
    k=len(names)//2
    return combine(paired(names[:k],combine),paired(names[k:],combine))

def generate(e,cache,packed=False):
    stem="Word" if packed else "Range"
    x=10**e-1; y=round(x**(1/3))
    while x >= (y+1)**3:y+=1
    root=math.isqrt(x); lim=max(root,x//(y+1)); width=512 if e<7 else (32768 if packed else 8192)
    rows=(lim+1)//width+1; cap=width*rows; by=width//8;ty=math.isqrt(cap-1)
    sieve=prime_counts(cap);off=[0]
    for j in range(rows):off.append(off[-1]+sum(sieve[j*width:(j+1)*width]))
    groups={}
    def write(label,imports,body,phase):
        name=f'{stem}{e}{label}';groups.setdefault(phase,[]).append(name)
        s=['import '+i for i in imports]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace FiroozCount.{stem}Cert{e}']+body+[f'end FiroozCount.{stem}Cert{e}']
        (w/(name+'.lean')).write_text('\n'.join(s)+'\n');return name
    base=write('Base',['TriangleCounter',cache,'DecadeTable']+(['PackedRange'] if packed else []),[f'def psBase : List ℕ := eval% fastList {ty}',f'theorem psBase_ok : psBase=fastList {ty} := by decide +kernel',f'def sieveRows := eval% psBase.map (rowOf {width})',f'theorem sieveRows_ok : psBase.map (rowOf {width})=sieveRows := by decide +kernel',f'def flagsBase : ℕ := eval% flags psBase',f'theorem flags_ok : flags psBase=flagsBase := by decide +kernel'],'base')
    rowmods=[];chunkNames=[]
    for group in range((rows+31)//32):
        body=[];leaves=[]
        for j in range(group*32,min(rows,(group+1)*32)):
            lo=j*width;hi=lo+width;pre=off[j];post=off[j+1]
            expr=f'primeBits {width} {lo} sieveRows flagsBase'
            prefix=(f'packedWords bits{j} 0 {width//16}' if packed else f'bytePrefixes bits{j} 0 {by}')
            leaf=(f'packedRange (lanes:={width//16}) (mask:=bits{j}) (table:=tab{j})' if packed else f'makeRange (bytes:={by}) (mask:=bits{j}) (tab:=tab{j})')
            body += [f'def bits{j} : ℕ := eval% {expr}',f'def tab{j} : ℕ := eval% {prefix}',
                f'theorem raw{j} : {expr}=bits{j} := by decide +kernel',
                f'theorem tabs{j} : tab{j}={prefix} := by decide +kernel',
                f'def leaf{j} : CountRange {lo} {hi} {pre} {post} := by',
                f'  apply {leaf} _ tabs{j} (by decide) (by decide +kernel)',
                '  intro i hi', f'  apply buffer_bits (base:={lo}) psBase_ok _ (by decide) hi (by omega)',
                f'  rw [sieveRows_ok,flags_ok];exact raw{j}']
            leaves.append(f'leaf{j}')
        name=f'group{group}';b=32*group;z=min(rows,b+32)
        body += [f'def {name} : CountRange {b*width} {z*width} {off[b]} {off[z]} := '+paired(leaves,lambda a,b:f'(joinRange {a} {b})')]
        rowmods.append(write(f'Rows{group}',[base],body,'rows'));chunkNames.append(name)
    data=[f'def table : CountRange 0 {cap} 0 {off[-1]} := '+paired(chunkNames,lambda a,b:f'(joinRange {a} {b})'),f'def pc (t : ℕ) := table.rank (t+1)', 'def sel := table.primeAt',
        f'theorem oracle : ∀ t≤{lim},pc t=t.primeCounting := range_oracle table (by decide)',
        f'theorem primes_match : desc sel {y+1} {root-y}=(fastList {root}).filter (fun p=>{y}<p) := range_primes (y:={y}) (root:={root}) table (by decide) (by decide) (by decide)',
        f'def ps : List ℕ := eval% fastLevels {y}',f'theorem ps_ok : ps=fastLevels {y} := by decide +kernel','def p0 := ps','def k0 := ps.length+4',
        f'def valAt (p : ℕ) := pc ({x}/p)']
    num=sum(sieve[8:y+1]);step=4 if e>=10 else 8
    groupsP=(num+step-1)//step
    for i in range(groupsP):data+=[f'def p{i+1} := p{i}.drop {step}',f'def k{i+1} := k{i}-{step}']
    common=write('Table',rowmods,data,'table');parts=[];qs=[]
    for g in range((groupsP+7)//8):
        body=[]
        for i in range(8*g,min(groupsP,8*(g+1))):
            expr=f'cachedSlice Small.cache pc {lim} {x} {step} p{i} k{i}';body += [f'def pv{i} : ℕ := eval% {expr}',f'theorem pc{i} : {expr}=pv{i} := by decide +kernel']
        parts.append(write(f'P{g}',[common],body,'sieve'))
    qstep=1024
    qsteps=(root-y+qstep-1)//qstep
    for g in range((qsteps+7)//8):
        body=[]
        for j in range(g*8,min(qsteps,g*8+8)):
            lo=y+1+j*qstep;length=min(qstep,root+1-lo);qs.append((lo,length,f'qv{j}',f'qc{j}'))
            expr=f'desc sel {lo} {length}';body += [f'def qp{j} : List ℕ := eval% {expr}',f'theorem ql{j} : {expr}=qp{j} := by decide +kernel',
                f'def qv{j} : ℕ := eval% sumValues valAt qp{j}',f'theorem qc{j} : querySum sel valAt {lo} {length}=qv{j} := by',f'  unfold querySum;rw [ql{j}];decide +kernel']
        parts.append(write(f'Q{g}',[common],body,'pairs'))
    body=[f'def p_sum{groupsP} : ℕ := 0',f'theorem p_total{groupsP} : cachedLosses Small.cache pc {lim} {x} p{groupsP} k{groupsP}=p_sum{groupsP} := by',f'  rw [show p{groupsP}=[] by decide +kernel];rfl']
    for i in reversed(range(groupsP)):
        body += [f'def p_sum{i} := pv{i}+p_sum{i+1}',f'theorem p_total{i} : cachedLosses Small.cache pc {lim} {x} p{i} k{i}=p_sum{i} :=',
                 f'  (cached_split Small.cache pc {lim} {x} {step} p{i} k{i}).trans (congrArg₂ Nat.add pc{i} p_total{i+1})']
    r=0
    def merge(a,b):
        nonlocal r
        lo,al,va,ha=a;lb,bl,vb,hb=b
        assert lo+al==lb
        r+=1;v=f'joinedQ{r}';h=f'joinedCheck{r}'
        body.extend([f'def {v} := {vb}+{va}',f'theorem {h} : querySum sel valAt {lo} {al+bl}={v} :=',
            f'  (querySum_split sel valAt {lo} {al} {bl}).trans (congrArg₂ Nat.add {hb} {ha})'])
        return lo,al+bl,v,h
    _,_,qv,qc=paired(qs,merge)
    body += [f'theorem certified : Firoozbakht.below {e}=Firoozbakht.tabulated {e} := by',
        f'  have rt : Nat.sqrt {x}={root} := by decide +kernel',
        f'  have count : ({x}:ℕ).primeCounting=Firoozbakht.tabulated {e} := by',
        f'    apply triangle_count (y:={y}) (ps:=ps) (removed:=p_sum0) (sums:={qv}) Small.valid oracle (by decide) (by decide) (by decide)',
        '    · rw [rt];decide','    · rw [rt];decide','    · decide','    · rw [rt];decide','    · exact ps_ok','    · rw [rt];exact primes_match',
        '    · exact p_total0',f'    · rw [rt];exact {qc}','    · rw [rt];decide +kernel',
        f'  exact ((Nat.primeCounting_sub_one (10^{e})).symm).trans count']
    last=write('Result',parts,body,'result')
    with (w/(last+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{stem}Cert{e}.certified\n')
    for phase,l in groups.items():(w/f'{stem.lower()}{e}-{phase}.txt').write_text('\n'.join(l)+'\n')
    return groups
if __name__=='__main__':
    for e in map(int,sys.argv[1:]):generate(e,'SmallPilot' if e<7 else 'SmallCache',packed=True)
