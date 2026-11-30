#include <algorithm>
#include <bit>
#include <bitset>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <sstream>
#include <stdexcept>
#include <vector>

using Mask = std::uint64_t;

Mask piece(int side) { return Mask{1} << (side - 1); }
int smallest(Mask m) { return 1 + std::countr_zero(m); }
int largest(Mask m) { return 64 - std::countl_zero(m); }

// One rectangle-shaped core and the remaining squares are swept from bottom to top.
// Only horizontal widths matter. A physical layout always passes this necessary test.
class WidthSweep {
public:
    WidthSweep(int box_width, int box_height, int core_width, int core_height)
        : height(box_height), core_w(core_width), core_h(core_height), endings(height + 1, 0) {
        endings[0] = box_width;
    }

    bool possible(Mask unused) { return sweep(0, unused, true); }

private:
    int height, core_w, core_h;
    std::vector<int> endings;

    bool sweep(int y, Mask unused, bool core_unused) {
        while (y < height && endings[y] == 0) ++y;
        if (y == height) return unused == 0 && !core_unused;
        int width = endings[y];
        Mask available = unused;
        int room = height - y;
        if (room < 64) available &= (Mask{1} << room) - 1;
        if (core_unused && core_w <= width && core_h <= room) {
            endings[y + core_h] += core_w;
            bool success = choose(y, unused, false, available, width - core_w, 0);
            endings[y + core_h] -= core_w;
            if (success) return true;
        }
        return choose(y, unused, core_unused, available, width, 0);
    }

    bool choose(int y, Mask unused, bool core_unused, Mask candidates, int target, Mask starting) {
        if (target == 0) {
            for (Mask m = starting; m; m &= m - 1) endings[y + smallest(m)] += smallest(m);
            bool success = sweep(y + 1, unused ^ starting, core_unused);
            for (Mask m = starting; m; m &= m - 1) endings[y + smallest(m)] -= smallest(m);
            return success;
        }
        if (target < 64) candidates &= (Mask{1} << target) - 1;
        int total = 0;
        for (Mask m = candidates; m; m &= m - 1) total += smallest(m);
        while (candidates && total >= target) {
            int side = largest(candidates);
            Mask tile = piece(side);
            candidates ^= tile;
            total -= side;
            if (choose(y, unused, core_unused, candidates, target - side, starting | tile)) return true;
        }
        return false;
    }
};

class Extensions {
public:
    explicit Extensions(int n) : bound(n), factors(n*n*n/2 + 1) {
        if (n < 2 || n > 39) throw std::runtime_error("Replay supports prefixes through 39");
        for (int d = 1; d*d < static_cast<int>(factors.size()); ++d)
            for (int area = d*d; area < static_cast<int>(factors.size()); area += d) factors[area].push_back(d);
    }

    void include(int width, int height, Mask inventory) {
        if (largest(inventory) > bound || std::popcount(inventory) > bound/2) return;
        core_w = width;
        core_h = height;
        core = inventory;
        std::vector<int> extra;
        for (int side = 1; side <= bound; ++side) if (!(piece(side) & core)) extra.push_back(side);
        enumerate(extra, 0, bound/2 - std::popcount(core), 0, core_w*core_h);
    }

    void print() const {
        for (Mask m : possible) {
            for (int s = 1; s <= bound; ++s) if (m & piece(s)) std::cout << s << ' ';
            std::cout << '\n';
        }
        std::cerr << "Tested " << num_inputs << " (core, added set) pairs, found " << possible.size() << " inventories.\n";
    }

private:
    int bound, core_w{}, core_h{};
    Mask core{};
    std::vector<std::vector<int>> factors;
    std::set<Mask> possible;
    std::uint64_t num_inputs{};

    void enumerate(const std::vector<int>& extra, int idx, int left, Mask chosen, int area) {
        ++num_inputs;
        if (chosen == 0 || (!possible.contains(core | chosen) && passes(chosen, area))) possible.insert(core | chosen);
        if (left == 0) return;
        for (; idx < static_cast<int>(extra.size()); ++idx) {
            int s = extra[idx];
            enumerate(extra, idx + 1, left - 1, chosen | piece(s), area + s*s);
        }
    }

    bool passes(Mask added, int area) const {
        // The sum of distinct positive sides <= 39 is at most 780.
        std::bitset<1024> widths;
        widths.set(0);
        for (Mask m = added; m; m &= m - 1) widths |= widths << smallest(m);
        for (int d : factors[area]) {
            int q = area/d;
            if (box_possible(d, q, added, widths) || (d != q && box_possible(q, d, added, widths))) return true;
        }
        return false;
    }

    bool box_possible(int w, int h, Mask added, const std::bitset<1024>& sums) const {
        if (w < core_w || h < core_h) return false;
        int dw = w-core_w, dh = h-core_h;
        if (largest(added) > std::max(dw, dh)) return false;
        // Cuts through the core require the two differences. A cut outside it requires the full length.
        auto is_sum = [&](int s) { return s < static_cast<int>(sums.size()) && sums[s]; };
        if (!is_sum(dw) || !is_sum(dh) || (dh > 0 && !is_sum(w)) || (dw > 0 && !is_sum(h))) return false;
        return WidthSweep(w, h, core_w, core_h).possible(added);
    }
};

int main(int argc, char** argv) {
    if (argc != 3) return 2;
    Extensions search(std::stoi(argv[1]));
    std::ifstream input(argv[2]);
    if (!input) throw std::runtime_error("Could not open the simple-core table");
    std::string line;
    while (std::getline(input, line)) {
        std::istringstream fields(line);
        int width, height, side;
        if (!(fields >> width >> height)) continue;
        Mask inventory = 0;
        while (fields >> side) inventory |= piece(side);
        if (!inventory) throw std::runtime_error("Empty core");
        search.include(width, height, inventory);
    }
    search.print();
}
