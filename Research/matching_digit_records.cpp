#include <algorithm>
#include <array>
#include <iostream>
#include <string>
#include <vector>
#include <cstdint>
#include <gmpxx.h>

using U=unsigned __int128;
std::string decimal(U n){
    if(!n)return "0";
    std::string s;
    while(n){s.push_back(char('0'+n%10));n/=10;}
    std::reverse(s.begin(),s.end());return s;
}
U word(const mpz_class& x){
    U u=0;for(char c:x.get_str())u=10*u+c-'0';return u;
}
void compute(int l){
    // CRT chunks fit in unsigned 128 bits for l <= 49.
    mpz_class a,b,inv,m;
    mpz_ui_pow_ui(a.get_mpz_t(),2,l);mpz_ui_pow_ui(b.get_mpz_t(),3,l);
    m=a*b;mpz_invert(inv.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());
    const U mod=word(m), low=word(b/3);
    std::vector<U> column;
    mpz_class bi=1,ter=1;
    for(int i=0;i<l;++i){
        mpz_class t=(ter-bi)*inv % b;
        if(t<0)t+=b;
        column.push_back(word(bi+a*t));
        bi*=2;ter*=3;
    }
    // A nonzero units digit can be replaced by zero, decreasing n by one.
    // We retain it here to cover the boundary n=3^(l-1) directly.
    std::vector<U> left{0},right{0};
    for(int i=0;i<l;++i){
        auto& v=i<l/2?left:right;size_t count=v.size();v.reserve(2*count);
        for(size_t j=0;j<count;j++){U x=v[j]+column[i];v.push_back(x>=mod?x-mod:x);}
    }
    std::sort(right.begin(),right.end());
    U best=mod;
    for(U x:left){
        if(x>=low)best=std::min(best,x);
        else{
            auto it=std::lower_bound(right.begin(),right.end(),low-x);
            if(it!=right.end())best=std::min(best,x+*it);
        }
        if(x>low){
            auto it=std::lower_bound(right.begin(),right.end(),mod-(x-low));
            if(it!=right.end())best=std::min(best,x+*it-mod);
        }
    }
    U x=best,y=best;int matched=0;
    while(x && y && x%2==y%3){++matched;x/=2;y/=3;}
    if(matched<l)std::abort();
    std::cout<<l<<" "<<decimal(best)<<" "<<matched<<" "<<(best<((U)1<<(2*l-2)))<<std::endl;
}
int main(int argc,char**argv){
    int lo=std::stoi(argv[1]),hi=std::stoi(argv[2]);
    if(lo<1 || hi>49 || hi<lo)return 1;
    for(int l=lo;l<=hi;++l)compute(l);
}
