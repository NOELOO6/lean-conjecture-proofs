#include <algorithm>
#include <array>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using I=long long;
using Key=std::pair<int,int>;
struct Terms { std::array<I,64> v{}; int len=0; };
Terms quotients(I n,I k) {
    Terms out;
    while(k) { auto r=n%k; out.v[out.len++]=n/k; n=k;k=r; }
    return out;
}
bool fits(const std::array<Terms,3>& rows) {
    if(rows[0].len!=rows[1].len || rows[0].len!=rows[2].len) return false;
    int degree=0;
    for(int i=0;i<rows[0].len;++i) {
        I a=rows[0].v[i], b=rows[1].v[i]-a, c=rows[2].v[i]-2*rows[1].v[i]+a;
        if(c<0 || c%2 || b<c/2) return false;
        degree+= c ? 2 : int(b>0);
    }
    return degree<=2;
}
bool check(I n,I step,I a,I b,I c) {
    if((a*n+c)%b || a*step%b) return false;
    std::array<Terms,3> s,q;
    for(int t=0;t<3;++t,n+=step) {
        I k=(a*n+c)/b;
        if(k<1 || k>n || std::gcd(n,k)!=1) return false;
        s[t]=quotients(n,k);q[t]=quotients(n*n,k*k);
        if(q[t].len!=2*s[t].len) return false;
    }
    return fits(s)&&fits(q);
}
int main(int argc,char** argv) {
    if(argc!=8) return 2;
    int base=std::atoi(argv[1]), stride=std::atoi(argv[2]), maxPeriod=std::atoi(argv[3]),
        maxConstant=std::atoi(argv[4]), maxQ=std::atoi(argv[5]),maxC=std::atoi(argv[6]);
    std::ofstream file(argv[7]); std::set<Key> seen;
    auto sweep=[&](int a,int b,int c,int mod){
        int period=mod/std::gcd(mod,stride),step=stride*period;
        if(period>maxPeriod || a*step%b) return;
        for(int r=0;r<period;++r) {
            int n=base+stride*r;
            if((a*n+c)%b || seen.contains({period,r})) continue;
            for(int delay=0;delay<4;++delay) {
                if(!check(n+I(step)*delay,step,a,b,c)) continue;
                seen.emplace(period,r);file<<period<<' '<<r<<' '<<a<<' '<<b<<' '<<c<<' '<<delay<<'\n';break;
            }
        }
    };
    for(int k=2;k<=maxConstant;++k) sweep(0,1,k,k*k);
    for(int b=1;b<=maxQ;++b) for(int a=1;a<=b;++a) if(std::gcd(a,b)==1)
        for(int h=1;h<=maxC;++h) {
            int d=2*a*b*b*h;
            std::set<int> mods={b,d,d*h,d*h*h};
            for(int x:{2,3,4,5,8,9,16}) { mods.insert(x*d);mods.insert(x*d*h); }
            for(int mod:mods) for(int sign:{-1,1}) sweep(a,b,sign*h,mod);
        }
    std::cerr<<seen.size()<<" partial congruence classes\n";return 0;
}
