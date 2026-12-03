#include "affine_coefficients.hpp"
#include <gmpxx.h>
#include <fstream>
#include <iostream>

using Integer = mpz_class;

// Each fixed-width separator k gives exactly A+B*k. For each prime q the
// possible k form one residue class, the whole interval, or the empty set.
class SeparatorSieve {
    unsigned lo, hi;
    std::vector<unsigned> primes, divisor;
    struct Node {
        Integer product;
        size_t left = 0, right = 0, begin = 0, end = 0;
    };
    std::vector<Node> tree;
    size_t build(size_t begin, size_t end) {
        const size_t id = tree.size();
        tree.emplace_back();
        tree[id].begin = begin;
        tree[id].end = end;
        if (end-begin <= 32) {
            tree[id].product = 1;
            for (size_t j=begin;j<end;++j) tree[id].product *= primes[j];
        } else {
            const size_t middle = begin+(end-begin)/2;
            const auto left = build(begin,middle);
            const auto right = build(middle,end);
            tree[id].left = left;
            tree[id].right = right;
            tree[id].product = tree[left].product * tree[right].product;
        }
        return id;
    }
    void mark(unsigned q, unsigned a, unsigned b) {
        if (!b) {
            if (!a) for (auto &d : divisor) if (!d) d=q;
            return;
        }
        const Integer coeff=b, modulus=q;
        Integer inverse;
        if (!mpz_invert(inverse.get_mpz_t(),coeff.get_mpz_t(),modulus.get_mpz_t()))
            throw std::logic_error("noninvertible prime residue");
        const auto r = std::uint64_t(q-a)*inverse.get_ui()%q;
        for (std::uint64_t k=lo+(r+q-lo%q)%q; k<=hi; k+=q)
            if (!divisor[k-lo]) divisor[k-lo]=q;
    }
    void visit(size_t id, const Integer &A, const Integer &B) {
        const auto &node=tree[id];
        const Integer a=A%node.product, b=B%node.product;
        if (node.end-node.begin <= 32) {
            for (size_t i=node.begin;i<node.end;++i) {
                const unsigned q=primes[i];
                mark(q,mpz_fdiv_ui(a.get_mpz_t(),q),mpz_fdiv_ui(b.get_mpz_t(),q));
            }
        } else {
            visit(node.left,a,b);
            visit(node.right,a,b);
        }
    }
public:
    SeparatorSieve(unsigned lower,unsigned upper,unsigned limit):
        lo(lower),hi(upper),divisor(hi-lo+1) {
        std::vector<bool> composite(limit+1,false);
        for (unsigned q=2;q<=limit;++q) if (!composite[q]) {
            primes.push_back(q);
            if (q<=limit/q) for (unsigned j=q*q;j<=limit;j+=q) composite[j]=true;
        }
        build(0,primes.size());
    }
    void run(const Integer &A, const Integer &B,const std::string &path) {
        visit(0,A,B);
        std::ofstream out(path);
        out.exceptions(std::ios::badbit|std::ios::failbit);
        unsigned covered=0;
        for (unsigned k=lo;k<=hi;++k) {
            out<<k<<' '<<divisor[k-lo]<<'\n';
            if (divisor[k-lo]) ++covered;
        }
        out.close();
        std::cout<<"covered "<<covered<<" of "<<divisor.size()
                 <<", remaining "<<divisor.size()-covered<<'\n';
    }
};
int main(int argc,char **argv) {
    if (argc!=6) return 2;
    const unsigned n=std::stoul(argv[1]), p=std::stoul(argv[2]), width=std::stoul(argv[3]);
    const unsigned limit=std::stoul(argv[4]);
    if (width<1 || width>6 || limit<2 || limit>100000000) return 2;
    unsigned upper=1;
    for (unsigned i=0;i<width;++i) upper*=10;
    // Width one includes the separator zero. Cap the upper bound at n*p-1.
    unsigned lo=width==1?0:upper/10;
    unsigned hi=std::min<std::uint64_t>(upper-1,std::uint64_t(n)*p-1);
    if (hi<lo) return 2;
    Integer A,B;
    affineCoefficients(n,p,width,A.get_mpz_t(),B.get_mpz_t());
    if (A<=limit) throw std::runtime_error("prime test could equal the concatenation");
    SeparatorSieve sieve(lo,hi,limit);
    sieve.run(A,B,argv[5]);
}
