#include "affine_coefficients.hpp"
#include <gmpxx.h>
#include <iostream>

// Classify every permissible separator at a specified small index until a
// probable prime is found. GMP's probable-prime answer is only a search lead.
int main(int argc, char **argv) {
    if (argc != 3) return 2;
    const unsigned n=std::stoul(argv[1]), last=std::stoul(argv[2]);
    if (n<2 || n>2000 || last>20000) return 2;
    const unsigned bound=n*last;
    mpz_class wheel;
    mpz_primorial_ui(wheel.get_mpz_t(), 10000);
    for (unsigned width=1, power=10; ; ++width, power*=10) {
        const unsigned lo=width==1 ? 0 : power/10;
        const unsigned hi=std::min(power,bound);
        if (lo>=hi) break;
        mpz_class a,b,divisor;
        affineCoefficients(n,last,width,a.get_mpz_t(),b.get_mpz_t());
        mpz_gcd(divisor.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());
        if (divisor>1 && divisor<a) {
            std::cout<<"width "<<width<<" all "<<hi-lo<<" have a common proper divisor\n";
            continue;
        }
        mpz_class residue=(a+lo*b)%wheel,step=b%wheel;
        unsigned screened=0, tested=0;
        for (unsigned k=lo; k<hi; ++k) {
            mpz_gcd(divisor.get_mpz_t(),residue.get_mpz_t(),wheel.get_mpz_t());
            mpz_class value;
            if (divisor==1 || (a<=wheel && divisor>=a)) {
                value=a+b*k;
                ++tested;
                const int answer=mpz_probab_prime_p(value.get_mpz_t(),24);
                if (answer) {
                    std::cout<<"n="<<n<<" p="<<last<<" separator="<<k<<" GMP="<<answer
                             <<" digits="<<value.get_str().size()<<" (2=proven, 1=probable)\n";
                    return 0;
                }
            } else ++screened;
            residue+=step;
            if (residue>=wheel) residue-=wheel;
        }
        std::cout<<"width "<<width<<" direct divisors "<<screened
                 <<", GMP composite verdicts "<<tested<<"\n"<<std::flush;
        if (hi==bound) break;
    }
    std::cout<<"all separators covered; construct independent Lean witnesses before publication\n";
}
