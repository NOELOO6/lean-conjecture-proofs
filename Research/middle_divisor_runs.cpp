#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Int = std::int64_t;

Int integer_sqrt(Int n) {
    Int a = static_cast<Int>(std::sqrt(static_cast<long double>(n)));
    while ((a+1)*(a+1) <= n) ++a;
    while (a*a > n) --a;
    return a;
}
int main(int argc, char** argv) {
    if (argc != 2) return 2;
    const Int end = std::stoll(argv[1]);
    if (end < 1 || end > 10000000000000LL) return 2;
    constexpr Int block = 1 << 20;
    std::vector<std::uint8_t> mark(block);
    std::vector<Int> earliest(1);
    Int streak = 0;
    for (Int low = 1; low <= end; low += block) {
        const Int high = std::min(end,low+block-1);
        std::fill_n(mark.begin(), high-low+1, 0);
        for (Int a = std::max<Int>(1,integer_sqrt(low/2)); a*a <= high; ++a) {
            Int min_b = std::max(a,(low+a-1)/a);
            Int max_b = std::min(2*a,high/a);
            for (Int n = a*min_b; n <= a*max_b; n += a) mark[n-low] = 1;
        }
        for (Int n = low; n <= high; ++n) {
            if (mark[n-low]) { ++streak; continue; }
            if (streak > 0) {
                if (streak >= static_cast<Int>(earliest.size())) earliest.resize(streak+1);
                if (earliest[streak] == 0) {
                    earliest[streak] = n-streak;
                    std::cout << "length " << streak << " first " << n-streak << std::endl;
                }
                streak = 0;
            }
        }
        if (high/block % 2048 == 0 || high==end)
            std::cout << "through " << high << " terminal unfinished run " << streak << std::endl;
    }
}
