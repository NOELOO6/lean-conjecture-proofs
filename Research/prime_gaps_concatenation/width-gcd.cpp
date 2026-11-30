#include <gmpxx.h>
#include <vector>
#include <cstdio>
#include <string>
#include <cstdlib>
int main(int argc,char **argv){
  int last=std::atoi(argv[1]),d=std::atoi(argv[2]);
  std::vector<bool> prime(last+1,true);
  for(int i=2;i<=last/i;i++)if(prime[i])for(int j=i*i;j<=last;j+=i)prime[j]=false;
  std::string a="2",b="0",zero(d,'0'),one(d-1,'0');one+='1';
  int n=1;
  for(int i=3;i<=last;i+=2)if(prime[i]){
    auto digit=std::to_string(i);a+=zero;a+=digit;b+=one;b.append(digit.size(),'0');n++;
  }
  std::fprintf(stderr,"n=%d, width=%d, digits=%zu\n",n,d,a.size());
  mpz_class A(a),B(b),g;
  mpz_gcd(g.get_mpz_t(),A.get_mpz_t(),B.get_mpz_t());
  gmp_printf("width=%d gcd=%Zd\n",d,g.get_mpz_t());
}
