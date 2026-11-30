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

int main(int argc, char** argv) {
    if (argc != 5) return 2;
    const int base=std::atoi(argv[1]), stride=std::atoi(argv[2]), cap=std::atoi(argv[3]), width=std::atoi(argv[4]);
    for (int m=1; m<=cap; m+=2) {
        int first=base;
        while(first%m) first+=stride;
        const I step=static_cast<I>(m)*stride;
        const I n=first+4*step;
        // k = a/b*n + offset/b. Enumerate nearby initial k, with slope integral in the progression parameter.
        bool done=false;
        for(int b=1; b<=160 && !done; ++b) if(step%b==0) {
          for(int a=1;a<=b && !done;++a) if(std::gcd(a,b)==1) {
            const I middle=a*n/b;
            for(int offset=0;offset<=width && !done;++offset) for(int sign:{-1,1}) {
              I k=middle+sign*offset; I c=k*b-a*n;
              if(!c || k<1 || k>n || std::gcd(n,k)!=1) continue;
              if(check(n,step,a,b,c)) {
                int delay=0;while(delay<4 && !check(first+delay*step,step,a,b,c)) ++delay;
                std::cout<<m<<' '<<first<<' '<<step<<' '<<a<<' '<<b<<' '<<c<<' '<<delay<<'\n';done=true;break;
              }
            }
          }
        }
    }
}
