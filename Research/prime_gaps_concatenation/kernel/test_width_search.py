"""Cross-check every reported width candidate against direct concatenation residues."""
import re,subprocess,sys
def isprime(n):return n>=2 and all(n%p for p in range(2,int(n**0.5)+1))
def main(binary):
    bound=30000; qs=[q for q in range(7,128) if isprime(q)]
    primes=[p for p in range(2,bound+1) if isprime(p)]
    top=len(str(bound*len(primes)))
    coeff={(q,d):(2,0) for q in qs for d in range(1,top+1)}
    expected={};total=2
    for n,p in enumerate(primes[1:],2):
        total+=p; ds=len(str(p)); seen=set()
        for (q,d),(a,b) in coeff.items():
            mult=pow(10,ds+d,q);a=(a*mult+p)%q;b=(b*mult+pow(10,ds,q))%q
            coeff[q,d]=a,b
            if a==0 and b==0:seen.add(d)
        ds=len(str(n*p-1))
        if n>=16 and not(n%3==1 and total%3==0) and all(d in seen for d in range(5,ds+1)):
            expected[n]={d for d in seen if d<=ds}
    raw=subprocess.check_output([binary,str(bound),'127','5'],text=True,stderr=subprocess.DEVNULL)
    got={}
    for line in raw.splitlines():
        n=int(re.search(r'n=(\d+)',line)[1]);vs=list(map(int,line.split(' factors ')[1].split()))
        got[n]={i for i,v in enumerate(vs,1) if v}
    if expected!=got:
        missing=set(expected)^set(got)
        mismatch=[(i,expected[i],got[i]) for i in expected.keys()&got.keys() if expected[i]!=got[i]]
        raise ValueError((sorted(missing)[:5],mismatch[:5]))
    print('Independent prime-by-prime comparison agreed on all',len(expected),'candidate indices and their covered widths.')
if __name__=='__main__':main(sys.argv[1])
