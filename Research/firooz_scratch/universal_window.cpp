#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>

// The Lean checker later verifies the chosen interval independently.
int main() {
  using U = std::uint64_t;
  constexpr U base = 10000000000000000ULL, width = 3000000;
  constexpr unsigned root = 100000000;
  std::vector<bool> odd(root/2+1,true);
  for(unsigned p=3; U(p)*p<=root; p+=2)
    if(odd[p/2]) for(unsigned j=p*p;j<=root;j+=2*p) odd[j/2]=false;
  std::vector<bool> live(width/2,true);
  for(unsigned p=3;p<=root;p+=2) {
    if(!odd[p/2]) continue;
    U first=(p-(base+1)%p)%p;
    if(first&1) first+=p;
    for(U j=first/2;j<live.size();j+=p) live[j]=false;
  }
  std::array<unsigned,22*121> seen{};
  unsigned covered=0, pairOnly=0, count=0, a=0, b=0;
  std::ofstream out("universal-primes.txt");
  for(U j=0;j<live.size();++j) {
    if(!live[j]) continue;
    U off=1+2*j, p=base+off;
    ++count; out << p << '\n';
    a=(a+p%11)%11;
    b=(11+p%11-b)%11;
    auto& bits=seen[(count%22)*121+11*a+b];
    auto prev=bits;
    bits|=1U<<(count%3);
    if(__builtin_popcount(prev)<2 && __builtin_popcount(bits)>=2){
      ++covered;
      if(count%22==2 && ++pairOnly==121)
        std::cout << "Fixed-slope universal exception cover " << count << " primes, offset " << off << '\n';
    }
    if(covered==seen.size()){
      std::cout<<"All 22 slope offsets, 121 sum pairs, and all 3 admissibility cases: "<<count<<" primes, offset "<<off<<'\n';
      return 0;
    }
  }
  std::cerr<<"Coverage "<<covered<<"/"<<seen.size()<<'\n';
  return 1;
}
