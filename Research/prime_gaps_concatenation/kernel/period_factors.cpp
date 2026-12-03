// Look for proper divisors of affine prime concatenations with bounded decimal order.
// The divisor itself may have any size. Input rows are k and its previous sieve divisor.
#include "affine_coefficients.hpp"
#include <gmpxx.h>
#include <fstream>
#include <iostream>
using Z=mpz_class;

int main(int argc,char **argv) {
    if(argc!=8) throw std::invalid_argument("n prime width order prior-table output expected-residuals");
    const unsigned n=std::stoul(argv[1]),last=std::stoul(argv[2]),width=std::stoul(argv[3]);
    const unsigned limit=std::stoul(argv[4]), expected=std::stoul(argv[7]);
    if(limit<1 || limit>2048 || width<1 || width>6) throw std::invalid_argument("unsupported range");
    unsigned ten=1;
    for(unsigned j=0;j<width;++j) ten*=10;
    const unsigned lo=width==1?0:ten/10;
    const unsigned hi=std::min<uint64_t>(ten-1,uint64_t(n)*last-1);
    std::ifstream prior(argv[5]);
    std::vector<unsigned> remaining;
    for(unsigned k=lo;k<=hi;++k){
        unsigned key,divisor;
        if(!(prior>>key>>divisor)||key!=k)throw std::runtime_error("incomplete prior sieve");
        if(!divisor)remaining.push_back(k);
    }
    std::string extra;
    if((prior>>extra) || remaining.size()!=expected)throw std::runtime_error("unexpected prior population");
    Z A,B,tenPower=1,modulus=1;
    affineCoefficients(n,last,width,A.get_mpz_t(),B.get_mpz_t());
    for(unsigned j=1;j<=limit;++j){
        tenPower*=10;
        Z rep=tenPower-1;
        mpz_lcm(modulus.get_mpz_t(),modulus.get_mpz_t(),rep.get_mpz_t());
    }
    if(A<=tenPower)throw std::runtime_error("a period divisor might be the full concatenation");
    A%=modulus; B%=modulus;
    unsigned hits=0; tenPower=1;
    std::ofstream out(argv[6]);
    out.exceptions(std::ios::failbit|std::ios::badbit);
    for(unsigned j=1;j<=limit;++j){
        tenPower*=10;
        Z rep=tenPower-1, a=A%rep,b=B%rep,product=1,g;
        for(auto k:remaining) product=(product*(a+b*k))%rep;
        mpz_gcd(g.get_mpz_t(),product.get_mpz_t(),rep.get_mpz_t());
        if(g==1)continue;
        std::vector<unsigned> keep;
        for(auto k:remaining){
            Z val=a+b*k,div;
            mpz_gcd(div.get_mpz_t(),val.get_mpz_t(),rep.get_mpz_t());
            if(div==1)keep.push_back(k);
            else {out<<k<<' '<<j<<' '<<div<<'\n';++hits;}
        }
        remaining.swap(keep);
    }
    std::cout<<"n="<<n<<" width="<<width<<" orders=1.."<<limit<<" initial="<<expected
             <<" additional="<<hits<<" remaining="<<remaining.size()<<'\n';
    if(hits+remaining.size()!=expected)throw std::logic_error("residual accounting");
}
