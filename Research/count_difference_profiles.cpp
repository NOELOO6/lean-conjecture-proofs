// Count distinct directed difference sets of permutations of {0, ..., n-1}.
// Build only candidate gap profiles, then test each by exhaustive partial-order search.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>

using Mask = std::uint64_t;
constexpr int capacity = 48;
using Order = std::array<Mask, capacity>;
using Profile = std::array<int, capacity>;

class Counter {
    int n;
    Profile sign{};
    std::uint64_t found = 0;

    // The input relation is already transitively closed. Add one strict inequality.
    bool link(Order& order, int a, int b) const {
        Mask source = Mask{1} << a, target = Mask{1} << b;
        if (order[b] & source) return false;
        if (order[a] & target) return true;
        Mask added = target | order[b];
        for (int i = 0; i < n; ++i)
            if (i == a || (order[i] & source)) order[i] |= added;
        return true;
    }

    // Independently reconstruct a permutation and calculate its difference set
    // directly from pairs of positions, exactly as in the sequence definition.
    void checkWitness(const Order& order) const {
        std::array<int, capacity> perm{}, ahead{};
        for (int i = 0; i < n; ++i) { perm[i] = i; ahead[i] = std::popcount(order[i]); }
        std::stable_sort(perm.begin(), perm.begin()+n,
                         [&](int a, int b) { return ahead[a] > ahead[b]; });
        Mask plus = 0, minus = 0;
        for (int i = 0; i < n; ++i) for (int j = i+1; j < n; ++j) {
            int diff = perm[i]-perm[j];
            (diff > 0 ? plus : minus) |= Mask{1} << std::abs(diff);
        }
        for (int d = 1; d < n; ++d) {
            int actual = int((minus >> d) & 1) - int((plus >> d) & 1);
            if (actual != sign[d]) throw std::logic_error("difference set disagrees with profile");
        }
    }

    // A mixed gap needs at least one uphill and one downhill pair. Branch on an
    // unmet direction with the fewest incomparable pairs still available.
    bool witness(const Order& order) const {
        int bestGap = 0, bestDirection = 0, bestCount = n;
        Mask bestOptions = 0;
        for (int d = 1; d < n; ++d) {
            if (sign[d]) continue;
            bool uphill = false, downhill = false;
            Mask options = 0;
            for (int i = 0; i + d < n; ++i) {
                if ((order[i] >> (i+d)) & 1) uphill = true;
                else if ((order[i+d] >> i) & 1) downhill = true;
                else options |= Mask{1} << i;
                if (uphill && downhill) break;
            }
            if (uphill && downhill) continue;
            int count = std::popcount(options);
            if (count < int(!uphill) + int(!downhill)) return false;
            if (count < bestCount) {
                bestCount = count; bestGap = d; bestDirection = uphill ? -1 : 1;
                bestOptions = options;
            }
        }
        if (!bestGap) { checkWitness(order); return true; }
        while (bestOptions) {
            int a = std::countr_zero(bestOptions), b = a + bestGap;
            bestOptions &= bestOptions - 1;
            if (bestDirection < 0) std::swap(a, b);
            Order next = order;
            if (link(next, a, b) && witness(next)) return true;
        }
        return false;
    }

    bool force(Order& order, int d, int direction) const {
        for (int a = 0; a + d < n; ++a) {
            int b = a + d;
            if (!link(order, direction > 0 ? a : b, direction > 0 ? b : a)) return false;
        }
        return true;
    }

    // In each nonzero residue class modulo m, the + signs form a suffix.
    // If that suffix is empty, the last gap alone may be negative.
    void residues(int m, int r, const Order& order) {
        if (r == m) {
            if (sign[n-1] && witness(order)) ++found;
            return;
        }
        residues(m, r+1, order);
        int last = r + ((n-1-r)/m)*m;
        if (last == r) return;
        Order negative = order;
        if (force(negative, last, -1)) {
            sign[last] = -1;
            residues(m, r+1, negative);
            sign[last] = 0;
        }
        Order positive = order;
        for (int d = last; d > r; d -= m) {
            if (!force(positive, d, 1)) break;
            sign[d] = 1;
            residues(m, r+1, positive);
        }
        for (int d = last; d > r; d -= m) sign[d] = 0;
    }
public:
    explicit Counter(int length) : n(length) {}
    std::uint64_t count() {
        if (n <= 1) return 1;
        for (int m = 1; m < n; ++m) {
            // Reversing the ranks pairs positive-first and negative-first profiles.
            sign.fill(0);
            Order order{};
            for (int d = m; d < n; d += m) {
                sign[d] = 1;
                if (!force(order, d, 1)) throw std::logic_error("inconsistent multiples");
            }
            residues(m, 1, order);
        }
        return 2 * found;
    }
};

int main(int argc, char** argv) {
    if (argc != 3) { std::cerr << "usage: count_profiles FIRST LAST\n"; return 2; }
    int first = std::stoi(argv[1]), last = std::stoi(argv[2]);
    if (first < 0 || first > last || last > capacity) return 2;
    for (int n = first; n <= last; ++n) std::cout << n << ' ' << Counter(n).count() << std::endl;
}
