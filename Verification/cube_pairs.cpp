#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using I=__int128_t;
using N=long long;
inline I cube(I x){return x*x*x;}
inline I base(I n){I a=n*(n+1)/2;return a*a;}
N root(I x){N r=cbrtl((long double)x);while(cube(r+1)<=x)++r;while(cube(r)>x)--r;return r;}
N ceiling(I s){return root(s-1)+1;}
struct Tuple{N k,a,b,c,u,v;};
bool find_pair(N n,Tuple &out){
 if(n<22)return false;
 N hi=ceiling(base(n+1)),lo=ceiling(base(n));
 I low=base(n-22);
 for(N k=hi;k>=std::max(lo,hi-3);--k){
  I target=cube(k)-low;
  if(target<=2*cube(n-21))continue;
  N top=root((target-2*cube(n-21))/20);
  for(N a=top;a>=std::max(n-21,top-14);--a){
   I rem=target-10*cube(a)-10*cube(a+1);
   for(N b=n-21;b<=n+1;++b){
    for(N c=b+1;c<=n+12;++c){
     I left=rem-cube(b)-cube(c);
     if(left<=0 || left%24)continue;
     N w=(N)(left/24),v=w%a;
     for(;v<=w/(a+1);v+=a){
      N u=(w-(a+1)*v)/a;
      if(std::min(u,v)<=245)continue;
      N rad=a-c-1;
      if(rad<0 || 4*std::max(u,v)>rad*rad)continue;
      out={k,a,b,c,u,v};return true;
     }
    }
   }
  }
 }
 return false;
}
int main(int argc,char**argv){N lo=atoll(argv[1]),hi=atoll(argv[2]);std::ofstream found(argv[3]),missing(argv[4]);N absent=0;for(N n=lo;n<=hi;n++){Tuple t;if(find_pair(n,t))found<<n<<' '<<t.k<<' '<<t.a<<' '<<t.b<<' '<<t.c<<' '<<t.u<<' '<<t.v<<'\n';else{missing<<n<<'\n';++absent;}}std::cout<<"range "<<lo<<".."<<hi<<" missing "<<absent<<std::endl;}
