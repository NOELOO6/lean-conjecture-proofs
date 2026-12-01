"""Generate separately checkable arithmetic, terminal, and jump certificates."""
from pathlib import Path
import math,re,os,sys
from render_dag import balanced_choices
from render_ranges import paired
from render_forest import settings,input_name,emit
from render_frozen import prime_counts
def packed(w,ns,label,raw,width,per=64):
    size=width//8
    assert raw.stat().st_size%size==0
    count=raw.stat().st_size//size
    names=[];choices=[]
    with raw.open('rb') as f:
        for j in range(0,(count+per-1)//per,128):
            pages=[]
            for pos in range(j,min(j+128,(count+per-1)//per)):
                v=int.from_bytes(f.read(per*size),'little')
                pages.append((pos,hex(v)))
            symbol=label+'Words'+str(j);m=ns+label+'Data'+str(j)
            emit(w,m,ns,['RevealedTrace'],[f'def {symbol} (j : ℕ) := '+balanced_choices(pages,'j','0')])
            names.append(m);choices.append((j,symbol+' j'))
        assert not f.read(1)
    return count,names,'def '+label+'Pages (j : ℕ) := '+balanced_choices(choices,'j','0')
def checks(w,ns,label,test,num,deps,tile=2048,packet=64):
    assert num>0
    mods=[];anchors=[]
    def combine(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        z=f'{label}At{l}To{r}';lines.append(f'theorem {z} : ∀ i, {l} ≤ i → i < {r} → {test} i=true := check_join {h} {t}')
        return l,r,z
    for start in range(0,num,tile):
        lines=[];parts=[]
        for j in range(start,min(start+tile,num),packet):
            end=min(j+packet,start+tile,num);n=f'{label}At{j}'
            lines.append(f'theorem {n} : ∀ i, {j} ≤ i → i < {end} → {test} i=true := batchCheck_ok _ {j} {end-j} (by decide +kernel)')
            parts.append((j,end,n))
        anchors.append(paired(parts,combine));mod=ns+label+'Part'+str(start)
        emit(w,mod,ns,deps,lines);mods.append(mod)
    (w/f'{ns}-{label}-checks.txt').write_text('\n'.join(mods)+'\n')
    level=0
    while len(mods)>64:
        new=[];bases=[]
        for j in range(0,len(mods),64):
            lines=[];bases.append(paired(anchors[j:j+64],combine))
            m=ns+label+f'Join{level}At{j}';emit(w,m,ns,mods[j:j+64],lines);new.append(m)
        (w/f'{ns}-{label}-join{level}.txt').write_text('\n'.join(new)+'\n')
        mods,anchors=new,bases;level+=1
    lines=[];_,_,root=paired(anchors,combine)
    lines.append(f'theorem all{label} (i : ℕ) (h : i<{num}) : {test} i=true := {root} i (Nat.zero_le _) h')
    m=ns+label+'Done';emit(w,m,ns,mods,lines)
    with (w/(m+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.all{label}\n')
    return m
def make(w,e,path):
    w=Path(w).resolve();ns=f'SieveLedger{e}';pre=f'CompleteDirect{e}'
    x,y,a,p,cap,oracle,mod,atlas=settings(e);base=input_name(e)
    t,last,idx,value=map(int,(w/'full-direct.answers').read_text().split());assert t==x
    source=(w/(pre+'Table.lean')).read_text()
    page=next(l for l in source.splitlines() if l.startswith('def pages ')).replace('def pages','def rawPages')
    data=(w/f'{pre}-data.txt').read_text().split()
    terms,term_files,term_def=packed(w,ns,'term',Path(str(path)+'.terms'),144)
    n,link_files,link_def=packed(w,ns,'link',Path(str(path)+'.links'),64)
    assert n==idx+1
    ps=[j for j,flag in enumerate(prime_counts(y)) if flag]
    before=dict(zip(ps[1:],ps));raw=w/'ledger-prev.bin'
    with raw.open('wb') as out:
        for q in range(y+1):out.write(before.get(q,0).to_bytes(3,'little'))
    _,prev_files,prev_def=packed(w,ns,'prev',raw,24)
    small=ns+'Gap';emit(w,small,ns,prev_files,[prev_def,'def previous (p : ℕ) := packedItem prevPages 24 64 p',f'def gate := prevGate previous {y}'])
    tb=ns+'Term';emit(w,tb,ns,term_files,[term_def,'def terms (i : ℕ) := decodeReceipt (packedItem termPages 144 64 i)'])
    lb=ns+'Links';emit(w,lb,ns,link_files,[link_def])
    table=ns+'Graph';emit(w,table,ns,[small,tb,lb,*data],['open '+pre,page,'def old := pagedNode rawPages 64','def rows := replaceLinks old linkPages',
        f'def step := revealedStep gate terms rows {cap} {y} {terms}'])
    (w/f'{ns}-data.txt').write_text('\n'.join([*term_files,*link_files,*prev_files])+'\n')
    (w/f'{ns}-tables.txt').write_text('\n'.join([small,tb,lb,table])+'\n')
    spine=checks(w,ns,'Step','step',n,[table],packet=128)
    theorem=ns+'Shape';emit(w,theorem,ns,[spine],[
       f'theorem rough_of_lookups (pc atPrime : ℕ→ℕ) (gaps : GapSound gate)',
       f'    (ranks : ∀ q≤{cap},pc q=q.primeCounting) (index : ∀ q≤{y},q.Prime → atPrime (q.primeCounting-1)=q)',
       f'    (term_ok : ∀ j<{terms},(terms j).val=phi (terms j).x (terms j).p.factorial)',
       f'    (jumps : ∀ j<{n},revealedJump pc atPrime terms rows {terms} j=true)',
       f'    (flat : pc {last}=pc {y}) : phi {x} ({y}:ℕ).factorial={value} := by',
       f'  have h:=revealed_sound term_ok gaps ranks index allStep jumps {idx} (by decide)',
       f'  have coords : (rows {idx}).x={x} ∧ (rows {idx}).p={last} ∧ (rows {idx}).val={value} := by decide +kernel',
       '  rw [coords.1,coords.2.1,coords.2.2] at h',
       f'  rw [ranks {last} (by decide),ranks {y} (by decide)] at flat',
       f'  exact (phi_flat (by decide : {last}≤{y}) flat _).symm.trans h.symm'])
    with (w/(theorem+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.rough_of_lookups\n')
    inp=ns+'Source';emit(w,inp,ns,[table,base+'Input'],[
       f'def terminal (i : ℕ) := let r:=terms i; decide ({base}.quick r.x r.p=some r.val)',
       f'def jump := revealedJump {base}.pc Lmo{e}.atPrime terms rows {terms}',
       f'def gapsTest (q : ℕ) := decide (previous q=0) || checkedGap {base}.pc {cap} q (previous q)'])
    tm=checks(w,ns,'Terminal','terminal',terms,[inp],packet=32)
    jm=checks(w,ns,'Jump','jump',n,[inp],packet=32)
    gm=checks(w,ns,'Gap','gapsTest',y+1,[inp],packet=96)
    finish=ns+'Rough';emit(w,finish,ns,[theorem,tm,jm,gm],[
      'theorem admissible : GapSound gate := by',
      f'  apply prevGate_sound {base}.ranks','  intro q h active',
      f'  have v:=allGap q (by omega);simpa only [gapsTest,active,decide_false,Bool.false_or] using v',
      f'theorem phi_result : phi {x} ({y}:ℕ).factorial={value} :=',
      f'  rough_of_lookups {base}.pc Lmo{e}.atPrime admissible {base}.ranks Lmo{e}.index_actual',
      f'    (fun j h=>receipt_ok {base}.leaves (terms j) (of_decide_eq_true (allTerminal j h))) allJump (by decide +kernel)'])
    end=(w/f'FullDirectEnd{e}.lean').read_text().replace(pre+'Rough',finish).replace(pre+'.phi_result',ns+'.phi_result').replace('FullDirectEnd'+str(e),'LedgerEnd'+str(e))
    (w/f'LedgerEnd{e}.lean').write_text(end)
    print(f'{ns}: {n} linked rows and {terms} distinct terminal values',flush=True)
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2])
