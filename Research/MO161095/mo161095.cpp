#include <string>
#include <algorithm>
#include <vector>
#include <cstdio>
#include <cstdlib>
#include <unordered_map>
#include <cassert>
using U=unsigned long long;
using W=__uint128_t;
U mix(U x){x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
struct Triple{U a,b,c;};
int main(int argc,char**argv){
 U n=std::stoull(argv[1]);assert(n<=4000000);
 std::vector<unsigned> sp(n+2);
 for(U p=2;p<=n+1;++p)if(!sp[p])for(U j=p;j<=n+1;j+=p)sp[j]=p;
 std::vector<U> values,ds;
 values.reserve(155*n);
 std::unordered_map<U,std::vector<Triple>> duplicated;
 for(int pass=0;pass<2;++pass){
  for(U c=2;c<=n;++c){
   ds.clear();ds.push_back(1);
   U left=c-1,right=c+1;
   while(left>1||right>1){
    U p=std::max(sp[left],sp[right]),w=1,t=ds.size();
    while(left%p==0||right%p==0){
      if(left%p==0)left/=p;else right/=p;
      w*=p;for(U i=0;i<t;++i)if(ds[i]*w<c)ds.push_back(ds[i]*w);
    }
   }
   for(U d:ds){
    U a=c+(c*c-1)/d,b=c+d;W m=W(a)*b*c;
    U key=mix(U(m))^mix(U(m>>64)+1);
    if(pass==0)values.push_back(key);
    else if(auto it=duplicated.find(key);it!=duplicated.end()){
      for(auto t:it->second)if(W(t.a)*t.b*t.c==m && c!=t.c){
        printf("WITNESS %llu %llu %llu %llu %llu %llu\n",t.a,t.b,t.c,a,b,c);return 0;
      }
      it->second.push_back({a,b,c});
    }
   }
  }
  if(pass==0){
    printf("%zu triples\n",values.size());fflush(stdout);
    std::sort(values.begin(),values.end());
    for(size_t i=1;i<values.size();++i)if(values[i]==values[i-1])duplicated[values[i]];
    if(duplicated.empty())break;
  }
 }
 printf("No matching products for c <= %llu\n",n);
}
