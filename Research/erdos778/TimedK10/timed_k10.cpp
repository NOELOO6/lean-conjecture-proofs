// Exact weak clique game search. Red wants a K4; blue wants to prevent it.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using Mask=uint64_t;
using Clock=std::chrono::steady_clock;
constexpr int Capacity=1<<19;
int horizon=8;
struct Entry { Mask red,blue; unsigned char result; };
std::vector<Entry> memo(Capacity);
std::array<Mask,210> cliques;
int n,edgeCount,numCliques,edgeId[10][10],timeLimit;
int endpoint[45][2];
uint64_t nodes=0,hits=0,leaves=0,pairLeaves=0;
Clock::time_point start;
Mask bit(int i) {return Mask(1)<<i;}
Mask edge(int i,int j) {return bit(edgeId[i][j]);}
// Produce a matching covering every residual target by both ends of a pair.
// Exhausting the local effort budget means only that the certificate is unknown.
bool cover(const Mask* rows,int count,Mask reserved,int& budget,std::vector<Mask>* witness=nullptr) {
    if(!count)return true;
    if(--budget<0)return false;
    Mask best=0;
    int minimum=99;
    for(int k=0;k<count;k++) {
        Mask f=rows[k]&~reserved;int s=std::popcount(f);
        if(s<2)return false;
        if(s<minimum) {best=f;minimum=s;}
    }
    struct Option{Mask pair;int covered;};std::array<Option,15> options{};int num=0;
    for(Mask i=best;i;i&=i-1) {
        Mask a=i&-i;
        for(Mask j=i&(i-1);j;j&=j-1) {
            Mask p=a|(j&-j);int hits=0;
            for(int k=0;k<count;k++) hits+=(rows[k]&p)==p;
            options[num++]={p,hits};
        }
    }
    std::sort(options.begin(),options.begin()+num,[](auto a,auto b){return a.covered>b.covered;});
    for(int t=0;t<num && budget>0;t++) {
        Mask p=options[t].pair;Mask rem[210];int nr=0;
        for(int k=0;k<count;k++) if((rows[k]&p)!=p)rem[nr++]=rows[k];
        if(cover(rem,nr,reserved|p,budget,witness)) {
            if(witness)witness->push_back(p);
            return true;
        }
    }
    return false;
}
uint64_t mix(uint64_t x) {
    x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;
    x=(x^(x>>27))*0x94d049bb133111ebULL;
    return x^(x>>31);
}
// Vertex transpositions preserving both colors form exact move orbits.
void twins(Mask red,Mask blue,int *group) {
    for(int i=0;i<n;i++) {
        group[i]=i;
        for(int j=0;j<i;j++) {
            bool same=true;
            for(int k=0;k<n && same;k++) if(k!=i && k!=j) {
                const Mask a=edge(i,k),b=edge(j,k);
                same=bool(red&a)==bool(red&b) && bool(blue&a)==bool(blue&b);
            }
            if(same) {group[i]=group[j];break;}
        }
    }
}
// Result 1 = red can make K4, 0 = blue can prevent it, -1 = time budget.
int solve(Mask red,Mask blue,bool redTurn) {
    nodes++;
    if((nodes&65535)==0 && Clock::now()-start>=std::chrono::seconds(timeLimit))return -1;
    auto& slot=memo[mix(red^std::rotl(mix(blue),17))&(Capacity-1)];
    if(slot.result && slot.red==red && slot.blue==blue) {hits++;return slot.result-1;}
    auto done=[&](int v) {slot={red,blue,static_cast<unsigned char>(1+v)};return v;};
    int score[45]={},forks[45]={};Mask choices[45]={},rows[210];int numRows=0;
    Mask threats=0,relevant=0;
    unsigned potential=0;
    for(int j=0;j<numCliques;j++) {
        Mask s=cliques[j];
        if(s&blue)continue;
        s &= ~red;
        if(std::popcount(s)>horizon-std::popcount(red))continue;
        if(!s)return done(1);
        int size=std::popcount(s);
        rows[numRows++]=s;
        unsigned weight=1u<<(6-size);
        potential+=weight;
        relevant|=s;
        if(size==1)threats|=s;
        for(Mask p=s;p;p&=p-1) {
            int i=std::countr_zero(p);
            score[i]+=weight;
            if(size==2) {
                forks[i]++;
                if(redTurn && choices[i] && choices[i]!=(s^bit(i)))return done(1);
                choices[i]=s^bit(i);
            }
        }
    }
    if((redTurn && threats) || std::popcount(threats)>1)return done(1);
    // Erdős--Selfridge: <1/2 before Maker or <1 before Breaker suffices.
    if(potential<(redTurn?32u:64u)) {leaves++;return done(0);}
    if(!redTurn && threats) {
        int v=solve(red,blue|threats,true);
        return v<0?v:done(v);
    }
    if(redTurn && numRows<30 && !threats) {
        int budget=14;
        if(cover(rows,numRows,0,budget)) {pairLeaves++;return done(0);}
    }
    int group[10]; twins(red,blue,group);
    bool considered[10][10]={};
    std::array<int,45> moves{};
    int num=0;
    for(Mask f=relevant;f;f&=f-1) {
        int i=std::countr_zero(f),a=group[endpoint[i][0]],b=group[endpoint[i][1]];
        if(a>b)std::swap(a,b);
        if(considered[a][b])continue;
        considered[a][b]=true;
        moves[num++]=i;
    }
    std::sort(moves.begin(),moves.begin()+num,[&](int a,int b) {
        return score[a]+forks[a]*32>score[b]+forks[b]*32;
    });
    for(int t=0;t<num;t++) {
        int i=moves[t]; Mask e=bit(i);
        int v=redTurn?solve(red|e,blue,false):solve(red,blue|e,true);
        if(v<0)return v;
        if(v==int(redTurn))return done(v);
    }
    return done(!redTurn);
}
int main(int argc,char**argv) {
    n=argc>1?atoi(argv[1]):9;
    timeLimit=argc>2?atoi(argv[2]):60;
    if(argc>5)horizon=atoi(argv[5]);
    if(n<4||n>10)return 2;
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++) {
        endpoint[edgeCount][0]=i;endpoint[edgeCount][1]=j;
        edgeId[i][j]=edgeId[j][i]=edgeCount++;
    }
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)
    for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)
        cliques[numCliques++]=edge(a,b)|edge(a,c)|edge(a,d)|edge(b,c)|edge(b,d)|edge(c,d);
    Mask r=0,b=0;
    if(argc>3)r=strtoull(argv[3],nullptr,0);
    if(argc>4)b=strtoull(argv[4],nullptr,0);
    if((r&b) || (std::popcount(r)!=std::popcount(b) && std::popcount(r)!=1+std::popcount(b)))return 2;
    start=Clock::now();int v=solve(r,b,std::popcount(r)==std::popcount(b));
    double sec=std::chrono::duration<double>(Clock::now()-start).count();
    std::printf("K%d weak K4 outcome=%d nodes=%llu cache_hits=%llu potential_leaves=%llu pairing_leaves=%llu seconds=%.2f\n",
        n,v,(unsigned long long)nodes,(unsigned long long)hits,(unsigned long long)leaves,(unsigned long long)pairLeaves,sec);
    return 0;
}
