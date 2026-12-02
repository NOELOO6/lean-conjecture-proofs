// @NOELOO6 with Codex. MO 511399, exploratory search using squarefree kernels.
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
struct E{int v,next;};
int main(int argc,char **argv){
 if(argc!=3)return 2;
 int N=atoi(argv[1]),X=atoi(argv[2]);
 if(N<1||X<1||N>65535||X>65535||1LL*N*X>240000000)return 2;
 int M=N*X+1;
 vector<int> sp(M+1),head(M+1),adj(M+1),next(N+1),ks,us,ds,pr;
 vector<E> edges;
 vector<uint64_t> hits;
 for(int i=2;i<=M;i++){
   if(!sp[i]){sp[i]=i;pr.push_back(i);}
   for(int p:pr){if(p>sp[i]||1LL*p*i>M)break;sp[p*i]=p;}
 }
 for(int x=1;x<=X;x++){
   edges.clear();edges.push_back({0,0});ks.clear();us.clear();
   for(int a=1;a<=N;a++){
     int val=a*x+1,k=1;
     while(val>1){int p=sp[val];val/=p;if(val%p==0)val/=p;else k*=p;}
     if(!head[k])ks.push_back(k);
     next[a]=head[k];head[k]=a;
   }
   for(int k:ks){
     ds.clear();ds.push_back(1);
     for(int h=k;h>1;h/=sp[h])for(int i=int(ds.size())-1;i>=0;i--)ds.push_back(ds[i]*sp[h]);
     for(int u:ds){
       int v=k/u;if(v>u)continue;
       if(!adj[u])us.push_back(u);
       edges.push_back({v,adj[u]});adj[u]=int(edges.size())-1;
     }
   }
   // Pairwise gcds of the three kernels are u,v,w, with kernels uv,uw,vw.
   // Equal vertices are possible only for 1. Equal kernels require distinct coins.
   for(int u:us)for(int i=adj[u];i;i=edges[i].next)for(int j=i;j;j=edges[j].next){
     int v=edges[i].v,w=edges[j].v;
     if(i==j&&v>1)continue;
     if(!head[v*w])continue;
     for(int a=head[u*v];a;a=next[a])for(int b=head[u*w];b;b=next[b]){
       if(a==b||(i==j&&a>b))continue;
       for(int c=head[v*w];c;c=next[c]){
         if(c==a||c==b||(u==1&&c<b))continue;
         int lo=min(a,min(b,c)),hi=max(a,max(b,c));
         uint64_t key=(uint64_t(lo)<<48)|(uint64_t(a+b+c-lo-hi)<<32)|(uint64_t(hi)<<16)|x;
         hits.push_back(key);
       }
     }
   }
   for(int k:ks)head[k]=0;
   for(int u:us)adj[u]=0;
   if(x%250==0)fprintf(stderr,"x=%d hits=%zu\n",x,hits.size());
 }
 sort(hits.begin(),hits.end());
 hits.erase(unique(hits.begin(),hits.end()),hits.end());
 fprintf(stderr,"total=%zu\n",hits.size());
 for(size_t i=0,j;i<hits.size();i=j){
   uint64_t k=hits[i]>>16;
   for(j=i+1;j<hits.size()&&(hits[j]>>16)==k;j++){}
   if(j-i<2)continue;
   printf("%d %d %d",int(k>>32),int((k>>16)&65535),int(k&65535));
   for(size_t t=i;t<j;t++)printf(" %d",int(hits[t]&65535));
   puts("");
 }
}
