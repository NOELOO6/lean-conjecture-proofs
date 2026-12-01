"""Generate candidate divisors for independent replay of the extended proof."""
from pathlib import Path
import json
from generate_window import first_primes, factor_many
values=[int(t) for t in Path("universal-primes.txt").read_text().split()]
base=10**16
small=first_primes(4093)
end=values[-1]
marked=bytearray(end-base+1)
for p in small:
    off=(-base)%p
    marked[off::p]=b'\1'*len(marked[off::p])
primes=set(values)
remaining=[n for n in range(base+1,end+1) if not marked[n-base] and n not in primes]
facts={n:min(fs) for n,fs in factor_many(remaining).items()}
assert all(1<f<n and n%f==0 and f<2**27 for n,f in facts.items())
Path('universal-factors.json').write_text(json.dumps(facts,separators=(',',':')))
print(f'{len(values)} candidate primes and {len(facts)} proper divisors')
