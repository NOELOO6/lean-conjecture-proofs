// Build untrusted partial-sieve hints. Every output row is replayed by Lean.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cmath>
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
    explicit RankBits(U64 max) : words(U64(max)/64+1,~U64(0)), before(words.size()+1) {
        clear(0);
    }
    void clear(U64 n){words[n/64]&=~(U64(1)<<(n%64));}
    bool test(U64 n)const{return words[n/64]&(U64(1)<<(n%64));}
    void index(U64 max){
        before[0]=0;
        for(U64 i=0;i<=max/64;++i)before[i+1]=before[i]+std::popcount(words[i]);
    }
    U32 count(U64 n)const{
        auto i=n/64; U64 mask=~U64(0)>>(63-(n%64));
        return before[i]+std::popcount(words[i]&mask);
    }
};
enum class Jump { ordinary, square, cube, grid };
struct Node { U64 x; U32 i,previous,left,right; Jump jump; };
struct QueryList {std::vector<U32> xs,answers;};
constexpr U32 terminal=std::numeric_limits<U32>::max();
class Trace {
    U64 rank_limit;
    U32 node_count=0;
    bool profile_only;
    U32 wheel_cut, max_nodes, cubic_budget, jump_budget;
    bool allow_jumps;
    U32 grid_budget=0;
    U64 grid_jumps=0, grid_terms=0;
    U64 jump_count=0, cube_count=0, compressed_terms=0;
    RankBits pi;
    std::vector<U32> ps,caps;
    std::vector<QueryList> requests;
    std::array<std::vector<U32>,2> wheels;
    std::unordered_map<Key,U32,Hash> seen;
    std::vector<Node> nodes;
    std::vector<U64> values;
    bool easy(U64 x,U32 p)const{return x<=rank_limit && x<U64(p+1)*(p+1);}
    bool cubic(U64 x,U32 i)const{
        if(!cubic_budget || x>rank_limit)return false;
        U64 p=ps[i], next=p+1;
        if(x/next/next>=next)return false;
        U32 s=static_cast<U32>(std::sqrt(static_cast<long double>(x)));
        if(s>ps.back())return false;
        return pi.count(s)<=i+1+cubic_budget;
    }
    U64 cubic_value(U64 x,U32 i)const{
        U32 s=static_cast<U32>(std::sqrt(static_cast<long double>(x)));
        U32 end=pi.count(s);U64 val=1+pi.count(x)-(i+1);
        for(U32 j=i+1;j<end;++j)val+=pi.count(x/ps[j])-j;
        return val;
    }
    U32 visit(U64 x,U32 i){
        U32 p=ps[i];
        if(x<=p||easy(x,p)||p==13||(p==17&&caps[i]>=510510))return terminal;
        if(x<=caps[i]){if(!profile_only)requests[i].xs.push_back(x);return terminal;}
        if(p<=wheel_cut||cubic(x,i))return terminal;
        Key key{x,i};auto hit=seen.find(key);if(hit!=seen.end())return hit->second;
        U32 prior=i-1;
        if(allow_jumps&&x>rank_limit&&x<U64(p+1)*(p+1)){
            U64 root=std::sqrt(static_cast<long double>(x));
            while((root+1)<=x/(root+1))++root;
            while(root>x/root)--root;
            U32 first=std::lower_bound(ps.begin(),ps.begin()+i,root)-ps.begin();
            if(first+1<i)prior=first;
        }
        Jump jump=prior+1<i ? Jump::square : Jump::ordinary;
        if(jump==Jump::ordinary && jump_budget>=2 && i>=7){
            U32 low=std::max<U32>(5,i-std::min(i,jump_budget)),high=i;
            while(low<high){
                U32 j=low+(high-low)/2;
                U64 start=U64(ps[j])+1,query=x/start;
                if(query<=rank_limit && query<start*start)high=j;
                else low=j+1;
            }
            if(low+1<i){prior=low;jump=Jump::cube;++cube_count;compressed_terms+=i-prior;}
        }
        if(jump==Jump::ordinary && grid_budget>=2 && i>=7 && p<=7071){
            auto low=i;
            while(low>0 && ps[low]>wheel_cut && i-low<grid_budget){
                if(x/ps[low]>caps[low-1])break;
                --low;
            }
            if(low+1<i){
                prior=low;jump=Jump::grid;++grid_jumps;grid_terms+=i-low;
                if(!profile_only){
                    for(U32 k=low+1;k<=i;++k)requests[k-1].xs.push_back(x/ps[k]);
                }
            }
        }
        auto left=visit(x,prior);
        auto right=jump==Jump::ordinary?visit(x/p,prior):terminal;
        jump_count+=jump==Jump::square;
        if(node_count>=max_nodes)throw std::overflow_error("trace exceeds configured row budget");
        U32 id=node_count++;
        if(!profile_only)nodes.push_back({x,i,prior,left,right,jump});
        seen.emplace(key,id);return id;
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
        if(x>caps[i]&&cubic(x,i))return cubic_value(x,i);
        const auto& q=requests[i];auto iter=std::lower_bound(q.xs.begin(),q.xs.end(),x);
        if(iter==q.xs.end()||*iter!=x)throw std::logic_error("missing numeric leaf");
        return q.answers[iter-q.xs.begin()];
    }
public:
    Trace(U64 bound,U32 y,std::istream& levels,U32 cut,U32 budget,bool jumps,U32 cubic_work=0,bool dimensions=false,U32 jump_work=0):
        rank_limit(bound),profile_only(dimensions),wheel_cut(cut),max_nodes(budget),cubic_budget(cubic_work),jump_budget(jump_work),allow_jumps(jumps),pi(dimensions?y:bound){
        if(const char *v=std::getenv("GRID_JUMP_BUDGET"))grid_budget=std::stoul(v);
        if(!dimensions&&bound>15000000000ULL)throw std::invalid_argument("exact rank exceeds the configured sieve memory limit");
        U64 sieve_bound=dimensions?y:bound;
        if(y>bound)throw std::invalid_argument("rank too short");
        pi.clear(1);
        for(U32 p=2;p<=sieve_bound/p;++p)if(pi.test(p))
            for(U64 k=U64(p)*p;k<=sieve_bound;k+=p)pi.clear(k);
        pi.index(sieve_bound);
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
    void emit_nodes(const std::string& path){
        std::fprintf(stderr,"cubic jumps: %llu over %llu prime terms\n",(unsigned long long)cube_count,(unsigned long long)compressed_terms);
        if(grid_budget)std::fprintf(stderr,"grid jumps: %llu over %llu prime terms\n",(unsigned long long)grid_jumps,(unsigned long long)grid_terms);
        seen.clear();seen.rehash(0);resolve_requests();values.reserve(nodes.size());
        std::ofstream out(path,std::ios::binary);
        const char* ledger=std::getenv("PHI_LEDGER");
        std::ofstream terms,links;
        std::unordered_map<Key,U32,Hash> term_ids;
        std::array<U64,5> term_counts{};
        if(ledger){
            terms.open(std::string(ledger)+".terms",std::ios::binary);
            links.open(std::string(ledger)+".links",std::ios::binary);
            if(!terms||!links)throw std::runtime_error("cannot open the terminal ledger");
        }
        auto field=[](std::ostream& f,U64 z,U32 bytes){
            for(U32 j=0;j<bytes;++j){f.put(static_cast<char>(z&255));z>>=8;}
            if(z)throw std::overflow_error("ledger field");
        };
        auto reference=[&](U64 x,U32 i,U32 ref,U64 val){
            if(ref!=terminal)return ref;
            constexpr U32 flag=U32(1)<<31;
            auto [it,inserted]=term_ids.try_emplace({x,i},static_cast<U32>(term_ids.size()));
            if(it->second>=flag-3)throw std::overflow_error("terminal ledger too large");
            if(inserted){
                U32 p=ps[i];
                U32 kind=x<=p?0:(easy(x,p)?1:(p<=wheel_cut?2:(x<=caps[i]?3:4)));
                ++term_counts[kind];
                field(terms,x,7);field(terms,p,3);field(terms,val,7);field(terms,kind,1);
            }
            return flag+it->second;
        };
        auto emit=[&](U64 a,U32 bytes){for(U32 i=0;i<bytes;++i){out.put(static_cast<char>(a&255));a>>=8;}if(a)throw std::overflow_error("row field");};
        for(auto n:nodes){
            U32 p=ps[n.i];auto a=value(n.x,n.previous,n.left);
            U64 b=0;
            if(n.jump==Jump::ordinary)b=value(n.x/p,n.previous,n.right);
            else if(n.jump==Jump::square)b=n.i-n.previous;
            else if(n.jump==Jump::grid){
                for(U32 j=n.previous+1;j<=n.i;++j)b+=value(n.x/ps[j],j-1,terminal);
            }
            else for(U32 j=n.previous+1;j<=n.i;++j){
                U64 t=n.x/ps[j];
                if(t){U32 rank=pi.count(t); b+=1+(rank>j?rank-j:0);}
            }
            if(b>a)throw std::logic_error("negative sieve count");
            if(ledger){
                field(links,reference(n.x,n.previous,n.left,a),4);
                U32 right=n.jump==Jump::grid?terminal-2:n.jump==Jump::square?terminal:(n.jump==Jump::cube?terminal-1:reference(n.x/p,n.previous,n.right,b));
                field(links,right,4);
            }
            values.push_back(a-b);
            emit(n.x,7);emit(p,3);emit(ps[n.previous],3);emit(a-b,7);
            emit(n.left==terminal?0:n.left,4);emit(n.jump==Jump::grid?terminal-2:n.jump==Jump::square?terminal:(n.jump==Jump::cube?terminal-1:(n.right==terminal?0:n.right)),4);
        }
        if(!out)throw std::runtime_error("cannot write trace");
        if(ledger){
            if(!terms||!links)throw std::runtime_error("cannot write the certified terminal ledger");
            std::fprintf(stderr,"distinct terminals: %zu (trivial %llu, prime rank %llu, wheel %llu, partial sieve %llu, cubic %llu)\n",term_ids.size(),
             (unsigned long long)term_counts[0],(unsigned long long)term_counts[1],(unsigned long long)term_counts[2],
             (unsigned long long)term_counts[3],(unsigned long long)term_counts[4]);
        }
        std::fprintf(stderr,"verified hints to check: %llu square-root jumps\n",static_cast<unsigned long long>(jump_count));
    }
    void write(U64 x,const std::string& path){
        U32 root=visit(x,ps.size()-1);
        if(root==terminal||root+1!=nodes.size())throw std::logic_error("trivial root");
        emit_nodes(path);
        std::printf("%llu %zu\n",static_cast<unsigned long long>(values.back()),nodes.size());
    }
    void forest(const std::string& queries,const std::string& path,const std::string& answers){
        struct Root{U64 x;U32 i,ref;};
        std::ifstream in(queries);if(!in)throw std::runtime_error("cannot open roots");
        std::vector<Root> roots;U64 x;U32 p;
        while(in>>x>>p){
            auto it=std::lower_bound(ps.begin(),ps.end(),p);
            if(it==ps.end()||*it!=p||p<13)throw std::logic_error("invalid root cutoff");
            auto i=static_cast<U32>(it-ps.begin());roots.push_back({x,i,visit(x,i)});
        }
        if(!in.eof()||roots.empty())throw std::runtime_error("invalid root list");
        if(profile_only){if(grid_budget)std::printf("grid %llu jumps, %llu terms; ",(unsigned long long)grid_jumps,(unsigned long long)grid_terms);std::printf("%zu queries, %u trace nodes, %llu square jumps, %llu cubic jumps over %llu prime terms\n",roots.size(),node_count,(unsigned long long)jump_count,(unsigned long long)cube_count,(unsigned long long)compressed_terms);return;}
        emit_nodes(path);
        std::ofstream out(answers);
        for(auto r:roots)out<<r.x<<' '<<ps[r.i]<<' '<<r.ref<<' '<<value(r.x,r.i,r.ref)<<'\n';
        if(!out)throw std::runtime_error("cannot write root results");
        std::printf("%zu queries, %zu trace nodes\n",roots.size(),nodes.size());
    }
};
int main(int argc,char** argv){
    if((argc==12||argc==13)&&(std::string(argv[1])=="forest"||std::string(argv[1])=="sizes")){
        std::ifstream levels(argv[4]);if(!levels)throw std::runtime_error("cannot read limits");
        Trace trace(std::stoull(argv[3]),std::stoul(argv[2]),levels,std::stoul(argv[8]),std::stoul(argv[9]),
                    std::string(argv[10])=="jumps",std::stoul(argv[11]),std::string(argv[1])=="sizes",argc==13?std::stoul(argv[12]):0);
        trace.forest(argv[5],argv[6],argv[7]);return 0;
    }
    if(argc<6||argc>9)return 2;
    std::ifstream levels(argv[4]);if(!levels)throw std::runtime_error("cannot read limits");
    Trace trace(std::stoul(argv[3]),std::stoul(argv[2]),levels,argc>=7?std::stoul(argv[6]):13,argc>=8?std::stoul(argv[7]):terminal,argc==9&&std::string(argv[8])=="jumps");
    trace.write(std::stoull(argv[1]),argv[5]);
}
