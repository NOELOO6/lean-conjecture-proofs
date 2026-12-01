#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using U = uint64_t;
using Wide = __uint128_t;
U product(U a,U b,U m){return (Wide)a*b%m;}
U power(U e,U m){
  U a=2%m,v=1;
  for (;e;e>>=1,a=product(a,a,m)) if (e&1) v=product(v,a,m);
  return v;
}
U periodRemainder(U n,U m){
  U a=power(n-1,m),x=2*a%m;
  U circ=(product(x,x,m)+m-x+1)%m;
  return product((a+m-1)%m,circ,m);
}
int main(int argc,char **argv){
  const U limit=std::strtoull(argv[1],nullptr,10), smax=std::strtoull(argv[2],nullptr,10);
  const U vmax=std::strtoull(argv[3],nullptr,10);
  std::vector<bool> prime(limit+1,true);
  prime[0]=prime[1]=false;
  for(U p=2;p*p<=limit;p++)if(prime[p])for(U k=p*p;k<=limit;k+=p)prime[k]=false;
  std::vector<U> vs{1};
  for(U v=3;v<=vmax;v+=2)if(prime[v]&&v!=3)vs.push_back(v);
  U orderCount=0,tested=0,passed=0;
  for(U s=3;s<=smax;s+=2){
    U a=s;std::vector<U> fac;
    for(U p=3;p*p<=a;p+=2)if(a%p==0){fac.push_back(p);while(a%p==0)a/=p;}
    if(a>1)fac.push_back(a);
    for(U q=6*s+1;q<=limit;q+=6*s){
      if(!prime[q]||power(3*s,q)!=q-1||power(2*s,q)==1)continue;
      bool exact=true;
      for(U p:fac) if(power(6*s/p,q)==1){exact=false;break;}
      if(!exact)continue;
      ++orderCount;
      for(U v:vs){
        if(q==v || (Wide)3*q*s*v>9000000000000000000ULL)continue;
        U core=s*v,n=core*q,t=(n-1)/2;
        if(n<3 || n%4!=3 || n%5==1 || n%9==0 || core%q==0)continue;
        ++tested;
        if(periodRemainder(n,core)!=0)continue;
        ++passed;
        if(periodRemainder(n,t)==0 && periodRemainder(n,3*n)==0){
          // q has order 6*s, and n is divisible by s>1, hence q does not divide 2^(n-1)-1.
          if(power(n-1,q)==1)continue;
          std::printf("COUNTEREXAMPLE n=%llu s=%llu q=%llu v=%llu\n",(unsigned long long)n,(unsigned long long)s,(unsigned long long)q,(unsigned long long)v);return 0;
        }
      }
    }
  }
  std::printf("No counterexample: orders=%llu, exponent candidates=%llu, exponent period survivors=%llu\n",(unsigned long long)orderCount,(unsigned long long)tested,(unsigned long long)passed);
}
