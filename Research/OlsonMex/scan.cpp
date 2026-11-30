#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <unordered_set>
#include <vector>
using u32 = uint32_t;
using u64 = uint64_t;
struct Factors {
  const u32 cap;
  std::vector<uint16_t> smallest;
  std::vector<u32> primes;
  explicit Factors(u32 max) : cap(max), smallest(max / 2 + 1) {
    for (u32 i = 3; i <= cap; i += 2)
      if (!smallest[i / 2]) {
        if (i < 5000000)
          primes.push_back(i);
        if (u64(i) * i <= cap)
          for (u64 j = u64(i) * i; j <= cap; j += 2 * i)
            if (!smallest[j / 2])
              smallest[j / 2] = i;
      }
  }
  u64 first(u64 n) const {
    if (n % 2 == 0)
      return 2;
    if (n <= cap)
      return smallest[n / 2] ? smallest[n / 2] : n;
    for (auto p : primes) {
      if (u64(p) * p > n)
        break;
      if (n % p == 0)
        return p;
    }
    if (n >= u64(4999999) * 4999999) {
      std::cerr << "factor bound " << n << "\n";
      std::exit(2);
    }
    return n;
  }
};
int main(int ac, char **av) {
  if (ac != 3) {
    std::cerr << "Usage: scan TERM_COUNT OEIS_BFILE\n";
    return 2;
  }
  u64 input = std::stoull(av[1]);
  if (input < 1 || input > 1000000000ULL) {
    std::cerr << "TERM_COUNT must be between 1 and one billion\n";
    return 2;
  }
  u32 limit = static_cast<u32>(input);
  Factors f(std::min(120000000u, std::max(1000000u, limit * 2)));
  std::vector<bool> used(u64(limit) * 5 + 100), activated(limit + 100);
  std::unordered_set<u64> overflow;
  auto seen = [&](u64 k) {
    return k < used.size() ? bool(used[k]) : overflow.contains(k);
  };
  auto mark = [&](u64 k) {
    if (k < used.size())
      used[k] = true;
    else
      overflow.insert(k);
  };
  std::vector<u64> cursor(250000);
  std::ifstream reference(av[2]);
  u64 rn = 0, rv = 0;
  if (!(reference >> rn >> rv) || rn != 1) {
    std::cerr << "Expected an OEIS b-file starting at index 1\n";
    return 2;
  }
  u64 x = 1, mex = 2, unhit = 2, maxval = 1, jumps = 0;
  // Each terms(t) in the registered statement contains t+1 entries.
  u64 firstgrowth = 0, firstdelay = 0, cmp = 0;
  mark(x);
  for (u64 n = 1; n <= limit; n++) {
    if (n == rn) {
      if (rv != x) {
        std::cerr << "reference mismatch at " << rn << " " << rv << " " << x
                  << "\n";
        return 3;
      }
      cmp++;
      if (!(reference >> rn >> rv))
        rn = 0;
    }
    if (n > 2) {
      u64 trigger = x + 1;
      for (u64 rest = trigger; rest > 1;) {
        u64 p = f.first(rest);
        while (rest % p == 0)
          rest /= p;
        if (p != trigger && p < activated.size())
          activated[p] = true;
      }
      while (unhit < activated.size() &&
             (f.first(unhit) != unhit || activated[unhit]))
        unhit++;
      u64 c = (2 * (n - 2) + 1) / 3;
      if (c >= 8 && 3 * c / 2 + 2 == n && f.first(c) != c) {
        if (!seen(c) && !firstgrowth) {
          firstgrowth = c;
          std::cout << "first growth failure " << c << " " << n << std::endl;
        }
        if (unhit >= c && !firstdelay) {
          firstdelay = c;
          std::cout << "possible delay failure " << c << " " << n << std::endl;
        }
      }
    }
    if (n % 10000000 == 0 || n == limit)
      std::cout << n << " mex " << mex << " prime triggers missing " << unhit
                << " changes " << jumps << " max " << maxval << " OEIS checks "
                << cmp << std::endl;
    if (n == limit)
      break;
    // Each prime divisor supplies a stream of multiples. Its cursor only skips
    // used terms.
    u64 j = x + 1, rest = j, choice = UINT64_MAX;
    while (rest > 1) {
      u64 p = f.first(rest);
      while (rest % p == 0)
        rest /= p;
      if (j != p && p < activated.size())
        activated[p] = true;
      u64 k = p < cursor.size() ? std::max(p, cursor[p]) : p;
      while (seen(k))
        k += p;
      if (p < cursor.size())
        cursor[p] = k;
      if (k == j) {
        k += p;
        while (seen(k))
          k += p;
      }
      choice = std::min(choice, k);
    }
    while (unhit < activated.size() &&
           (f.first(unhit) != unhit || activated[unhit]))
      unhit++;
    if (choice == UINT64_MAX || seen(choice) || choice == j) {
      std::cerr << "generator invariant\n";
      return 4;
    }
    x = choice;
    mark(x);
    maxval = std::max(maxval, x);
    if (x == mex) {
      while (seen(mex))
        mex++;
      jumps++;
      if (f.first(mex) != mex) {
        std::cout << "COMPOSITE MEX " << mex << " at prefix " << n + 1
                  << " term " << x << std::endl;
        return 1;
      }
    }
  }
}
