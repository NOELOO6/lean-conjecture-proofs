#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <string>
#include <vector>
using U=uint64_t;
using W=__uint128_t;
std::string str(W n){std::string s;do{s.push_back(char('0'+n%10));n/=10;}while(n);std::reverse(s.begin(),s.end());return s;}
U mul(U a,U b,U n){return (W)a*b%n;}
U power(U a,U e,U n){U r=1;while(e){if(e&1)r=mul(r,a,n);a=mul(a,a,n);e>>=1;}return r;}
bool prime(U n){
 if(n<2)return false;
 for(U p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return n==p;
 U d=n-1;int s=0;while(!(d&1)){++s;d>>=1;}
 for(U a:{2,325,9375,28178,450775,9780504,1795265022}){
  if(a%n==0)continue;U x=power(a%n,d,n);if(x==1||x==n-1)continue;
  bool pass=false;for(int j=1;j<s;j++){x=mul(x,x,n);if(x==n-1){pass=true;break;}}
  if(!pass)return false;
 }
 return true;
}
U prefix_append(U a,U digit,U b,U limit){
 if(!a)return digit;
 U value=digit;do{if(a>(limit-1)/b)return limit;a*=b;value/=b;}while(value);
 if(limit-a<=digit)return limit;
 return a+digit;
}
std::vector<std::pair<U,int>> factor(U n,const std::vector<int>&ps){
 std::vector<std::pair<U,int>> f;
 for(U p:ps){if(p>n/p)break;if(n%p)continue;int e=0;while(n%p==0){++e;n/=p;}f.push_back({p,e});}
 if(n>1)f.push_back({n,1});
 return f;
}
bool concat_equals(const std::vector<U>&tokens,W b,W n){
 W v=0;
 for(U z:tokens){W k=z;do{if(v>n/b)return false;v*=b;k/=b;}while(k);if(v>n-z)return false;v+=z;}
 return v==n;
}
void check(U base,U B,U u,U q,const std::vector<int>&ps){
 U m=B*u+1;W n=(W)m*q;
 auto fs=factor(m,ps);std::vector<U> t;
 for(auto [p,e]:fs){if(!prime(p)||p>=q)return;t.push_back(p);if(e>1)t.push_back(e);}
 t.push_back(q);
 if(!concat_equals(t,base,n))std::abort();
 // Every second base divides n minus its final token, namely q*B*u.
 std::vector<std::pair<U,int>> ds=factor(u,ps);
 auto add=[&](U p,int e){for(auto &a:ds)if(a.first==p){a.second+=e;return;}ds.push_back({p,e});};
 for(auto [p,e]:factor(B,ps))add(p,e);add(q,1);
 std::vector<W> divisors={1};
 for(auto [p,e]:ds){size_t prev=divisors.size();W mult=1;for(int i=1;i<=e;i++){mult*=p;for(size_t j=0;j<prev;j++)divisors.push_back(divisors[j]*mult);}}
 std::vector<W> bases;
 for(W b:divisors)if(b>=2 && concat_equals(t,b,n))bases.push_back(b);
 std::sort(bases.begin(),bases.end());
 std::printf("%s n=%s m=%llu q=%llu bases",bases.size()>1?"DOUBLE":"DAVIS",str(n).c_str(),(unsigned long long)m,(unsigned long long)q);
 for(W b:bases)std::printf(" %s",str(b).c_str());std::printf(" tokens");
 for(auto z:t)std::printf(" %llu",(unsigned long long)z);std::puts("");std::fflush(stdout);
}
int main(int argc,char**argv){
 if(argc<6)return 2;
 U b=std::strtoull(argv[1],nullptr,10);int low=std::atoi(argv[2]),high=std::atoi(argv[3]),maxU=std::atoi(argv[4]),cap=std::atoi(argv[5]);
 std::vector<int> ps;std::vector<bool> sieve(cap+1,true);
 for(int i=2;i<=cap;i++)if(sieve[i]){ps.push_back(i);if(i<=cap/i)for(int j=i*i;j<=cap;j+=i)sieve[j]=false;}
 U B=1;constexpr U max=UINT64_MAX/2;
 for(int l=1;l<=high;l++){
  if(B>max/b)break;B*=b;if(l<low)continue;
  int lim=std::min<U>((max-1)/B,maxU);if(lim<=0)break;
  std::vector<U> residue(lim+1),A(lim+1,0),last(lim+1,0);
  std::vector<bool> square(lim+1,false);
  for(int u=1;u<=lim;u++)residue[u]=B*u+1;
  for(U p:ps){
   if(p>(B*lim+1)/p)break;
   U z=B%p;if(!z)continue;
   U st=p-power(z,p-2,p);
   for(U u=st;u<=static_cast<U>(lim);u+=p){
    U M=B*u+1;int e=0;
    do{residue[u]/=p;++e;}while(residue[u]%p==0);
    A[u]=prefix_append(A[u],p,b,M);
    if(e>1){A[u]=prefix_append(A[u],e,b,M);square[u]=true;}
    last[u]=p;
   }
  }
  for(int u=1;u<=lim;u++){
   // In this pass the repeated factor occurs among the sieved primes.
   if(!square[u])continue;
   U r=residue[u],M=B*u+1,a=A[u];
   if(r>1){if(r>=B)continue;a=prefix_append(a,r,b,M);last[u]=r;}
   if(a>=M || a%u)continue;
   U q=a/u;
   if(q< B/b || q>=B || q<=last[u] || !prime(q))continue;
   if(r>1 && !prime(r))continue;
   check(b,B,u,q,ps);
  }
  std::fprintf(stderr,"b=%llu width=%d u=%d\n",(unsigned long long)b,l,lim);
 }
}
