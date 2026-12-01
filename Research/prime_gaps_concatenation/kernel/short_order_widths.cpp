#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <numeric>
using U=uint64_t;
constexpr int MAXD=27;
struct Bins {
 int order,pos=0;
 std::vector<U> sums;
 explicit Bins(int k):order(k),sums(k){}
 void reset(){std::fill(sums.begin(),sums.end(),0);pos=0;}
 void append(U p){if(++pos==order)pos=0;sums[pos]+=p;}
};
int prodmod(int a,int b,int q){return int(U(a)*U(b)%q);}
int power(int x,U k,int q){int a=1;while(k){if(k&1)a=prodmod(a,x,q);x=prodmod(x,x,q);k>>=1;}return a;}
int smallOrder(int q,int cutoff){
 int x=1;
 for(int k=1;k<=cutoff;++k){x=prodmod(x,10,q);if(x==1)return k;}
 return 0;
}
struct Row{
 int q,ord,bi=0,pos=0,linpos=0,len=0;
 std::array<int,MAXD> a{},b{},mult{};
 std::vector<unsigned> bm,linear;
 std::vector<std::vector<unsigned>> weights;
 Row(int prime,int order):q(prime),ord(order){a.fill(2%q);}
 void init(int width,int top,const Bins &bins){
  pos=linpos=0;len=std::min(ord,top);bm.assign(ord,0);linear.assign(q,0);
  weights.clear();weights.resize(len+1);
  int c=power(10,width,q);
  for(int d=1;d<=len;++d){
   int r=power(10,width+d,q),s=b[d],inv=power(r,q-2,q);unsigned mask=0;
   for(int f=d;f<=top;f+=ord)mask|=1u<<f;
   if(r==1){linear[prodmod((q-s)%q,power(c,q-2,q),q)]|=mask;}
   else for(int t=0;t<ord;++t){if(!s)bm[t]|=mask;s=(prodmod(s,r,q)+c)%q;}
   weights[d].resize(bins.order);weights[d][0]=1;
   for(int j=1;j<bins.order;++j)weights[d][j]=prodmod(weights[d][j-1],inv,q);
   mult[d]=r;
  }
 }
 unsigned next(){if(++pos==ord)pos=0;if(++linpos==q)linpos=0;return bm[pos]|linear[linpos];}
 int normalized(int d,const Bins &bins) const {
  U s=a[d];for(int j=0;j<bins.order;++j)s+=(bins.sums[j]%q)*U(weights[d][j]);return int(s%q);
 }
 void finish(U t,int width,const Bins &bins){
  int c=power(10,width,q);
  for(int d=1;d<=len;++d){int f=power(mult[d],t,q);a[d]=prodmod(f,normalized(d,bins),q);
    if(mult[d]==1)b[d]=(b[d]+prodmod(int(t%q),c,q))%q;
    else b[d]=(prodmod(f,b[d],q)+prodmod(prodmod(c,(f+q-1)%q,q),power(mult[d]-1,q-2,q),q))%q;}
 }
};
int digits(U x){int i=1;while(x>=10){x/=10;++i;}return i;}
int main(int argc,char **argv){
 U bound=argc>1?strtoull(argv[1],nullptr,10):10000000;
 int maxq=argc>2?atoi(argv[2]):199,top=digits(bound)+digits(bound),startD=argc>3?atoi(argv[3]):3;
 int slack=argc>4?atoi(argv[4]):0;
 if(top>=MAXD||slack<0||slack>3||bound>10000000000ULL)return 2;
 std::vector<int> base;
 for(int k=2;k<=std::max(maxq,(int)sqrt((long double)bound)+1);++k){
  bool prime=true;for(int p:base){if(p*p>k)break;if(k%p==0){prime=false;break;}}
  if(prime)base.push_back(k);
 }
 std::vector<Row> rows;std::vector<Bins> bins;
 for(int q:base)if(q>=7&&q<=maxq){
   int ord=smallOrder(q,q<=199?q-1:37);
   if(ord)rows.emplace_back(q,ord);
 }
 fprintf(stderr,"testing %zu moduli up to %d (large moduli have order at most 37)\n",rows.size(),maxq);
 std::vector<int> ords;for(auto &r:rows)ords.push_back(r.ord);
 std::sort(ords.rbegin(),ords.rend());
 for(int ord:ords){
  if(std::any_of(bins.begin(),bins.end(),[&](const Bins& b){return b.order%ord==0;}))continue;
  bins.emplace_back(ord);
 }
 for(auto &r:rows){while(bins[r.bi].order%r.ord)++r.bi;}
 U n=1,t=0,last=2,found=0,poss=0;int width=1,sum3=2,needed=1;
 U nextPower=10;
 auto start=[&](){for(auto &b:bins)b.reset();for(auto &r:rows)r.init(width,top,bins[r.bi]);};
 start();
 constexpr int seg=1<<20;
 std::vector<char> ps(seg);
 std::vector<unsigned> avail(rows.size());
 for(U left=2;left<=bound;left+=seg){
  U right=std::min(bound+1,left+seg);std::fill(ps.begin(),ps.end(),1);
  for(int p:base){if(U(p)*p>=right)break;U lo=std::max(U(p)*p,(left+p-1)/p*p);for(U v=lo;v<right;v+=p)ps[v-left]=0;}
  for(U p=left;p<right;++p)if(p>2&&ps[p-left]){
   if(p>=nextPower){
    for(auto &r:rows)r.finish(t,width,bins[r.bi]);
    t=0;++width;nextPower*=10;start();
    fprintf(stderr,"width %d reached, primes %llu, slope candidates %llu, hits %llu\n",width,(unsigned long long)n,(unsigned long long)poss,(unsigned long long)found);fflush(stderr);
   }
   ++n;++t;sum3=(sum3+p)%3;
   // n*p is bounded by the ranges exercised here (at most ten billion).
   U end=n*p-1;needed=digits(end);
   for(auto &b:bins)b.append(p);
   unsigned can=0;
   for(size_t j=0;j<rows.size();++j){avail[j]=rows[j].next();can|=avail[j];}
   if(n<16||(n%3==1&&sum3==0))continue;
   unsigned need=((1u<<(needed+1))-1)&~((1u<<startD)-1);
   if(__builtin_popcount(need&~can)>slack)continue;
   ++poss;
   unsigned hits=0;int misses=0;int proof[MAXD]{};
   // Discard the candidate as soon as one required width has exhausted every modulus.
   for(int d=needed;d>=1;--d){
    if(hits&(1u<<d))continue;
    for(size_t j=0;j<rows.size();++j){
     auto &r=rows[j];if(!(avail[j]&(1u<<d)))continue;
     int k=(d-1)%r.ord+1;
     unsigned same=0;for(int f=k;f<=needed;f+=r.ord)same|=1u<<f;
     avail[j]&=~same;
     if(r.normalized(k,bins[r.bi])!=0)continue;
     hits|=same;for(int f=k;f<=needed;f+=r.ord)proof[f]=r.q;break;
    }
    if(d>=startD&&!(hits&(1u<<d))&&++misses>slack)break;
   }
   if(__builtin_popcount(need&~hits)<=slack){
    ++found;printf("n=%llu p=%llu eligibleSum=%d width=%d factors",(unsigned long long)n,(unsigned long long)p,sum3,needed);
    for(int d=1;d<=needed;++d)printf(" %d",proof[d]);
    puts("");fflush(stdout);
   }
   last=p;
  }
 }
 fprintf(stderr,"completed primes=%llu candidates=%llu hits=%llu last-considered=%llu\n",(unsigned long long)n,(unsigned long long)poss,(unsigned long long)found,(unsigned long long)last);
}
