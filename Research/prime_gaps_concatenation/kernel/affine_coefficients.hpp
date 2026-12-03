#pragma once
// Compute exact common divisors for affine concatenation coefficients, from a segmented prime stream.
#include <algorithm>
#include <charconv>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <gmp.h>
#include <stdexcept>
#include <string>
#include <vector>
inline void affineCoefficients(unsigned n, unsigned last, unsigned d, mpz_ptr A, mpz_ptr B) {
    if(n<2||d==0||d>26||last<3||last>1000000000)throw std::invalid_argument("out of range");
    std::vector<unsigned> small;
    for(unsigned q=2;q<=last/q;++q){
        bool prime=true;for(unsigned r:small){if(r>q/r)break;if(q%r==0){prime=false;break;}}
        if(prime)small.push_back(q);
    }
    std::string a="2",b="0";
    a.reserve(static_cast<std::size_t>(n)*(d+9));b.reserve(a.capacity());
    std::vector<char> flags(1<<19);unsigned count=1,final_prime=2;
    for(unsigned lo=3;lo<=last;lo+=flags.size()){
        unsigned hi=std::min<unsigned>(last+1,lo+flags.size());std::fill(flags.begin(),flags.end(),1);
        for(unsigned q:small){
            if(std::uint64_t(q)*q>=hi)break;
            for(unsigned k=std::max(q*q,((lo+q-1)/q)*q);k<hi;k+=q)flags[k-lo]=0;
        }
        for(unsigned p=lo;p<hi;++p)if(flags[p-lo]){
            char buf[12];auto end=std::to_chars(buf,buf+12,p).ptr;
            a.append(d,'0');a.append(buf,end-buf);
            b.append(d-1,'0');b.push_back('1');b.append(end-buf,'0');
            ++count;final_prime=p;
        }
    }
    if(count!=n||final_prime!=last)throw std::runtime_error("wrong prime index");
    // The full decimal buffers dominate memory. Release each immediately after conversion.
    if(mpz_set_str(A,a.c_str(),10))throw std::runtime_error("decimal conversion failed");
    a.clear();a.shrink_to_fit();
    if(mpz_set_str(B,b.c_str(),10))throw std::runtime_error("decimal conversion failed");
    b.clear();b.shrink_to_fit();
}
