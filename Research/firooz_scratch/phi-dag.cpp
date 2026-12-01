#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_map>
#include <vector>
using u64=std::uint64_t;
struct Key{u64 x; unsigned p; bool operator==(const Key& k)const{return x==k.x&&p==k.p;}};
struct Hash{std::size_t operator()(Key k)const{auto h=k.x+0x9e3779b97f4a7c15ULL*(k.p+1);h=(h^(h>>30))*0xbf58476d1ce4e5b9ULL;return (h^(h>>27))*0x94d049bb133111ebULL;}};
struct Dag{
 std::vector<unsigned> primes;
 std::unordered_map<Key,unsigned,Hash> seen;
 u64 limit,cache,calls=0,stops=0,hard=0;unsigned wheel;
 bool visit(u64 x,unsigned i){
   ++calls;u64 p=primes[i];
   if(x<=p||p<=wheel||(x<=limit&&x<(p+1)*(p+1))||(x<=cache&&p<=251)){++stops;return true;}
   Key k{x,i};auto entry=seen.emplace(k,0);
   if(!entry.second)return true;
   if(seen.size()>=3000000)return false;
   ++hard;return visit(x,i-1)&&visit(x/p,i-1);
 }
};
int main(int argc,char**argv){
 if(argc!=4)return 2;
 int e=std::atoi(argv[1]);u64 x=1;for(int i=0;i<e;i++)x*=10;--x;
 unsigned y=std::llround(std::cbrt((long double)x));
 while(x>=u64(y+1)*(y+1)*(y+1))++y;
 Dag d;d.limit=x/(y+1);d.cache=std::atoi(argv[2]);d.wheel=std::atoi(argv[3]);
 std::vector<bool> flags(y+1,true);
 for(unsigned p=2;p<=y;p++)if(flags[p]){
   d.primes.push_back(p);
   if(p<=y/p)for(unsigned j=p*p;j<=y;j+=p)flags[j]=false;
 }
 bool done=d.visit(x,d.primes.size()-1);
 std::printf("e=%d y=%u cache=%llu wheel=%u terminals=%llu internal=%llu calls=%llu done=%d\n",e,y,(unsigned long long)d.cache,d.wheel,(unsigned long long)d.stops,(unsigned long long)d.hard,(unsigned long long)d.calls,done);
}
