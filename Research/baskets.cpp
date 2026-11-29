#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <limits>
#include <vector>

// V(S,d) is 2^|S| times the optimal expected absolute final difference.
// Only the parity and range of d reachable after playing the complementary coins are needed.
using Score = std::int64_t;
using Mask = std::uint32_t;

// The layer bound is total * 2^size. Store each exact nonnegative score in
// the smallest supported width to fit the middle layers on hosted runners.
struct PackedScores {
    int bytes;
    std::vector<std::uint8_t> data;
    PackedScores(std::size_t entries, Score upper)
        : bytes(upper < (1LL << 16) ? 2 : upper < (1LL << 24) ? 3
                : upper < (1LL << 32) ? 4 : 8), data(entries * bytes) {}
    Score get(std::size_t i) const {
        Score value = 0;
        const auto* p = data.data() + i * bytes;
        switch (bytes) {
        case 2: std::memcpy(&value, p, 2); break;
        case 3: value = p[0] | (Score(p[1]) << 8) | (Score(p[2]) << 16); break;
        case 4: std::memcpy(&value, p, 4); break;
        default: std::memcpy(&value, p, 8);
        }
        return value;
    }
    void set(std::size_t i, Score value) {
        std::memcpy(data.data() + i * bytes, &value, bytes);
    }
};
static_assert(std::endian::native == std::endian::little);

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    const int n = std::atoi(argv[1]);
    if (n < 2 || n > 27) return 2;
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
    PackedScores previous(total / 2 + 1, total);
    for (int i = 0; i <= total / 2; ++i) previous.set(i, 2 * i + (total & 1));

    for (int size = 1; size < n; ++size) {
        std::size_t entries = 0;
        for (Mask m : layers[size]) {
            offsets[m] = static_cast<std::uint32_t>(entries);
            entries += (total - sum[m]) / 2 + 1;
        }
        if (entries > std::numeric_limits<std::uint32_t>::max()) return 3;
        PackedScores current(entries, Score(total) << size);
        #pragma omp parallel for schedule(static)
        for (std::size_t mi = 0; mi < layers[size].size(); ++mi) {
            const Mask m = layers[size][mi];
            const int spent = total - sum[m];
            const int parity = spent & 1;
            const int width = spent / 2 + 1;
            Score plus[190] = {}, minus[190] = {};
            for (Mask left = m; left; left &= left - 1) {
                const int j = std::countr_zero(left) + 1;
                const std::size_t child = offsets[m ^ (Mask{1} << (j-1))];
                const int shift = (parity + j) / 2;
                for (int i = 0; i < width; ++i)
                    plus[i] = std::max(plus[i], previous.get(child + i + shift));
                for (int i = 0; i < width; ++i)
                    minus[i] = std::max(minus[i], previous.get(child + std::abs(2 * i + parity - j) / 2));
            }
            const std::size_t output = offsets[m];
            for (int i = 0; i < width; ++i) current.set(output + i, plus[i] + minus[i]);
        }
        previous = std::move(current);
    }
    std::vector<Score> opening(n);
    for (int j = 1; j <= n; ++j)
        opening[j-1] = previous.get(offsets[full ^ (Mask{1} << (j-1))] + j/2);
    const Score best = *std::max_element(opening.begin(), opening.end());
    const Score numerator = ((Score{1} << (n - 1)) * total + best) / 2;
    std::cout << "n=" << n << " a(n)=" << numerator << " optimal";
    for (int j=1; j<=n; ++j) if (opening[j-1] == best) std::cout << ' ' << j;
    std::cout << "\nopening absolute-difference numerators";
    for (Score v : opening) std::cout << ' ' << v;
    std::cout << '\n';
}
