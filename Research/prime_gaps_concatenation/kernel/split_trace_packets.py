"""Keep the original row bounds and let the kernel check shorter subproofs where necessary."""
from pathlib import Path
import re,sys
def proof(lo,n,cap):
    if n<=cap:return f'(by decide +kernel : batchCheck test {lo} {n}=true)'
    k=n//2
    return f'(batch_combine (lo:={lo}) (a:={k}) (b:={n-k}) {proof(lo,k,cap)} {proof(lo+k,n-k,cap)})'
def update(path,cap=32):
    src=path.read_text()
    def sub(m):
        lo,n=map(int,m.groups());t=proof(lo,n,cap)
        return f': batchCheck test {lo} {n}=true := by\n  first | decide +kernel | exact {t}'
    src,num=re.subn(r': batchCheck test (\d+) (\d+)=true := by decide \+kernel',sub,src)
    if num==0:raise ValueError(path)
    path.write_text('import SplitBatches\n'+src)
if __name__=='__main__':
    w=Path('.')
    for s in (w/f'dag{sys.argv[1]}-checks.txt').read_text().split():update(w/(s+'.lean'))
