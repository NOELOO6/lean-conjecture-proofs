"""Reproduce the original predecessor pages from the sieve cutoff alone."""
from pathlib import Path
import sys
from render_frozen import prime_counts
from render_revealed import packed
from render_forest import emit

def build(w, cutoff, name):
    primes=[q for q,flag in enumerate(prime_counts(cutoff)) if flag]
    before=dict(zip(primes[1:],primes))
    raw=w/'ledger-prev.bin'
    with raw.open('wb') as out:
        for q in range(cutoff+1):
            out.write(before.get(q,0).to_bytes(3,'little'))
    _,modules,definition=packed(w,name,'prev',raw,24)
    emit(w,name+'Gap',name,modules,[definition,'def previous (p : ℕ) := packedItem prevPages 24 64 p',f'def gate := prevGate previous {cutoff}'])

if __name__=='__main__':
    build(Path.cwd(),int(sys.argv[1]),sys.argv[2])
