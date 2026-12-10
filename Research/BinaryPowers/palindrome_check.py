"""Certify exclusion for palindromic odd bases with at least two leading and trailing ones."""
import sys
try:
    import gmpy2
    integer=gmpy2.mpz
except ImportError:
    integer=int

def allowed(n,k):
    origin=1<<(k-1)
    if n<origin or n>>(n.bit_length()-k)!=origin:
        return False
    while n>origin:
        if n%2:n>>=1
        elif n%(1<<k)==0:n>>=k
        else:return False
    return n==origin

def reversal(n,r):
    return int(f'{n:0{r}b}'[::-1],2)

def window(me,k,r):
    lo=integer(me)**k
    hi=integer(me+1)**k
    # An admissible integer with leading 1 and k-1 zeros belongs to
    # [2^a,2^a(1+2^(1-k))). Scaling by 2^(k(L-r)) preserves these windows.
    for a in range(lo.bit_length()-1,hi.bit_length()):
        if (lo<<(k-1)) < ((integer(1)<<a)*((1<<(k-1))+1)) and (integer(1)<<a)<hi:
            return True
    return False

def process(k):
    remaining=[]
    tested=0
    for t in range(2,(4*k-1).bit_length()):
        r=t+k-1
        mod=1<<r
        inv=pow(k,-1,1<<(r-2))
        u=pow((1<<t)-1,inv,mod)
        assert u%4==3 and pow(u,k,mod)==(1<<t)-1
        # Every small base in this residue class must equal u.
        if f'{u:b}'==f'{u:b}'[::-1]:
            assert not allowed(integer(u)**k,k), (k,t,u)
        z=reversal(u,r)
        if window(z,k,r):remaining.append(t)
        tested+=1
    return tested,remaining

if __name__=='__main__':
    first,last=map(int,sys.argv[1:])
    count=0;unresolved=[]
    for k in range(first,last+1,2):
        tested,rest=process(k)
        count+=tested
        if rest:unresolved.append((k,rest))
    print(f'odd_exponents={first}..{last} total={(last-first)//2+1} residue_classes={count} surviving_windows={unresolved}')
