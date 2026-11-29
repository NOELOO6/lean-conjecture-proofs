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

int main(int argc, char** argv) {
    try {
        if (argc != 2) throw std::invalid_argument("usage: prime_race_counts N");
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
