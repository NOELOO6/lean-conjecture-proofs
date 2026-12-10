"""Recheck candidate residue classes with longer modulus and finer dyadic bounds."""
from pathlib import Path
import re
import sys
import palindrome_fast as verify

verify.PREC=160
verify.TOP=95
WIDTH=132

def clear(k,t):
    r=min(t+k-1,WIDTH)
    assert 2<=t<r
    mod=1<<r
    u=pow((1<<t)-1,pow(k,-1,1<<(r-2)),mod)
    assert pow(u,k,mod)==(1<<t)-1
    # At precision r there is a single candidate x<2^r, independently of its length.
    if f'{u:b}'==f'{u:b}'[::-1]:
        lo=verify.power(u,k,False);hi=verify.power(u,k,True)
        depth=min(k-1,verify.TOP)
        assert not any(verify.less(lo,((1<<depth)+1,a-depth)) and not verify.less(hi,(1,a))
                       for a in range(lo[0].bit_length()+lo[1]-1,hi[0].bit_length()+hi[1]))
    assert not verify.window(verify.reversal(u,r),k)

first=5;total=0;classes=0;hits=0
for name in sys.argv[1:]:
    text=Path(name).read_text().splitlines()
    m=re.fullmatch(r'odd_exponents=(\d+)\.\.(\d+) total=(\d+) residue_classes=(\d+) intervals_to_refine=(\d+)',text[-1])
    assert m
    a,b,num,count,left=map(int,m.groups())
    assert a==first and num==(b-a)//2+1 and len(text)-1==left
    for line in text[:-1]:
        _,ks,ts,small,large=line.split();k,t=int(ks),int(ts)
        assert a<=k<=b and k%2==1 and (small=='1' or large=='1')
        clear(k,t)
    first=b+2;total+=num;classes+=count;hits+=left
print(f'odd_exponents=5..{first-2} total={total} residue_classes={classes} refinements_cleared={hits} surviving_classes=0')
