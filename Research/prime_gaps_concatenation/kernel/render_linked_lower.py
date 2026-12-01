"""Generate independent graph, leaf and deletion theorems for one shared lower sieve."""
from pathlib import Path
import json,sys
from render_forest import emit
from render_revealed import packed,checks
from render_frozen import prime_counts


def make(w,e,raw,cap,base,atlas,pc,pc_ok,extra):
    w=Path(w).resolve();raw=Path(raw).resolve();ns=f'SharedLower{e}'
    system={5:5,14:15,16:16}[e]
    bound={5:184,14:400000,16:861772}[e];cut={5:184,14:92832,16:215443}[e]
    small='Lmo5.smallRank' if e==5 else f'Lmo{system}.numericRank'
    small_ok='Lmo5.small_rank_ok' if e==5 else f'Lmo{system}.numeric_rank_ok'
    x,last,root,expected=map(int,(raw/'answers').read_text().split())
    assert x==10**e-1
    if e==14:
        assert expected==json.loads((raw/'parameters.json').read_text())['original_rough']
    else:
        assert expected=={5:10163,16:460465621186423}[e]
    dims=json.loads((raw/'linked-dimensions.json').read_text());assert root+1==dims['rows']
    ps=[j for j,b in enumerate(prime_counts(cut)) if b];assert ps[-1]==last
    prev=raw/'prev.bin';lookup=dict(zip(ps[1:],ps))
    with prev.open('wb') as f:
        for p in range(cut+1):f.write(lookup.get(p,0).to_bytes(3,'little'))
    groups={}; sizes={}
    specs=[('node',raw/'graph.bin',224,'def rows := pagedNode nodePages 64'),('term',raw/'receipts.terms',144,'def terms (i : ℕ) := decodeReceipt (packedItem termPages 144 64 i)'),('loss',raw/'deletions.bin',168,'def lossWord := packedItem lossPages 168 64\ndef deletions (i : ℕ) := unpackDeletion (lossWord i)'),('prev',prev,24,f'def previous := packedItem prevPages 24 64\ndef gate := prevGate previous {cut}')]
    data=[];tables=[]
    for key,path,width,definition in specs:
        num,files,pages=packed(w,ns,key,path,width);sizes[key]=num;data+=files
        module=ns+key+'Table';tables.append(module);groups[key]=module
        emit(w,module,ns,['LinkedLossReceipts',*files],[pages,definition])
    n,leaves,jumps=sizes['node'],sizes['term'],sizes['loss'];assert n==dims['rows'] and leaves==dims['leaves'] and jumps==dims['deletions']
    def save(name,items):(w/f'{ns}-{name}.txt').write_text('\n'.join(items)+'\n')
    save('data',data);save('tables',tables)
    math=ns+'Graph'
    emit(w,math,ns,tables,[f'def step := linkedLossStep gate terms deletions rows {leaves} {jumps}'])
    step=checks(w,ns,'Step','step',n,[math],tile=2048,packet=64)
    shape=ns+'Shape'
    emit(w,shape,ns,[step],[f'theorem root_of_entries (gap : GapSound gate)',
        f'    (leaf : ∀ j<{leaves},(terms j).val=phi (terms j).x (terms j).p.factorial)',
        f'    (loss : ∀ j<{jumps},(deletions j).Valid) : phi {x} ({last}:ℕ).factorial={expected} := by',
        f'  have h:=linked_loss_sound gap leaf loss allStep {root} (by decide)',
        f'  have coords : (rows {root}).x={x} ∧ (rows {root}).p={last} ∧ (rows {root}).val={expected} := by decide +kernel',
        '  rw [coords.1,coords.2.1,coords.2.2] at h;exact h.symm'])
    leavesmod=ns+'LeafTest';rankmod=ns+'RankTest';gridmod=ns+'GridTest';gapmod=ns+'GapTest'
    initial=dims['square']+dims['cube'];tail=dims['grid']
    assert 0<initial<jumps and initial+tail==jumps
    little=[f'Lmo{system}Index',f'Quick{system}Rank'] if e!=5 else [base+'Input']
    if e!=5:
        r={1077203149:14,2499993750:15,11603983879:16}[cap]
        rank_source=ns+'RankOracle'
        emit(w,rank_source,ns,['DensePrimeRanks','ByteRank14P544W128End',f'Word{r}Table'],[
            f'def rank := preferDense ByteRank14P544W128.pc WordCert{r}.pc 2088958',
            f'theorem ranks : ∀ t≤{cap},rank t=t.primeCounting := preferDense_ok ByteRank14P544W128.good WordCert{r}.oracle'])
        rankpc='rank';rankcert='ranks';rankdeps=[rank_source]
    else:
        rankpc=pc;rankcert=pc_ok;rankdeps=[base+'Input']
    emit(w,leavesmod,ns,[groups['term'],base+'Input'],[f'def leafTest (i : ℕ) := let t:=terms i;decide ({base}.quick t.x t.p=some t.val)'])
    emit(w,rankmod,ns,list(dict.fromkeys([groups['loss'],*little,*rankdeps,*extra])),[f'def rankTest (i : ℕ) := deletionCheck (fun _ _=>none) {rankpc} {small} Lmo{system}.atPrime {cap} {bound} ((lossWord i)>>>160) (deletions i)'])
    emit(w,gridmod,ns,[groups['loss'],atlas+'Table',*little],[f'def gridTest (j : ℕ) := deletionCheck {atlas}.cache {small} {small} Lmo{system}.atPrime {bound} {bound} 2 (deletions ({initial}+j))'])
    emit(w,gapmod,ns,[groups['prev'],*little],[f'def gapTest (q : ℕ) := decide (previous q=0) || checkedGap {small} {bound} q (previous q)'])
    leaf=checks(w,ns,'Leaf','leafTest',leaves,[leavesmod],tile=512,packet=16)
    ranked=checks(w,ns,'Rank','rankTest',initial,[rankmod],tile=384,packet=4)
    gridded=checks(w,ns,'Grid','gridTest',tail,[gridmod],tile=256,packet=4)
    gap=checks(w,ns,'Gap','gapTest',cut+1,[gapmod],tile=1536,packet=64)
    mod=ns+'Rough'
    emit(w,mod,ns,[shape,leaf,ranked,gridded,gap],[f'theorem admissible : GapSound gate := by\n  apply prevGate_sound {small_ok}\n  intro q h active\n  have t:=allGap q (by omega)\n  simpa only [gapTest,active,decide_false,Bool.false_or] using t',
        f'theorem loss_valid (i : ℕ) (hi : i<{jumps}) : (deletions i).Valid := by',
        f'  by_cases hr : i<{initial}',
        f'  · exact deletion_rank_check_ok (deletions i) {rankcert} {small_ok} Lmo{system}.index_actual (allRank i hr)',
        f'  · have h:=deletion_atlas_check_ok _ {atlas}.valid {small_ok} Lmo{system}.index_actual (allGrid (i-{initial}) (by omega))',
        f'    have eq : {initial}+(i-{initial})=i := by omega',
        '    simpa only [eq] using h',
        f'theorem rough : phi {x} ({cut}:ℕ).factorial={expected} := by',
        f'  have h:=root_of_entries admissible (fun j hj=>receipt_ok {base}.leaves (terms j) (of_decide_eq_true (allLeaf j hj)))',
        '    loss_valid',
        f'  have same : {small} {last}={small} {cut} := by decide +kernel',
        f'  rw [{small_ok} {last} (by decide),{small_ok} {cut} (by decide)] at same',
        f'  exact (phi_flat (by decide : {last}≤{cut}) same {x}).symm.trans h'])
    with (w/(mod+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.rough\n')
    save('graph-setup',[math]);save('extras',[leavesmod,rankmod,gridmod,gapmod]);print(ns,sizes)

if __name__=='__main__':
    out,e,raw,cap,base,atlas,pc,pc_ok,*extra=sys.argv[1:]
    make(out,int(e),raw,int(cap),base,atlas,pc,pc_ok,extra)
