// Emit untrusted bit planes of proper factors on short wheel intervals.
#include <algorithm>
#include <array>
#include <bit>
#include <cmath>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <stdexcept>
#include <vector>
using U64=std::uint64_t;
using U32=std::uint32_t;
using Words=std::vector<U64>;
using Planes=std::vector<Words>;
void number(std::ostream& out,const Words& w) {
    auto t=w.size();while(t && !w[t-1])--t;
    if(!t){out<<"0x0";return;}
    out<<"0x"<<std::hex<<w[t-1];
    while(--t)out<<std::setfill('0')<<std::setw(16)<<w[t-1];
    out<<std::dec;
}
void print(std::ostream& out,const Planes& p) {
    auto n=p.size();while(n && std::all_of(p[n-1].begin(),p[n-1].end(),[](U64 a){return !a;}))--n;
    for(std::size_t i=0;i<n;++i){if(i)out<<' ';number(out,p[i]);}
    out<<'\n';
}
int main(int argc,char** argv){
    if(argc!=5)return 2;
    U32 width=std::stoul(argv[1]);U64 start=std::stoull(argv[2]);unsigned count=std::stoul(argv[3]);
    if(width%64||!width||!count||!start||width>262144)throw std::invalid_argument("invalid tile");
    const auto outdir=std::filesystem::path(argv[4]);std::filesystem::create_directories(outdir);
    std::array<unsigned,8> residues{1,7,11,13,17,19,23,29};
    auto limit=static_cast<U32>(std::sqrt(30.L*(start+U64(count)*(width/8))))+2;
    std::vector<bool> flags(limit+1,true);std::vector<U32> primes;
    for(U32 p=2;p<=limit;++p)if(flags[p]){
        primes.push_back(p);
        if(p<=limit/p)for(U32 v=p*p;v<=limit;v+=p)flags[v]=false;
    }
    const U32 span=30*(width/8);
    for(unsigned t=0;t<count;++t){
        U64 base=start*30;
        std::vector<U32> least(span,0);
        for(U32 p:primes){
            if(p<=5)continue;
            U64 j=std::max(U64(p)*p,(base+p-1)/p*p);
            for(;j<base+span;j+=p){auto& a=least[j-base];if(!a)a=p;}
        }
        Planes a(32,Words(width/64)),b(48,Words(width/64));Words mask(width/64);
        auto set=[](Planes& ps,U32 i,U64 v){
            while(v){unsigned k=std::countr_zero(v);ps[k][i/64]|=U64(1)<<(i%64);v&=v-1;}
        };
        for(unsigned i=0;i<width;++i){
            U32 delta=30*(i/8)+residues[i%8];U64 n=base+delta;
            U64 f=least[delta];if(!f){f=1;mask[i/64]|=U64(1)<<(i%64);}
            set(a,i,f);set(b,i,n/f);
        }
        std::ofstream out(outdir/(std::to_string(start)+".txt"));print(out,a);print(out,b);number(out,mask);out<<'\n';
        if(!out)throw std::runtime_error("could not write complete factor packet");
        start+=width/8;
    }
}
