#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>

using U = std::uint64_t;
using W = __uint128_t;

U powerMod(U base, U exp, U mod) {
  U result = 1;
  for (; exp; exp >>= 1) {
    if (exp & 1)
      result = W(result) * base % mod;
    base = W(base) * base % mod;
  }
  return result;
}

class Primes {
  U limit;
  std::vector<bool> composite;
  std::vector<unsigned> trial;

public:
  explicit Primes(U n) : limit(n), composite(n / 2 + 1, false) {
    for (U p = 3; p <= limit / p; p += 2)
      if (!composite[p / 2])
        for (U t = p * p; t <= n; t += 2 * p)
          composite[t / 2] = true;
    for (unsigned p = 3; p <= std::min<U>(n, 1000000); p += 2)
      if (!composite[p / 2])
        trial.push_back(p);
  }
  bool isPrime(U n) const {
    if (n % 2 == 0)
      return n == 2;
    if (n <= limit)
      return n >= 3 && !composite[n / 2];
    for (U v : {3u, 5u, 7u, 11u, 13u, 17u, 19u, 23u})
      if (n % v == 0)
        return n == v;
    U odd = n - 1;
    int t = 0;
    while (!(odd & 1)) {
      odd /= 2;
      ++t;
    }
    // Sorenson and Webster: no 64-bit composite passes these twelve bases.
    for (U a : {2u, 3u, 5u, 7u, 11u, 13u, 17u, 19u, 23u, 29u, 31u, 37u}) {
      if (a % n == 0)
        continue;
      U x = powerMod(a, odd, n);
      if (x == 1 || x == n - 1)
        continue;
      bool passed = false;
      for (int j = 1; j < t; ++j) {
        x = W(x) * x % n;
        if (x == n - 1) {
          passed = true;
          break;
        }
      }
      if (!passed)
        return false;
    }
    return true;
  }
  U next(U p) const {
    if (p == 2)
      return 3;
    U n = p + 2;
    while (!isPrime(n))
      n += 2;
    return n;
  }
  U largest(U n) const {
    if (isPrime(n))
      return n;
    U biggest = 1;
    for (unsigned f : trial) {
      if (U(f) > n / f)
        return std::max(biggest, n);
      if (n % f)
        continue;
      biggest = f;
      do
        n /= f;
      while (n % f == 0);
      if (n == 1 || isPrime(n))
        return std::max(biggest, n);
    }
    for (U f = trial.back() + 2; f <= n / f; f += 2) {
      if (n % f)
        continue;
      biggest = f;
      do
        n /= f;
      while (n % f == 0);
      if (n == 1 || isPrime(n))
        return std::max(biggest, n);
    }
    return std::max(biggest, n);
  }
};

class Segment {
  U low = 0, high = 0;
  std::vector<bool> composite;

public:
  void fill(U start, U end, const std::vector<unsigned> &small) {
    low = start | 1;
    high = end;
    composite.assign((high - low) / 2 + 1, false);
    for (U q : small) {
      if (q * q > high)
        break;
      U first = std::max(q * q, ((low + q - 1) / q) * q);
      if (!(first & 1))
        first += q;
      for (U x = first; x <= high; x += 2 * q)
        composite[(x - low) / 2] = true;
    }
    if (low == 1)
      composite[0] = true;
  }
  bool contains(U n) const { return low <= n && n <= high; }
  bool prime(U n) const { return n % 2 && !composite[(n - low) / 2]; }
};

int main(int argc, char **argv) {
  if (argc != 3)
    return 2;
  const U start = std::stoull(argv[1]), end = std::stoull(argv[2]),
          block = 2000000;
  if (start < 5 || end <= start || end > 20000000000ULL)
    return 2;
  Primes fallback(2000000);
  std::vector<unsigned> small;
  for (unsigned q = 3; q <= 300000; q += 2)
    if (fallback.isPrime(q))
      small.push_back(q);
  for (const auto &[p, image] : std::vector<std::pair<U, U>>{
           {2, 7}, {3, 11}, {5, 17}, {17, 53}, {53, 11}, {11, 7}, {7, 5}}) {
    if (fallback.largest(2 * p + fallback.next(p)) != image)
      return 1;
  }
  U count = 0, peak = 0, depth = 0, peakStart = 0, depthStart = 0,
    firstCheckpoint = start + 100000000;
  Segment starting, initialImage;
  for (U lo = start + 1; lo <= end; lo += block) {
    U hi = std::min(end, lo + block - 1);
    starting.fill(lo, hi + 4096, small);
    initialImage.fill(3 * lo, 3 * hi + 4096, small);
    auto prime = [&](U n) {
      if (starting.contains(n))
        return starting.prime(n);
      if (initialImage.contains(n))
        return initialImage.prime(n);
      return fallback.isPrime(n);
    };
    auto next = [&](U p) {
      U q = p + 2;
      while (!prime(q))
        q += 2;
      return q;
    };
    for (U p = (lo | 1); p <= hi; p += 2) {
      if (!starting.prime(p))
        continue;
      ++count;
      U q = p, steps = 0;
      std::unordered_set<U> seen;
      while (q >= p) {
        if (!seen.insert(q).second) {
          std::cout << "cycle from " << p << " at " << q << std::endl;
          return 1;
        }
        if (q > std::numeric_limits<U>::max() / 4 - 2)
          throw std::runtime_error("overflow");
        U s = 2 * q + next(q);
        ++steps;
        const bool isprime = prime(s);
        // The composite first-step theorem proves strict descent here.
        if (q == p && !isprime)
          break;
        q = isprime ? s : fallback.largest(s);
        if (q > peak) {
          peak = q;
          peakStart = p;
        }
      }
      if (steps > depth) {
        depth = steps;
        depthStart = p;
      }
    }
    if (hi >= firstCheckpoint || hi == end) {
      std::cout << "through " << hi << " verified " << count << " peak " << peak
                << " at " << peakStart << " stopping time " << depth << " at "
                << depthStart << std::endl;
      firstCheckpoint += 100000000;
    }
  }
}
