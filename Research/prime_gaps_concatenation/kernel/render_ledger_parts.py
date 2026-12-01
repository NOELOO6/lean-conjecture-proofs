"""Separate exact deletion witnesses from the large sieve graph without trusting the separation."""
from mmap import mmap,ACCESS_READ
from pathlib import Path
import math,struct,sys
from render_forest import emit
from render_revealed import packed,checks
def partition(w,raw,ledger,e):
    raw=Path(raw);ledger=Path(ledger);w=Path(w)
    cap=316 if e==5 else 1077203149
    stats={};counts={}
    with raw.open('rb') as rf,mmap(rf.fileno(),0,access=ACCESS_READ) as nodes,Path(str(ledger)+'.terms').open('rb') as tf,mmap(tf.fileno(),0,access=ACCESS_READ) as terms,Path(str(ledger)+'.links').open('rb') as lf,mmap(lf.fileno(),0,access=ACCESS_READ) as links:
        def nat(src,at,n):return int.from_bytes(src[at:at+n],'little')
        N=len(nodes)//28;T=len(terms)//18
        assert len(nodes)==N*28 and len(links)==N*8 and len(terms)==T*18
        files={name:(w/(name+'.bin')).open('wb') for name in ['lowC','highC','wheel','rank','grid','cubic']}
        try:
            for i in range(T):
                b=i*18;x=nat(terms,b,7);p=nat(terms,b+7,3);v=nat(terms,b+10,7);kind=terms[b+17]
                group={0:'rank',1:'rank',2:'wheel',3:'grid',4:'cubic'}[kind]
                files[group].write(i.to_bytes(4,'little')+terms[b:b+18])
                size=next((k for k in (50380800,201523200,1006141440,1077203149,2499993750,11603983879) if x<=k),10**16)
                stats[group,size]=stats.get((group,size),0)+1
            for i in range(N):
                b=i*28;left,tag=struct.unpack_from('<II',links,i*8)
                if tag!=4294967294:continue
                x=nat(nodes,b,7);p=nat(nodes,b+7,3);a=nat(nodes,b+10,3);v=nat(nodes,b+13,7)
                if left<2147483648:
                    assert left<i;l=nat(nodes,28*left+13,7)
                else:
                    k=left-2147483648;assert k<T;l=nat(terms,18*k+10,7)
                assert a<=p and x//(a+1)<(a+1)**2 and l>=v and x>0
                needed=max(p,x//(a+1));group='lowC' if needed<=cap else 'highC'
                if group=='highC':stats['high x',x]=stats.get(('high x',x),0)+1
                rec=i | (x<<32) | (a<<88) | (p<<112) | ((l-v)<<136)
                files[group].write(rec.to_bytes(24,'little'))
        finally:
            for f in files.values():f.close()
        for k in files:counts[k]=(w/(k+'.bin')).stat().st_size//(24 if k.endswith('C') else 22)
        print('Partition:',counts,'sieve rows',N,'terminals',T,flush=True)
        for k,v in sorted(stats.items(),key=str):print('category',k,v,flush=True)
    return counts
def make(w,e):
    ns=f'LedgerMath{e}';w=Path(w);roots=[];groups=[]
    for group,bits in [('lowC',192),('wheel',176)]:
        path=w/(group+'.bin')
        if not path.stat().st_size:continue
        n,mods,pages=packed(w,ns,group,path,bits)
        groups.extend(mods);m=ns+group+'Table';low=group=='lowC'
        source='Lmo5Density' if e==5 else 'Quick15Rank'
        rank='Loss5' if e==5 else 'SmallJumpRank15';limit=316 if e==5 else 1077203149
        if low:
            extra=['Loss5Input'] if e==5 else ['SmallJumpRank15Input']
            body=[f'def cj (i : ℕ) := decodeJump (packedItem {group}Pages {bits} 64 i)',
                  f'def cjTest (i : ℕ) := goodJump {rank}.pc Lmo{e}.atPrime {limit} {184 if e==5 else 400000} (cj i)']
        else:
            extra=['DirectBases'] if e==5 else ['SegmentRoughTable']
            wheel='DirectBases' if e==5 else 'SegmentRough'
            body=[f'def wj (i : ℕ) := decodeReceipt ((packedItem {group}Pages {bits} 64 i)>>>32)',
                  f'def wjTest (i : ℕ) := wheelTest {wheel}.wheel17 (wj i)']
        emit(w,m,ns,['LedgerParts',*extra,*mods],[pages,*body]);roots.append(m)
        label='Cubes' if low else 'Wheels';test='cjTest' if low else 'wjTest'
        end=checks(w,ns,label,test,n,[m],tile=512 if low else 1024,packet=8 if low else 16)
        claim=ns+group+'Verified'
        if low:
            ls=[f'theorem small_cubes (i : ℕ) (h : i<{n}) : (cj i).loss=jumpLoss Nat.primeCounting Lmo{e}.atPrime (cj i).x (cj i).a (cj i).p :=',
                   f'  good_jump_ok {rank}.ranks Lmo{e}.index_actual _ (allCubes i h)'];th='small_cubes'
        else:
            ls=[f'theorem wheels (i : ℕ) (h : i<{n}) : (wj i).val=phi (wj i).x (wj i).p.factorial :=',
                f'  wheel_out {wheel}.wheel17_ok _ (allWheels i h)'];th='wheels'
        emit(w,claim,ns,[end],ls)
        with (w/(claim+'.lean')).open('a') as out:out.write(f'#print axioms FiroozCount.{ns}.{th}\n')
    if e==15:
        emit(w,'SmallJumpRank15Input','SmallJumpRank15',['Quick15Rank','Word14Table','Lmo15Index','TraceAccess'],[
          'def pc := preferDense Lmo15.numericRank WordCert14.pc 400000',
          'theorem ranks : ∀ t≤1077203149,pc t=t.primeCounting := preferDense_ok Lmo15.numeric_rank_ok WordCert14.oracle'])
    (w/(ns+'-digits.txt')).write_text('\n'.join(groups)+'\n')
    (w/(ns+'-sources.txt')).write_text('\n'.join(roots)+'\n')
if __name__=='__main__':
    e=int(sys.argv[1]);w=Path.cwd()
    partition(w,sys.argv[2],sys.argv[3],e);make(w,e)
