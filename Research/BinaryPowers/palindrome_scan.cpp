// Outward-rounded interval verification of binary palindromes with >=2 leading ones.
// Every unresolved class is printed for separate exact refinement.
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <cassert>
using Word=std::uint64_t;
using Wide=unsigned __int128;
struct Bound { Word mantissa; std::int64_t exponent; };
constexpr unsigned PREC=60, WIDTH=48, TOP=30;
unsigned bits(Wide v) {
    Word high=Word(v>>64);
    return high ? 64u+std::bit_width(high) : std::bit_width(Word(v));
}
Bound product(Bound a,Bound b,bool up) {
    Wide z=Wide(a.mantissa)*b.mantissa;
    unsigned n=bits(z), shift=n>PREC ? n-PREC : 0;
    Word m=Word((z+(up ? (Wide(1)<<shift)-1 : 0))>>shift);
    return {m,a.exponent+b.exponent+shift};
}
Bound power(Word x,Word k,bool up) {
    Bound v{1,0},b{x,0};
    while(k) {
        if(k&1)v=product(v,b,up);
        k>>=1;
        if(k)b=product(b,b,up);
    }
    return v;
}
std::int64_t log_floor(Bound a) {return std::int64_t(std::bit_width(a.mantissa))-1+a.exponent;}
bool less(Bound a,Bound b) {
    auto i=log_floor(a),j=log_floor(b);
    if(i!=j)return i<j;
    if(a.exponent>=b.exponent)return (Wide(a.mantissa)<<(a.exponent-b.exponent))<b.mantissa;
    return a.mantissa<(Wide(b.mantissa)<<(b.exponent-a.exponent));
}
bool window(Word z,Word k,bool singleton) {
    Bound l=power(z,k,false),h=power(z+(singleton ? 0 : 1),k,true);
    unsigned depth=unsigned(std::min(Word(TOP),k-1));
    for(auto j=log_floor(l);j<=log_floor(h);++j){
        bool upper=singleton ? !less(h,{1,j}) : less({1,j},h);
        if(upper && less(l,{(Word(1)<<depth)+1,j-depth}))return true;
    }
    return false;
}
Word reverse(Word x,unsigned r) {
    Word y=0;
    while(r--){y=2*y+(x&1);x>>=1;}
    return y;
}
Word modpow(Word x,Word k,Word mask) {
    Word y=1;
    while(k){if(k&1)y=(y*x)&mask; k>>=1; if(k)x=(x*x)&mask;}
    return y;
}
int main(int argc,char** argv) {
    if(argc!=3)return 2;
    Word first=std::stoull(argv[1]),last=std::stoull(argv[2]);
    if(first<5 || last<first || last>100000001 || first%2==0 || last%2==0)return 2;
    Word classes=0,hits=0;
    for(Word k=first;k<=last;k+=2){
        // Newton exponent inverse in the ring modulo 2^64, via defined word wrap-around.
        Word inv=1;
        for(int i=0;i<6;++i)inv*=2-k*inv;
        assert(k*inv==1);
        unsigned limit=std::bit_width(4*k-1);
        for(unsigned t=2;t<limit;++t){
            unsigned r=unsigned(std::min(Word(WIDTH),t+k-1));
            assert(r>t);
            Word mask=(Word(1)<<r)-1,low=(Word(1)<<t)-1;
            Word u=modpow(low,inv&((Word(1)<<(r-2))-1),mask);
            assert(modpow(u,k,mask)==low);
            Word z=reverse(u,r);
            bool small=(reverse(u,std::bit_width(u))==u && window(u,k,true));
            bool big=window(z,k,false);
            if(small||big){std::cout<<"refine "<<k<<" "<<t<<" "<<small<<" "<<big<<"\n"; ++hits;}
            ++classes;
        }
    }
    std::cout<<"odd_exponents="<<first<<".."<<last<<" total="<<(last-first)/2+1
             <<" residue_classes="<<classes<<" intervals_to_refine="<<hits<<"\n";
}
