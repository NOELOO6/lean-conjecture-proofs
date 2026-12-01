// Untrusted segmented sieve for the exact points requested by the upper prime losses.
// The two endpoint counts are separate Lean theorems. Intermediate counts are hints.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>
using U = std::uint64_t;
struct Query { U q, index, stop; };
std::vector<U> primes(U n) {
    std::vector<bool> flags(n+1,true);
    std::vector<U> result;
    for (U p=2;p<=n;++p) if(flags[p]) {
        result.push_back(p);
        if(p<=n/p) for(U i=p*p;i<=n;i+=p) flags[i]=false;
    }
    return result;
}
int main(int argc,char** argv) {
    if(argc!=9)return 2;
    U x=std::stoull(argv[1]),y=std::stoull(argv[2]),lo=std::stoull(argv[3]),hi=std::stoull(argv[4]);
    U rank=std::stoull(argv[5]),last=std::stoull(argv[6]);
    if(lo%2||hi%2||lo>=hi||lo<4||y>1000000||y*y<hi||hi>50000000000ULL)throw std::invalid_argument("unsupported interval");
    auto ps=primes(y);
    std::vector<Query> qs;
    for(std::size_t i=ps.size();i>0;--i) {
        U q=ps[i-1];
        if(q<=x/q/q)break;
        U stop=x/q+1;
        if(stop<lo||hi<stop)throw std::invalid_argument("query outside anchors");
        qs.push_back({q,i-1,stop});
    }
    std::ofstream out(argv[7]),blocks(argv[8]);
    out<<"prime index exclusive_end rank loss\n";
    blocks<<"exclusive_end rank\n"<<lo<<" "<<rank<<"\n";
    constexpr U span=1<<20;
    std::vector<U> live((span/2+63)/64);
    U sum=0,atrank=0;std::size_t query=0;
    for(U base=lo;base<hi;base+=span) {
        U end=std::min(base+span,hi);
        std::fill(live.begin(),live.end(),~U(0));
        for(U p:ps) {
            if(p==2)continue;
            if(p>(end-1)/p)break;
            U first=std::max(p*p,(base+p-1)/p*p);
            if(!(first%2))first+=p;
            for(U pos=(first-base)/2;pos<(end-base)/2;pos+=p)
                live[pos/64]&=~(U(1)<<(pos%64));
        }
        U at=0;
        auto consume=[&](U stop) {
            U target=(stop-base)/2;
            if(at>target)throw std::logic_error("unordered sparse query");
            while(at<target) {
                unsigned bit=at%64,take=std::min<U>(64-bit,target-at);
                U mask=take==64?~U(0):(U(1)<<take)-1;
                rank+=std::popcount((live[at/64]>>bit)&mask);at+=take;
            }
        };
        while(query<qs.size()&&qs[query].stop<=end) {
            auto [q,index,stop]=qs[query++];
            consume(stop);
            U loss=1+rank-index;
            out<<q<<" "<<index<<" "<<stop<<" "<<rank<<" "<<loss<<"\n";
            sum+=loss;atrank+=rank;
        }
        consume(end);
        blocks<<end<<" "<<rank<<"\n";
    }
    if(query!=qs.size()||rank!=last||!out||!blocks)throw std::runtime_error("endpoint or output mismatch");
    std::cout<<query<<" upper prime losses, sum "<<sum<<", prime-count sum "<<atrank<<", last rank "<<rank<<"\n";
}
