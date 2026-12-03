#include "affine_coefficients.hpp"

int main(int argc,char** argv){
    if(argc!=4)return 2;
    unsigned n=std::stoul(argv[1]),last=std::stoul(argv[2]),d=std::stoul(argv[3]);
    mpz_t A,B,g;mpz_inits(A,B,g,nullptr);
    affineCoefficients(n,last,d,A,B);
    mpz_gcd(g,A,B);
    std::printf("n=%u prime=%u width=%u gcd_bits=%zu ",n,last,d,mpz_sizeinbase(g,2));
    if(mpz_sizeinbase(g,2)<256)gmp_printf("gcd=%Zd\n",g);
    else std::printf("common_divisor_exists=yes\n");
    mpz_clears(A,B,g,nullptr);return 0;
}
