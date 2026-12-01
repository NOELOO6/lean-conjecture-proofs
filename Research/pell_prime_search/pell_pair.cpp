#include <gmpxx.h>
#include <chrono>
#include <iostream>
#include <vector>
using I=int64_t;
struct Mat {mpz_class a,b,c,d;};
Mat mul(const Mat& x,const Mat& y){return{x.a*y.a+x.b*y.c,x.a*y.b+x.b*y.d,x.c*y.a+x.d*y.c,x.c*y.b+x.d*y.d};}
int main(int argc,char**argv){int n=std::stoi(argv[1]);constexpr int stop=50000;std::vector<bool> prime(stop+1,true),alive(stop+1,true);prime[0]=prime[1]=false;for(int p=2;p<=stop/p;++p)if(prime[p])for(int j=p*p;j<=stop;j+=p)prime[j]=false;
 for(int q=3;q<=24000;++q)if(prime[q]){int xp=1,x=(4*n-1)%q,yp=1,y=(4*n+1)%q;for(int k=1;2*k+1<=stop;++k){if(k>3&&(!x||!y))alive[2*k+1]=false;int xn=(4*n*x-xp+q)%q,yn=(4*n*y-yp+q)%q;xp=x;x=xn;yp=y;y=yn;}}
 auto t=std::chrono::steady_clock::now();int tried=0,last=0;for(int r=3;r<=stop;r+=2)if(alive[r]&&prime[r]){if(std::chrono::steady_clock::now()-t>std::chrono::seconds(68))break;int k=(r-1)/2;Mat base{4*n,-1,1,0},m{1,0,0,1};for(int exp=k-1;exp;exp/=2){if(exp%2)m=mul(m,base);base=mul(base,base);}mpz_class x=m.a*(4*n-1)+m.b,y=m.a*(4*n+1)+m.b;if((2*n+1)*x*x-(2*n-1)*y*y!=2)return 2;++tried;last=r;if(mpz_probab_prime_p(x.get_mpz_t(),12)&&mpz_probab_prime_p(y.get_mpz_t(),12)){std::cout<<"PAIR "<<n<<" exponent "<<r<<std::endl;return 0;}}
 std::cout<<"signed Pell equation n="<<n<<" last tested exponent="<<last<<" pairs passing trial division="<<tried<<std::endl;
}
