// Emit least-factor bit planes and cumulative counts for an untrusted sieve.
// The Lean checker checks every strike and every cumulative count.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>

using U32=std::uint32_t;
using U64=std::uint64_t;
static void word(std::ostream& out,U32 value) {
    for(unsigned i=0;i<4;++i){out.put(static_cast<char>(value&255));value>>=8;}
}
int main(int argc,char** argv){
    if(argc!=5)return 2;
    U32 width=std::stoul(argv[1]),tiles=std::stoul(argv[2]),top=std::stoul(argv[3]);
    if(width%16||width>=65535||!tiles||top<7)throw std::invalid_argument("invalid grid");
    U64 span=30*(width/8);
    if(span*tiles>=U64(1)<<32)throw std::overflow_error("count exceeds four bytes");
    std::vector<bool> flags(top+1,true);
    for(U32 p=2;p<=top/p;++p)if(flags[p])
        for(U32 n=p*p;n<=top;n+=p)flags[n]=false;
    std::vector<U32> ps;
    for(U32 p=5;p<=top;++p)if(flags[p])ps.push_back(p);
    U32 levels=ps.size(),plane_count=std::bit_width(levels);
    std::array<int,30> residue{};residue.fill(-1);
    std::array<unsigned,8> rel{1,7,11,13,17,19,23,29};
    for(unsigned i=0;i<8;i++)residue[rel[i]]=i;
    std::ofstream out(argv[4],std::ios::binary);
    for(U32 v:{width,tiles,levels,plane_count})word(out,v);
    for(auto p:ps)word(out,p);
    std::vector<U32> counters(levels);
    std::vector<U32> codes(width);
    for(U32 tile=0;tile<tiles;++tile){
        U64 start=tile*span,end=start+span;
        std::fill(codes.begin(),codes.end(),levels);
        for(U32 i=levels;i-- >1;){
            U32 p=ps[i];
            for(U64 n=(start/p+1)*p;n<end;n+=p){
                auto r=residue[n%30];if(r>=0)codes[((n-start)/30)*8+r]=i;
            }
        }
        std::vector<std::uint8_t> planes((width/8)*plane_count,0);
        std::vector<U32> hist(levels+1,0);
        for(U32 j=0;j<width;++j){
            U32 code=codes[j];++hist[code];
            for(unsigned bit=0;code;code>>=1,++bit)
                if(code&1)planes[bit*(width/8)+j/8]|=std::uint8_t(1u<<(j%8));
        }
        out.write(reinterpret_cast<const char*>(planes.data()),planes.size());
        U32 survivors=width;
        for(U32 i=0;i<levels;++i){survivors-=hist[i];counters[i]+=survivors;word(out,counters[i]);}
    }
    if(!out)throw std::runtime_error("cannot write grid");
    std::cout<<tiles<<" intervals through "<<tiles*span<<", "<<levels<<" prime levels through "<<ps.back()<<"\n";
}
