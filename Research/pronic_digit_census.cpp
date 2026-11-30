#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
using U = std::uint64_t;
using Wide = __uint128_t;
struct Search {
    unsigned digits, lo, hi;
    std::array<U,20> ten{};
    std::array<std::uint64_t,20> nodes{};
    std::set<U> hits;
    explicit Search(unsigned width) : digits(width) {
        ten[0]=1;
        for(unsigned i=1; i<=digits; ++i) ten[i]=10*ten[i-1];
    }
    void visit(U k, unsigned width, unsigned used) {
        ++nodes[width];
        const Wide prod=Wide(k)*(k ? k-1 : 0);
        Wide tail=prod/ten[width];
        if (width && k>=ten[width-1] && prod>=ten[width-1]) {
            Wide q=tail;
            unsigned seen=used;
            while(q) {
                unsigned d=q%10;
                if(d!=lo && d!=hi) break;
                seen |= 1u<<(d==hi);
                q/=10;
            }
            if(!q && seen==3) hits.insert(k);
        }
        if(width==digits) return;
        unsigned last=unsigned(tail%10);
        for(U h=0;h<10;++h) {
            unsigned d=(last+(2*(k%10)+9)*h+(width==0?h*h:0))%10;
            if(d==lo || d==hi)
                visit(k+h*ten[width],width+1,used|(1u<<(d==hi)));
        }
    }
    void run() {
        for(lo=0;lo<10;++lo) for(hi=lo+1;hi<10;++hi) {
            // A product of consecutive integers ends in 0, 2 or 6.
            if(lo!=0 && lo!=2 && lo!=6 && hi!=2 && hi!=6) continue;
            visit(0,0,0);
        }
        std::cout<<"checked 0 <= k < "<<ten[digits]<<"\n";
        for(unsigned w=1;w<=digits;++w) std::cout<<"width "<<w<<" retained "<<nodes[w]<<"\n";
        for(U k:hits) std::cout<<"term "<<k<<"\n";
    }
};
int main(int argc,char **argv) {
    unsigned width=argc>1 ? std::atoi(argv[1]) : 18;
    if(width<1 || width>19) return 2;
    Search(width).run();
}
