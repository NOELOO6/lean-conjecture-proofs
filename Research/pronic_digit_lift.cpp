#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
using U = __uint128_t;
std::string decimal(U x) {
    std::string s;
    do {s.push_back(char('0'+x%10)); x/=10;} while(x);
    std::reverse(s.begin(),s.end());return s;
}
struct Lift {
    unsigned digits,lo,hi;
    std::array<U,33> ten{};
    std::array<std::uint64_t,33> nodes{};
    std::set<U> hits;
    explicit Lift(unsigned d):digits(d) {
        ten[0]=1;
        for(unsigned i=1;i<=digits;++i) ten[i]=10*ten[i-1];
    }
    // q is floor(k(k-1)/10^w). Only the quotient and residue k are needed to lift.
    void walk(U k, U q, unsigned w, unsigned seen) {
        ++nodes[w];
        if(w && k>=ten[w-1] && k>=2) {
            U rem=q; unsigned mask=seen;
            while(rem) {
                unsigned d=rem%10;
                if(d!=lo && d!=hi) break;
                mask|=1u<<(d==hi);
                rem/=10;
            }
            if(!rem && mask==3) hits.insert(k);
        }
        if(w==digits) return;
        U c=q; // current h=0. Each next quotient numerator grows by 2k+(2h+1)10^w-1.
        U add=2*k+ten[w]-1;
        unsigned last=q%10, inc=add%10, incStep=w==0?2:0;
        for(unsigned h=0;h<10;++h) {
            if(last==lo || last==hi)
                walk(k+h*ten[w],c/10,w+1,seen|(1u<<(last==hi)));
            c+=add;add+=2*ten[w];
            last+=inc;if(last>=10)last-=10;
            inc+=incStep;if(inc>=10)inc-=10;
        }
    }
    void run() {
        for(lo=0;lo<10;++lo) for(hi=lo+1;hi<10;++hi) {
            if(lo!=0 && lo!=2 && lo!=6 && hi!=2 && hi!=6) continue;
            walk(0,0,0,0);
        }
        std::cout<<"checked 0 <= k < "<<decimal(ten[digits])<<"\n";
        for(unsigned w=1;w<=digits;++w) std::cout<<"width "<<w<<" retained "<<nodes[w]<<"\n";
        for(U k:hits) std::cout<<"term "<<decimal(k)<<"\n";
    }
};
int main(int argc,char **argv) {
    unsigned width=argc==2 ? std::atoi(argv[1]) : 19;
    if(width<1 || width>32) return 2;
    Lift(width).run();
}
