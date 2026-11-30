// Certify the Farey-gap inequality on [246,N] by monotone enclosures.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using U=std::uint64_t;
int main(int argc,char**argv) {
    const int N=argc>1 ? std::stoi(argv[1]) : 500000;
    if(N<246 || N>500000) return 2;
    std::vector<int> phi(N+1),mu(N+1,1);
    std::vector<std::vector<int>> divisors(N+1);
    for(int k=1;k<=N;++k)phi[k]=k;
    for(int p=2;p<=N;++p) if(phi[p]==p){
        for(int k=p;k<=N;k+=p){phi[k]-=phi[k]/p;mu[k]=-mu[k];}
        if(U(p)*p<=U(N))for(int k=p*p;k<=N;k+=p*p)mu[k]=0;
    }
    for(int d=1;d<=N;++d)if(mu[d])for(int q=d;q<=N;q+=d)divisors[q].push_back(d);
    std::vector<U> T(N+1);
    for(int k=1;k<=N;++k)T[k]=T[k-1]+phi[k];
    for(int n=246;n<=N;++n)if(4*(T[n]-1)<U(n)*n)return 3;
    auto count=[&](int n,U threshold){
        int root=std::sqrt((long double)threshold);
        while(U(root+1)*(root+1)<=threshold)++root;
        while(U(root)*root>threshold)--root;
        U sum=0;
        for(int q=1;q<=root;++q){
            int r=std::min<U>(n,threshold/q);
            int count=0; for(int d:divisors[q])count+=mu[d]*(r/d);
            sum+=count;
        }
        return 2*sum-(2*T[root]-1);
    };
    int n=N,blocks=0,singles=0; U leastSingle=~U(0);
    while(n>=246){
        U S=count(n,T[n]), rhs=4*T[n]-3;
        if(3*S>rhs){
            U previous=count(n,T[n]-1);
            if(previous+2*S>rhs){std::cout<<"failed at "<<n<<' '<<previous+2*S<<' '<<rhs<<'\n';return 1;}
            leastSingle=std::min(leastSingle,rhs-previous-2*S);++singles;--n;
        }else{
            U required=(3*S+3+3)/4;
            int lo=std::lower_bound(T.begin()+246,T.begin()+n+1,required)-T.begin();
            n=lo-1;
        }
        ++blocks;
        if(blocks%3000==0)std::cout<<"remaining through "<<n<<" after "<<blocks<<" blocks"<<std::endl;
    }
    std::cout<<"verified every index 246.."<<N<<" in "<<blocks<<" blocks, "<<singles<<" equality-sensitive endpoints"<<std::endl;
}
