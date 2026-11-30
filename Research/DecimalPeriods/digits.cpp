#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using U = std::uint64_t;
U pw(U b, U e, U p) {
  U a = 1;
  while (e) {
    if (e & 1)
      a = a * b % p;
    b = b * b % p;
    e >>= 1;
  }
  return a;
}
int main(int argc, char **argv) {
  if (argc != 4)
    return 2;
  unsigned stop = std::stoul(argv[1]), full = std::stoul(argv[2]),
           cap = std::stoul(argv[3]);
  std::vector<bool> composite(stop + 1);
  for (unsigned i = 2; i <= stop / i; i++)
    if (!composite[i])
      for (unsigned j = i * i; j <= stop; j += i)
        composite[j] = true;
  std::vector<unsigned> primes;
  for (unsigned i = 2; i <= stop / i; ++i)
    if (!composite[i])
      primes.push_back(i);
  U candidates = 0, digits = 0, small = 0;
  for (unsigned p = 11; p <= stop; p += 10)
    if (!composite[p]) {
      U t = p - 1, L = t;
      auto test = [&](U f) {
        while (L % f == 0 && pw(10, L / f, p) == 1)
          L /= f;
      };
      for (U f : primes) {
        if (f > t / f)
          break;
        if (t % f == 0) {
          do {
            t /= f;
          } while (t % f == 0);
          test(f);
        }
      }
      if (t > 1)
        test(t);
      if (L == p - 1 || L % 10 || (p > full && L > cap))
        continue;
      ++candidates;
      if (p <= full)
        ++small;
      std::array<unsigned, 5> counts{};
      U r = 1;
      bool possible = true;
      for (U i = 0; i < L / 2; ++i) {
        U x = 10 * r;
        unsigned d = x / p;
        r = x - d * p;
        ++digits;
        if (++counts[d < 5 ? d : 9 - d] > L / 10) {
          possible = false;
          break;
        }
      }
      if (possible) {
        std::cout << "EQUAL " << p << " period " << L << " index "
                  << (p - 1) / L << "\n"
                  << std::flush;
      }
    }
  std::cout << "p<=" << stop << " full<=" << full << " period cap " << cap
            << " candidates " << candidates << " inc. " << small
            << " in full range. Digits visited " << digits << "\n";
}
