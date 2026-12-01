"""Certify a compact predecessor lookup in independently checked intervals."""
from pathlib import Path
from render_ranges import paired


def build(directory, e, y, primes, lookup, lookup_file, limit):
    w=Path(directory);ns=f'FiroozCount.D{e}';pre=f'Dag{e}Gap'
    def write(label,imports,ls):
        name=pre+label
        (w/(name+'.lean')).write_text('\n'.join(['import '+m for m in imports]+[
            'set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+ls+['end '+ns])+'\n')
        return name
    before=dict(zip(primes[1:],primes))
    pages=[hex(sum(before.get(j,0)<<(24*(j-lo)) for j in range(lo,min(y+1,lo+128))))
           for lo in range(0,y+1,128)]
    ls=['def previousWords : Array ℕ := #['+','.join(pages)+']',
        'def previous (p : ℕ) := readField (previousWords[p/128]?.getD 0) (24*(p%128)) 24',
        f'def gate := prevGate previous {y}',
        f'def pc := preferDense Lmo{e}.smallRank {lookup}.pc {y}',
        f'theorem ranks : ∀ t≤{limit},pc t=t.primeCounting := preferDense_ok Lmo{e}.small_rank_ok {lookup}.oracle',
        f'def gapTest (p : ℕ) := decide (previous p=0) || checkedGap Lmo{e}.smallRank {y} p (previous p)']
    base=write('Base',['DagCount',lookup_file,f'Lmo{e}Density'],ls)
    parts=[];intervals=[]
    for group in range(0,y+1,2048):
        ls=[]
        for lo in range(group,min(y+1,group+2048),128):
            hi=min(y+1,lo+128);name='gap'+str(lo)
            ls.extend([f'theorem {name}Checked : batchCheck gapTest {lo} {hi-lo}=true := by decide +kernel',
                f'theorem {name} : ∀ i, {lo} ≤ i → i < {hi} → gapTest i=true := batchCheck_ok _ _ _ {name}Checked'])
            intervals.append((lo,hi,name))
        parts.append(write('Part'+str(group//2048),[base],ls))
    ls=[]
    def combine(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        z=f'gp{l}_{r}';ls.append(f'theorem {z} : ∀ i, {l} ≤ i → i < {r} → gapTest i=true := check_join {h} {t}')
        return l,r,z
    _,_,proof=paired(intervals,combine)
    ls+=['theorem admissible : GapSound gate := by',
         f'  apply prevGate_sound Lmo{e}.small_rank_ok','  intro p hp ne',
         f'  have h:={proof} p (Nat.zero_le p) (by omega)','  simpa only [gapTest,ne,decide_false,Bool.false_or] using h']
    end=write('Result',parts,ls)
    for k,ms in [('gap-base',[base]),('gap-checks',parts),('gap-result',[end])]:
        (w/f'dag{e}-{k}.txt').write_text('\n'.join(ms)+'\n')
    return end
