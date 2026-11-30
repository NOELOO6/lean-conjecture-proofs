// Export a labelled, positional Breaker strategy. Leaves contain only pairings.
#define main solver_main
#include "timed_k10.cpp"
#undef main
#include <unordered_set>
#include <tuple>

struct State {Mask r,b;bool operator==(const State&)const=default;};
struct Hash {size_t operator()(const State& s) const {return mix(s.r^std::rotl(mix(s.b),13));}};
std::unordered_set<State,Hash> emitted;
FILE* records;
int deepest=0;uint64_t branches=0,terminals=0;

struct Board {
    int score[45]{},num=0;
    Mask rows[210]{};
    Board(Mask r,Mask b) {
        for(int j=0;j<numCliques;j++)if(!(cliques[j]&b)) {
            Mask f=cliques[j]&~r;
            if(std::popcount(f)>horizon-std::popcount(r))continue;
            rows[num++]=f;
            for(Mask m=f;m;m&=m-1)score[std::countr_zero(m)]+=1<<(6-std::popcount(f));
        }
    }
};
// Stable colour refinement gives isomorphic labels when all non-twins split.
// Even in unresolved cells, the explicit relabelling is a valid permutation.
State canon(Mask r,Mask b) {
    int col[10]={},order[10]; std::iota(order,order+10,0);
    for(int rounds=0;rounds<10;rounds++) {
        unsigned long long a[10]={},z[10]={};
        for(int i=0;i<10;i++)for(int j=0;j<10;j++)if(i!=j) {
            Mask e=edge(i,j);
            if(r&e)a[i]+=1ULL<<(4*col[j]);
            if(b&e)z[i]+=1ULL<<(4*col[j]);
        }
        auto sig=[&](int i){return std::tuple{col[i],a[i],z[i]};};
        std::stable_sort(order,order+10,[&](int i,int j){return sig(i)<sig(j);});
        int next[10]={},classes=0;
        for(int k=0;k<10;k++){if(k&&sig(order[k])!=sig(order[k-1]))classes++;next[order[k]]=classes;}
        bool same=std::equal(next,next+10,col);std::copy(next,next+10,col);
        if(same||classes==9)break;
    }
    Mask cr=0,cb=0;
    for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){
        Mask src=edge(order[i],order[j]);
        if(r&src)cr|=edge(i,j);
        if(b&src)cb|=edge(i,j);
    }
    return {cr,cb};
}
void writeState(Mask r,Mask b) {
    auto c=canon(r,b);r=c.r;b=c.b;
    if(!emitted.insert({r,b}).second)return;
    deepest=std::max(deepest,std::popcount(r));
    Board position(r,b);
    std::vector<Mask> pairs;
    if(position.num<=86) {
        int budget=900;
        if(cover(position.rows,position.num,0,budget,&pairs)) {
            std::fprintf(records,"P %llx %llx",(long long)r,(long long)b);
            for(Mask pair:pairs)std::fprintf(records," %llx",(long long)pair);
            std::fputc('\n',records);terminals++;return;
        }
    }
    Mask all=(bit(edgeCount)-1) & ~(r|b);
    int group[10];twins(r,b,group);
    bool seen[10][10]={};
    std::array<std::pair<int,int>,45> replies;int nr=0;
    for(Mask left=all;left;left&=left-1) {
        int i=std::countr_zero(left),a=group[endpoint[i][0]],c=group[endpoint[i][1]];
        if(a>c)std::swap(a,c);
        if(seen[a][c])continue;
        seen[a][c]=true;
        Mask rr=r|bit(i);
        Board post(rr,b);
        for(int j=0;j<post.num;j++)if(!post.rows[j]) {std::fprintf(stderr,"unsound red K4\n");std::exit(3);}
        std::array<int,45> order;int no=0;
        for(Mask rem=all&~bit(i);rem;rem&=rem-1)order[no++]=std::countr_zero(rem);
        std::sort(order.begin(),order.begin()+no,[&](int x,int y){return post.score[x]>post.score[y];});
        int reply=-1;
        if(post.num<=78)for(int k=0;k<no;k++) {
            int j=order[k]; Mask hit=bit(j); Mask rest[210];int cnt=0;
            for(int a=0;a<post.num;a++)if(!(post.rows[a]&hit))rest[cnt++]=post.rows[a];
            int budget=60;
            if(cover(rest,cnt,0,budget)){reply=j;break;}
        }
        for(int k=0;k<no && reply<0;k++) {
            int j=order[k],v=solve(rr,b|bit(j),true);
            if(v<0){std::fprintf(stderr,"search budget exhausted\n");std::exit(4);}
            if(v==0){reply=j;break;}
        }
        if(reply<0){std::fprintf(stderr,"no verified reply\n");std::exit(5);}
        replies[nr++]={i,reply};
    }
    std::fprintf(records,"N %llx %llx",(long long)r,(long long)b);
    for(int k=0;k<nr;k++)std::fprintf(records," %d,%d",replies[k].first,replies[k].second);
    std::fputc('\n',records);
    for(int k=0;k<nr;k++)writeState(r|bit(replies[k].first),b|bit(replies[k].second));
    branches++;
}
int main(int argc,char**argv) {
    if(argc!=4)return 1;
    horizon=std::atoi(argv[3]);
    // A quick K7 initialization is avoided: the solver initializes its board
    // once, and the result it finds is rechecked through the exported choices.
    char arg0[]="block",arg1[]="10",arg2[]="450";char* av[]={arg0,arg1,arg2};
    solver_main(3,av);
    records=std::fopen(argv[1],"w");
    timeLimit=std::atoi(argv[2]);start=Clock::now();
    writeState(0,0);std::fclose(records);
    std::printf("extracted branches=%llu pairing leaves=%llu depth=%d nodes=%llu\n",
      (unsigned long long)branches,(unsigned long long)terminals,deepest,(unsigned long long)nodes);
}
