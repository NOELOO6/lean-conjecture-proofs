#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using u64=std::uint64_t;
struct Cost {
  std::vector<unsigned> primes;
  u64 limit,small,visits=0,stops=0,budget=150000000;
  u64 walk(u64 n,int i) {
    ++visits;
    if(visits>=budget) return 0;
    while(i>=0) {
      auto p=primes[i];
      if(n<=small||n<=p||(n<=limit&&n<(u64(p)+1)*(p+1))) { ++stops;break; }
      walk(n/p,i-1);if(visits>=budget)break;
      --i;
    }
    return visits;
  }
};
int main(int argc,char**argv){
  const int e=std::atoi(argv[1]);const double alpha=std::atof(argv[2]);
  u64 x=1;for(int i=0;i<e;i++)x*=10;--x;
  unsigned y=std::max<unsigned>(7,std::llround(std::cbrt((double)x)*alpha));
  u64 limit=std::max<u64>(std::sqrt((double)x),x/(y+1));
  std::vector<bool> flags(y+1,true);
  for(unsigned p=2;p<=y/p;p++)if(flags[p])
    for(unsigned j=p*p;j<=y;j+=p)flags[j]=false;
  Cost c;c.limit=limit;c.small=argc>3?std::strtoull(argv[3],nullptr,10):0;
  for(unsigned p=11;p<=y;p+=2)if(flags[p])c.primes.push_back(p);
  int solved=0;
  for(int i=c.primes.size()-1;i>=0;i--){
    c.walk(x/c.primes[i],i-1);
    if(c.visits>=c.budget)break;
    ++solved;
  }
  std::printf("10^%d y=%u limit=%llu first-layer=%zu completed=%d visits=%llu%s\n", e,y,(unsigned long long)limit,c.primes.size(),solved,
              (unsigned long long)c.visits,(c.visits==c.budget?" capped":""));
}
