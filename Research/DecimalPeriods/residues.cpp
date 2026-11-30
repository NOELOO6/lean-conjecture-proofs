#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using u64 = std::uint64_t;
using wide = __uint128_t;

u64 power(u64 b, u64 e, u64 p) {
  u64 v = 1;
  while (e) {
    if (e % 2)
      v = v * b % p;
    b = b * b % p;
    e /= 2;
  }
  return v;
}
int main(int argc, char **argv) {
  if (argc != 4)
    return 2;
  int bound = std::atoi(argv[1]), full = std::atoi(argv[2]),
      cap = std::atoi(argv[3]);
  std::vector<bool> composite(bound + 1);
  for (int f = 2; f <= bound / f; ++f)
    if (!composite[f])
      for (int j = f * f; j <= bound; j += f)
        composite[j] = true;
  u64 candidates = 0, within = 0, matches = 0, checked = 0;
  for (int p = 11; p <= bound; p += 10) {
    if (composite[p])
      continue;
    unsigned l = p - 1, residual = p - 1;
    for (unsigned f = 2; f <= residual; ++f) {
      if (f > residual / f)
        f = residual;
      if (residual % f)
        continue;
      while (residual % f == 0)
        residual /= f;
      while (l % f == 0 && power(10, l / f, p) == 1)
        l /= f;
    }
    if (l % 10 || l == unsigned(p - 1) || (p > full && l > unsigned(cap)))
      continue;
    candidates++;
    within += (p <= full);
    // Pair a remainder r with p-r. Their least decimal digits form the
    // same pair {a, (1-a) mod 10}. Ten equal class counts are equivalent
    // to equal counts for these five pairs in a half orbit.
    constexpr std::array<int, 10> pair = {0, 0, 1, 2, 3, 4, 4, 3, 2, 1};
    std::array<unsigned, 5> count{};
    constexpr unsigned lanes = 8;
    const unsigned half = l / 2, length = half / lanes;
    const u64 inverse = (wide(1) << 64) / p;
    std::array<u64, lanes> r{};
    for (unsigned j = 0; j < lanes; j++)
      r[j] = power(10, j * length, p);
    auto next = [&](u64 a) {
      auto n = 10 * a;
      auto q = static_cast<u64>((wide(n) * inverse) >> 64);
      auto s = n - q * p;
      return s >= unsigned(p) ? s - p : s;
    };
    for (unsigned j = 0; j < length; ++j) {
      for (auto &a : r) {
        ++count[pair[a % 10]];
        a = next(a);
      }
    }
    auto last = power(10, lanes * length, p);
    for (unsigned j = lanes * length; j < half; ++j) {
      ++count[pair[last % 10]];
      last = next(last);
    }
    checked += half;
    bool equi = true;
    for (auto n : count)
      if (n != l / 10)
        equi = false;
    if (equi) {
      std::cout << "EQUAL " << p << " " << l << std::endl;
      ++matches;
    }
  }
  std::cout << bound << " " << full << " " << cap << " candidates "
            << candidates << " within " << within << " half-period residues "
            << checked << " equidistributed " << matches << std::endl;
}
