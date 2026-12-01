"""Generate kernel-checked panels of sieving primes on consecutive numeric intervals."""
import math
from render_ranges import paired
def panels(depth,wide,write,page=512,sectors=None):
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
    if sectors is not None:
        size=1 if page<100 else 12
        body=[];ends=[]
        for start in range(0,len(nodes),size):
            index=start//size;lo=7+start*page;hi=min(depth+1,lo+size*page)
            tree=paired(nodes[start:start+size],lambda a,b:f'(joinPanel {a} {b} (by decide) (by decide))')
            body.append(f'def sector{index} : PrimePanel {wide} {lo} {hi} := {tree}')
            ends.append(f'sector{index}')
            tier=paired(ends,lambda a,b:f'(joinPanel {a} {b} (by decide) (by decide))')
            body.extend([f'def tier{index} : PrimePanel {wide} 7 {hi} := {tier}',
              f'def restore{index} : ℕ := eval% tier{index}.restore',
              f'theorem restore_ok{index} : tier{index}.restore=restore{index} := by decide +kernel'])
            sectors.append(hi)
        return write('Base',deps,body,'base')
    tree=paired(nodes,lambda a,b:f'(joinPanel {a} {b} (by decide) (by decide))')
    return write('Base',deps,[f'def panel : PrimePanel {wide} 7 {depth+1} := {tree}'],'base')

def sector_wide(wide,base,label,used,ends):
    ceiling=(base+used+7)//8
    t=next(i for i,hi in enumerate(ends) if 30*ceiling<=hi**2)
    body=[];names=[]
    for j in range(t+1):
        m=f'part{label}_{j}'
        body.extend([f'def {m} : ℕ := eval% (sector{j}.bad {base})',
                     f'theorem ok_{m} : sector{j}.bad {base}={m} := by decide +kernel'])
        names.append(m)
    join=lambda xs:paired(xs,lambda a,b:f'({a} ||| {b})')
    combined=f'marked{label}'
    body+=[f'def {combined} : ℕ := eval% {join(names)}',
           f'theorem sum_ok{label} : {join(names)}={combined} := by decide +kernel',
           f'theorem bad_ok{label} : tier{t}.bad {base}={combined} := by',
           '  change '+join([f'(sector{j}.bad {base})' for j in range(t+1)])+f'={combined}',
           '  rw ['+','.join(['ok_'+m for m in names]+[f'sum_ok{label}'])+']']
    formula=f'(((2^{wide}-1) ^^^ (({combined} ||| (1>>>{base}))%2^{wide})) ||| ((restore{t}>>>{base})%2^{wide}))'
    body+=[f'def wide{label} : ℕ := eval% {formula}',f'theorem result{label} : {formula}=wide{label} := by decide +kernel',
           f'theorem checked{label} : tier{t}.bits {base}=wide{label} := by',
           f'  unfold PrimePanel.bits;rw [bad_ok{label},restore_ok{t}];exact result{label}',
           f'theorem whole{label} (i : ℕ) (bound : i<{used}) : (wide{label}).testBit i=true ↔ (value ({base}+i)).Prime := by',
           f'  rw [←checked{label}];exact panel_prime tier{t} (by decide) (by omega) (fit_block (base:={base}) (width:={used}) (ceiling:={ceiling}) (by decide) (by decide) i bound)']
    return body

def isolated_wide(wide,base,label,used,ends,write,common):
    ceiling=(base+used+7)//8
    top=next(j for j,hi in enumerate(ends) if 30*ceiling<=hi**2)
    names=[];recipe=[];inlines=[]
    for start in range(0,top+1,4):
        body=[]
        for j in range(start,min(start+4,top+1)):
            m=f'part{label}_{j}';names.append(m)
            body += [f'def {m} : ℕ := eval% (sector{j}.bad {base})',
                     f'theorem ok_{m} : sector{j}.bad {base}={m} := by decide +kernel']
        if top<4:inlines=body
        else:recipe.append(write(f'Mark{label}S{start//4}',[common],body,'mask-parts'))
    join=lambda xs:paired(xs,lambda a,b:f'({a} ||| {b})')
    proof=paired(['ok_'+m for m in names],lambda a,b:f'(maskJoin {a} {b})')
    marked=f'marked{label}'
    body=inlines+[f'def {marked} : ℕ := eval% {join(names)}',
        f'theorem sum_ok{label} : {join(names)}={marked} := by decide +kernel',
        f'theorem bad_ok{label} : tier{top}.bad {base}={marked} :=',
        f'  ({proof}).trans sum_ok{label}']
    cert=f'(fit_block (base:={base}) (width:={used}) (ceiling:={ceiling}) (by decide) (by decide) i bound)'
    goal=f'theorem whole{label} (i : ℕ) (bound : i<{used}) : (wide{label}).testBit i=true ↔ (value ({base}+i)).Prime := '
    if ends[top]-1 < 30*(base//8):
        formula=f'(2^{wide}-1) ^^^ ({marked}%2^{wide})'
        body += [f'def wide{label} : ℕ := eval% ({formula})',f'theorem result{label} : {formula}=wide{label} := by decide +kernel',
                 goal+f'far_panel_prime tier{top} (by decide) (by decide) (by omega) {cert} bad_ok{label} result{label}']
    else:
        formula=f'(((2^{wide}-1) ^^^ (({marked} ||| (1>>>{base}))%2^{wide})) ||| ((restore{top}>>>{base})%2^{wide}))'
        body += [f'def wide{label} : ℕ := eval% {formula}',f'theorem result{label} : {formula}=wide{label} := by decide +kernel',
                 f'theorem checked{label} : tier{top}.bits {base}=wide{label} := by',
                 f'  unfold PrimePanel.bits;rw [bad_ok{label},restore_ok{top}];exact result{label}',
                 goal+f'by rw [←checked{label}];exact panel_prime tier{top} (by decide) (by omega) {cert}']
    last=write(f'Mask{label}',[common,'FarPanel']+recipe,body,'mask')
    return last,recipe+[last]
