// Upper bound on the number of distinct continuations, using the rectangles of NOTE.md.
// All rectangle boundaries and threshold comparisons are exact in Z[phi].
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <utility>
#include <vector>

using Integer=std::int64_t;
struct Golden { int a,b; };
Golden operator+(Golden u,Golden v){return {u.a+v.a,u.b+v.b};}
Golden operator-(Golden u,Golden v){return {u.a-v.a,u.b-v.b};}
Golden operator*(int n,Golden u){return {n*u.a,n*u.b};}

struct Floors {
    int radius;
    std::vector<int> phi;
    explicit Floors(int n):radius(5*n+40),phi(2*radius+1) {
        for (int b=-radius;b<=radius;++b) {
            // sqrt supplies an estimate. The following integer tests give floor(sqrt(5*b*b)) exactly.
            Integer v=5LL*b*b, r=std::sqrt((long double)v);
            while ((r+1)*(r+1)<=v) ++r;
            while (r*r>v) --r;
            // For b>0 floor(b*phi)=floor((b+sqrt(5*b*b))/2).
            // Negation reverses sign, and b*phi is irrational for b!=0.
            const int positive=(std::abs(b)+r)/2;
            phi[b+radius]=b<0 ? -positive-1 : positive;
        }
    }
    int floor(Golden u)const {return u.a+phi.at(u.b+radius);}
    int ceil(Golden u)const {return floor(u)+(u.b!=0);}
    // Integer A with z=A+B*phi in [left,right] and z'=A+B*(1-phi) in (low,high).
    std::pair<int,int> range(int B,Golden left,Golden right,Golden low,Golden high) const {
        const Golden re{0,B},conj{B,-B};
        return {std::max(ceil(left-re),floor(low-conj)+1),
                std::min(floor(right-re),ceil(high-conj)-1)};
    }
    bool strictlyLess(Golden u,Golden v)const {
        Golden d=u-v;
        return floor(d)<0;
    }
};

Integer ceilDiv(Integer v,int n) {
    return v>=0?(v+n-1)/n:v/n;
}
Integer floorDiv(Integer v,int n) {
    return v>=0?v/n:-((-v+n-1)/n);
}

struct Result { Integer core, inputMerges, outputMerges, exterior; };
Result upper_bound(int n) {
    const Golden zero{0,0},one{1,0},beta{-1,1},phi{0,1};
    const Golden m[2]={one,beta},lo[2]={-1*one,beta},hi[2]={beta,phi};
    Floors f(n);
    std::vector<Integer> fib{0,1};
    while (fib.back()<=2*n+4) fib.push_back(fib.back()+fib[fib.size()-2]);
    fib.push_back(fib.back()+fib[fib.size()-2]);
    Result out{};
    const int span=2*n+8;
    for (int B=-span;B<=span;++B) {
        for (int a=0;a<2;++a) for (int b=0;b<2;++b) {
            auto [first,last]=f.range(B,-1*m[b],n*m[a],lo[b]-n*hi[a],hi[b]-n*lo[a]);
            out.core+=std::max(0,last-first+1);
        }
        for (int a=0;a<2;++a) {
            // Both output flags are reachable. At the upper end of z no continuation can start with output one.
            auto [first,last]=f.range(B,n*m[a]-beta,n*m[a],lo[1]-n*hi[a],hi[0]-n*lo[a]);
            out.outputMerges+=std::max(0,last-first+1);
        }
        for (int b=0;b<2;++b) {
            // Both input flags are reachable. Only lengths with F_k^2<=5n can distinguish here.
            auto [first,last]=f.range(B,zero,n*beta-2*one,lo[b]-n*beta,hi[b]-n*beta);
            for(int A=first;A<=last;++A) {
                bool distinguish=false;
                for(int k=3;k+1<(int)fib.size() && fib[k]*fib[k]<=5LL*n;++k) {
                    Integer d=fib[k]*A+fib[k+1]*B;
                    Integer low=std::max(fib[k-1],ceilDiv(d,n));
                    Integer high=std::min(fib[k]-1,floorDiv(d+fib[k-b]-1,n));
                    if(low<=high) {distinguish=true;break;}
                }
                out.inputMerges+=!distinguish;
            }
        }
    }
    // An exterior continuation has input zero. For a fixed B and length there is at most
    // one A with -F_(k-b)<F_k*A+F_(k+1)*B<=0. Enumerate these accepting pairs exactly.
    // The output flag changes the allowed suffix range; the input flag has no effect.
    using Suffix=std::pair<int,int>;
    using Profile=std::vector<Suffix>;
    std::set<Profile> exterior;
    for (int b=0;b<2;++b) {
        for(int B=-span;B<=span;++B) {
            std::map<int,Profile> perA;
            for(int k=2;k+1<(int)fib.size() && fib[k]<=2*n+4;++k) {
                Integer F=fib[k],G=fib[k+1],v=(-B*G)%F;
                if(v<0)v+=F;
                if(v>=fib[k-b])continue;
                int A=(-v-B*G)/F;
                Golden z{A,B},zp{A+B,-B};
                if(!f.strictlyLess(z,-1*m[b]))continue;
                if(!f.strictlyLess(lo[b]-n*phi,zp) || !f.strictlyLess(zp,hi[b]+n*one))continue;
                perA[A].push_back({k-2,(int)v});
            }
            for(auto &entry:perA)exterior.insert(std::move(entry.second));
        }
    }
    out.exterior=exterior.size();
    return out;
}
int main(int argc,char** argv) {
    int begin=std::atoi(argv[1]),end=std::atoi(argv[2]);
    for(int n=begin;n<=end;++n) {
        if (n<4 || n>1000000) return 3;
        auto a=upper_bound(n);Integer upper=a.core-a.inputMerges-a.outputMerges+a.exterior;
        Floors floors(n);
        const Integer proposed=2LL*n*n+floors.floor({n,n})+1;
        std::cout<<n<<" "<<upper<<" "<<proposed-upper<<" "<<a.core<<" "<<a.inputMerges<<" "<<a.outputMerges<<" "<<a.exterior<<std::endl;
    }
}
