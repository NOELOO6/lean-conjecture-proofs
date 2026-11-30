"""Exact outward-rounded dyadic enclosures for the palindrome certificates."""
import sys
from palindrome_check import allowed, reversal

PREC=80
WIDTH=45
TOP=28

def product(a,b,up):
    v=a[0]*b[0]
    shift=max(0,v.bit_length()-PREC)
    raw=(v+((1<<shift)-1 if up else 0))>>shift
    return raw,a[1]+b[1]+shift

def power(x,k,up):
    v,e=(1,0),(x,0)
    while k:
        if k&1:v=product(v,e,up)
        k>>=1
        if k:e=product(e,e,up)
    return v

def less(a,b):
    x,i=a;y,j=b
    l=x.bit_length()+i;r=y.bit_length()+j
    if l!=r:return l<r
    if i>=j:return x<<(i-j)<y
    return x<y<<(j-i)

def window(z,k):
    lo=power(z,k,False);hi=power(z+1,k,True)
    depth=min(k-1,TOP)
    for a in range(lo[0].bit_length()+lo[1]-1,hi[0].bit_length()+hi[1]):
        if less(lo,((1<<depth)+1,a-depth)) and less((1,a),hi):return True
    return False

def process(k):
    remnants=[];count=0
    for t in range(2,(4*k-1).bit_length()):
        r=min(t+k-1,WIDTH)
        assert r>=t+1
        mask=(1<<r)-1
        u=pow((1<<t)-1,pow(k,-1,1<<(r-2)),mask+1)
        assert pow(u,k,mask+1)==(1<<t)-1
        z=reversal(u,r)
        if f'{u:b}'==f'{u:b}'[::-1]:
            # First check the widened leading window to avoid large exact integer powers.
            lo=power(u,k,False);hi=power(u,k,True)
            depth=min(k-1,TOP)
            overlap=any(less(lo,((1<<depth)+1,a-depth)) and not less(hi,(1,a))
                        for a in range(lo[0].bit_length()+lo[1]-1,hi[0].bit_length()+hi[1]))
            if overlap:assert not allowed(u**k,k),(k,t,u)
        if window(z,k):remnants.append(t)
        count+=1
    return count,remnants

if __name__=='__main__':
    first,last=map(int,sys.argv[1:])
    assert first>=5 and last>=first and first%2==last%2==1
    total=0;bad=[]
    for k in range(first,last+1,2):
        count,left=process(k);total+=count
        if left:bad.append((k,left))
    print(f'odd_exponents={first}..{last} total={(last-first)//2+1} residue_classes={total} surviving_windows={bad}')
