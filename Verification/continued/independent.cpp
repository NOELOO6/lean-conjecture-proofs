#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>

static int euclidSteps(int a, int b) {
    int steps = 0;
    while (b > 0) {
        const int rem = a % b;
        a = b;
        b = rem;
        ++steps;
    }
    return steps;
}

int main(int argc, char **argv) {
    if (argc != 4) return 2;
    const int lower = std::stoi(argv[1]), upper = std::stoi(argv[2]);
    if (lower < 3 || upper > 4095 || upper < lower) return 2;
    std::ifstream input(argv[3]);
    if (!input) return 2;
    std::vector<int> published(4096, -1);
    int prime, count;
    while (input >> prime >> count) {
        if (prime < 3 || prime > 4095 || published[prime] != -1) return 2;
        published[prime] = count;
    }
    std::vector<bool> isPrime(4096, true);
    for (int d = 2; d*d <= 4095; ++d)
        if (isPrime[d]) for (int m = d*d; m <= 4095; m += d) isPrime[m] = false;
    int verified = 0;
    for (int p = lower; p <= upper; ++p) {
        if (!isPrime[p]) { if (published[p] != -1) return 1; continue; }
        const int mod = p*p;
        std::vector<int> needed(p);
        for (int j = 1; j < p; ++j) needed[j] = 2*(1+euclidSteps(p,j));
        int observed = 0;
        for (int r = 1; r < mod; ++r) {
            const int t = r%p;
            if (!t) continue;
            const int squareResidue = static_cast<std::int64_t>(r)*r % mod;
            observed += 1+euclidSteps(mod,squareResidue) == needed[t];
        }
        if (observed != published[p]) {
            std::cerr << p << ' ' << observed << ' ' << published[p] << '\n';
            return 1;
        }
        ++verified;
    }
    std::cout << verified << " prime rows independently reproduced\n";
}
