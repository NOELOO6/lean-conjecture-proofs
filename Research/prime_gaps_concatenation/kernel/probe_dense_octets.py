"""Benchmark real cubic rows with a directly indexed, exact count per byte.
Only sample pages are populated. The fixed-height search matches a full table."""
from bisect import bisect_right
from pathlib import Path
import mmap,sys
from render_frozen import prime_counts
from render_forest import emit
w,raw=map(Path,sys.argv[1:3])
k=128
window=8*k
small=prime_counts(861772);ps=[i for i in range(len(small)) if small[i]]
intervals=[(450048,450176),(900480,900608),(1350528,1350656)]
wanted=set();reads=0
with (raw/'deletions.bin').open('rb') as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as data:
    for s,e in intervals:
        for i in range(s,e):
            a=21*i
            x,lo,hi,val,kind=[int.from_bytes(data[a+j:a+j+k],'little') for j,k in [(0,7),(7,3),(10,3),(13,7),(20,1)]]
            assert kind==1
            for j in range(bisect_right(ps,lo),bisect_right(ps,hi)):
                t=x//ps[j]
                if t:
                    reads+=1;wanted.add(t//window)
sieve=prime_counts((max(wanted)+1)*window)
pages={};count=prev=0
for page in sorted(wanted):
    s=page*window
    count+=sieve[prev:s].count(1)
    packed=bytearray()
    for lo in range(s,s+window,8):
        mask=sieve[lo:lo+8];prefix=bits=0
        for j,flag in enumerate(mask):
            prefix+=flag;bits|=prefix<<(4*j)
        packed.extend((count*2**32+bits).to_bytes(7,'little'));count+=prefix
    prev=s+window;pages[page]=hex(int.from_bytes(packed,'little'))
def tree(values,lo,hi,variable):
    if not values:return '0'
    if hi==lo+1:return values[0][1]
    mid=(lo+hi)//2
    ix=bisect_right(values,(mid-1,chr(0x10ffff)))
    return f'(if {variable}<{mid} then {tree(values[:ix],lo,mid,variable)} else {tree(values[ix:],mid,hi,variable)})'
ns='OctetRankBench';buckets={}
for pg,data in pages.items():buckets.setdefault(pg//128,[]).append((pg,data))
files=[];where=[]
for bucket,part in sorted(buckets.items()):
    m='OctetBenchData'+str(bucket);files.append(m);where.append((bucket,'bucket'+str(bucket)+' p'))
    body=[f'def bucket{bucket} (p : ℕ) := '+tree(part,128*bucket,128*(bucket+1),'p')]
    emit(w,m,ns,['DagPackets'],body)
emit(w,'OctetBenchTable',ns,files,['def data (p : ℕ) := '+tree(where,0,1024,'(p/128)'),
    f'def pc (t : ℕ) := let word:=(data (t/{window}) >>> (56*((t/8)%{k}))) % (2^56); word/2^32 + ((word >>> (4*(t%8)))%16)'])
files+=['OctetBenchTable']
# Use exactly the same numerical domain and original rows as the existing proof.
emit(w,'OctetBenchOriginals','SharedLower16',['SharedLower16lossTable','LinkedLossReceipts','Quick16Rank','Lmo16Index','OctetBenchTable'],[
    'def alternate (i : ℕ) := deletionCheck (fun _ _=>none) OctetRankBench.pc Lmo16.numericRank Lmo16.atPrime 1077203149 861772 ((lossWord i)>>>160) (deletions i)'])
files+=['OctetBenchOriginals']
for name,source in [('Existing','rankTest'),('Direct','alternate')]:
    for s,e in intervals:
        statements=[]
        for i in range(s,e,4):
            statements.append(f'private theorem block{i} : batchCheck {source} {i} 4=true := by decide +kernel')
        emit(w,'Octet'+name+str(s),'SharedLower16',['SharedLower16RankTest' if name=='Existing' else 'OctetBenchOriginals'],statements)
(w/'octet-bench-inputs.txt').write_text('\n'.join(files)+'\n')
print(f'{sum(e-s for s,e in intervals)} original cubic deletions, {reads} nonzero rank queries, {len(pages)} of 97,190 possible pages populated',flush=True)
