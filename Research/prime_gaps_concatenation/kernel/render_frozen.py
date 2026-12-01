"""Generate independently replayable prime-counting blocks for a decimal endpoint."""
import math
from pathlib import Path
import sys

def prime_counts(n):
    sieve=bytearray(b'\1')*(n+1)
    sieve[:2]=b'\0\0'
    for k in range(2,math.isqrt(n)+1):
        if sieve[k]:
            sieve[k*k::k]=b'\0'*len(sieve[k*k::k])
    return sieve

def make(e):
    x=10**e-1
    y=round(x**(1/3))
    while x >= (y+1)**3: y+=1
    root=math.isqrt(x); lim=max(root,x//(y+1)); ty=max(7,math.isqrt(lim))
    w=256 if e<10 else 512
    st=min(512,1<<max(0,(lim//w).bit_length()-1))
    W=w*st; d=(lim//w).bit_length(); blocks=lim//W+1
    pflag=prime_counts(root); plen=sum(pflag[:y+1])-4;qlen=sum(pflag[y+1:root+1])
    out=['import BigBuffers','import DecadeTable','set_option maxHeartbeats 0','set_option maxRecDepth 100000',
         f'namespace FiroozCount.Frozen{e}',f'def basePrimes : List ℕ := eval% fastList {ty}',
         f'theorem base_ok : basePrimes=fastList {ty} := by decide +kernel']
    for i in range(blocks):
        v=f'primeBits {W} {W*i} (basePrimes.map (rowOf {W})) (flags basePrimes)'
        out += [f'def buf{i} : ℕ := eval% {v}',f'theorem buf_ok{i} : {v}=buf{i} := by decide +kernel']
    out += ['def buf : ℕ → ℕ']+[f'  | {i} => buf{i}' for i in range(blocks)]+['  | _ => 0']
    out += [f'theorem buf_spec : bitSource buf {W} {lim+1} := by',
        '  intro j i hi hc',f'  have bound : j<{blocks} := by omega','  interval_cases j']
    for i in range(blocks):
        out += [f'  · exact buffer_bits base_ok buf_ok{i} (by decide) hi (by omega)']
    out += [f'def gen := subBits buf {w} {st}',f'def tree : RankTree := eval% build gen {w} {d} 0',
        f'theorem tree_ok : tree=build gen {w} {d} 0 := by decide +kernel',
        f'def pc := lookup {w} {d} tree',f'theorem oracle : ∀ t≤{lim},pc t=t.primeCounting :=',
        f'  oracle_of_tree (sub_source (width:={w}) (stride:={st}) (by decide) buf_spec) (by decide) (by decide) tree_ok',
        f'def ps : List ℕ := eval% fastLevels {y}',f'theorem ps_ok : ps=fastLevels {y} := by decide +kernel',
        f'def qs : List ℕ := eval% (fastList {root}).filter (fun p => {y}<p)',
        f'theorem qs_ok : qs=(fastList {root}).filter (fun p => {y}<p) := by decide +kernel',
        'def p0 := ps','def k0 := ps.length+4','def q0 := qs',
        f'def value (p : ℕ) := pc ({x}/p)-pc (p-1)']
    pf=4 if e>=10 else 8
    for name,length,group in [('p',plen,pf),('q',qlen,128)]:
        cnt=math.ceil(length/group)
        for i in range(cnt):
            f=(f'lossSlice pc {lim} {x} {group} p{i} k{i}' if name=='p' 
               else f'sumValues value (q{i}.take {group})')
            out += [f'def {name}val{i} : ℕ := eval% {f}', f'theorem {name}check{i} : {f}={name}val{i} := by decide +kernel',
                    f'def {name}{i+1} := {name}{i}.drop {group}']
            if name=='p':out += [f'def k{i+1} := k{i}-{group}']
        tail=f'losses pc {lim} {x} p{cnt} k{cnt}' if name=='p' else f'sumValues value q{cnt}'
        out += [f'def {name}sum{cnt} : ℕ := 0',f'theorem {name}total{cnt} : {tail} = {name}sum{cnt} := by',
            f'  rw [show {name}{cnt}=[] by decide +kernel]; rfl']
        for i in reversed(range(cnt)):
            tail=f'losses pc {lim} {x} p{i} k{i}' if name=='p' else f'sumValues value q{i}'
            eq=f'slice_split pc {lim} {x} {group} p{i} k{i}' if name=='p' else f'sumValues_split value {group} q{i}'
            out += [f'def {name}sum{i} := {name}val{i}+{name}sum{i+1}',
                    f'theorem {name}total{i} : {tail} = {name}sum{i} :=',
                    f'  ({eq}).trans (congrArg₂ Nat.add {name}check{i} {name}total{i+1})']
    out += [f'theorem certified : Firoozbakht.below {e} = Firoozbakht.tabulated {e} := by',
            f'  have count : ({x}:ℕ).primeCounting=Firoozbakht.tabulated {e} :=',
            f'    from_losses (x:={x}) (y:={y}) oracle (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide)',
            f'      ps_ok (by rw [show Nat.sqrt {x}={root} by decide +kernel]; exact qs_ok) ptotal0 qtotal0 (by decide +kernel)',
            f'  exact ((Nat.primeCounting_sub_one (10^{e})).symm).trans count',
            f'end FiroozCount.Frozen{e}',f'#print axioms FiroozCount.Frozen{e}.certified']
    return '\n'.join(out)+'\n'
if __name__=='__main__':Path(sys.argv[2]).write_text(make(int(sys.argv[1])))
