#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <string>
#include <gmpxx.h>
#ifndef INTEGER_LOG_ONLY
#include <mpfr.h>
#endif

// Prove the binary-language exclusion at every exponent for each base in a finite range.
// The uniform cutoff K=10^13 comes from Matveev's bound as detailed in the report.
static constexpr unsigned long K = 10000000000000UL;
static constexpr unsigned long PREC = 192;

bool in_shape(mpz_class value, unsigned long k) {
    const auto length = mpz_sizeinbase(value.get_mpz_t(), 2);
    if (length < k) return false;
    mpz_class top = value >> (length-k);
    mpz_class start = mpz_class(1) << (k-1);
    if (top != start) return false;
    while (value > start) {
        if (mpz_odd_p(value.get_mpz_t())) {
            value >>= 1;
        } else if (mpz_divisible_2exp_p(value.get_mpz_t(), k)) {
            value >>= k;
        } else {
            return false;
        }
    }
    return value == start;
}

#ifdef INTEGER_LOG_ONLY
#include "IntegerLog.hpp"
using LogBounds = IntegerLogBounds;
#else
struct LogBounds {
    mpfr_t x, lo, hi;
    LogBounds() {
        mpfr_inits2(PREC+40, x, lo, hi, (mpfr_ptr)nullptr);
    }
    ~LogBounds() {
        mpfr_clears(x, lo, hi, (mpfr_ptr)nullptr);
    }
    // loInteger / 2^PREC <= log_2(n) <= hiInteger / 2^PREC.
    void sandwich(unsigned long n, mpz_class& loInteger, mpz_class& hiInteger) {
        assert(mpfr_set_ui(x, n, MPFR_RNDN)==0);
        mpfr_log2(lo, x, MPFR_RNDD);
        mpfr_log2(hi, x, MPFR_RNDU);
        mpfr_mul_2ui(lo, lo, PREC, MPFR_RNDD);
        mpfr_mul_2ui(hi, hi, PREC, MPFR_RNDU);
        mpfr_get_z(loInteger.get_mpz_t(), lo, MPFR_RNDD);
        mpfr_get_z(hiInteger.get_mpz_t(), hi, MPFR_RNDU);
        assert(hiInteger-loInteger <= 2);
    }
};

#endif

struct Rationals {
    mpz_class p, q;
    // Find and then independently verify q>K, gcd(p,q)=1, |q log_2(n)-p|<=1/(2K).
    void certify(mpz_class lo, const mpz_class& hi, const mpz_class& D) {
        mpz_class A=lo,B=D, p0=0,p1=1,q0=1,q1=0;
        while (q1<=2*K) {
            assert(B!=0);
            mpz_class a=A/B, r=A%B;
            mpz_class p2=a*p1+p0,q2=a*q1+q0;
            A=B; B=r; p0=p1; p1=p2; q0=q1; q1=q2;
        }
        p=p1; q=q1;
        mpz_class g;
        mpz_gcd(g.get_mpz_t(),p.get_mpz_t(),q.get_mpz_t());
        mpz_class left=abs(q*lo-p*D),right=abs(q*hi-p*D);
        assert(q>K && g==1 && std::max(left,right)*(2*K)<=D);
    }
};

int main(int argc,char** argv) {
    if (argc!=3) return 2;
    unsigned long first=std::stoul(argv[1]),last=std::stoul(argv[2]);
    if (!(1<=first && first<=last && last<=100000000UL)) return 2;
    LogBounds log;
    Rationals frac;
    mpz_class D=mpz_class(1)<<PREC,lo,hi,maxQ=0;
    unsigned long powers=0,direct=0,excluded=0,maxK=0;
    for (unsigned long n=first;n<=last;n++) {
        if ((n & (n-1))==0) { ++powers; continue; }
        log.sandwich(n,lo,hi);
        frac.certify(lo,hi,D);
        maxQ=std::max(maxQ,frac.q);
        const auto e=mpz_sizeinbase(frac.q.get_mpz_t(),2)+3;
        maxK=std::max(maxK,e-1);
        // For k>=e, 2^(2-k) <= 1/(2q). For k<=K the rational certificate
        // rules out a leading 1 followed by k-1 zeros in n^k.
        assert((mpz_class(1)<<(e-3))>=frac.q);
        mpz_class nk=n;
        for (unsigned long k=2;k<e;k++) {
            nk*=n; ++direct;
            if (in_shape(nk,k)) {
                std::cout<<"COUNTEREXAMPLE n="<<n<<" k="<<k<<std::endl;
                return 1;
            }
        }
        ++excluded;
    }
    std::cout<<"inclusive_range="<<first<<".."<<last<<" excluded_nonpowers="<<excluded
             <<" powers_of_two="<<powers<<" exact_power_tests="<<direct
             <<" largest_direct_exponent="<<maxK<<" largest_q="<<maxQ
             <<" precision_bits="<<PREC<<" matveev_K="<<K<<" counterexamples=0\n";
}
