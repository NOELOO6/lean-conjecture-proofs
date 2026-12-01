"""Regenerate the original terminal array and select its twelve cubic receipts."""
from pathlib import Path
from mmap import mmap,ACCESS_READ
from hashlib import file_digest
import os,subprocess as sp
from render_forest import settings,configuration,emit
from render_frozen import prime_counts
from render_revealed import packed

w=Path.cwd()
os.environ.update(LOSS_DIRECT='1',LOSS_SCOPED='1',LOSS_RANK='16',LOSS_GRID='1000')
x,y,_,_,cap,_,_,_=settings(15)
ps=[i for i,b in enumerate(prime_counts(y)) if b]
limits=w/'full-direct.limits';limits.write_text(''.join(f'{q} {t}\n' for q,t in sorted(configuration(15,ps).items())))
qs=w/'full-direct.queries';qs.write_text(f'{x} {ps[-1]}\n')
sp.run([str(w/'linked-trace'),'forest',str(y),str(cap),str(limits),str(qs),'full-direct.bin','full-direct.answers','37','26000000','jumps','16','32'],
       check=True,env=dict(os.environ,PHI_LEDGER=str(w/'ledger')))
terms=w/'ledger.terms'
with terms.open('rb') as f:assert file_digest(f,'sha256').hexdigest()=='b55ea50d7e476128c23646d23b234fa5b807ca98495b9c54c0d4725a7d039c20'
with terms.open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as data,(w/'cubic.bin').open('wb') as out:
    for i in range(len(data)//18):
        if data[18*i+17]==4:out.write(i.to_bytes(4,'little')+data[18*i:18*(i+1)])
assert (w/'cubic.bin').stat().st_size==12*22
size,modules,pages=packed(w,'SieveLedger15','term',terms,144)
assert size==6075094
emit(w,'SieveLedger15Term','SieveLedger15',modules,[pages,'def terms (i : ℕ) := decodeReceipt (packedItem termPages 144 64 i)'])
(w/'original-term-modules.txt').write_text('\n'.join(modules)+'\n')
