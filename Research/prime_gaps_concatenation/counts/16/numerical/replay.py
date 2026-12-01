"""Reproduce the numerical counterexample input from its checked-in integer records."""
import argparse,hashlib,json,subprocess,tempfile
from pathlib import Path
from audit_decimal16 import audit

def digest(p):
    with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()

def compile_tool(cwd,source):
    out=cwd/source.stem
    subprocess.run(['g++','-std=c++20','-O3',str(source),'-o',str(out)],check=True)
    return out

def regenerate(root,work):
    trace=compile_tool(work,root/'source/linked_trace.cpp')
    for manifest in sorted((root/'lower').glob('lower-shard-*.txt')):
        for line in manifest.read_text().splitlines():
            lo,hi,n,_,sha=line.split();name='lower-'+lo+'-'+hi
            q=root/'lower'/(name+'.queries');ans=work/'actual.answers';raw=work/'graph.bin'
            subprocess.run([trace,'forest','861772','1077203149',root/'lower.limits',q,raw,ans,'37','1800000','jumps','16','32'],check=True,stdout=subprocess.DEVNULL)
            assert raw.stat().st_size==28*int(n) and digest(raw)==sha
            assert ans.read_bytes()==(root/'lower'/(name+'.answers')).read_bytes()
    upper=compile_tool(work,root/'source/sparse_high_counts.cpp')
    points=work/'upper.txt';coarse=work/'coarse.txt'
    subprocess.run([upper,'9999999999999999','861772','11603927040','46415216640','524478884','1973923502',points,coarse],check=True)
    assert digest(points)==digest(root/'upper-points.txt')
    counter=compile_tool(work,root/'source/wheel_hints.cpp');ranks=work/'ranks.txt'
    subprocess.run([counter,'9999999999999999','861772','99999999','32768',ranks],check=True)
    return audit(root/'lower',points,ranks)
if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--regenerate',action='store_true',help='rebuild every native mathematical trace and quotient rank');args=ap.parse_args()
    root=Path(__file__).parent.resolve()
    with tempfile.TemporaryDirectory() as t:
        result=regenerate(root,Path(t)) if args.regenerate else audit(root/'lower',root/'upper-points.txt',root/'published-rank-sum.txt')
    assert result==json.loads((root/'result.json').read_text())
    print(json.dumps(result,indent=2))
