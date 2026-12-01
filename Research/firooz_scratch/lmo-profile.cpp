#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using u64=std::uint64_t;
struct Totals {
  u64 ordinary=0, hard=0, easy=0, trivial=0, banded=0, squarefree=0, squarefree_hard=0;
};
int main(int argc,char**argv){
  const int e=std::atoi(argv[1]);const int scale=std::atoi(argv[2]);
  u64 x=1;for(int j=0;j<e;j++)x*=10;--x;
  const u64 cube=(u64)std::cbrt((long double)x)+1;
  const unsigned y=(unsigned)cube*scale;
  std::vector<unsigned> least(y+1),pi(y+1),ps;
  std::vector<signed char> mu(y+1);mu[1]=1;
  for(unsigned n=2;n<=y;n++){
    if(!least[n]){least[n]=n;ps.push_back(n);}
    pi[n]=ps.size();
    unsigned q=n/least[n];mu[n]=q%least[n]? -mu[q]:0;
    for(unsigned p:ps){
      if(p>least[n]||p>y/n)break;
      least[p*n]=p;
    }
  }
  Totals t;
  for(unsigned m=1;m<=y;m++)if(mu[m]&&(m==1||least[m]>7))++t.ordinary;
  for(unsigned i=4;i<ps.size();i++){
    u64 p=ps[i], xp=x/p, pp=p*p;
    if(pp<=y){
      for(unsigned m=y/p+1;m<=y;m++)if(mu[m]&&least[m]>p){
        auto u=xp/m;++t.squarefree;
        if(u<p)++t.trivial;else if(u<pp)++t.easy;else {++t.hard;++t.squarefree_hard;}
      }
      continue;
    }
    const unsigned last=std::upper_bound(ps.begin(),ps.end(),std::min<u64>(xp/p,y))-ps.begin();
    if(last<=i+1){t.trivial+=ps.size()-i-1;continue;}
    t.trivial+=ps.size()-last;
    const unsigned hi_hard=std::upper_bound(ps.begin(),ps.end(),std::min<u64>(xp/pp,y))-ps.begin();
    const unsigned cut=std::max(i+1,hi_hard);t.hard+=cut-i-1;t.easy+=last-cut;
    unsigned rank=cut;
    while(rank<last){
      u64 u=xp/ps[rank];
      if(u>y){++t.banded;++rank;continue;}
      const unsigned lower=ps[pi[u]-1];
      unsigned last_same=pi[std::min<u64>(y,xp/lower)];
      rank=std::min(last,std::max(rank+1,last_same));++t.banded;
    }
  }
  std::printf("x=10^%d y=%u ordinary=%llu squarefree=%llu hard=%llu hard_squarefree=%llu easy=%llu easy_pair_bands=%llu trivial=%llu\n",
    e,y,(unsigned long long)t.ordinary,(unsigned long long)t.squarefree,(unsigned long long)t.hard,
    (unsigned long long)t.squarefree_hard,(unsigned long long)t.easy,(unsigned long long)t.banded,(unsigned long long)t.trivial);
}
