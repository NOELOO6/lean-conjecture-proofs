// Every odd integer is represented by one byte. Four consecutive bytes count 1,3,5,7 mod 8.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using Integer = std::int64_t;

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    Integer bound = std::stoll(argv[1]);
    int root = static_cast<int>(std::sqrt(static_cast<long double>(bound)));
    while (Integer(root + 1) * (root + 1) <= bound) ++root;
    std::vector<bool> small(root + 1, true);
    std::vector<int> primes;
    for (int p = 3; p <= root; p += 2) {
        if (!small[p]) continue;
        primes.push_back(p);
        if (p <= root / p) {
            for (int j = p * p; j <= root; j += 2 * p) small[j] = false;
        }
    }
    constexpr int block = 1 << 18;
    std::vector<std::uint8_t> flag(block);
    std::vector<Integer> next;
    for (Integer p : primes) next.push_back((p * p - 1) / 2);
    std::array<Integer,4> count{};
    Integer odd_count = (bound + 1) / 2;
    std::size_t active = 0;
    for (Integer first = 0; first < odd_count; first += block) {
        int size = static_cast<int>(std::min<Integer>(block, odd_count - first));
        std::fill_n(flag.begin(), size, 1);
        if (first == 0) flag[0] = 0;
        while (active < primes.size() && Integer(primes[active]) * primes[active] < 2 * (first + size))
            ++active;
        for (std::size_t i = 0; i < active; ++i) {
            int j = static_cast<int>(next[i] - first);
            for (; j < size; j += primes[i]) flag[j] = 0;
            next[i] = first + j;
        }
        int a = 0, b = 0, c = 0, d = 0, j = 0;
        for (; j + 3 < size; j += 4) {
            a += flag[j]; b += flag[j+1]; c += flag[j+2]; d += flag[j+3];
        }
        count[0] += a; count[1] += b; count[2] += c; count[3] += d;
        for (; j < size; ++j) count[j % 4] += flag[j];
        if ((first / block) % 100000 == 0 || first + size == odd_count) {
            std::cout << "through " << 2 * (first + size) - 1;
            for (auto value : count) std::cout << " " << value;
            std::cout << std::endl;
        }
    }
}
