#include <algorithm>
#include <bit>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

using U = std::uint64_t;
class Search {
  U limit, tested = 0, multiplicities = 0, matches = 0;
  std::vector<unsigned> primes, indices;
  unsigned maxSpan;
  bool equalSignature(U n) const {
    unsigned next = 0, first = 0, count = 0;
    auto nextFactor = [&](unsigned value) {
      if (count == 0) first = value;
      return indices[count++] - indices.front() == value - first;
    };
    while (n > 1) {
      if (n % 2 == 1) ++next;
      else if (!nextFactor(next)) return false;
      n /= 2;
    }
    return nextFactor(next);
  }
  void visit(U n, unsigned first, unsigned lower) {
    for (unsigned j = lower; j < primes.size() && j <= first + maxSpan; ++j) {
      if (n > limit / primes[j]) break;
      U value = n * primes[j]; indices.push_back(j); ++tested;
      if (indices.size() == 1U + std::bit_width(value) - std::popcount(value)) {
        ++multiplicities;
        if (equalSignature(value)) {
          ++matches;
          std::cout << "Composite match " << value << " with factors";
          for (unsigned i : indices) std::cout << ' ' << primes[i];
          std::cout << std::endl;
        }
      }
      if (value <= limit / primes[j]) visit(value, first, j);
      indices.pop_back();
    }
  }
public:
  explicit Search(U maximum) : limit(maximum), maxSpan(std::bit_width(maximum)) {}
  void run() {
    unsigned root = std::sqrt((long double)limit);
    while (U(root+1)*(root+1)<=limit) ++root;
    while (U(root)*root>limit) --root;
    unsigned bound = 2*root + 2000;
    std::vector<bool> sieve(bound+1,true);
    for (unsigned k=2;k<=bound;++k) if (sieve[k]) {
      primes.push_back(k);
      if (k<=bound/k) for (unsigned x=k*k;x<=bound;x+=k) sieve[x]=false;
    }
    for (unsigned i=1;primes[i]<=root;++i) {
      if (i+maxSpan >= primes.size()) std::abort();
      indices.push_back(i); visit(primes[i],i,i); indices.pop_back();
    }
    std::cout << "bound " << limit << ", composite multisets " << tested
              << ", multiplicities agree " << multiplicities << ", matches " << matches << std::endl;
  }
};
int main(int argc,char**argv) {
  if (argc!=2) return 2;
  Search search(std::stoull(argv[1]));search.run();
}
