// Verify the eight- and nine-red-edge switch theorems for the ordinary K10
// game. Colexicographic ranks let us check all labelled positions in bounded
// memory.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <vector>
using Mask = std::uint64_t;
constexpr Mask board = (Mask(1) << 45) - 1;
void require(bool ok, const char *why) {
  if (!ok)
    throw std::runtime_error(why);
}
struct Checker {
  int count, full[10][10]{}, part[45];
  Mask choose[40][10]{}, blue = 0;
  std::array<std::pair<int, int>, 45> ends;
  std::vector<Mask> targets, compactTargets;
  std::vector<bool> known;
  std::size_t labelled = 0, staticClasses = 0, adaptiveClasses = 0,
              blockedCount = 0;
  explicit Checker(int n) : count(n) {
    int f = 0, g = 0;
    for (int a = 0; a < 10; ++a)
      for (int b = a + 1; b < 10; ++b) {
        ends[f] = {a, b};
        full[a][b] = full[b][a] = f;
        part[f] = (b < 4 ? -1 : g++);
        if (b < 4)
          blue |= Mask(1) << f;
        ++f;
      }
    for (unsigned v = 0; v < 1024; ++v)
      if (std::popcount(v) == 5 && std::popcount(v & 15u) <= 1) {
        Mask a = 0, b = 0;
        for (int e = 0; e < 45; ++e) {
          auto [x, y] = ends[e];
          if ((v >> x & 1) && (v >> y & 1)) {
            a |= Mask(1) << e;
            b |= Mask(1) << part[e];
          }
        }
        targets.push_back(a);
        compactTargets.push_back(b);
      }
    require(targets.size() == 66 && g == 39, "board");
    for (int a = 0; a <= 39; ++a) {
      choose[a][0] = 1;
      for (int b = 1; b <= count && b <= a; ++b)
        choose[a][b] = choose[a - 1][b] + choose[a - 1][b - 1];
    }
    known.resize(choose[39][count]);
  }
  void redOK(Mask red) const {
    require(!(red & ~board) && !(red & blue) && std::popcount(red) == count,
            "red encoding");
  }
  void checkLeaf(Mask red, Mask extraBlue, char kind,
                 std::istream &line) const {
    require(!(red & (blue | extraBlue)), "overlapping colours");
    Mask used = red | blue | extraBlue, p;
    std::vector<Mask> pairs;
    while (line >> p) {
      require(!(p & ~board) && std::popcount(p) == 2 && !(p & used),
              "bad pair");
      used |= p;
      pairs.push_back(p);
    }
    require(line.eof(), "bad trailing data");
    int weight = 0;
    for (Mask q : targets)
      if (!(q & extraBlue)) {
        if (kind == 'P')
          require(std::any_of(pairs.begin(), pairs.end(),
                              [&](Mask a) { return (a & q) == a; }),
                  "escaping clique");
        else {
          require(kind == 'E' && pairs.empty(), "bad rule");
          weight += 1024 >> std::popcount(q & ~red);
        }
      }
    if (kind == 'E')
      require(weight < 512, "failed potential bound");
  }
  void markOrbit(Mask red) {
    redOK(red);
    std::vector<std::pair<int, int>> re;
    for (int e = 0; e < 45; ++e)
      if ((red >> e) & 1)
        re.push_back(ends[e]);
    std::array<int, 10> perm;
    std::iota(perm.begin(), perm.end(), 0);
    do {
      do {
        Mask mapped = 0;
        for (auto [x, y] : re)
          mapped |= Mask(1) << part[full[perm[x]][perm[y]]];
        Mask rank = 0;
        int d = 1;
        while (mapped) {
          rank += choose[std::countr_zero(mapped)][d++];
          mapped &= mapped - 1;
        }
        if (!known[rank]) {
          known[rank] = true;
          ++labelled;
        }
      } while (std::next_permutation(perm.begin(), perm.begin() + 4));
    } while (std::next_permutation(perm.begin() + 4, perm.end()));
  }
  void checkStatic(const std::filesystem::path &file) {
    std::ifstream input(file);
    require(bool(input), "missing static data");
    std::string line;
    while (std::getline(input, line)) {
      std::istringstream row(line);
      Mask r;
      require(bool(row >> r), "missing red mask");
      redOK(r);
      checkLeaf(r, 0, 'P', row);
      markOrbit(r);
      ++staticClasses;
    }
  }
  void checkAdaptive(const std::filesystem::path &file) {
    std::ifstream input(file);
    require(bool(input), "missing adaptive data");
    std::string line;
    std::map<Mask, Mask> moves;
    while (std::getline(input, line)) {
      std::istringstream row(line);
      Mask r;
      int i, j;
      char kind;
      require(bool(row >> r >> i >> j >> kind), "missing adaptive row");
      redOK(r);
      require(i >= 0 && i < 45 && j >= 0 && j < 45 && i != j, "bad move index");
      Mask e = Mask(1) << i, f = Mask(1) << j;
      require(!((e | f) & (r | blue)) && !(moves[r] & e), "illegal branch");
      moves[r] |= e;
      checkLeaf(r | e, f, kind, row);
    }
    for (auto [r, all] : moves) {
      require(all == (board & ~(r | blue)), "omitted Alice move");
      markOrbit(r);
      ++adaptiveClasses;
    }
  }
  void checkBlocked(const std::filesystem::path &file) {
    std::ifstream input(file);
    require(bool(input), "missing blocked data");
    std::string line;
    std::map<Mask, Mask> cases;
    while (std::getline(input, line)) {
      std::istringstream row(line);
      Mask r, f;
      char kind;
      require(bool(row >> r >> f >> kind), "missing blocked case");
      redOK(r);
      require(std::popcount(f) == 1 && !(f & (r | blue)) && !cases.contains(r),
              "bad blocked edge");
      checkLeaf(r, f, kind, row);
      cases[r] = f;
    }
    for (Mask q : targets)
      for (Mask v = q; v; v &= v - 1) {
        Mask f = v & -v;
        auto found = cases.find(q ^ f);
        require(found != cases.end() && found->second == f,
                "missing blocked completion");
        ++blockedCount;
      }
    require(cases.size() == blockedCount, "unexpected blocked case");
  }
  void verifyAll() {
    std::size_t rank = 0, es = 0, immediate = 0;
    Mask limit = Mask(1) << 39;
    for (Mask red = (Mask(1) << count) - 1; red < limit; ++rank) {
      if (!known[rank]) {
        int sum = 0;
        bool threat = false;
        for (Mask q : compactTargets) {
          int freeCount = std::popcount(q & ~red);
          sum += 1024 >> freeCount;
          threat |= (freeCount == 1);
        }
        if (threat) {
          require(count == 9, "unexpected threat");
          ++immediate;
        } else {
          require(sum < 512, "uncovered position fails potential bound");
          ++es;
        }
      }
      Mask low = red & -red, next = red + low;
      red = next | (((next ^ red) >> 2) / low);
    }
    require(rank == known.size() && immediate == blockedCount,
            "enumeration mismatch");
    std::cout << rank << " labelled positions, " << staticClasses
              << " static representatives, " << adaptiveClasses
              << " adaptive representatives, " << labelled
              << " positions with witnesses, " << es
              << " direct potential bounds, " << immediate
              << " immediate-completion cases classified.\n";
  }
};
int main(int argc, char **argv) try {
  require(argc == 3, "Usage: verify_switches 8|9 CERTIFICATE_DIRECTORY");
  int n = std::stoi(argv[1]);
  require(n == 8 || n == 9, "red count");
  Checker c(n);
  std::filesystem::path directory = argv[2];
  c.checkStatic(directory / ("switch" + std::to_string(n) + ".txt"));
  if (n == 9) {
    c.checkAdaptive(directory / "switch9-branches.txt");
    c.checkBlocked(directory / "switch9-blocked.txt");
  }
  c.verifyAll();
} catch (std::exception const &e) {
  std::cerr << e.what() << '\n';
  return 1;
}
