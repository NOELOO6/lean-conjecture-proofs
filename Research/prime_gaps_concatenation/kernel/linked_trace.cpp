// Build untrusted partial-sieve hints. Every output row is replayed by Lean.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

using U64 = std::uint64_t;
using U32 = std::uint32_t;
struct Key {
    U64 x;
    U32 i;
    bool operator==(const Key&) const = default;
};
struct Hash {
    std::size_t operator()(Key value) const {
        U64 z=value.x+0x9e3779b97f4a7c15ULL*(value.i+1);
        z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;
        z=(z^(z>>27))*0x94d049bb133111ebULL;
        return z^(z>>31);
    }
};
class RankBits {
    std::vector<U64> words;
    std::vector<U32> before;
public:
    explicit RankBits(U32 max) : words(U64(max)/64+1,~U64(0)), before(words.size()+1) {
        clear(0);
    }
    void clear(U64 n){words[n/64]&=~(U64(1)<<(n%64));}
    bool test(U64 n)const{return words[n/64]&(U64(1)<<(n%64));}
    void index(U32 max){
        before[0]=0;
        for(U64 i=0;i<=max/64;++i)before[i+1]=before[i]+std::popcount(words[i]);
    }
    U32 count(U32 n)const{
        auto i=n/64; U64 mask=~U64(0)>>(63-(n%64));
        return before[i]+std::popcount(words[i]&mask);
    }
};
struct Node { U64 x; U32 i,left,right; };
struct QueryList {std::vector<U32> xs,answers;};
constexpr U32 terminal=std::numeric_limits<U32>::max();
class Trace {
    U32 rank_limit;
    U32 wheel_cut, max_nodes;
    RankBits pi;
    std::vector<U32> ps,caps;
    std::vector<QueryList> requests;
    std::array<std::vector<U32>,2> wheels;
    std::unordered_map<Key,U32,Hash> seen;
    std::vector<Node> nodes;
    std::vector<U64> values;
    bool easy(U64 x,U32 p)const{return x<=rank_limit && x<U64(p+1)*(p+1);}
    U32 visit(U64 x,U32 i){
        U32 p=ps[i];
        if(x<=p||easy(x,p)||p==13||(p==17&&caps[i]>=510510))return terminal;
        if(x<=caps[i]){requests[i].xs.push_back(x);return terminal;}
        if(p<=wheel_cut)return terminal;
        Key key{x,i};auto hit=seen.find(key);if(hit!=seen.end())return hit->second;
        auto left=visit(x,i-1);auto right=visit(x/p,i-1);
        if(nodes.size()>=max_nodes)throw std::overflow_error("trace exceeds configured row budget");
        U32 id=nodes.size();
        nodes.push_back({x,i,left,right});seen.emplace(key,id);return id;
    }
    void resolve_requests(){
        U32 last=0;
        for(auto& q:requests){
            auto& xs=q.xs;std::sort(xs.begin(),xs.end());
            xs.erase(std::unique(xs.begin(),xs.end()),xs.end());
            if(!xs.empty())last=std::max(last,xs.back());
        }
        RankBits sieve(last);
        std::vector<U32> needed(ps.size()+1,0);
        for(std::size_t k=ps.size();k-- > 0;){
            const auto& xs=requests[k].xs;
            needed[k]=std::max(needed[k+1],xs.empty()?0U:xs.back());
        }
        for(U32 i=0;i<ps.size()&&needed[i];++i){
            U32 p=ps[i];
            for(U64 j=p;j<=needed[i];j+=p)sieve.clear(j);
            auto& q=requests[i];
            if(q.xs.empty())continue;
            sieve.index(q.xs.back());
            for(auto x:q.xs)q.answers.push_back(sieve.count(x));
        }
    }
    U64 fixed_wheel(U64 x,U32 i)const{
        U32 p=ps[i];
        if(p<=17){
            const auto& w=wheels[p==17];U32 period=w.size()-1;
            return x/period*w.back()+w[x%period];
        }
        return fixed_wheel(x,i-1)-fixed_wheel(x/p,i-1);
    }
    U64 value(U64 x,U32 i,U32 ref)const{
        if(ref!=terminal)return values[ref];
        U32 p=ps[i];
        if(x==0)return 0;
        if(x<=p)return 1;
        if(easy(x,p))return pi.count(x)+1-(i+1);
        if(p==13||p==17){const auto& w=wheels[p==17];U32 period=w.size()-1;return x/period*w.back()+w[x%period];}
        if(p<=wheel_cut&&x>caps[i])return fixed_wheel(x,i);
        const auto& q=requests[i];auto iter=std::lower_bound(q.xs.begin(),q.xs.end(),x);
        if(iter==q.xs.end()||*iter!=x)throw std::logic_error("missing numeric leaf");
        return q.answers[iter-q.xs.begin()];
    }
public:
    Trace(U32 bound,U32 y,std::istream& levels,U32 cut,U32 budget):rank_limit(bound),wheel_cut(cut),max_nodes(budget),pi(bound){
        if(y>bound)throw std::invalid_argument("rank too short");
        pi.clear(1);
        for(U32 p=2;p<=bound/p;++p)if(pi.test(p))
            for(U64 k=U64(p)*p;k<=bound;k+=p)pi.clear(k);
        pi.index(bound);
        for(U32 p=2;p<=y;++p)if(pi.test(p))ps.push_back(p);
        caps.resize(ps.size());requests.resize(ps.size());
        for(U32 p,c;levels>>p>>c;){
            auto it=std::lower_bound(ps.begin(),ps.end(),p);
            if(it==ps.end()||*it!=p)throw std::invalid_argument("non-prime level");
            caps[it-ps.begin()]=c;
        }
        for(int i=0;i<2;++i){
            U32 period=i?510510:30030;auto& w=wheels[i];w.resize(period+1);
            for(U32 k=1;k<=period;++k)w[k]=w[k-1]+(std::gcd(k,period)==1);
        }
    }
    void write(U64 x,const std::string& path){
        U32 root=visit(x,ps.size()-1);
        if(root==terminal||root+1!=nodes.size())throw std::logic_error("trivial root");
        seen.clear();seen.rehash(0);resolve_requests();values.reserve(nodes.size());
        std::ofstream out(path,std::ios::binary);
        auto emit=[&](U64 a,U32 bytes){for(U32 i=0;i<bytes;++i){out.put(static_cast<char>(a&255));a>>=8;}if(a)throw std::overflow_error("row field");};
        for(auto n:nodes){
            U32 p=ps[n.i];auto a=value(n.x,n.i-1,n.left),b=value(n.x/p,n.i-1,n.right);
            if(b>a)throw std::logic_error("negative sieve count");
            values.push_back(a-b);
            emit(n.x,7);emit(p,3);emit(ps[n.i-1],3);emit(a-b,7);
            emit(n.left==terminal?0:n.left,4);emit(n.right==terminal?0:n.right,4);
        }
        if(!out)throw std::runtime_error("cannot write trace");
        std::printf("%llu %zu\n",static_cast<unsigned long long>(values.back()),nodes.size());
    }
};
int main(int argc,char** argv){
    if(argc<6||argc>8)return 2;
    std::ifstream levels(argv[4]);if(!levels)throw std::runtime_error("cannot read limits");
    Trace trace(std::stoul(argv[3]),std::stoul(argv[2]),levels,argc>=7?std::stoul(argv[6]):13,argc==8?std::stoul(argv[7]):terminal);
    trace.write(std::stoull(argv[1]),argv[5]);
}
