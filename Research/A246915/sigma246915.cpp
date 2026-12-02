#include <vector>
#include <cstdint>
#include <iostream>
#include <cstdlib>
#include <cassert>
using U=uint64_t;
int main(int argc,char**argv){
  assert(argc==2);
  const U n=strtoull(argv[1],0,10),limit=std::min<U>(4294967295,7*n+32);
  std::vector<uint16_t> s((limit+1)/2);
  std::vector<U> ps;
  for(U p=3;p*p<=limit;p+=2)if(!s[p/2]){
    ps.push_back(p);
    for(U j=p*p;j<=limit;j+=2*p) if(!s[j/2])s[j/2]=p;
  }
  auto sigma=[&](U x){
    unsigned h=__builtin_ctzll(x);
    U t=(U(2)<<h)-1;x>>=h;
    while(x!=1){
      U p=0;
      if(x<=limit)p=s[x/2];
      else{
        for(auto b:ps){if(b*b>x)break;if(x%b==0){p=b;break;}}
        if(!p)for(U b=ps.back()+2;b*b<=x;b+=2)if(x%b==0){p=b;break;}
      }
      if(p==0)return t*(x+1);
      U z=1;do{z=z*p+1;x/=p;}while(x%p==0);t*=z;
    }
    return t;
  };
  U prev=0,cnt=0;
  for(U k=1;k<=n+1;k++){
    U a=sigma(k+sigma(k));
    if(a==prev){
      cnt++;
      if(a%12){std::cout<<"COUNTEREXAMPLE "<<k-1<<" "<<a<<std::endl;return 0;}
    }
    prev=a;
  }
  std::cout<<"No counterexample through "<<n<<", "<<cnt<<" matches"<<std::endl;
}
