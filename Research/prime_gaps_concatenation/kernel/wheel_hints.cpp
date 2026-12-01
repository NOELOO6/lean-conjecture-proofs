#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

// The counter is an untrusted source of small integer hints for a Lean replay.
using U=uint64_t;
std::vector<uint32_t> primes_to(uint32_t n){
  std::vector<char> s(n+1,1);s[0]=s[1]=0;
  for(uint32_t p=2;U(p)*p<=n;++p)if(s[p])for(U k=U(p)*p;k<=n;k+=p)s[k]=0;
  std::vector<uint32_t> out;
  for(uint32_t i=2;i<=n;++i)if(s[i])out.push_back(i);
  return out;
}
int main(int argc,char **argv){
  if(argc!=6&&argc!=7)return 2;
  U x=strtoull(argv[1],nullptr,10),y=strtoull(argv[2],nullptr,10),root=strtoull(argv[3],nullptr,10);
  U width=strtoull(argv[4],nullptr,10),limit=std::max(root,x/(y+1)),natural=30*(width/8);
  U rows=limit/natural+1,cap=rows*natural,rank=0,querysum=0,atlimit=0;
  if((width%8)||y>root||root*root>x||(root+1)*(root+1)<=x)return 3;
  auto ps=primes_to(root);
  size_t end=ps.size(),low=std::upper_bound(ps.begin(),ps.end(),y)-ps.begin();
  if(argc==7){
    FILE *out=fopen(argv[6],"wb");if(!out)return 7;
    if(fwrite(ps.data()+low,sizeof(uint32_t),end-low,out)!=end-low)return 8;
    fclose(out);
  }
  std::vector<U> before(rows+1,0);U tile=1;bool limit_done=false;
  constexpr U segment=1<<20;
  std::vector<char> sieve(segment);
  for(U lo=0;lo<cap;lo+=segment){
    U stop=std::min(cap,lo+segment);std::fill(sieve.begin(),sieve.begin()+(stop-lo),1);
    if(lo==0)sieve[0]=sieve[1]=0;
    for(U p:ps){
      if(p*p>=stop)break;
      for(U k=std::max(p*p,(lo+p-1)/p*p);k<stop;k+=p)sieve[k-lo]=0;
    }
    U cur=lo;
    while(cur<stop){
      U t=end>low ? x/ps[end-1]:cap;
      U b=tile<=rows ? tile*natural-1 : cap, e=limit_done?cap:limit;
      U last=std::min({t,b,e,stop-1});
      if(last<cur)return 4;
      rank+=std::count(sieve.begin()+(cur-lo),sieve.begin()+(last-lo+1),1);cur=last+1;
      while(end>low&&x/ps[end-1]==last){querysum+=rank;--end;}
      if(b==last){before[tile]=rank-3;++tile;}
      if(e==last){atlimit=rank;limit_done=true;}
    }
  }
  if(end!=low||!limit_done||tile!=rows+1)return 5;
  FILE *f=fopen(argv[5],"w");if(!f)return 6;
  fprintf(f,"%llu %zu %zu %llu %llu %llu\n",(unsigned long long)limit,low,ps.size(),(unsigned long long)querysum,(unsigned long long)atlimit,(unsigned long long)natural);
  for(U v:before)fprintf(f,"%llu\n",(unsigned long long)v);
  fclose(f);
}
