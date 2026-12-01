"""Generate independent predecessor and rank certificates for the shared sieve."""
from pathlib import Path
from mmap import mmap,ACCESS_READ
from render_forest import emit
from render_revealed import checks,packed
import sys
def make(w,e,path):
    w=Path(w)
    ns='BaseLookups'+str(e);lg='SieveLedger'+str(e)
    cutoff=184 if e==5 else 400000
    orig='Loss5' if e==5 else 'WordCert14'
    cap=316 if e==5 else 1077203149
    rank=f'Lmo{e}.'+('smallRank' if e==5 else 'numericRank')
    rankpr=f'Lmo{e}.'+('small_rank_ok' if e==5 else 'numeric_rank_ok')
    dense='Loss5Input' if e==5 else 'Quick15Rank'
    table='Loss5Input' if e==5 else 'Word14Table'
    ranks=orig+('.ranks' if e==5 else '.oracle')
    s=ns+'GapInput'
    emit(w,s,ns,['LedgerLookups',lg+'Gap',dense],[f'def goodGap := gapTest {lg}.previous {rank} Lmo{e}.primeBit {cutoff}'])
    a=checks(w,ns,'Predecessors','goodGap',cutoff+1,[s],tile=2048,packet=64)
    emit(w,ns+'GapVerified',ns,[a],[f'theorem gaps : GapSound {lg}.gate :=',f'  covered_gaps {rankpr} Lmo{e}.primeBit_ok (fun q h=>allPredecessors q (by omega))'])
    k=0
    with open(path,'rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as terms,(w/'rank-lookups.bin').open('wb') as out:
        for i in range(len(terms)//18):
            r=terms[18*i:18*(i+1)]
            if r[17]>1:continue
            if int.from_bytes(r[:7],'little')>cap and e==5:continue
            out.write(i.to_bytes(4,'little')+r);k+=1
    stages=[s]
    if k:
        count,ms,pk=packed(w,ns,'rankRows',w/'rank-lookups.bin',176)
        assert k==count
        s=ns+'RankInput';emit(w,s,ns,['LedgerLookups',*ms,table],[pk,'def rankEntry (i : ℕ) := decodeReceipt ((packedItem rankRowsPages 176 64 i) >>> 32)',f'def goodRank (i : ℕ) := rankLeaf {orig}.pc {cap} (rankEntry i)'])
        b=checks(w,ns,'Rank','goodRank',count,[s],tile=64,packet=4)
        emit(w,ns+'RankVerified',ns,[b],[f'theorem ranks (i : ℕ) (h : i < {count}) : (rankEntry i).val = phi (rankEntry i).x (rankEntry i).p.factorial :=',f'  rank_leaf_ok {ranks} (allRank i h)'])
        stages.extend(ms+[s])
    (w/(ns+'-inputs.txt')).write_text('\n'.join(stages)+'\n')
    print(f'{cutoff+1} predecessor positions, {k} prime-rank terminals',flush=True)
    for label,th in [('Gap','gaps')]+([('Rank','ranks')] if k else []):
        with (w/(ns+label+'Verified.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.{th}\n')
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),sys.argv[2])
