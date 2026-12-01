#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using I=int64_t;
int main(int argc,char **argv){
 int digit=std::stoi(argv[1]),limit=std::stoi(argv[2]),length=std::stoi(argv[3]),maxq=std::stoi(argv[4]);
 std::vector<char> prime(limit+1,true);prime[0]=prime[1]=false;
 for(int q=2;q<=limit/q;++q)if(prime[q])for(int j=q*q;j<=limit;j+=q)prime[j]=false;
 std::vector<int> qs;for(int q=3;q<=maxq;++q)if(prime[q]&&q!=5)qs.push_back(q);
 for(I place=10;place/10<=limit;place*=10){int lo=std::max<int>(7,place/10),hi=std::min<I>(limit,place-1);if(hi<lo)continue;
  std::vector<int> alive;for(int p=lo;p<=hi;++p)if(prime[p])alive.push_back(p);
  std::vector<int> shift(qs.size()),inc(qs.size());for(size_t j=0;j<qs.size();++j)inc[j]=digit*place%qs[j];
  std::vector<unsigned char> mark(hi-lo+1);
  for(int k=1;k<=length&&!alive.empty();++k){
   std::fill(mark.begin(),mark.end(),0);
   for(size_t j=0;j<qs.size();++j){int q=qs[j];shift[j]=(shift[j]+inc[j])%q;inc[j]=10*inc[j]%q;int v=lo+(q-(lo+shift[j])%q)%q;
    if(k<=5){I add=digit*place;for(int r=1;r<k;++r)add=10*add+digit*place;
     if(v+add==q)v+=q;}
    for(int p=v;p<=hi;p+=q)mark[p-lo]=1;
   }
   alive.erase(std::remove_if(alive.begin(),alive.end(),[&](int p){return !mark[p-lo];}),alive.end());
   if(k%90==0||k==length)std::cout<<"digit "<<digit<<" place "<<place<<" lengths "<<k<<" survivors "<<alive.size()<<std::endl;
  }
  for(int p:alive)std::cout<<"CANDIDATE "<<digit<<' '<<p<<std::endl;
 }
}
