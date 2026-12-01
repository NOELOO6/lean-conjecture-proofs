#include <gmpxx.h>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>

// Search the actual finite separator bound with an unrestricted gcd for each
// large separator width. A common factor may have any size or prime factorization.
static unsigned digits(std::uint64_t x) {
    unsigned d=1;
    while (x>=10) {x/=10;++d;}
    return d;
}
static std::uint64_t pow10(unsigned e) {
    std::uint64_t z=1;
    while (e--) z*=10;
    return z;
}
static std::vector<unsigned> smallPrimes(unsigned cap) {
    std::vector<bool> flags(cap+1,true);
    flags[0]=flags[1]=false;
    std::vector<unsigned> primes;
    for (unsigned p=2;p<=cap;++p) if (flags[p]) {
        primes.push_back(p);
        if (p<=cap/p) for (unsigned j=p*p;j<=cap;j+=p) flags[j]=false;
    }
    return primes;
}
struct Affine {
    mpz_class a=2,b=0;
    void append(unsigned prime,unsigned width,unsigned d) {
        const auto scale=pow10(width+d);
        a*=scale; a+=prime;
        b*=scale; b+=pow10(width);
    }
};
static std::vector<unsigned> surviving(const Affine& f, unsigned lo, unsigned hi,
                                       const std::vector<unsigned>& primes) {
    std::vector<bool> live(hi-lo,true);
    for (auto q:primes) {
        if (q<3 || q==5)continue;
        // The candidates have at least sixteen primes, hence all exceed the sieve divisors.
        const auto a=mpz_fdiv_ui(f.a.get_mpz_t(),q),b=mpz_fdiv_ui(f.b.get_mpz_t(),q);
        if (!b) {if (!a) return {};continue;}
        unsigned r=b,x=1,s=q,y=0;
        while (s) {
            unsigned k=r/s;
            const auto next=(x+q-std::uint64_t(k)*y%q)%q;
            const auto rem=r%s;
            r=s;s=rem;x=y;y=next;
        }
        const unsigned residue=std::uint64_t(q-a)*x%q;
        const auto delta=(residue+q-lo%q)%q;
        for (auto j=lo+delta;j<hi;j+=q) live[j-lo]=false;
    }
    std::vector<unsigned> out;
    for (unsigned k=lo;k<hi;++k) if (live[k-lo])out.push_back(k);
    return out;
}
int main(int argc,char** argv) {
    if (argc!=4)return 2;
    const unsigned maxN=std::stoul(argv[1]), minLarge=std::stoul(argv[2]), wall=std::stoul(argv[3]);
    if (maxN<16 || maxN>200000 || minLarge<2 || minLarge>5) return 2;
    auto primes=smallPrimes(std::max(10000u,maxN*20u));
    if (primes.size()<maxN)return 2;
    const auto started=std::chrono::steady_clock::now();
    const auto width=digits(std::uint64_t(maxN)*primes[maxN-1]-1);
    std::vector<Affine> f(width+1);
    std::map<unsigned,unsigned> highCovered;
    unsigned sum=2,eligible=0,passedCover=0,prpExcluded=0,fullCandidates=0,last=0;
    for (unsigned n=2;n<=maxN;++n) {
        const unsigned p=primes[n-1],e=digits(p);
        for (unsigned d=1;d<=width;++d) f[d].append(p,e,d);
        sum=(sum+p)%3;
        last=n;
        if (n<16 || (n%3==1&&sum==0))continue;
        const auto end=std::uint64_t(n)*p;
        const auto top=digits(end-1);
        ++eligible;
        unsigned d=top;
        for (;d>=minLarge;--d) {
            mpz_class g;
            mpz_gcd(g.get_mpz_t(),f[d].a.get_mpz_t(),f[d].b.get_mpz_t());
            if (g==1)break;
            if (g>=f[d].a) throw std::runtime_error("improper divisor in search");
        }
        ++highCovered[top-d];
        if (d<minLarge) {
            ++passedCover;
            bool prp=false;
            for (unsigned j=1;j<minLarge && j<=top && !prp;++j) {
                unsigned lo=j==1?0:pow10(j-1),hi=std::min<std::uint64_t>(pow10(j),end);
                const auto candidates=surviving(f[j],lo,hi,primes);
                for (auto k:candidates) {
                    const mpz_class value=f[j].a+k*f[j].b;
                    if (mpz_probab_prime_p(value.get_mpz_t(),20)) {prp=true;break;}
                }
            }
            if (prp)++prpExcluded;
            else {++fullCandidates;std::cout<<"potential full witness n="<<n<<" p="<<p<<"\n"<<std::flush;}
        }
        if (n%128==0 && std::chrono::duration_cast<std::chrono::seconds>(std::chrono::steady_clock::now()-started).count()>wall)
            break;
    }
    std::cout<<"reached n="<<last<<" eligible="<<eligible<<" complete large-width gcd covers="<<passedCover
             <<" with a probable prime separator="<<prpExcluded<<" survivors="<<fullCandidates<<"\n";
    for (auto [k,count]:highCovered)std::cout<<"consecutive covered widths "<<k<<" count "<<count<<"\n";
}
