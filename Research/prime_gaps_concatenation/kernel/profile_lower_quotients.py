"""Measure exact reuse of the quotient ranks in the original lower ten-quadrillion sieve."""
from pathlib import Path
import sys
import os
import subprocess as sp

here = Path(__file__).resolve().parent
build = Path(sys.argv[1]).resolve()
build.mkdir(exist_ok=True, parents=True)
source = (here / 'linked_trace.cpp').read_text()
mark = '        auto left=visit(x,prior);'
assert source.count(mark) == 1
source = source.replace(mark, '''        if(jump==Jump::cube){
            for(U32 k=prior+1;k<=i;++k) record_rank(x/ps[k]);
        }
''' + mark)
mark = 'class Trace {'
source = source.replace(mark, '''static std::vector<U64> rank_bits;
static constexpr U32 cuts[] = {200000, 861772, 2000000, 8000000, 32000000, 128000000, 512000000, 1077203149};
static std::array<U64,8> terms{}, fresh{};
static void record_rank(U64 v){
    if(v>cuts[7])throw std::runtime_error("unexpected quotient above the rank bound");
    const auto b=std::lower_bound(std::begin(cuts),std::end(cuts),v)-std::begin(cuts);
    ++terms[b]; auto& seen=rank_bits[v/64]; U64 flag=U64(1)<<(v%64);
    if(!(seen&flag)){++fresh[b]; seen|=flag;}
}
''' + mark)
source = source[:source.index('int main(int argc,char** argv)')]+'''int main(int argc,char** argv){
    if(argc < 3) return 2;
    rank_bits.resize(cuts[7]/64+1);
    for(int f=2;f<argc;f++){
        std::ifstream levels(argv[1]); if(!levels) throw std::runtime_error("missing limits");
        Trace trace(cuts[7],861772,levels,37,1800000,true,16,true,128);
        trace.forest(argv[f],"/dev/null","/dev/null");
    }
    for(unsigned b=0;b<8;++b)std::cerr << cuts[b] << " " << terms[b] << " " << fresh[b] << "\\n";
}'''
source = '#include <iostream>\n'+source
cpp=build/'profile.cpp'
cpp.write_text(source)
exe=build/'profile'
sp.run(['g++','-std=c++20','-O3',str(cpp),'-o',str(exe)],check=True)
if len(sys.argv)>2:
    queries=[Path(v).resolve() for v in sys.argv[2:]]
    caps=here/'compact-decimal14/limits200'
else:
    refs=Path(os.environ.get('LOWER_INPUTS',here/'native-count-release'))
    queries=sorted((refs/'lower').rglob('*.queries'),key=lambda p:int(p.stem.split('-')[1]))
    caps=refs/'lower.limits'
    ranges=[tuple(map(int,p.stem.split('-')[1:])) for p in queries]
    assert len(queries)==79 and ranges[0][0]==12 and ranges[-1][1]==19244
    assert all(a[1]==b[0] for a,b in zip(ranges,ranges[1:]))
with (build/'counts.txt').open('w') as f, (build/'bands.txt').open('w') as log:
    sp.run([str(exe),str(caps),*map(str,queries)],env=dict(os.environ,GRID_JUMP_BUDGET='128'),stdout=log,stderr=f,check=True)
counts=[list(map(int,l.split())) for l in (build/'counts.txt').read_text().splitlines()]
print('bound, rank reads, distinct quotients')
for row in counts: print(*row)
reads=sum(r[1] for r in counts)
if len(sys.argv)==2: assert reads==223446049, reads
print('total',reads,sum(r[2] for r in counts))
