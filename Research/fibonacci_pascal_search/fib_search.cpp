#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <unordered_map>
#include <vector>
#ifdef USE_WIDE
#include <boost/multiprecision/cpp_int.hpp>
using I = boost::multiprecision::int256_t;
#else
using I = __int128_t;
#endif
I parse(const std::string &v){ I r=0; for(char c:v) r=r*10+(c-'0');return r;}
I readI(std::istream &in){std::string s;in>>s;return parse(s);}
struct Hash128 {
  size_t operator()(I a) const {
    bool neg=a<0; if(neg)a=-a;
    uint64_t x=(uint64_t)a + (uint64_t)(a>>64)*0x9e3779b97f4a7c15ULL + neg;
    x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);
  }
};
struct Term {int index,limit; I value;};
struct Item {I sum;uint32_t code;int cost;};
struct Block {
 std::vector<Term> terms;
 std::unordered_map<uint64_t,std::vector<Item>> buckets;
 std::unordered_map<I,Item,Hash128> tail;
 uint64_t period;
 int minCost(uint64_t r)const{auto p=buckets.find(r);return p==buckets.end()?100000:p->second.front().cost;}
 I bound=0;
 I base;
 std::vector<I> budgetBound;
 std::vector<uint8_t> residueCost;
 int modulus=0;
 void enumerate(int j,I sum,int cost,uint32_t code) {
   if(j<(int)terms.size()){
     auto &t=terms[j];
     for(int c=-t.limit;c<=t.limit;c++)
       enumerate(j+1,sum+c*t.value,cost+std::abs(c),5*code+c+2);
     return;
   }
   Item v{sum,code,cost};
   if(period){
     auto r=(int64_t)(sum%(I)period);if(r<0)r+=period;buckets[r].push_back(v);
   }else{
     auto it=tail.find(sum);if(it==tail.end() || it->second.cost>cost)tail[sum]=v;
   }
 }
 void index(){
   enumerate(0,0,0,0);
   for(auto &[r,vs]:buckets){
     std::sort(vs.begin(),vs.end(),[](auto &a,auto &b){return a.cost<b.cost;});
   }
 }
};
struct Solver{
 std::vector<Block> blocks;
 std::vector<int> coeff;
 uint64_t visited=0,budget;
 bool timed=false;
 bool solve(size_t j,I target,int money){
   ++visited;if(visited>budget){timed=true;return false;}
   auto &b=blocks[j];
   I magnitude=target<0?-target:target;
   if(magnitude>b.budgetBound[std::min<int>(money,b.budgetBound.size()-1)])return false;
   if(b.modulus){
     auto r=static_cast<int>(target%(I)b.modulus);
     if(r<0)r+=b.modulus;
     if(b.residueCost[r]>money)return false;
   }
   if(!b.period){
     auto it=b.tail.find(target);
     if(it==b.tail.end() || it->second.cost>money)return false;
     put(b,it->second.code);return true;
   }
   auto r=(int64_t)(target%(I)b.period);if(r<0)r+=b.period;
   auto it=b.buckets.find(r);if(it==b.buckets.end())return false;
   for(auto &a:it->second){
     if(a.cost>money)break;
     I next=(target-a.sum)/(I)b.period;
     if(solve(j+1,next,money-a.cost)){put(b,a.code);return true;}
     if(timed)return false;
   }
   return false;
 }
 void put(const Block&b,uint32_t code){
   for(int i=b.terms.size()-1;i>=0;i--){coeff[b.terms[i].index]=(int)(code%5)-2;code/=5;}
 }
};
int main(int argc,char **argv){
 if(argc<2)return 2;
 std::ifstream in(argv[1]);int n,allow,nb;in>>n;I f=readI(in);in>>allow>>nb;
 Solver s;s.budget=argc>2?strtoull(argv[2],nullptr,10):1000000000;s.coeff.resize(n/2+1);
 if(argc>3)allow=atoi(argv[3]);
 for(int j=0;j<nb;j++){
   Block b;b.base=readI(in);I period=readI(in);
   if(period>std::numeric_limits<int64_t>::max())return 3;
   b.period=static_cast<uint64_t>(period);int l;in>>l;
   for(int z=0;z<l;z++){int i,e;in>>i;I v=readI(in);in>>e;b.terms.push_back({i,e,v});}
   b.index();s.blocks.push_back(std::move(b));
 }
 if(!in || s.blocks.empty())return 2;
 I bound=0;
 for(int j=nb-1;j>=0;j--){
   auto &b=s.blocks[j];bound*=b.period;
   for(auto &t:b.terms)bound+=t.limit*t.value;
   b.bound=bound;
   std::vector<I> units;
   for(int k=j;k<nb;++k)for(auto &u:s.blocks[k].terms){
     I value=u.value*(s.blocks[k].base/b.base);
     for(int h=0;h<u.limit;++h)units.push_back(value);
   }
   std::sort(units.begin(),units.end(),[](auto a,auto z){return a>z;});
   b.budgetBound={0};
   for(I z:units)b.budgetBound.push_back(b.budgetBound.back()+z);

   if(j+1<nb){
     // Later blocks contribute zero modulo these successive gcd quotients.
     uint64_t modulus=1;
     int stop=j;
     while(stop<nb-1 && s.blocks[stop].period<=400000/modulus){
       modulus*=s.blocks[stop].period;
       ++stop;
     }
     if(stop>=j+2 && modulus>1){
       b.modulus=modulus;
       std::vector<uint8_t> dp(modulus,126), next(modulus);
       dp[0]=0;
       for(int k=j;k<stop;k++)for(auto &u:s.blocks[k].terms){
         uint64_t step=static_cast<uint64_t>(u.value*(s.blocks[k].base/b.base)%modulus);
         for(unsigned i=0;i<modulus;++i){
           int best=dp[i];
           for(int c=1;c<=u.limit;++c){
             unsigned d=(c*step)%modulus;
             best=std::min({best,dp[(i+d)%modulus]+c,dp[(i+modulus-d)%modulus]+c});
           }
           next[i]=best;
         }
         dp.swap(next);
       }
       b.residueCost=std::move(dp);
     }
   }
 }
 auto start=std::chrono::steady_clock::now();
 bool yes=s.solve(0,f,allow);
 double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
 std::cout<<n<<" budget "<<allow<<" "<<(yes?"found":s.timed?"unknown":"IMPOSSIBLE")<<" visited "<<s.visited<<" seconds "<<elapsed;
 if(yes){std::cout<<" coeff ";for(int c:s.coeff)std::cout<<c<<",";}
 std::cout<<"\n";
}
