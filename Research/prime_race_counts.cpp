// Count primes <= N in each of the classes 1, 3, 5 and 7 modulo 8.
// c++ -O3 -std=c++20 prime_race_counts.cpp -o prime_race_counts
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = std::int64_t;
using Counts = std::array<Integer, 4>;

int integer_sqrt(Integer n) {
    Integer root = static_cast<Integer>(std::sqrt(static_cast<long double>(n)));
    while ((root + 1) * (root + 1) <= n) ++root;
    while (root * root > n) --root;
    return static_cast<int>(root);
}

Counts count_odd_candidates(Integer bound) {
    Counts counts{};
    for (int residue = 1; residue < 8; residue += 2)
        counts[residue / 2] = (bound + 8 - residue) / 8;
    if (bound >= 1) --counts[0];  // Start at 3; exclude 1.
    return counts;
}

Counts prime_counts(Integer n) {
    const int root = integer_sqrt(n);
    std::vector<Counts> small(root + 1), large(root + 1);
    for (int i = 1; i <= root; ++i) {
        small[i] = count_odd_candidates(i);
        large[i] = count_odd_candidates(n / i);
    }
    for (int p = 3; p <= root; p += 2) {
        if (small[p] == small[p - 1]) continue;  // p was removed as a composite.
        const Counts before_p = small[p - 1];
        std::array<int, 4> source{};
        for (int r = 0; r < 4; ++r) source[r] = ((2 * r + 1) * p % 8) / 2;
        auto remove_multiples = [&](Counts& target, const Counts& quotients) {
            for (int r = 0; r < 4; ++r)
                target[r] -= quotients[source[r]] - before_p[source[r]];
        };
        const Integer square = Integer(p) * p;
        const int last = static_cast<int>(std::min<Integer>(root, n / square));
        const int split = std::min(last, root / p);
        // Update the larger bounds first, so every quotient still holds its previous-stage value.
        for (int i = 1; i <= split; ++i) remove_multiples(large[i], large[i * p]);
        for (int i = split + 1; i <= last; ++i)
            remove_multiples(large[i], small[n / (Integer(i) * p)]);
        for (int v = root; v >= square; --v) remove_multiples(small[v], small[v / p]);
    }
    return large[1];
}

// Initialize the four counts just before the interval, then visit each prime in order.
void scan_window(Integer first, Integer last) {
    if (first < 2 || last < first || last > 10000000000000LL)
        throw std::invalid_argument("expected 2 <= first <= last <= 10^13");
    Counts counts = prime_counts(first - 1);
    std::vector<int> primes;
    const int root = integer_sqrt(last);
    std::vector<bool> base(root + 1, true);
    for (int p = 3; p <= root; p += 2) {
        if (!base[p]) continue;
        primes.push_back(p);
        if (p <= root / p)
            for (int j = p*p; j <= root; j += 2*p) base[j] = false;
    }

    constexpr int block_size = 1 << 17;
    std::vector<std::uint8_t> candidate(block_size);
    Integer negative = 0, visits = 0, runs = 0, deepest = 0;
    Integer first_visit = 0, last_visit = 0, first_deepest = 0;
    bool previous_on_axis = false;
    for (Integer low = first | 1; low <= last; low += 2*block_size) {
        const int size = static_cast<int>(std::min<Integer>(block_size, (last-low)/2 + 1));
        const Integer high = low + 2*(size-1);
        std::fill_n(candidate.begin(), size, 1);
        for (Integer p : primes) {
            if (p*p > high) break;
            Integer multiple = std::max(p*p, ((low+p-1)/p)*p);
            if (multiple % 2 == 0) multiple += p;
            for (Integer j = (multiple-low)/2; j < size; j += p) candidate[j] = 0;
        }
        for (int j = 0; j < size; ++j) {
            if (!candidate[j]) continue;
            const Integer p = low + 2*j;
            ++counts[(p%8)/2];
            const Integer y = counts[2] - counts[0];
            if (y < 0) ++negative;
            const bool on_axis = y < 0 && counts[1] == counts[3];
            if (on_axis) {
                if (visits++ == 0) first_visit = p;
                if (!previous_on_axis) ++runs;
                last_visit = p;
                if (y < deepest) {
                    deepest = y;
                    first_deepest = p;
                }
                std::cout << p << ' ' << y << '\n';
            }
            previous_on_axis = on_axis;
        }
    }
    std::cout << "negative=" << negative << " visits=" << visits << " runs=" << runs
              << " first=" << first_visit << " last=" << last_visit
              << " deepest=" << deepest << " first_deepest=" << first_deepest << '\n';
}

int main(int argc, char** argv) {
    try {
        if (argc == 4 && std::string(argv[1]) == "--window") {
            scan_window(std::stoll(argv[2]), std::stoll(argv[3]));
            return 0;
        }
        if (argc != 2) throw std::invalid_argument("usage: prime_race_counts N or --window first last");
        const Integer n = std::stoll(argv[1]);
        if (n < 1 || n > 10000000000000LL)
            throw std::invalid_argument("expected an integer from 1 through 10^13");
        const auto counts = prime_counts(n);
        std::cout << "N = " << n;
        for (int i = 0; i < 4; ++i)
            std::cout << "\npi_" << 2 * i + 1 << " = " << counts[i];
        std::cout << "\nx = " << counts[1] - counts[3]
                  << "\ny = " << counts[2] - counts[0] << '\n';
        bool is_prime = n == 2 || (n > 2 && n % 2 == 1);
        for (Integer d = 3; is_prime && d <= n / d; d += 2)
            if (n % d == 0) is_prime = false;
        std::cout << "N is prime: " << std::boolalpha << is_prime << '\n';
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 2;
    }
}
