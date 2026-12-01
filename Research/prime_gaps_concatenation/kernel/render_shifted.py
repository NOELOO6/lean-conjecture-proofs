"""Generate the signed ordinary sum after sieving by every prime through 23."""
from array import array
from math import gcd,isqrt
from pathlib import Path
from render_ranges import paired
from render_wheel import parameters


def generate(w,e,alpha,sample=False,cutoff=23):
    if cutoff not in (23,29,31,37):
        raise ValueError(f"Unsupported initial prime {cutoff}")
    x,y,_,_=parameters(e,alpha)
    name=f'Shift{e}' if cutoff==23 else f'Initial{cutoff}At{e}'
    ns=f'FiroozCount.Lmo{e}'
    def write(label,mods,ls):
        m=name+label
        (w/(m+'.lean')).write_text('\n'.join(['import '+d for d in mods]+[
            'set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+ls+['end '+ns])+'\n')
        return m
    old='W13.value' if sample else 'SegmentRough.wheel17'
    proof='W13.value_spec' if sample else 'SegmentRough.wheel17_ok'
    ls=[];q=13 if sample else 17
    for p in [n for n in (17,19,23,29,31,37) if q<n<=cutoff]:
        fn=f'initialField{p}' if cutoff==23 else f'field{p}At{cutoff}'
        ok=f'initialFieldOk{p}' if cutoff==23 else f'fieldOk{p}At{cutoff}'
        ls.extend([f'def {fn} := nextRough {old} {p}',
            f'theorem {ok} (t : ℕ) : {fn} t=phi t ({p}:ℕ).factorial :=',
            f'  nextRough_ok (old:={old}) (p:={p}) (q:={q}) {proof} (by decide) (by decide) (by decide +kernel) t'])
        old,proof,q=fn,ok,p
    base=write('Base',['ShiftedStart',f'Lmo{e}Factors','Wheel13' if sample else 'SegmentRoughTable'],ls)
    least=array('I',range(y+1));mu=array('b',[1])*(y+1)
    for p in range(2,isqrt(y)+1):
        if least[p]==p:
            for n in range(p*p,y+1,p):
                if least[n]==n:least[n]=p
    for m in range(2,y+1):
        p=least[m];r=m//p
        mu[m]=0 if r%p==0 else -mu[r]
    period=510510
    wheel=array('I',[0])
    for j in range(1,period+1):wheel.append(wheel[-1]+(gcd(j,period)==1))
    def wheel17(t):
        j,r=divmod(t,period);return j*92160+wheel[r]
    terms=[(1,1)]
    for p in (19,23,29,31,37):
        if p<=cutoff:
            terms += [(m*p,-sgn) for m,sgn in terms]
    def field(t):
        return sum(sgn*wheel17(t//m) for m,sgn in terms)
    f=f'(fun m=>({old} ({x}/m):ℤ))'
    part_size=2048 if not sample else 64
    step=128 if not sample else 8
    groups=[];parts=[]
    stem='startBand' if cutoff==23 else f'start{cutoff}Band'
    def combine(a,b):
        l,al,lv,lh=a;ll,bl,rv,rh=b;assert l+al==ll
        label=f'{stem}{l}_{al+bl}'
        ls.append(f'theorem {label} : weightedBand factors.least factors.sign {f} {cutoff} {l} {al+bl}=({lv+rv}:ℤ) := '
                  f'band_join factors.least factors.sign {f} {cutoff} {l} {al} {bl} ({lv}:ℤ) ({rv}:ℤ) {lh} {rh}')
        return l,al+bl,lv+rv,label
    for lo in range(0,y,part_size):
        ls=[];sums=[]
        for start in range(lo,min(y,lo+part_size),step):
            stop=min(y,start+step)
            value=sum(mu[m]*field(x//m) for m in range(start+1,stop+1) if m==1 or least[m]>cutoff)
            label=f'{stem}{start}_{stop-start}'
            ls.append(f'theorem {label} : weightedBand factors.least factors.sign {f} {cutoff} {start} {stop-start}=({value}:ℤ) := by decide +kernel')
            sums.append((start,stop-start,value,label))
        groups.append(paired(sums,combine));parts.append(write('Part'+str(lo//part_size),[base],ls))
    ls=[];_,_,value,final=paired(groups,combine)
    theorem='shifted_exact' if cutoff==23 else f'shifted_exact_{cutoff}'
    ls+= [f'theorem {theorem} : layers {x} {y} {cutoff-7}=({value}:ℤ) :=',
         f'  shifted_start (p:={cutoff}) (by decide) factors factor_ok {old} {proof} {final}']
    end=write('Result',parts,ls)
    with (w/(end+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.{theorem}\n')
    (w/(name+'-parts.txt')).write_text('\n'.join(parts)+'\n')
    print(f'{name} exact candidate {value} at cutoff {y}.',flush=True)
    return [base]+parts+[end]


if __name__=='__main__':
    import sys
    generate(Path.cwd(),int(sys.argv[1]),4,cutoff=int(sys.argv[2]) if len(sys.argv)>2 else 23)
