#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

constexpr int W=24;
template<int Q> struct Machine {
  int A[W]{},B[W]{},mult[W]{},shift=0,ord=1,uses=0;
  Machine(){
    int ten=10%Q;
    while(ten!=1){ten=10*ten%Q;++ord;}
    uses=std::min(ord,W);
    std::fill(A,A+W,2%Q);
    digits(1);
  }
  void digits(int e){
    int f=1;
    for(int i=0;i<e;i++)f=10*f%Q;
    shift=f;
    for(int d=0;d<uses;d++){f=f*10%Q;mult[d]=f;}
  }
  unsigned step(uint64_t p){
    const int v=p%Q;
    unsigned flags=0;
    for(int d=0;d<uses;d++){
      A[d]=(A[d]*mult[d]+v)%Q;
      B[d]=(B[d]*mult[d]+shift)%Q;
      if(!(A[d]|B[d]))flags|=1u<<d;
    }
    for(int j=ord;j<W;j*=2)flags|=flags<<j;
    return flags;
  }
};
struct Systems{
  Machine<7>a;Machine<11>b;Machine<13>c;Machine<17>d;Machine<19>e;Machine<23>f;
  Machine<29>g;Machine<31>h;Machine<37>i;Machine<41>j;Machine<43>k;
  Machine<53>l;Machine<61>m;Machine<73>o;Machine<79>r;Machine<89>s;
  Machine<101>u;Machine<137>v;Machine<239>w;Machine<271>y;Machine<757>z;
  Machine<47> q47; Machine<59> q59; Machine<67> q67; Machine<71> q71; Machine<83> q83; Machine<97> q97; Machine<103> q103; Machine<107> q107; Machine<109> q109; Machine<113> q113; Machine<127> q127; Machine<131> q131; Machine<139> q139; Machine<149> q149; Machine<151> q151;
  template<class F> void each(F fn){
    fn(a);fn(b);fn(c);fn(d);fn(e);fn(f);fn(g);fn(h);fn(i);fn(j);fn(k);
    fn(l);fn(m);fn(o);fn(r);fn(s);fn(q47);fn(q59);fn(q67);fn(q71);fn(q83);fn(q97);fn(q103);fn(q107);fn(q109);fn(q113);fn(q127);fn(q131);fn(q139);fn(q149);fn(q151);fn(u);fn(v);fn(w);fn(y);fn(z);
  }
};
int main(int argc,char **argv){
  uint64_t limit=argc>1?strtoull(argv[1],nullptr,10):10000000;
  int root=1;while(uint64_t(root+1)*(root+1)<=limit)++root;
  std::vector<bool> small(root+1,true);
  for(int p=2;p<=root/p;p++)if(small[p])for(int j=p*p;j<=root;j+=p)small[j]=false;
  constexpr int chunk=1<<20;
  std::vector<uint8_t> window(chunk);
  Systems sys;unsigned long long stats[25]{};uint64_t idx=1,ten=10; __uint128_t pow10=10;int digits=1,width=1,sum=2;
  for(uint64_t left=3;left<=limit;left+=2*chunk){
    auto length=std::min<uint64_t>(chunk,(limit-left)/2+1);
    std::fill(window.begin(),window.begin()+length,1);
    for(int p=3;p<=root;p+=2)if(small[p]){
      uint64_t st=std::max<uint64_t>(uint64_t(p)*p,left+(p-left%p)%p);
      if(!(st&1))st+=p;
      for(uint64_t n=(st-left)/2;n<length;n+=p)window[n]=0;
    }
    for(unsigned ix=0;ix<length;ix++)if(window[ix]){
      uint64_t p=left+2*ix;++idx;sum=(sum+p%3)%3;
      if(p>=ten){ten*=10;++digits;sys.each([&](auto &m){m.digits(digits);});}
      __uint128_t cap=(__uint128_t)idx*p-1;
      while(cap>=pow10){++width;pow10*=10;}
      unsigned covered=0;sys.each([&](auto &m){covered|=m.step(p);});
      if(idx%3==1 && sum==0) continue;
      auto missing=~covered&((1u<<width)-1);
      ++stats[__builtin_popcount(missing)];
      if(__builtin_popcount(missing)<=3 && idx>5){
        printf("index %llu prime %llu width %d missing %x\n",(unsigned long long)idx,(unsigned long long)p,width,missing);fflush(stdout);
      }
    }
  }
  for(int i=0;i<25;i++)if(stats[i])fprintf(stderr,"%d missing: %llu\n",i,stats[i]);
  fprintf(stderr,"through %llu, prime count %llu\n",(unsigned long long)limit,(unsigned long long)idx);
}
