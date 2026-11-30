// Bounded minimax search for the ordinary one-edge-per-turn clique game.
// At n >= 9, exclude red K4 to win for Blue or exclude blue K3 to win for Red.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U = std::uint64_t;
using Clock = std::chrono::steady_clock;
constexpr int maxE = 45, maxC = 252;
struct Row {
  U edges;
  int size;
};
std::vector<U> clique[11];
int indexOf[10][10], size, n;
U board;
Clock::time_point stop;
std::uint64_t calls = 0, potentialLeaves = 0, pairLeaves = 0, known = 0,
              immediate = 0;
struct Slot {
  U red = 0, blue = 0;
  int value = -1;
};
std::vector<Slot> cache(1 << 22);
std::uint64_t mix(U x) {
  x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9ULL;
  x = (x ^ (x >> 27)) * 0x94d049bb133111ebULL;
  return x ^ (x >> 31);
}
U bit(int x) { return U(1) << x; }
bool cover(const U *rows, int count, U used, int &budget) {
  if (!count)
    return true;
  if (--budget < 0)
    return false;
  int low = 99;
  U best = 0;
  for (int i = 0; i < count; ++i) {
    U free = rows[i] & ~used;
    int d = std::popcount(free);
    if (d < 2)
      return false;
    if (d < low) {
      best = free;
      low = d;
    }
  }
  struct Pick {
    U pair;
    int count;
  };
  std::array<Pick, 45> opts{};
  int k = 0;
  for (U a = best; a; a &= a - 1)
    for (U b = a & (a - 1); b; b &= b - 1) {
      U p = (a & -a) | (b & -b);
      int c = 0;
      for (int j = 0; j < count; ++j)
        c += (rows[j] & p) == p;
      opts[k++] = {p, c};
    }
  std::sort(opts.begin(), opts.begin() + k,
            [](auto x, auto y) { return x.count > y.count; });
  for (int i = 0; i < k && budget > 0; ++i) {
    U p = opts[i].pair, left[maxC];
    int cnt = 0;
    for (int j = 0; j < count; ++j)
      if ((rows[j] & p) != p)
        left[cnt++] = rows[j];
    if (cover(left, cnt, used | p, budget))
      return true;
  }
  return false;
}
int largest(U mask) {
  for (int k = n; k >= 2; --k) {
    if (k * (k - 1) / 2 > std::popcount(mask))
      continue;
    for (U q : clique[k])
      if ((mask & q) == q)
        return k;
  }
  return 1;
}
struct Goal {
  int influence[maxE]{}, k = 0, count = 0;
  U threat = 0;
  bool defenderWins = false;
  Goal(U maker, U breaker, int target, bool makerMoves) {
    if (target <= 1)
      return;
    if (target > n) {
      defenderWins = true;
      return;
    }
    k = target;
    // Pair routines are used only for clique sizes up to five (ten edges).
    const int edges = k * (k - 1) / 2;
    const U unit = U(1) << edges;
    U sum = 0;
    bool hasWin = false;
    U rows[maxC];
    int shortest = 60;
    for (U q : clique[k])
      if (!(q & breaker)) {
        U remaining = q & ~maker;
        int d = std::popcount(remaining);
        if (!d) {
          hasWin = true;
          break;
        }
        rows[count++] = remaining;
        shortest = std::min(shortest, d);
        U weight = unit >> d;
        sum += weight;
        for (U v = remaining; v; v &= v - 1)
          influence[std::countr_zero(v)] += int(std::min<U>(weight, 1024));
        if (d == 1)
          threat |= remaining;
      }
    if (hasWin)
      return;
    if (sum < (makerMoves ? unit / 2 : unit)) {
      defenderWins = true;
      ++potentialLeaves;
      return;
    }
    if (shortest >= 2 && edges <= 10 && count <= 80) {
      int budget = (count < 24 ? 28 : 5);
      if (cover(rows, count, 0, budget)) {
        defenderWins = true;
        ++pairLeaves;
      }
    }
  }
};
std::array<int, 10> twins(U r, U b) {
  std::array<int, 10> g{};
  for (int i = 0; i < n; ++i) {
    g[i] = i;
    for (int j = 0; j < i; ++j) {
      bool ok = true;
      for (int k = 0; k < n; ++k)
        if (k != i && k != j) {
          int x = indexOf[i][k], y = indexOf[j][k];
          if (((((r >> x) ^ (r >> y)) | ((b >> x) ^ (b >> y))) & 1) != 0) {
            ok = false;
            break;
          }
        }
      if (ok) {
        g[i] = g[j];
        break;
      }
    }
  }
  return g;
}
// A K10 blue-four state is won whenever at most nine live red edges contribute
// to any still-available red five-clique, and no such five-clique is one move
// away.
bool switchNine(U r, U b) {
  U active = 0;
  for (U q : clique[5])
    if (!(q & b)) {
      U subset = q & r;
      if (std::popcount(subset) >= 9)
        return false;
      active |= subset;
    }
  return std::popcount(active) <= 9;
}
int solve(U r, U b, bool redMoves) {
  ++calls;
  if ((calls % 32768 == 0) && Clock::now() >= stop)
    return -1;
  Slot &s = cache[mix(r ^ std::rotl(mix(b), 19)) % cache.size()];
  if (s.value >= 0 && s.red == r && s.blue == b) {
    ++known;
    return s.value;
  }
  auto done = [&](int win) {
    s = {r, b, win};
    return win;
  };
  U free = board ^ (r | b);
  int red = largest(r), blue = largest(b);
  if (!free)
    return done(red > blue);
  if (n == 10 && blue >= 4 && red < 5 && switchNine(r, b))
    return done(0);
  int redK = std::max(blue + 1, n >= 9 ? 4 : 1),
      blueK = std::max(red, n >= 9 ? 3 : 1);
  Goal guardRed(r, b, redK, redMoves);
  if (guardRed.defenderWins)
    return done(0);
  Goal guardBlue(b, r, blueK, !redMoves);
  if (guardBlue.defenderWins)
    return done(1);
  auto groups = twins(r, b);
  bool seen[10][10]{};
  struct Choice {
    int score, edge;
  };
  std::array<Choice, maxE> opts;
  int cnt = 0;
  for (int i = 0; i < n; ++i)
    for (int j = i + 1; j < n; ++j) {
      int e = indexOf[i][j], a = groups[i], bb = groups[j];
      if (a > bb)
        std::swap(a, bb);
      if (!(free & bit(e)) || seen[a][bb])
        continue;
      seen[a][bb] = true;
      int own = redMoves ? guardRed.influence[e] : guardBlue.influence[e];
      int opp = redMoves ? guardBlue.influence[e] : guardRed.influence[e];
      int boost = ((redMoves ? guardRed.threat : guardBlue.threat) & bit(e))
                      ? 50000
                      : 0;
      opts[cnt++] = {own * 3 + opp * 2 + boost, e};
    }
  std::sort(opts.begin(), opts.begin() + cnt,
            [](auto x, auto y) { return x.score > y.score; });
  for (int i = 0; i < cnt; ++i) {
    U e = bit(opts[i].edge);
    int v = redMoves ? solve(r | e, b, false) : solve(r, b | e, true);
    if (v < 0)
      return -1;
    if (v == int(redMoves))
      return done(v);
  }
  return done(!redMoves);
}
int main(int argc, char **argv) {
  if (argc < 3)
    return 2;
  n = std::atoi(argv[1]);
  if (n < 3 || n > 10)
    return 2;
  size = 0;
  for (int i = 0; i < n; ++i)
    for (int j = i + 1; j < n; ++j)
      indexOf[i][j] = indexOf[j][i] = size++;
  board = (U(1) << size) - 1;
  for (int s = 0; s < 1 << n; ++s) {
    int k = std::popcount(unsigned(s));
    if (k < 2)
      continue;
    U q = 0;
    for (int i = 0; i < n; ++i)
      if (s >> i & 1)
        for (int j = i + 1; j < n; ++j)
          if (s >> j & 1)
            q |= bit(indexOf[i][j]);
    clique[k].push_back(q);
  }
  U r = argc > 3 ? std::strtoull(argv[3], nullptr, 0) : 0,
    b = argc > 4 ? std::strtoull(argv[4], nullptr, 0) : 0;
  if (((r | b) & ~board) || (r & b) ||
      (std::popcount(r) != std::popcount(b) &&
       std::popcount(r) != std::popcount(b) + 1))
    return 2;
  auto start = Clock::now();
  stop = start + std::chrono::seconds(std::atoi(argv[2]));
  int v = solve(r, b, std::popcount(r) == std::popcount(b));
  std::cout << "K" << n << " root masks " << r << "," << b << " outcome "
            << (v == 1   ? "Alice"
                : v == 0 ? "Bob"
                         : "unknown")
            << "; nodes " << calls << ", potential leaves " << potentialLeaves
            << ", pairing leaves " << pairLeaves << ", cache hits " << known
            << ", seconds "
            << std::chrono::duration<double>(Clock::now() - start).count()
            << "\n";
}
