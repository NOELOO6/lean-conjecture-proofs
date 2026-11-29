#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>

// V(S,d) is 2^|S| times the optimal expected absolute final difference.
// Only the parity and range of d reachable after playing the complementary coins are needed.
using Score = std::int64_t;
using Mask = std::uint32_t;

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    const int n = std::atoi(argv[1]);
    if (n < 2 || n > 25) return 2;
    const Mask count = Mask{1} << n;
    const Mask full = count - 1;
    const int total = n * (n + 1) / 2;
    std::vector<std::uint16_t> sum(count);
    std::vector<std::vector<Mask>> layers(n + 1);
    for (Mask m = 0; m < count; ++m) {
        if (m) sum[m] = sum[m & (m - 1)] + std::countr_zero(m) + 1;
        layers[std::popcount(m)].push_back(m);
    }
    std::vector<std::uint32_t> offsets(count);
    std::vector<Score> previous(total / 2 + 1);
    for (int i = 0; i <= total / 2; ++i) previous[i] = 2 * i + (total & 1);

    for (int size = 1; size < n; ++size) {
        std::size_t entries = 0;
        for (Mask m : layers[size]) {
            offsets[m] = static_cast<std::uint32_t>(entries);
            entries += (total - sum[m]) / 2 + 1;
        }
        if (entries > std::numeric_limits<std::uint32_t>::max()) return 3;
        std::vector<Score> current(entries);
        #pragma omp parallel for schedule(static)
        for (std::size_t mi = 0; mi < layers[size].size(); ++mi) {
            const Mask m = layers[size][mi];
            const int spent = total - sum[m];
            const int parity = spent & 1;
            const int width = spent / 2 + 1;
            Score plus[165] = {}, minus[165] = {};
            for (Mask left = m; left; left &= left - 1) {
                const int j = std::countr_zero(left) + 1;
                const Score* child = previous.data() + offsets[m ^ (Mask{1} << (j-1))];
                const int shift = (parity + j) / 2;
                for (int i = 0; i < width; ++i)
                    plus[i] = std::max(plus[i], child[i + shift]);
                for (int i = 0; i < width; ++i)
                    minus[i] = std::max(minus[i], child[std::abs(2 * i + parity - j) / 2]);
            }
            Score* output = current.data() + offsets[m];
            for (int i = 0; i < width; ++i) output[i] = plus[i] + minus[i];
        }
        previous.swap(current);
    }
    std::vector<Score> opening(n);
    for (int j = 1; j <= n; ++j)
        opening[j-1] = previous[offsets[full ^ (Mask{1} << (j-1))] + j/2];
    const Score best = *std::max_element(opening.begin(), opening.end());
    const Score numerator = ((Score{1} << (n - 1)) * total + best) / 2;
    std::cout << "n=" << n << " a(n)=" << numerator << " optimal";
    for (int j=1; j<=n; ++j) if (opening[j-1] == best) std::cout << ' ' << j;
    std::cout << "\nopening absolute-difference numerators";
    for (Score v : opening) std::cout << ' ' << v;
    std::cout << '\n';
}
