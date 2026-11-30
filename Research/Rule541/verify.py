"""Replay the finite part of mw079's packed Rule 541 proof using Python integers.
The permanent frame occupies the reflected octant 0 ≤ x ≤ y ≤ 1300.
Run with python verify.py. No external data or packages are used.
"""
import hashlib
from collections import deque

width = 1302
periods = (4, 144, 100, 28, 44)
def ones(n): return (1 << n) - 1
def col(n): return sum(1 << (i * width) for i in range(n))
T = sum(ones(i+1) << (i*width) for i in range(1301))
C = col(1302)
D = sum(1 << ((i+1)*width+i) for i in range(1301))
FULL = ones(width*width)
def frame(g,s):
    h = g | s << (1301*width)
    return h | ((h & D) >> 1301)
def neigh(g):
    return ((g<<1)&(FULL^C))|((g>>1)&C), g>>1, g>>width, ((g<<width)&FULL)|((g>>width)&1)
def forward(g,s):
    gm=frame(g,s)
    l,r,u,d=neigh(gm)
    a=l^r; b=l&r; c=u^d; e=u&d
    p=a^c; f=b^e^(a&c); all4=b&e
    return (((~gm & ~(p&f)) & ~all4) | (gm & ((p&~f)|all4))) & T
def readers(g):
    filled=frame(g,((g>>1506414)&ones(429)) | (((g>>1631787)&ones(872))<<429))
    l,r,u,d=neigh(filled)
    return filled|l|r|u|d
def row(g,r,c,k): return (g>>(r*width+c)) & ones(k)
cols={k:col(k) for k in (48,96,144)}
def seg(g,r,c,k): return (g>>(r*width+c)) & cols[k]
def boundary(a,b,c,d):
    assert row(d,1300,0,429)==row(a,1156,0,429)
    assert seg(b,1253,381,48)==seg(a,1157,429,48)
    assert seg(a,1157,381,96)==seg(c,1205,429,96)
    assert row(c,1300,429,872)==row(a,1252,381,872)
    assert seg(c,1205,428,96)==seg(a,1157,380,96)
    assert seg(a,1157,428,48)==seg(b,1253,380,48)
def bit(g,i):return (g>>i)&1

def check():
    g,re,rd=1,0,0
    frames=deque(maxlen=145)
    window=[]
    for t in range(3944):
        frames.append(g)
        if t>=145: boundary(frames[0],frames[48],frames[96],frames[144])
        if 30<=t<3800:
            if t%2: assert not (bit(g,9116) and bit(g,10419)) and not bit(g,14325)
            else: assert bit(g,14325) or bit(g,15628)
        if 3500<=t<=3792:window.append(g)
        if t<240: s=ones(1301) if t else 0
        else: s=((re>>61347)&ones(429))|(((rd>>82840)&ones(872))<<429)
        re=((re<<429)&ones(61776))|((g>>1506414)&ones(429))
        rd=((rd<<872)&ones(83712))|((g>>1631787)&ones(872))
        g=forward(g,s)
    G,N={},{}
    for p in periods:
        varying=0
        for a,b in zip(window,window[p:]):varying|=a^b
        G[p]=T ^ (varying&T)
        N[p]=T ^ (readers(T^G[p])&T)
        assert G[p]&T==G[p] and N[p]&readers(T^G[p])==0
        for a,b in zip(window,window[p:]):assert ((a^b)&G[p])==0
    assert G[4]|G[144]|G[100]|G[28]|G[44]==T
    assert N[4]|N[144]|N[100]|N[28]|N[44]==T
    for i,p in enumerate(periods[1:]):
        for h in periods[i+2:]:assert G[p]&G[h]&G[4]==G[p]&G[h]
    X=T^G[144]
    for r,c,k in [(1300,0,1301),(1156,0,429),(1252,381,872)]:assert row(X,r,c,k)==0
    for c in (380,381,428,429):assert seg(X,1157,c,144)==0
    for b in (9116,10419,14325,15628):assert bit(G[4],b)
    digest=hashlib.sha256()
    for p in periods:
        for mask in (G[p],N[p]):digest.update(mask.to_bytes((width*width+7)//8,'little'))
    print('Verified 3799 boundary quadruples, 3770 corner tests and all certificate fields.')
    print('SHA-256 of ten masks in period order, little-endian:',digest.hexdigest())
if __name__=='__main__':check()
