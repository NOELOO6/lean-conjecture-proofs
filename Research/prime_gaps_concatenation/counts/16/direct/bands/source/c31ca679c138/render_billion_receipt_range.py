"""Check the legacy receipt array directly so the final theorem applies at its original index."""
from pathlib import Path
from render_forest import emit
from render_revealed import checks
import sys

def make(w,e,level):
    if e==5:
        g='Atlas5';low,high,n,bound=0,2880,31,184;source='Loss5Input'
    else:
        g='Grid'+str(level);low,high={50:(0,50380800),200:(50380800,201523200),1000:(201523200,1006141440)}[level]
        n=6075094;bound=400000;source='Lmo15FactorLookup'
    ns=f'OriginalGrid{e}Through{level}';base=ns+'Source';lg=f'SieveLedger{e}'
    emit(w,base,ns,['GridReceiptRange',lg+'Term',g+'Table',source],[
        f'def test (i : ℕ) := checkGridRange {g}.cache Lmo{e}.primeBit {bound} {low} {high} ({lg}.terms i)'])
    root=checks(w,ns,'Receipt','test',n,[base],tile=4096,packet=16)
    emit(w,ns+'Verified',ns,[root],[
        f'theorem verified (i : ℕ) (h : i < {n}) (kind : ({lg}.terms i).kind=3)',
        f'    (low : {low}<({lg}.terms i).x) (high : ({lg}.terms i).x≤{high}) :',
        f'    ({lg}.terms i).val = phi ({lg}.terms i).x ({lg}.terms i).p.factorial :=',
        f'  grid_range_value {g}.valid Lmo{e}.primeBit_ok (allReceipt i h) kind low high'])
    with (w/(ns+'Verified.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.verified\n')
    return ns
if __name__=='__main__':make(Path.cwd(),int(sys.argv[1]),int(sys.argv[2]))
