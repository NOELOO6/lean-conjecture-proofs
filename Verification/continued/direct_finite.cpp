#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>

using U = std::uint64_t;

int divisions(U a, U b) {
    int count = 0;
    while (b) {
        const U rem = a % b;
        a = b;
        b = rem;
        ++count;
    }
    return count;
}

// Independent final replay. Feed the full squared and unsquared fractions to the
// Euclidean algorithm at each individual numerator, using 128 bits for n².
unsigned fullLength(unsigned __int128 numerator, U denominator) {
    if (!denominator) return 0;
    U remainder = static_cast<U>(numerator % denominator);
    unsigned length = 1;
    while (remainder) {
        const U next = denominator % remainder;
        denominator = remainder;
        remainder = next;
        ++length;
    }
    return length;
}

bool test(U n, unsigned k) {
    const U m = U(k) * k, r = n % m;
    return k <= n && std::gcd(n, U(k)) == 1 &&
        1 + divisions(m, (r*r) % m) == 2*(1 + divisions(k, n%k));
}

struct Table {
    unsigned prime, modulus;
    std::vector<unsigned char> good;
};

int main(int argc, char **argv) {
    if (argc != 3) return 2;
    const U lo = std::stoull(argv[1]), hi = std::stoull(argv[2]);
    if (lo > hi || hi > 10000000000ULL) return 2;
    std::vector<unsigned> primes;
    for (unsigned p = 3; p <= 4093; p += 2) {
        bool prime = true;
        for (unsigned d = 3; d*d <= p; d += 2) if (p%d == 0) { prime = false; break; }
        if (prime) primes.push_back(p);
    }
    std::vector<Table> tables;
    for (unsigned p : primes) {
        if (p > 379) break;
        const unsigned m = p*p;
        Table t{p,m,std::vector<unsigned char>(m)};
        for (unsigned r = 0; r < m; ++r)
            t.good[r] = test(U(r)+m,p);
        tables.push_back(std::move(t));
    }
    // The wheel handles the first four tests in one lookup.
    // 9*25*49*121 = 1,334,025; use from n >= 379.
    const unsigned wheelMod = 9*25*49*121;
    std::vector<unsigned char> wheel(wheelMod,0);
    for(unsigned t=0;t<wheelMod;++t)
        for(unsigned j=0;j<4;++j)
            if(tables[j].good[t%tables[j].modulus]) { wheel[t]=tables[j].prime; break; }
    U counts[3]={},extraPrime=0,extraOther=0;
    unsigned maxWitness=0;
    for(unsigned base : {2U,6U,30U}) {
        const unsigned stride = base==2 ? 8 : 32;
        const U start=std::max<U>(lo,71);
        U n=start+(base+stride-start%stride)%stride;
        const unsigned index=base==2?0:base==6?1:2;
        for(;n<=hi;n+=stride) {
            unsigned k=0;
            if (n>=379) {
                k=wheel[n%wheelMod];
                if(!k) for(std::size_t j=4;j<tables.size();++j) {
                    const auto &t=tables[j];
                    if(t.good[n%t.modulus]) {k=t.prime;break;}
                }
            }
            if(!k) for(unsigned p : primes) {
                if(n>=379 && p<=379) continue;
                if(test(n,p)) { k=p; ++extraPrime; break; }
            }
            if(!k) for(unsigned d=1;d<=std::min<U>(n,65535);d+=2) {
                if(test(n,d)) {k=d;++extraOther;break;}
            }
            if(!k) { std::cerr<<"unresolved "<<n<<"\n";return 1; }
            if (k > n || !std::binary_search(primes.begin(),primes.end(),k) ||
                std::gcd(n,U(k)) != 1 || fullLength(static_cast<unsigned __int128>(n)*n,U(k)*k)
                != 2*fullLength(n,k)) {
                std::cerr << "invalid witness " << n << ' ' << k << '\n';
                return 1;
            }
            ++counts[index];maxWitness=std::max(maxWitness,k);
        }
    }
    for (unsigned i=0;i<3;++i) std::cout<<counts[i]<<' ';
    std::cout<<lo<<' '<<hi<<' '<<maxWitness<<' '<<extraPrime<<' '<<extraOther<<'\n';
}
