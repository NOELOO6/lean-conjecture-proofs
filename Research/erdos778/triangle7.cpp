// Exhaustive restricted triangle game on the seven vertices outside a blue K3.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using U = uint32_t;
constexpr U all = (1u << 21) - 1;
struct Entry {
  uint64_t key = ~0ULL;
  bool result = false;
};
std::vector<Entry> memo(1 << 20);
std::vector<U> triangles;
std::vector<std::array<unsigned char, 21>> maps;
bool maker(U r, U b, bool redTurn) {
  uint64_t key = (uint64_t(r) << 22) | (uint64_t(b) << 1) | redTurn;
  auto index = (key ^ (key >> 19)) * 0x9e3779b97f4a7c15ull >> 44;
  auto &slot = memo[index];
  if (slot.key == key)
    return slot.result;
  U threats = 0;
  std::array<int, 21> score{};
  int potential = 0;
  for (U q : triangles)
    if (!(q & b)) {
      U missing = q & ~r;
      int n = std::popcount(missing);
      if (!n)
        return true;
      if (n == 1)
        threats |= missing;
      potential += 8 >> n;
      for (U u = missing; u; u &= u - 1)
        score[std::countr_zero(u)] += 8 >> n;
    }
  if (threats && (redTurn || std::popcount(threats) > 1))
    return true;
  if (potential < (redTurn ? 4 : 8))
    return false;
  U available = threats ? threats : all ^ (r | b);
  std::array<int, 21> moves;
  int num = 0;
  for (U x = available; x; x &= x - 1)
    moves[num++] = std::countr_zero(x);
  std::sort(moves.begin(), moves.begin() + num,
            [&](int a, int b) { return score[a] > score[b]; });
  for (int j = 0; j < num; ++j) {
    U e = 1u << moves[j];
    bool v = redTurn ? maker(r | e, b, false) : maker(r, b | e, true);
    if (v == redTurn) {
      slot = {key, v};
      return v;
    }
  }
  slot = {key, !redTurn};
  return !redTurn;
}
int main() {
  int n = 0, id[7][7]{};
  for (int a = 0; a < 7; ++a)
    for (int b = a + 1; b < 7; ++b)
      id[a][b] = id[b][a] = n++;
  for (int a = 0; a < 7; ++a)
    for (int b = a + 1; b < 7; ++b)
      for (int c = b + 1; c < 7; ++c)
        triangles.push_back((1u << id[a][b]) | (1u << id[a][c]) |
                            (1u << id[b][c]));
  std::array<int, 7> p;
  std::iota(p.begin(), p.end(), 0);
  do {
    std::array<unsigned char, 21> perm;
    for (int a = 0; a < 7; ++a)
      for (int b = a + 1; b < 7; ++b)
        perm[id[a][b]] = id[p[a]][p[b]];
    maps.push_back(perm);
  } while (std::next_permutation(p.begin(), p.end()));
  std::vector<bool> seen(1 << 21);
  for (int d = 0; d <= 11; ++d) {
    int wins = 0, total = 0;
    for (U b = 0; b <= all; ++b)
      if (std::popcount(b) == d && !seen[b]) {
        bool win = !maker(0, b, true);
        int orbit = 0;
        for (const auto &perm : maps) {
          U image = 0;
          for (U x = b; x; x &= x - 1)
            image |= 1u << perm[std::countr_zero(x)];
          if (!seen[image]) {
            seen[image] = true;
            ++orbit;
          }
        }
        total += orbit;
        if (win)
          wins += orbit;
        if (win && d == 7)
          std::cout << "winning mask " << b << ", edges " << d << ", orbit "
                    << orbit << '\n';
      }
    std::cout << "d=" << d << " blue wins: " << wins << '/' << total << '\n';
  }
}
