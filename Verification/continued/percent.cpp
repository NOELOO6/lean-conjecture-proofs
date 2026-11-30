// For a fixed prime denominator p, count the residue classes of n modulo p^2
// whose Euclidean quotient lengths double on squaring n/p.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>

int length(int a, int b) {
    int result = 0;
    while (b != 0) { const int rem = a % b; a = b; b = rem; ++result; }
    return result;
}

bool prime(int p) {
    if (p < 2) return false;
    for (int k = 2; k*k <= p; ++k) if (p % k == 0) return false;
    return true;
}

int goodResidues(int p) {
    const int mod = p*p;
    std::vector<int> wanted(p);
    for (int i = 1; i < p; ++i) wanted[i] = 2*(1 + length(p,i))-1;
    // Each unit r modulo p has p lifts. Their squares visit every lift of r^2
    // modulo p exactly once, since p is odd and 2r is invertible modulo p.
    std::vector<std::vector<int>> targets(p);
    for (int r = 1; r < p; ++r) targets[r*r%p].push_back(wanted[r]);
    int count = 0;
    for (int s = 1; s < mod; ++s) {
        const auto& asks = targets[s % p];
        if (asks.empty()) continue;
        const int l = length(mod,s);
        for (int t : asks) count += (l == t);
    }
    return count;
}

int main(int argc, char** argv) {
    if (argc != 3) return 2;
    const int start = std::atoi(argv[1]), end = std::atoi(argv[2]);
    if (start < 3 || end < start || end > 10000) return 2;
    for (int p = start; p <= end; ++p) if (prime(p)) {
        int count = goodResidues(p);
        if (p < 150) {
            int direct = 0;
            for (std::int64_t i = 1; i < p*p; ++i) if (i % p != 0)
                direct += 1 + length(p*p, (i*i) % (p*p)) == 2*(1 + length(p,i%p));
            if (direct != count) return 1;
        }
        std::cout << p << ' ' << count << '\n';
    }
}
