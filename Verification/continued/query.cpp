#define main broad_search_main
#include "cover.cpp"
#undef main
#include <map>
struct Formula { int a,b; I c; };
std::vector<I> divisors(I n) {
    std::vector<I> out;
    for(I d=1;d*d<=n;++d)if(n%d==0){out.push_back(d);if(d!=n/d)out.push_back(n/d);}
    std::sort(out.begin(),out.end());return out;
}
const std::vector<Formula>& formulas(I step) {
    static std::map<I,std::vector<Formula>> cache;
    auto [it,fresh]=cache.try_emplace(step);auto& fs=it->second;
    if(fresh){
        auto ds=divisors(step);
        for(I k:ds) if(k>1 && k%2 && step%(k*k)==0) fs.push_back({0,1,k});
        for(I b:ds) { if(2*b*b>step) break;
            if(step%(2*b*b))continue;
            for(I a:ds){if(a>b) break;
                if(std::gcd(a,b)!=1 || step%(2*a*b*b))continue;
                for(I c:divisors(step/(2*a*b*b))){
                    fs.push_back({int(a),int(b),-c});if(a<b)fs.push_back({int(a),int(b),c});
                }
            }
        }
    }
    return fs;
}
extern "C" int certificate(int base,int stride,int m,int residual,I* out) {
    I step=I(stride)*m,n=base+I(stride)*residual;
    for(const auto& f:formulas(step)) {
        if((f.a*n+f.c)%f.b)continue;
        for(int delay:{1,0,2,3,4}) {
            if(!check(n+delay*step,step,f.a,f.b,f.c))continue;
            out[0]=f.a;out[1]=f.b;out[2]=f.c;out[3]=delay;return 1;
        }
    }
    return 0;
}
