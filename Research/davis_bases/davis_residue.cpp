#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=unsigned long;
using W=__uint128_t;
using Big=mpz_class;
U cap,primecap;int base,mult,jmax,depthcap,lane,lanes;U prefixes=0,steps=0,eligible=0,integral=0,hits=0;
std::vector<U> primes,tokens;
U place(U n,int b){U v=b;while(v<=n)v*=b;return v;}
int length(U n,int b){int k=1;while(n>=static_cast<U>(b)){n/=b;k++;}return k;}
Big concat(const std::vector<Big>& ts,U b){Big v=0;for(auto& x:ts){Big d=b;while(d<=x)d*=b;v=v*d+x;}return v;}
void test(U m,U a,U last){
 // The unique v in [1,m) with D*v=-1 (mod m) fixes r=(D*v+1)/m.
 // Reduce (A*D+r)/v to lowest terms: its numerator must be q and its denominator b^h.
 if(a>=m || (W)(a+2)*base*base<m)return;
 ++prefixes;U scale=1;for(int k=0;k<mult;k++)scale*=base;
 Big mm=m,ss=scale,inv; if(!mpz_invert(inv.get_mpz_t(),ss.get_mpz_t(),mm.get_mpz_t()))return;
 U step=inv.get_ui(),v=m-1;Big d=1;
 int Jlim=std::min(jmax,m<50000?jmax:m<2000000?160:60);
 for(int j=mult;j<=Jlim;j+=mult){
  ++steps;d*=scale;v=(W)v*step%m;
  if(d<=last||(W)v*base<m-1)continue;
  // Width condition for q: A/v + 1/m is in [1/b,1), up to 1/(D*m*v).
  if((W)a*m+v>=(W)v*m || (W)base*((W)a*m+v+1)<(W)v*m)continue;
  U den=v;U t=1;while(den%scale==0){den/=scale;t*=scale;}
  // q is coprime to b, so t is necessarily the entire b^mult part of v.
  if(std::gcd(den,static_cast<U>(base))!=1)continue;
  ++eligible;
  // First compute modulo m*den when it fits in a machine word. This skips almost all big-integer work.
  if(den>1&&(W)m*den<=UINT64_MAX){U mod=m*den,dm=mpz_fdiv_ui(d.get_mpz_t(),mod);U rm=((W)v*dm+1)/m;
   if(((W)a*(dm%den)+rm)%den)continue;
  }
  Big r=(d*v+1)/m;if(r<=last||r<d/base||r>=d)continue;
  Big top=d*a+r; if(mpz_divisible_ui_p(top.get_mpz_t(),den)==0)continue;
  Big q=top/den;if(q<=r||q<d*t/base||q>=d*t)continue;
  ++integral;
  if(!mpz_probab_prime_p(r.get_mpz_t(),30)||!mpz_probab_prime_p(q.get_mpz_t(),30))continue;
  std::vector<Big> ts;for(U x:tokens)ts.emplace_back(x);ts.push_back(r);ts.push_back(q);
  Big n=m*r*q;if(concat(ts,base)!=n)std::abort();Big second=concat(ts,scale);if(mult>1&&second!=n)std::abort();
  ++hits;std::cout<<(mult>1?"DOUBLE":"DAVIS")<<" base "<<base<<" m "<<m<<" n "<<n<<" tokens";for(auto& x:ts)std::cout<<' '<<x;std::cout<<std::endl;
 }
}
void rec(size_t start,int depth,U m,U a){
 if(depth>=depthcap)return;
 for(size_t i=start;i<primes.size();i++){
  U p=primes[i];if(p>cap/m)break;if(p>primecap)break;
  if(depth&&length(p,base)%mult)continue;
  if(!depth&&static_cast<int>(i%lanes)!=lane)continue;
  W ap=(W)a*place(p,base)+p;if(ap>cap)continue;
  U power=m;tokens.push_back(p);
  for(U e=1;power<=cap/p;e++){
   power*=p;if(e>1&&length(e,base)%mult)continue;
   W av=e==1?ap:ap*place(e,base)+e;if(av>cap)continue;
   if(e>1)tokens.push_back(e);
   test(power,(U)av,p);rec(i+1,depth+1,power,(U)av);
   if(e>1)tokens.pop_back();
  }
  tokens.pop_back();
 }
}
int main(int argc,char**argv){if(argc<9)return 2;base=atoi(argv[1]);mult=atoi(argv[2]);cap=strtoul(argv[3],nullptr,10);primecap=strtoul(argv[4],nullptr,10);jmax=atoi(argv[5]);depthcap=atoi(argv[6]);lane=atoi(argv[7]);lanes=atoi(argv[8]);
 for(U p=2;p<=primecap;p++){bool yes=true;for(U d=2;d<=p/d;d++)if(p%d==0){yes=false;break;}if(yes&&std::gcd(p,static_cast<U>(base))==1)primes.push_back(p);}
 if(argc==10){tokens={19,2,163,191};test(19ul*19*163*191,((19ul*4+2)*256+163)*256+191,191);}else rec(0,0,1,0);
 std::cout<<"done base "<<base<<" mult "<<mult<<" prefixes "<<prefixes<<" steps "<<steps<<" widths "<<eligible<<" integer "<<integral<<" hits "<<hits<<std::endl;
}
