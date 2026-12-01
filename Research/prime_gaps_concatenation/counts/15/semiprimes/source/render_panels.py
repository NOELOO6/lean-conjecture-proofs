"""Generate kernel-checked panels of sieving primes on consecutive numeric intervals."""
import math
from render_ranges import paired
def panels(depth,wide,write,page=512):
    seed_depth=max(7,math.isqrt(depth))
    size=depth+1
    expr=f'primeBits {size} 0 ((fastList {seed_depth}).map (rowOf {size})) (flags (fastList {seed_depth}))'
    seed=write('Seed',['PrimePanels','TriangleCounter','DecadeTable'],[
        f'def seedMask : ℕ := eval% {expr}',f'theorem seedMask_ok : {expr}=seedMask := by decide +kernel',
        'def seedBit (n : ℕ) := seedMask.testBit n',
        f'theorem seed_ok (n : ℕ) (bound : n≤{depth}) : seedBit n=decide n.Prime := by',
        f'  have h:=buffer_bits (base:=0) (j:=n) (w:={size}) (y:={seed_depth}) rfl seedMask_ok (by decide) (by omega) (by omega)',
        '  exact Bool.eq_iff_iff.mpr (by simpa only [seedBit,Nat.zero_add,decide_eq_true_eq] using h)'],'panel-seed')
    nodes=[];deps=[]
    for j,lo in enumerate(range(7,depth+1,page)):
        hi=min(depth+1,lo+page);k=hi-lo
        body=[f'def ps{j} : List ℕ := eval% desc seedBit {lo} {k}',
              f'theorem list{j} : ps{j}=desc seedBit {lo} {k} := by decide +kernel',
              f'def rs{j} : List SweepRow := eval% ps{j}.map (sweepRow {wide})',
              f'theorem rs_ok{j} : rs{j}=ps{j}.map (sweepRow {wide}) := by decide +kernel',
              f'def flagged{j} : ℕ := eval% flags (ps{j}.map slot)',
              f'theorem flagged_ok{j} : flagged{j}=flags (ps{j}.map slot) := by decide +kernel',
              f'def panel{j} : PrimePanel {wide} {lo} {hi} :=',
              f'  primePanel seedBit (by decide) ps{j} list{j} (fun n _ h=>seed_ok n (by omega)) rs{j} rs_ok{j} flagged{j} flagged_ok{j}']
        deps.append(write('Panel'+str(j),[seed],body,'panels'))
        nodes.append(f'panel{j}')
    tree=paired(nodes,lambda a,b:f'(joinPanel {a} {b} (by decide) (by decide))')
    return write('Base',deps,[f'def panel : PrimePanel {wide} 7 {depth+1} := {tree}'],'base')
