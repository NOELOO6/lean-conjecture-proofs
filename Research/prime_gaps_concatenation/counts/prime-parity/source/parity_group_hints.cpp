// Untrusted quotient partitions and parity hints. The Lean kernel checks their full coverage.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>

using U = std::uint64_t;
U root(U x) {
    U n = std::sqrt(static_cast<long double>(x));
    while (n+1 <= x/(n+1)) ++n;
    while (n && n > x/n) --n;
    return n;
}
int main(int argc, char **argv) {
    if (argc != 3) return 2;
    const U x = std::stoull(argv[1]), s=root(x);
    if (s < 2 || s > 32000000) return 2;
    std::ofstream out(argv[2]);
    std::vector<bool> good(s+1,true);
    for (U j=2; j<=s/j; ++j) {
        const U square=j*j;
        for (U i=square;i<=s;i+=square) good[i]=false;
    }
    const U width=32768, chunk=131072;
    U groups=0, divisions=0;
    unsigned checksum=0;
    for (U base=1;base<=s;base+=width) {
        U stop=std::min(base+width,s+1);
        for (U d=base;d<stop;) {
            U q=x/(d*d), top=root(q);
            U last=std::min(stop-1,root(x/q)), count=0;
            for (U i=d;i<=last;++i) count+=good[i];
            unsigned parity=0;
            if (count%2) {
                if (top>chunk && d!=last) return 3;
                for (U a=1;a<=top;a+=chunk) {
                    const U len=std::min(chunk,top+1-a);
                    U part=0;
                    for (U j=a;j<a+len;++j) part ^= q/j;
                    if (top>chunk) out<<"C "<<d<<" "<<a<<" "<<len<<" "<<(part%2)<<"\n";
                    parity^=part%2;
                }
                divisions+=top;
            }
            out<<"G "<<d<<" "<<last-d+1<<" "<<q<<" "<<count<<" "<<parity<<"\n";
            checksum^=parity; ++groups; d=last+1;
        }
    }
    if (!out) return 4;
    std::cout << x << " grouped intervals " << groups << ", divisions " << divisions
              << ", prime-power parity " << checksum << '\n';
}
