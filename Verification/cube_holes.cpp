#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using N=long long;
using I=__int128_t;
I cb(I x){return x*x*x;}
I base(I n){I t=n*(n+1)/2;return t*t;}
N root(I x){N r=cbrtl((long double)x);while(cb(r+1)<=x)++r;while(cb(r)>x)--r;return r;}
uint64_t rnd=1469598103934665603ULL;
uint64_t random_word(){rnd^=rnd<<13;rnd^=rnd>>7;rnd^=rnd<<17;return rnd;}
uint64_t hashof(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Slot{uint64_t value=0;uint32_t x=0,y=0;};
struct Pairs{
 std::vector<Slot> slots;
 size_t mask;
 Pairs(int lo,int hi) {
  size_t count=(size_t)(hi-lo+1)*(hi-lo)/2,cap=1;while(cap<count*1.5)cap*=2;slots.resize(cap);mask=cap-1;
  for(int x=lo;x<=hi;x++)for(int y=x+1;y<=hi;y++){uint64_t v=(uint64_t)(cb(x)+cb(y));size_t i=hashof(v)&mask;while(slots[i].value)i=(i+1)&mask;slots[i]={v,(uint32_t)x,(uint32_t)y};}
 }
 bool pair(N v,int m,const std::array<int,8>& used,int s,int& x,int& y) const{
  if(v<=0)return false;
  size_t i=hashof(v)&mask;
  while(slots[i].value){
   const auto& t=slots[i];if(t.value==(uint64_t)v && (int)t.y<=m){
    x=t.x;y=t.y;bool ok=true;for(int j=0;j<s;j++)if(used[j]==x||used[j]==y)ok=false;
    if(ok)return true;
   }
   i=(i+1)&mask;
  }
  return false;
 }
};
bool solve(int n,const Pairs& pairs,std::ostream& out){
 N hi=root(base(n+1)-1)+1,lo=root(base(n)-1)+1;
 for(int q:{4,5,6,7,8}){
  int m=n+q;
  for(N k=hi;k>=std::max(lo,hi-3);k--){
   N target=base(m)-cb(k);if(target<=0)continue;
   int mu=root(target/q),l=std::max(1,mu-n/7),h=std::min(m,mu+n/7);
   for(int iter=0;iter<35*n+10000;iter++){
    std::array<int,8> z{};N rest=target;bool ok=true;
    for(int j=0;j<q-2;j++){z[j]=l+(int)(random_word()%(h-l+1));for(int t=0;t<j;t++)if(z[t]==z[j])ok=false;rest-=(N)cb(z[j]);}
    if(!ok)continue;
    if(!pairs.pair(rest,m,z,q-2,z[q-2],z[q-1]))continue;
    std::sort(z.begin(),z.begin()+q);out<<n<<' '<<k<<' '<<m;
    for(int j=0;j<q;j++)out<<' '<<z[j];out<<'\n';return true;
   }
  }
 }
 return false;
}
int main(int argc,char**argv){
 int lo=atoi(argv[1]),hi=atoi(argv[2]);std::ofstream out(argv[3]),miss(argv[4]);int absent=0;
 for(int a=lo;a<=hi;a+=64){int b=std::min(a+63,hi);Pairs p(std::max(1,(int)(0.82*a)),b+8);
  for(int n=a;n<=b;n++)if(!solve(n,p,out)){miss<<n<<'\n';absent++;}
  out.flush();miss.flush();}
 std::cout<<"range "<<lo<<".."<<hi<<" missing "<<absent<<std::endl;
}
