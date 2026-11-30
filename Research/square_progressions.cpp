// Search primitive arithmetic progressions that distinguish OEIS A398603 from A093365.
// Build with c++ -O3 -std=c++20 square_progressions.cpp -o square_progressions.
// Example: ./square_progressions 34 852688273
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = std::int64_t;

std::vector<bool> primes_through(int limit) {
    std::vector<bool> prime(limit + 1, true);
    prime[0] = prime[1] = false;
    for (int p = 2; p <= limit / p; ++p) {
        if (prime[p]) {
            for (int multiple = p * p; multiple <= limit; multiple += p) prime[multiple] = false;
        }
    }
    return prime;
}

Integer inverse_mod_prime(Integer a, Integer p) {
    Integer x = 1, b = p, y = 0;
    while (b != 0) {
        Integer quotient = a / b;
        Integer remainder = a % b;
        a = b;
        b = remainder;
        Integer coefficient = x - quotient * y;
        x = y;
        y = coefficient;
    }
    return (x % p + p) % p;
}

// Every tested value is 1 mod 4. If a prime above sqrt(bound) occurs with
// odd valuation and is 3 mod 4, a second such prime must occur below sqrt(bound).
std::vector<std::uint8_t> sieve_class(int residue, int modulus, Integer bound,
                                       const std::vector<bool>& prime) {
    Integer count = (bound - residue) / modulus + 1;
    std::vector<std::uint8_t> representable(count, 1);
    for (int p = 3; p < static_cast<int>(prime.size()); p += 4) {
        if (!prime[p] || modulus % p == 0) continue;
        Integer first = (p - residue % p) * inverse_mod_prime(modulus % p, p) % p;
        for (Integer index = first; index < count; index += p) {
            Integer quotient = (residue + index * modulus) / p;
            bool odd_valuation = true;
            while (quotient % p == 0) {
                quotient /= p;
                odd_valuation = !odd_valuation;
            }
            if (odd_valuation) representable[index] = 0;
        }
    }
    return representable;
}

int search(int terms, Integer bound) {
    // The documented inputs keep the prime sieve, period and class sizes small.
    if (terms < 4 || terms > 45 || bound < 4 || bound > 1000000000000LL)
        throw std::invalid_argument("supported arguments: 4..45 terms, endpoint 4..10^12");
    int root = static_cast<int>(std::sqrt(static_cast<long double>(bound)));
    while (Integer(root + 1) * (root + 1) <= bound) ++root;
    while (Integer(root) * root > bound) --root;
    auto prime = primes_through(std::max(root, terms));
    int modulus = 4;
    for (int p = 3; 2 * p <= terms; p += 4) {
        if (prime[p]) modulus *= p;
    }

    // An exceptional square root is odd, coprime to the forced step divisor,
    // and free of prime factors congruent to 1 mod 4.
    std::vector<bool> eligible(root + 1, true);
    for (int p = 2; p <= root; ++p) {
        if (prime[p] && (p % 4 != 3 || modulus % p == 0)) {
            for (int multiple = p; multiple <= root; multiple += p) eligible[multiple] = false;
        }
    }
    std::vector<std::vector<Integer>> centers(modulus);
    for (int t = 1; t <= root; ++t) {
        if (eligible[t]) {
            Integer square = Integer(t) * t;
            centers[square % modulus].push_back(square);
        }
    }

    Integer count = 0;
    for (int residue = 0; residue < modulus; ++residue) {
        if (centers[residue].empty()) continue;
        auto allowed = sieve_class(residue, modulus, bound, prime);
        Integer length = static_cast<Integer>(allowed.size());
        for (Integer square : centers[residue]) {
            ++count;
            Integer center = (square - residue) / modulus;
            for (Integer step = 1; step <= (length - 1) / (terms - 1); ++step) {
                // Among eligible progressions through this center, the one
                // reaching farthest left has the smallest possible endpoint.
                Integer left = center;
                while (left >= step && center - left < (terms - 1) * step && allowed[left - step])
                    left -= step;
                Integer end = left + (terms - 1) * step;
                if (end >= length) continue;
                Integer right = center;
                while (right < end && allowed[right + step]) right += step;
                if (right == end) {
                    std::cout << "witness n=" << terms << " start=" << residue + modulus * left
                              << " step=" << modulus * step << " end=" << residue + modulus * end
                              << " square=" << square << '\n';
                    return 0;
                }
            }
        }
    }
    std::cout << "excluded n=" << terms << " inclusive_bound=" << bound << " centers=" << count
              << " step_divisor=" << modulus << '\n';
    return 0;
}

int main(int argc, char** argv) {
    if (argc != 3) {
        std::cerr << "usage: square_progressions NUMBER_OF_TERMS INCLUSIVE_ENDPOINT_BOUND\n";
        return 2;
    }
    try {
        return search(std::stoi(argv[1]), std::stoll(argv[2]));
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 2;
    }
}
