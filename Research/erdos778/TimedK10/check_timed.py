"""Check a K10 Breaker certificate. No game search or potential estimates are used."""
import hashlib
import itertools
import sys
from pathlib import Path

certificate = Path(sys.argv[1])
horizon = int(sys.argv[2])
vertices = range(10)
edges = tuple(itertools.combinations(vertices, 2))
index = {pair: i for i, pair in enumerate(edges)}
all_edges = (1 << len(edges)) - 1
cliques = [sum(1 << index[e] for e in itertools.combinations(c, 2))
           for c in itertools.combinations(vertices, 4)]
permutations = []
for a, b in edges:
    permutation = tuple(b if x == a else a if x == b else x for x in vertices)
    image = [index[tuple(sorted((permutation[i],permutation[j])))] for i,j in edges]
    permutations.append([(i,j) for i,j in enumerate(image) if i<j])

def fail(msg):
    raise ValueError(f'certificate line {line_no}: {msg}')

def key(r,b):
    return (r << len(edges)) | b

def bits(number):
    while number:
        lo = number & -number
        yield lo.bit_length()-1
        number ^= lo

def canonical(r,b):
    labels=[0]*10
    order=list(vertices)
    for _ in vertices:
        keys=[(labels[i],sum(1<<(4*labels[j]) for j in vertices if i!=j and r & (1<<index[tuple(sorted((i,j)))])),
               sum(1<<(4*labels[j]) for j in vertices if i!=j and b & (1<<index[tuple(sorted((i,j)))]))) for i in vertices]
        order.sort(key=keys.__getitem__)
        rank={k:i for i,k in enumerate(sorted(set(keys)))}
        new=[rank[k] for k in keys]
        if new==labels or len(rank)==10:break
        labels=new
    bitperm=[1<<index[tuple(sorted((order[i],order[j])))] for i,j in edges]
    return tuple(sum(1<<k for k,bit in enumerate(bitperm) if bit&c) for c in (r,b))

states = set()
with certificate.open() as src:
    for line_no,line in enumerate(src,1):
        _,r,b,*_ = line.split()
        k = key(int(r,16),int(b,16))
        if k in states:fail('repeated node')
        states.add(k)
if 0 not in states:fail('empty board absent')

nodes=leaves=depth=reply_count=0
with certificate.open() as src:
    for line_no,line in enumerate(src,1):
        tag,red,blue,*data = line.split()
        r,b = int(red,16),int(blue,16)
        if r.bit_count()>horizon:fail('horizon exceeded')
        if (r|b)&~all_edges or r&b or r.bit_count()!=b.bit_count():fail('bad position')
        free = all_edges ^ (r|b)
        depth = max(depth,r.bit_count())
        if tag == 'P':
            leaves += 1
            pairs = [int(x,16) for x in data]
            occupied=0
            for p in pairs:
                if p.bit_count()!=2 or p&~free or p&occupied:fail('invalid edge pairing')
                occupied |= p
            if any(not any((p & c)==p for p in pairs) for c in cliques if not c&b and (c&~r).bit_count() <= horizon-r.bit_count()):
                fail('an unblocked four-clique has no matched edge pair')
        elif tag == 'N':
            nodes += 1
            replies = [tuple(map(int,s.split(','))) for s in data]
            covered = set()
            for i,j in replies:
                if not (0<=i<len(edges) and 0<=j<len(edges) and i!=j):fail('bad move')
                if i in covered or not ((free>>i)&1 and (free>>j)&1):fail('illegal reply')
                covered.add(i)
                if key(*canonical(r|(1<<i),b|(1<<j))) not in states:fail('child record absent')
            reply_count+=len(covered)
            # Generate actual transpositions preserving the entire colored board.
            swaps = []
            for transposition in permutations:
                if all(not (((r>>i)^(r>>j)|(b>>i)^(b>>j))&1)
                       for i,j in transposition):
                    swaps.extend(transposition)
            while True:
                old=len(covered)
                for i,j in swaps:
                    if i in covered or j in covered:covered.update((i,j))
                if len(covered)==old:break
            if len(covered)!=free.bit_count() or not covered:fail('Alice reply missing')
        else:fail('unknown node')
print(f'K10 verified. {nodes} branching positions, {leaves} pairing certificates, '
      f'{reply_count} representative replies, maximum depth {depth} complete rounds.')
with certificate.open('rb') as src:
    print('SHA-256',hashlib.file_digest(src,'sha256').hexdigest())
