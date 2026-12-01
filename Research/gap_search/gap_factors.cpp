#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using I=int64_t;
const I counts[]={0,4,25,168,1229,9592,78498,664579,5761455,50847534,455052511,4118054813};
I power(I a,I b,I q){I x=1;while(b){if(b%2)x=x*a%q;a=a*a%q;b/=2;}return x;}
I slope(int n,int width,int q){I b=0;for(int e=1;e<12;++e){I h=std::min<I>(n,counts[e])-std::max<I>(1,counts[e-1]);if(h<=0)break;I c=power(10,e,q),m=power(10,width+e,q);if(m==1)b=(b+c*h)%q;else{I y=power(m,h,q);b=(b*y+c*(y-1)%q*power(m-1,q-2,q))%q;}}return b;}
struct Test {int w,q,a,m;};
int main(int argc,char**argv){int maxq=std::stoi(argv[1]),maxp=std::stoi(argv[2]),missing=std::stoi(argv[3]);std::vector<bool> sieve(maxq+1,true);std::vector<int> primes;for(int p=2;p<=maxq;++p)if(sieve[p]){primes.push_back(p);if(p<=maxq/p)for(int j=p*p;j<=maxq;j+=p)sieve[j]=false;}
 std::string ln;while(std::getline(std::cin,ln)){std::istringstream ss(ln);std::string label,mask;I n,bound;int width;if(!(ss>>label>>n>>label>>bound>>label>>width>>label>>mask)||bound>maxp||n<5)continue;unsigned m=std::stoul(mask,nullptr,16);if(__builtin_popcount(m)!=missing)continue;std::vector<Test> tests;bool good=true;
 for(int w=1;w<=width;++w)if(m&(1u<<(w-1))){bool yes=false;for(int q:primes)if(q>151&&slope(n,w,q)==0){tests.push_back({w,q,2%q,int(power(10,w+1,q))});yes=true;}if(!yes){good=false;break;}}
 if(!good)continue;int seen=1,e=1;I ten=10;constexpr int S=1<<18;std::vector<char> mark(S);for(I lo=3;lo<=bound;lo+=2*S){int len=std::min<I>(S,(bound-lo)/2+1);std::fill(mark.begin(),mark.begin()+len,1);for(int b:primes){if(b==2)continue;if(I(b)*b>bound)break;I st=std::max(I(b)*b,lo+(b-lo%b)%b);if(!(st&1))st+=b;for(I j=(st-lo)/2;j<len;j+=b)mark[j]=0;}
 for(int j=0;j<len;++j)if(mark[j]){I v=lo+2*j;++seen;if(v>=ten){++e;ten*=10;for(auto &u:tests)u.m=power(10,u.w+e,u.q);}for(auto&u:tests)u.a=(I(u.a)*u.m+v)%u.q;}}
 if(seen!=n){std::cerr<<"count mismatch "<<n<<std::endl;return 1;}unsigned remaining=m;for(auto&u:tests)if(!u.a){remaining&=~(1u<<(u.w-1));std::cout<<"new divisor "<<n<<' '<<u.w<<' '<<u.q<<std::endl;}if(!remaining)std::cout<<"COMPLETE CANDIDATE "<<n<<std::endl;}
 std::cout<<"completed q <= "<<maxq<<" end <= "<<maxp<<" uncovered widths "<<missing<<std::endl;
}
