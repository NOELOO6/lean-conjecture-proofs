"""Index already-certified packed prime ranks without constructing the full array at each lookup."""
from pathlib import Path
from bisect import bisect_right
from render_dag import balanced_choices
from render_ranges import paired
from render_frozen import prime_counts
from render_wheel import parameters

def generate(w,e,y):
    pre=f'Quick{e}';ns=f'FiroozCount.Lmo{e}';groups={}
    def write(label,imports,rows,phase):
        name=pre+label
        (w/(name+'.lean')).write_text('\n'.join('import '+m for m in imports)+f'\nnamespace {ns}\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'+'\n'.join(rows)+f'\nend {ns}\n')
        groups.setdefault(phase,[]).append(name)
        return name
    flags=prime_counts(y)
    vals=[];count=0;z=0
    for t,b in enumerate(flags):
        count+=int(b);z|=count<<(24*(t%32))
        if t%32==31 or t==y:vals.append(z);z=0
    files=[];slabs=[]
    for lo in range(0,len(vals),128):
        items=[(j,hex(vals[j])) for j in range(lo,min(lo+128,len(vals)))]
        symbol=f'fastWords{lo}'
        files.append(write('Data'+str(lo),['DagPackets'],[
            f'def {symbol} (j : ℕ) : ℕ := '+balanced_choices(items,'j','0')],'data'))
        slabs.append((lo,symbol+' j'))
    base=write('Base',files+[f'Lmo{e}Density'],[
        'def fastWord (j : ℕ) := '+balanced_choices(slabs,'j','0'),
        'def numericRank (n : ℕ) := readField (fastWord (n/32)) (24*(n%32)) 24',
        'def originalWord (j : ℕ) := ((rankPages[j/64]?.getD #[])[j%64]?.getD 0)',
        'def wordTest (j : ℕ) := decide (fastWord j=originalWord j)'],'base')
    ranges=[];checks=[]
    for lo in range(0,len(vals),128):
        ls=[];pieces=[]
        for i in range(lo,min(lo+128,len(vals)),16):
            hi=min(i+16,len(vals));name=f'word{i}'
            ls.append(f'theorem {name} : ∀ j, {i} ≤ j → j < {hi} → wordTest j=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck wordTest {i} {hi-i}=true)')
            pieces.append((i,hi,name))
        def join(a,b):
            l,m,lh=a;start,r,rh=b;assert start==m
            sym=f'wordJoin{l}_{r}'
            ls.append(f'theorem {sym} : ∀ j, {l} ≤ j → j < {r} → wordTest j=true := check_join {lh} {rh}')
            return l,r,sym
        ranges.append(paired(pieces,join));checks.append(write('Part'+str(lo),[base],ls,'checks'))
    ls=[];_,_,root=paired(ranges,join)
    ls.extend([f'theorem numeric_rank_ok (n : ℕ) (hn : n≤{y}) : numericRank n=n.primeCounting := by',
               f'  have t := {root} (n/32) (Nat.zero_le _) (by omega)',
               '  have eq : fastWord (n/32)=originalWord (n/32) := of_decide_eq_true t',
               '  rw [numericRank,eq,originalWord,Nat.div_div_eq_div_mul]',
               '  exact small_rank_ok n hn'])
    final=write('Rank',checks,ls,'end')
    with (w/(final+'.lean')).open('a') as f:f.write(f'#print axioms {ns}.numeric_rank_ok\n')
    for phase,mods in groups.items():(w/(pre+'-'+phase+'.txt')).write_text('\n'.join(mods)+'\n')
    return groups
if __name__=='__main__':
    import sys
    e=int(sys.argv[1]);generate(Path.cwd(),e,parameters(e,4)[1])
