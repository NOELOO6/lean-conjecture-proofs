#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U = std::uint64_t;

class ReverseSearch {
  U bound, examined = 0, lengthMatches = 0, compositeMatches = 0;
  std::vector<unsigned> primes;
  std::vector<unsigned> factors;
  unsigned bits;
  U restore(unsigned trailing) const {
    unsigned top = factors.front(), bottom = factors.back();
    U out = 0;
    unsigned at = 0;
    auto it = factors.rbegin();
    for (unsigned p = bottom; p <= top; ++p) {
      unsigned mult = 0;
      while (it != factors.rend() && *it == p) { ++it; ++mult; }
      at += mult - (p == top ? 1 : 0);
      out += U(1) << at;
      ++at;
    }
    return ((out+1) << trailing)-1;
  }
  void descend(unsigned hi, unsigned first, unsigned last, U product) {
    for (unsigned j=first;j<=last;++j) {
      if (product>bound/primes[j]) break;
      U n=product*primes[j];
      factors.push_back(j); ++examined;
      unsigned t=std::countr_one(n);
      if (factors.size()+hi-j+t==std::bit_width(n)) {
        ++lengthMatches;
        if (restore(t)==n) {
          ++compositeMatches;
          std::cout<<"Composite match "<<n<<std::endl;
        }
      }
      if (n<=bound/primes[first]) descend(hi,first,j,n);
      factors.pop_back();
    }
  }
public:
  explicit ReverseSearch(U n): bound(n), bits(std::bit_width(n)) {}
  void run() {
    unsigned root=std::sqrt((long double)bound);
    while (U(root+1)*(root+1)<=bound) ++root;
    while (U(root)*root>bound) --root;
    unsigned limit=2*root+2000;
    std::vector<bool> composite(limit+1);
    for (unsigned p=2;p<=limit;++p) if(!composite[p]) {
      primes.push_back(p);
      if (p<=limit/p) for(unsigned v=p*p; v<=limit; v+=p) composite[v]=true;
    }
    unsigned count=std::upper_bound(primes.begin(),primes.end(),root)-primes.begin();
    if (count+bits>=primes.size()) std::abort();
    for(unsigned hi=1;hi<count+bits;++hi) {
      unsigned first=hi>bits?hi-bits:1;
      first=std::max(first,1u);
      factors.push_back(hi); descend(hi,first,hi,primes[hi]); factors.pop_back();
    }
    std::cout<<"bound "<<bound<<", composite multisets "<<examined<<", lengths agree "
             <<lengthMatches<<", matches "<<compositeMatches<<std::endl;
  }
};
int main(int argc,char**argv) {
  if(argc!=2)return 2;
  ReverseSearch pass(std::stoull(argv[1]));pass.run();
}
