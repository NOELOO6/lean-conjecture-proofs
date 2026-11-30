#include <gmpxx.h>
#include <mpfr.h>
#include <cstdint>
#include <iostream>
#include <stdexcept>
using Z = mpz_class;
using Count=std::uint64_t;
Z floor_q(const Z& a,const Z& b) {Z v; mpz_fdiv_q(v.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return v;}
Z ceil_q(const Z& a,const Z& b) {Z v; mpz_cdiv_q(v.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return v;}
Z absz(const Z& a) {return a>=0?a:-a;}
struct Fraction {Z num,den; Z digit() {Z r= num%den; Z a=num/den;num=den;den=r;return a;}};
int main(int argc,char**argv){
 if(argc!=2)return 1;
 unsigned long digits=std::stoul(argv[1]);
 Z bound;mpz_ui_pow_ui(bound.get_mpz_t(),10,digits);
 unsigned long prec=2*mpz_sizeinbase(bound.get_mpz_t(),2)+64;
 Z den=Z(1)<<prec,lo,hi;mpfr_t x; mpfr_init2(x,prec);
 mpfr_const_pi(x,MPFR_RNDD);mpfr_mul_2ui(x,x,prec,MPFR_RNDD);mpfr_get_z(lo.get_mpz_t(),x,MPFR_RNDD);
 mpfr_const_pi(x,MPFR_RNDU);mpfr_mul_2ui(x,x,prec,MPFR_RNDU);mpfr_get_z(hi.get_mpz_t(),x,MPFR_RNDU);mpfr_clear(x);
 Fraction left{lo,den},right{hi,den};
 Z P0=0,Q0=1,P1=1,Q1=0;
 if(left.digit()!=3||right.digit()!=3)return 2;
 P0=1;Q0=0;P1=3;Q1=1;
 Count blocks=0,total=0,parity=0,band=0,hits=0;
 while(Q1<=bound) {
  Z a=left.digit();if(a!=right.digit())throw std::runtime_error("precision");
  Z P2=a*P1+P0,Q2=a*Q1+Q0,Qmax=Q2-1;
  if(Qmax>bound)Qmax=bound;
  if(absz(P1*Q0-Q1*P0)!=1 || absz(lo*Q1-den*P1)*Q2>=den || absz(hi*Q1-den*P1)*Q2>=den)return 3;
  for(int b=-4;b<=4;++b){
   Z f=ceil_q(Q1-b*Q0,Q1), l=floor_q(Qmax-b*Q0,Q1);
   for(Z c=f;c<=l;++c){
    ++total;Z P=c*P1+b*P0,Q=c*Q1+b*Q0;
    if(mpz_odd_p(P.get_mpz_t())||mpz_even_p(Q.get_mpz_t())||P<4||P>2*bound)continue;
    ++parity;Z n=P/2;
    // Check coarse rational approximation before the narrower necessary band.
    Z d0=lo*Q-P*den,d1=hi*Q-P*den;
    if(d1<=0 || d0*Q>=4*den)continue;
    ++band;
    if((n+2)*d1>2*den && (n-1)*d0<2*den){++hits;std::cout<<"survivor "<<n<<" "<<Q<<"\n";}
   }
  }
  ++blocks;P0=P1;Q0=Q1;P1=P2;Q1=Q2;
 }
 std::cout<<digits<<" decimal exponent, "<<blocks<<" blocks, "<<total<<" lattice pairs, "<<parity<<" parity/size, "<<band<<" coarse band, "<<hits<<" survivors\n";
}
