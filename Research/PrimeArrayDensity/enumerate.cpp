#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>

using Natural = std::uint64_t;
using Index = std::uint32_t;
class Primes {
  static constexpr Index tableLimit = 40000000;
  std::vector<bool> composite = std::vector<bool>(tableLimit / 2 + 1, false);
  std::vector<Index> divisors;

public:
  Primes() {
    for (Index i = 3; i < tableLimit; i += 2) {
      if (composite[i / 2])
        continue;
      if (i <= 1000000)
        divisors.push_back(i);
      if (Natural(i) * i < tableLimit)
        for (Natural j = Natural(i) * i; j < tableLimit; j += 2 * i)
          composite[j / 2] = true;
    }
  }
  bool operator()(Natural n) const {
    if (n % 2 == 0)
      return n == 2;
    if (n < tableLimit)
      return n > 1 && !composite[n / 2];
    if (n > 1000000000000ULL)
      throw std::range_error("trial-divisor table exhausted");
    for (auto p : divisors) {
      if (Natural(p) * p > n)
        break;
      if (n % p == 0)
        return false;
    }
    return true;
  }
};

// Each parity has a sorted stream of unused positive values. A zero
// successor represents the untouched tail, where the successor is x+2.
class Unused {
  std::vector<Index> links;
  Index front[2] = {2, 1};

public:
  struct Choice {
    Index value, previous;
  };
  template <class Predicate>
  Choice first(int parity, Predicate eligible, Index ceiling = UINT32_MAX) {
    Index previous = 0;
    for (Index x = front[parity]; x < ceiling;) {
      if (eligible(x))
        return {x, previous};
      previous = x;
      x = x < links.size() && links[x] != 0 ? links[x] : x + 2;
    }
    return {ceiling, 0};
  }
  void erase(Choice entry) {
    Index x = entry.value;
    if (x >= links.size())
      links.resize(std::max(std::size_t(x) + 1, 2 * links.size() + 64), 0);
    Index successor = links[x] != 0 ? links[x] : x + 2;
    if (entry.previous)
      links[entry.previous] = successor;
    else
      front[x % 2] = successor;
  }
  Index mex() const { return std::min(front[0], front[1]); }
};
int main(int argc, char **argv) {
  if (argc != 3)
    return 2;
  int limit = std::stoi(argv[1]);
  if (limit < 1 || limit > 15000)
    return 2;
  std::ifstream reference(argv[2]);
  while (reference.peek() == '#') {
    std::string header;
    std::getline(reference, header);
  }
  unsigned long long nextReference, expected;
  if (!(reference >> nextReference >> expected))
    return 2;
  Primes prime;
  Unused unused;
  std::vector<Natural> rows(limit), cols(limit);
  Natural count = 0, matched = 0, oddPrefixes = 0, oddFirst = 0,
          oddGuarantee = 0;
  Index lastOdd = 0;
  for (int s = 0; s < limit; s++) {
    for (int h = 0; h <= s; h++) {
      int i = s % 2 ? h : s - h;
      int j = s - i;
      auto eligible = [&](Index x) {
        return (j == 0 || prime(rows[i] + x)) &&
               (i == 0 || (cols[j] + x >= 2 && !prime(cols[j] + x)));
      };
      Unused::Choice chosen;
      if (j == 0) {
        auto odd = unused.first(1, eligible);
        auto even = unused.first(0, eligible, odd.value);
        chosen = even.value < odd.value ? even : odd;
        if (cols[0] >= 3 && cols[0] % 2) {
          ++oddPrefixes;
          lastOdd = i;
          oddGuarantee = std::max(oddGuarantee, Natural(chosen.value));
        }
        if (chosen.value % 2)
          ++oddFirst;
      } else {
        // The row contains distinct positive entries, so its sum after
        // two or more entries is at least three. A prime sum must be odd.
        chosen = unused.first(1 - rows[i] % 2, eligible);
      }
      ++count;
      if (count == nextReference) {
        if (chosen.value != expected)
          throw std::runtime_error("OEIS term mismatch at " +
                                   std::to_string(count));
        ++matched;
        if (!(reference >> nextReference >> expected))
          nextReference = 0;
      }
      unused.erase(chosen);
      rows[i] += chosen.value;
      cols[j] += chosen.value;
    }
    if ((s + 1) % 250 == 0 || s + 1 == limit)
      std::cout << s + 1 << " diagonals, " << count << " cells, mex "
                << unused.mex() << ", first-column odd entries " << oddFirst
                << ", odd sums >=3 " << oddPrefixes << ", last odd prefix row "
                << lastOdd << ", guaranteed odds through " << oddGuarantee
                << ", reference matches " << matched << std::endl;
  }
}
