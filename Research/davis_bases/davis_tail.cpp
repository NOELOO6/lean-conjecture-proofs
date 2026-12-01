#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <gmpxx.h>
using Big=mpz_class;
using U=uint64_t;
struct Term{int prime;U place;};
U width(int x,int b){U s=b;while(s<=static_cast<unsigned>(x))s*=b;return s;}
int length(int x,int b){int k=1;while(x>=b){x/=b;++k;}return k;}
bool prime(int p){if(p<2)return false;for(int d=2;d<=p/d;d++)if(p%d==0)return false;return true;}
struct Half{double ratio;U bits,product,concat,place;};
struct Search{
 int b,e,q,first,split;bool collision_only;int firstExponent;
 std::vector<Term> terms;
 std::vector<Half> rights;
 U lastPlace,tag,powerQ=1;long double exactQ=1;
 long long screened=0,modpass=0,hits=0;
 void check(U left,U right){
  std::vector<int> tokens{first};
  Big M=1;for(int j=0;j<firstExponent;j++)M*=first;
  if(firstExponent>1)tokens.push_back(firstExponent);
  for(size_t i=0;i<terms.size();i++)if(i<static_cast<unsigned>(split)?(left>>i&1):(right>>(i-split)&1)){
   tokens.push_back(terms[i].prime);M*=terms[i].prime;
  }
  tokens.push_back(q);if(e>1)tokens.push_back(e);
  for(int j=0;j<e;j++)M*=q;
  auto value=[&](int base){Big a=0;for(int z:tokens)a=a*width(z,base)+z;return a;};
  if(value(b)!=M)return;
  ++hits;std::cout<<"DAVIS n "<<M<<" base "<<b<<" tokens";for(int z:tokens)std::cout<<' '<<z;
  if(value(b*b)==M)std::cout<<" DOUBLE "<<b<<' '<<b*b;
  std::cout<<std::endl;
 }
 void right(int i,U bits,long double ratio,U prod,U a,U place){
  if(i==static_cast<int>(terms.size())){
   rights.push_back({static_cast<double>(ratio),bits,prod,a,place});return;
  }
  right(i+1,bits,ratio,prod,a,place);
  auto [p,D]=terms[i];
  right(i+1,bits|(1ull<<(i-split)),ratio*p/D,prod*p,a*D+p,place*D);
 }
 void left(int i,U bits,long double wholeM,long double wholeA,U prod,U a){
  if(wholeA/wholeM>exactQ/lastPlace*(1+2e-14L))return;
  if(i<split){
   left(i+1,bits,wholeM,wholeA,prod,a);
   auto [p,D]=terms[i];left(i+1,bits|(1ull<<i),wholeM*p,wholeA*D+p,prod*p,a*D+p);return;
  }
  long double scale=(long double)lastPlace/wholeM/exactQ;
  double low=static_cast<double>(wholeA*scale)*(1-2e-14);
  double hi=static_cast<double>((wholeA+1)*scale)*(1+2e-14);
  auto r=std::lower_bound(rights.begin(),rights.end(),low,[](const Half& x,double v){return x.ratio<v;});
  for(;r!=rights.end()&&r->ratio<=hi;++r){
   ++screened;
   if(prod*r->product*powerQ!=(a*r->place+r->concat)*lastPlace+tag)continue;
   ++modpass;check(bits,r->bits);
  }
 }
 void run(int seed,int limit){
  if(collision_only&&(length(q,b)%2||(e>1&&length(e,b)%2)||(firstExponent>1&&length(firstExponent,b)%2)))return;
  for(int p=first+1;p<q;p++)if(prime(p)&&(!collision_only||length(p,b)%2==0))terms.push_back({p,width(p,b)});
  if((int)terms.size()>limit){
   std::vector<Term> selected;int keep=std::min(8,limit);
   selected.insert(selected.end(),terms.begin(),terms.begin()+keep);
   auto tail=terms;tail.erase(tail.begin(),tail.begin()+keep);
   if(seed==0)tail.resize(limit-keep);
   else if(seed==1)tail.erase(tail.begin(),tail.end()-(limit-keep));
   else{
    U mix=seed*635340061525167377ull;
    for(size_t i=tail.size();i>1;--i){mix^=mix<<13;mix^=mix>>7;mix^=mix<<17;std::swap(tail[i-1],tail[mix%i]);}
    tail.resize(limit-keep);
   }
   selected.insert(selected.end(),tail.begin(),tail.end());std::sort(selected.begin(),selected.end(),[](auto a,auto c){return a.prime<c.prime;});
   terms.swap(selected);
  }
  for(int j=0;j<e;j++){exactQ*=q;powerQ*=q;}
  U lastE=e>1?width(e,b):1;lastPlace=width(q,b)*lastE;tag=q*lastE+(e>1?e:0);
  U prefixProd=1;long double exactM=1;for(int j=0;j<firstExponent;j++){prefixProd*=first;exactM*=first;}
  U prefixConcat=firstExponent>1?first*width(firstExponent,b)+firstExponent:first;
  if(prefixConcat/exactM>exactQ/lastPlace*(1+2e-14L))return;
  long double maxRatio=(prefixConcat+1)/exactM;for(auto [p,D]:terms)maxRatio*=static_cast<long double>(D)/p;
  if(exactQ/lastPlace>maxRatio+1)return;
  split=(terms.size()+1)/2;
  rights.reserve(1ull<<(terms.size()-split));right(split,0,1,1,0,1);
  std::sort(rights.begin(),rights.end(),[](auto&a,auto&c){return a.ratio<c.ratio;});
  left(0,0,exactM,prefixConcat,prefixProd,prefixConcat);
 }
};
int main(int argc,char**argv){
 if(argc<10)return 2;
 int b=atoi(argv[1]),e=atoi(argv[2]),first=atoi(argv[3]),maxq=atoi(argv[4]),limit=atoi(argv[5]),seed=atoi(argv[6]),mode=atoi(argv[7]),lane=atoi(argv[8]),lanes=atoi(argv[9]);
 long long screened=0,modpass=0,found=0;int index=0;
 for(int q=first+1;q<=maxq;q++)if(prime(q)&&index++%lanes==lane){Search s{b,e,q,first,0,bool(mode),argc>10?atoi(argv[10]):1};s.run(seed,limit);screened+=s.screened;modpass+=s.modpass;found+=s.hits;}
 std::cout<<"done base "<<b<<" exponent "<<e<<" first "<<first<<" maxq "<<maxq<<" candidate intervals "<<screened<<" modular hits "<<modpass<<" exact "<<found<<std::endl;
}
