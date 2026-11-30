#include <cmath>
#include <cstdint>
#include <vector>
#include <array>
#include <iostream>
#include <algorithm>
using I = std::int64_t;
int main(){
  constexpr I limit=17609764998, width=5000003;
  std::array<I,100> first{};
  I previous_missing=0, seen=0;
  for(I lo=1;lo<=limit;lo+=width){
    I hi=std::min(limit,lo+width-1);
    std::vector<std::uint64_t> bits((hi-lo+64)/64);
    for(I b=std::max<I>(1,I(std::sqrt(double(lo)))-1);b*b<=2*hi;++b){
      I first_a=std::max((b+1)/2,(lo+b-1)/b), last_a=std::min(b,hi/b);
      for(I a=first_a;a<=last_a;++a){
        I j=a*b-lo;bits[j/64]|=std::uint64_t(1)<<(j%64);
      }
    }
    for(I w=0;w<I(bits.size());++w){
      seen+=__builtin_popcountll(bits[w]);
      std::uint64_t missing=~bits[w];
      while(missing){
        I x=lo+w*64+__builtin_ctzll(missing);
        if(x>hi)break;
        I run=x-previous_missing-1;
        if(run>0 && run<100 && !first[run]){
          first[run]=previous_missing+1;std::cout<<run<<" "<<first[run]<<std::endl;
        }
        previous_missing=x;missing&=missing-1;
      }
    }
  }
  std::cout<<"through "<<limit<<" positives "<<seen<<std::endl;
}
