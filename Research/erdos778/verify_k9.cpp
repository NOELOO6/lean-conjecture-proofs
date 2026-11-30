// Independent replay of a K9 four-clique blocking strategy for the second player.
// The certificate format uses lexicographic edge indices and one Red/Blue exchange per branch.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using Mask = std::uint64_t;
using Position = std::pair<Mask, Mask>;
constexpr int edgeCount = 36;
constexpr Mask board = (Mask(1) << edgeCount) - 1;
struct Coverage {
    Mask lo=0, hi=0;
    void add(int i) { (i<64?lo:hi) |= Mask(1) << (i%64); }
    void include(Coverage x) { lo |= x.lo; hi |= x.hi; }
    bool all() const { return lo == ~Mask(0) && hi == ((Mask(1)<<62)-1); }
};
struct Opening {Position pos; std::vector<std::pair<int,int>> replies;};
Mask bit(int i){return Mask(1)<<i;}
Mask hex(const std::string& s){
    std::size_t used=0; Mask w=std::stoull(s,&used,16);
    if(used!=s.size())throw std::runtime_error("invalid mask");
    return w;
}
void require(bool ok,const char* msg){if(!ok)throw std::runtime_error(msg);}
struct Orbits {
    std::array<int,edgeCount> p;
    Orbits(){std::iota(p.begin(),p.end(),0);}
    int root(int x){while(x!=p[x])x=p[x]=p[p[x]];return x;}
    void link(int i,int j){p[root(i)]=root(j);}
};
int main(int argc,char** argv) try{
    if(argc!=2)return 2;
    std::vector<std::array<int,2>> ends;
    int idx[9][9]{};
    for(int u=0;u<9;++u)for(int v=u+1;v<9;++v){
        idx[u][v]=idx[v][u]=ends.size();ends.push_back({u,v});
    }
    Coverage blueCover[edgeCount],pairCover[edgeCount][edgeCount];
    int sets=0;
    for(unsigned s=0;s<512;++s)if(std::popcount(s)==4){
        std::vector<int> members;
        for(int i=0;i<edgeCount;++i)
            if((s>>ends[i][0]&1) && (s>>ends[i][1]&1))members.push_back(i);
        for(int i:members){
            blueCover[i].add(sets);
            for(int j:members)pairCover[i][j].add(sets);
        }
        ++sets;
    }
    require(sets==126,"enumerating K4s");
    // For each vertex transposition store precisely the edge swaps that it induces.
    std::vector<std::vector<std::pair<int,int>>> swaps;
    for(auto [u,v]:ends){
        std::vector<std::pair<int,int>> trans;
        for(int w=0;w<9;++w)if(w!=u&&w!=v)trans.emplace_back(idx[u][w],idx[v][w]);
        swaps.push_back(trans);
    }
    std::ifstream in(argv[1]);require(in.good(),"input file");
    std::string line,rs,bs,tok;
    std::vector<Position> positions;
    std::vector<Opening> branches;
    std::size_t leaves=0, maxDepth=0, countMoves=0;
    while(std::getline(in,line)){
        std::istringstream fields(line);char type;
        require(bool(fields>>type>>rs>>bs),"malformed line header");
        Mask r=hex(rs), b=hex(bs), free=board & ~(r|b);
        require(!((r|b)&~board) && !(r&b) && std::popcount(r)==std::popcount(b),"illegal state");
        positions.emplace_back(r,b);
        maxDepth=std::max(maxDepth,std::size_t(std::popcount(r)));
        if(type=='P'){
            Coverage covered; Mask used=0;
            for(Mask d=b;d;d &= d-1)covered.include(blueCover[std::countr_zero(d)]);
            while(fields>>tok){
                Mask p=hex(tok);
                require(std::popcount(p)==2 && !(p&~free) && !(p&used),"illegal paired reply");
                used |= p;
                covered.include(pairCover[std::countr_zero(p)][std::countr_zero(p&(p-1))]);
            }
            require(covered.all(),"uncovered K4 at leaf");++leaves;
        }else{
            require(type=='N',"unknown record tag");
            Opening node{{r,b},{}};
            while(fields>>tok){
                int x=-1,y=-1;char more;
                require(std::sscanf(tok.c_str(),"%d,%d%c",&x,&y,&more)==2,"invalid exchange");
                require(x>=0&&x<36&&y>=0&&y<36&&x!=y&&(free&bit(x))&&(free&bit(y)),"illegal exchange");
                node.replies.emplace_back(x,y);
            }
            branches.push_back(std::move(node));
        }
    }
    std::sort(positions.begin(),positions.end());
    require(std::adjacent_find(positions.begin(),positions.end())==positions.end(),"duplicate state");
    require(std::binary_search(positions.begin(),positions.end(),Position{0,0}),"missing root");
    for(const auto &branch:branches){
        auto [r,b]=branch.pos;
        Orbits orbits;
        for(const auto &trans:swaps){
            bool ok=true;
            for(auto [i,j]:trans)
                if(((((r>>i)^(r>>j))|((b>>i)^(b>>j)))&1)!=0){ok=false;break;}
            if(ok)for(auto [i,j]:trans)orbits.link(i,j);
        }
        Mask reps=0;
        for(auto [x,y]:branch.replies){
            require(std::binary_search(positions.begin(),positions.end(),Position{r|bit(x),b|bit(y)}),"missing next state");
            reps |= bit(orbits.root(x));
        }
        for(Mask d=board&~(r|b);d;d&=d-1){
            require(reps&bit(orbits.root(std::countr_zero(d))),"missing Alice reply orbit");++countMoves;
        }
        require(!branch.replies.empty(),"branch without a move");
    }
    std::cout<<"Verified winner: Breaker on K9 against red K4. Branches "<<branches.size()
             <<", pairing leaves "<<leaves<<", legal red moves covered at branches "<<countMoves
             <<", maximum explicit rounds "<<maxDepth<<".\n";
    return 0;
}catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
