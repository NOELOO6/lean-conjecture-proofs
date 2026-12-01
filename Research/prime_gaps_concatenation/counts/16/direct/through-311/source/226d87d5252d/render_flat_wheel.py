"""Repack the first wheel intervals of a checked sieve for constant-width lookups."""
from pathlib import Path
from bisect import bisect_left
from render_frozen import prime_counts
from render_dag import balanced_choices
from render_forest import emit
from render_revealed import checks
import sys
def make(w,e):
    w=Path(w)
    width,byt,lim,oldcap=(256,4,540,540) if e==5 else (32768,32,31500000,1077203149)
    span=8*byt;per=width//span
    ns=f'QuickWheel{e}';old=f'WordCert{e}'
    rs=(1,7,11,13,17,19,23,29)
    def slot(n):return 8*(n//30)+bisect_left(rs,n%30)
    count=1+slot(lim+1)//span
    blocks=1+oldcap//(width//8*30)
    sieve=prime_counts(count*byt*30);total=0
    data=[];sources=[];batch=[];ranges=[]
    for j in range(count):
        raw=0;tab=0
        for i in range(byt):
            mask=sum(int(sieve[30*(j*byt+i)+r])<<k for k,r in enumerate(rs))
            raw|=mask<<(8*i)
            tab|=total<<(32*i)
            total+=mask.bit_count()
        tab|=total<<(32*byt)
        word=raw+(tab<<span)
        batch.append((j,hex(word)))
        if len(batch)==128 or j+1==count:
            m=ns+'Data'+str(batch[0][0]);fn='pages'+str(batch[0][0])
            emit(w,m,ns,['FlatWheelView'],[f'def {fn} (j : ℕ) := '+balanced_choices(batch,'j','0')])
            ranges.append((batch[0][0],fn+' j'));sources.append(m);batch=[]
    base=ns+'Base'
    emit(w,base,ns,[f'Word{e}Table',*sources],[
       'open Wheel30','def pages (j : ℕ) := '+balanced_choices(ranges,'j','0'),
       f'def test (j : ℕ) := matchesPage ({old}.chain.get (j/{per})) ((j%{per})*{span}) {byt} (pages j)',
       f'def pc (t : ℕ) := smallCount (t+1) + viewRank pages {width} {byt} {per} (slot (t+1))'])
    end=checks(w,ns,'Words','test',count,[base],tile=64,packet=4)
    finish=ns+'Ready'
    emit(w,finish,ns,[end],['open Wheel30',
      f'theorem ranks (t : ℕ) (h : t≤{lim}) : pc t=t.primeCounting := by',
      f'  have safe : slot (t+1)<{count*span} := (slot_mono (Nat.succ_le_succ h)).trans_lt (by decide)',
      f'  rw [←{old}.oracle t (by omega)]',
      f'  change _+viewRank pages {width} {byt} {per} (slot (t+1))=_+compressedRank {old}.chain.get {width} (slot (t+1))',
      '  congr 1',
      f'  apply view_correct (blocks:={blocks}) (lanes:={width//16}) (fun j hj=>{old}.chain.valid j (Nat.zero_le _) hj) (by decide) (by decide) (by decide) (by omega)',
      f'  intro j p hj hp;change j=slot (t+1)/{width} at hj;change p=slot (t+1)%{width}/{span} at hp',
      f'  have b : j*{per}+p<{count} := by omega',
      f'  have v:=allWords (j*{per}+p) b',
      f'  have d : (j*{per}+p)/{per}=j := by omega',
      f'  have r : (j*{per}+p)%{per}=p := by omega',
      f'  simpa only [test,d,r] using v'])
    with (w/(finish+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.ranks\n')
    (w/(ns+'-digits.txt')).write_text('\n'.join(sources)+'\n')
    print(f'{count} complete {span}-bit pages, {len(sources)} data modules; rank at most {lim}',flush=True)
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]))
