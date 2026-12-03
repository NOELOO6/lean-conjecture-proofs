// Rank small candidate indices by the number of admissible separators left
// after exact, unbounded GCDs of the affine coefficients at each digit width.
#include <gmpxx.h>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>

using U = std::uint64_t;
using Z = mpz_class;

int main(int argc, char **argv) {
  if (argc != 4) return 2;
  unsigned lo = std::stoul(argv[1]), hi = std::stoul(argv[2]);
  U cutoff = std::stoull(argv[3]);
  if (lo < 2 || hi < lo || hi > 20000) return 2;
  std::vector<unsigned> primes;
  for (unsigned p = 2; primes.size() < hi; ++p) {
    bool prime = true;
    for (unsigned q : primes) {
      if (q*q > p) break;
      if (p%q == 0) { prime = false; break; }
    }
    if (prime) primes.push_back(p);
  }
  std::vector<U> ten{1,10};
  while (ten.back() <= U(hi)*primes.back()) ten.push_back(10*ten.back());
  std::vector<Z> a(ten.size(),2), b(ten.size(),0);
  U digit=10, tested=0, kept=0, sum=2;
  for (unsigned i=1; i<hi; ++i) {
    unsigned p=primes[i], n=i+1;
    while (digit<=p) digit*=10;
    sum=(sum+p)%3;
    for (unsigned w=1; w<ten.size(); ++w) {
      const U scale=ten[w]*digit;
      a[w]=a[w]*scale+p;
      b[w]=b[w]*scale+digit;
    }
    if (n<lo || n==3 || (n%3==1 && sum==0)) continue;
    ++tested;
    U bound=U(n)*p;
    std::vector<unsigned> missing;
    U residual=0;
    for (unsigned w=ten.size()-1; w>0; --w) {
      U low = w==1 ? 0 : ten[w-1];
      if (bound<=low) continue;
      Z g;
      mpz_gcd(g.get_mpz_t(),a[w].get_mpz_t(),b[w].get_mpz_t());
      if (g>1 && a[w]>g) continue;
      residual += std::min(bound,ten[w])-low;
      missing.push_back(w);
      if (residual>cutoff) break;
    }
    if (residual<=cutoff) {
      ++kept;
      std::cout << n << ' ' << p << ' ' << residual;
      for (unsigned w:missing) std::cout << ' ' << w;
      std::cout << '\n';
    }
  }
  std::cerr << "Range " << lo << ".." << hi << " eligible " << tested
            << " candidates " << kept << " residual limit " << cutoff << '\n';
}
