#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using Board = unsigned __int128;
using Shape = uint64_t;
struct Placement {Board cells;int motion,x,y;};
int first(Board b){
 const auto lo=static_cast<uint64_t>(b);
 return lo?__builtin_ctzll(lo):64+__builtin_ctzll(static_cast<uint64_t>(b>>64));
}
std::pair<int,int> coord(int x,int y,int w,int h,int motion){
 if(motion&1)x=w-1-x;
 if(motion&2)y=h-1-y;
 return motion&4?std::make_pair(y,x):std::make_pair(x,y);
}
Shape transform(Shape s,int w,int h,int motion){
 int stride=(motion&4)?h:w;
 Shape out=0;
 while(s){int j=__builtin_ctzll(s);s&=s-1;auto [x,y]=coord(j%w,j/w,w,h,motion);
 out|=Shape(1)<<(y*stride+x);}
 return out;
}
struct Search{
 int n,limit; uint64_t nodes=0;
 bool timed=false;
 std::vector<Placement> ps;
 std::vector<int> by[121];
 std::vector<int> path;
 bool dfs(Board remaining){
  if(!remaining)return true;
  if(++nodes>static_cast<unsigned>(limit)){timed=true;return false;}
  int best=-1,score=100000;
  for(Board s=remaining;s;s&=s-1){
   int cell=first(s),count=0;
   for(int id:by[cell]){
    auto mask=ps[id].cells;
    if((mask&remaining)==mask && ++count>=score)break;
   }
   if(!count)return false;
   if(count<score){score=count;best=cell;}
  }
  for(int id:by[best]){
   auto mask=ps[id].cells;
   if((mask&remaining)!=mask)continue;
   path.push_back(id);
   if(dfs(remaining^mask))return true;
   path.pop_back();
   if(timed)return false;
  }
  return false;
 }
 void add(Shape shape,int w,int h,int motion){
  int stride=(motion&4)?h:w,height=(motion&4)?w:h;
  auto bits=transform(shape,w,h,motion);
  Board mask=0;std::vector<int> offsets;
  for(Shape z=bits;z;z&=z-1){int i=__builtin_ctzll(z);int k=i/stride*n+i%stride;
   offsets.push_back(k);mask|=Board(1)<<k;}
  for(int y=0;y+height<=n;y++)for(int x=0;x+stride<=n;x++){
   const int shift=y*n+x, id=ps.size();
   ps.push_back({mask<<shift,motion,x,y});
   for(int k:offsets)by[k+shift].push_back(id);
  }
 }
 bool tile(Shape s,int w,int h){
  ps.clear();for(int i=0;i<n*n;i++)by[i].clear();nodes=0;timed=false;path.clear();
  std::vector<std::pair<int,Shape>> shapes;
  for(int m=0;m<8;m++){
   int stride=(m&4)?h:w;auto t=std::make_pair(stride,transform(s,w,h,m));
   if(std::find(shapes.begin(),shapes.end(),t)!=shapes.end())continue;
   shapes.push_back(t);add(s,w,h,m);
  }
  return dfs((Board(1)<<(n*n))-1);
 }
};
int main(int argc,char**argv){
 if(argc<4)return 2;
 int n=atoi(argv[1]),w=atoi(argv[2]),h=atoi(argv[3]),lane=argc>4?atoi(argv[4]):0,lanes=argc>5?atoi(argv[5]):1;
 int budget=argc>6?atoi(argv[6]):50000;
 if(n<2||n>11||w>n||h>n||w*h< n||w*h>=63||h>w)return 2;
 Search search;search.n=n;search.limit=budget;
 uint64_t checked=0,capped=0,raw=0,found=0;
 Shape left=0,top=(Shape(1)<<w)-1,chess=0;
 for(int y=0;y<h;y++)for(int x=0;x<w;x++){
  if(!x)left|=Shape(1)<<(w*y);
  if((x+y)%2)chess|=Shape(1)<<(w*y+x);
 }
 Shape right=left<<(w-1),bottom=top<<(w*(h-1));
 for(Shape s=(Shape(1)<<n)-1;s<(Shape(1)<<(w*h));){
  Shape lo=s&-s,carry=s+lo,next=((carry^s)/lo>>2)+carry;
  Shape t=s;s=next;
  if(raw++%lanes!=static_cast<unsigned>(lane))continue;
  if(!(t&left)||!(t&right)||!(t&top)||!(t&bottom))continue;
  if((n&1) && abs(2*__builtin_popcountll(t&chess)-n)!=1)continue;
  bool canonical=true;
  for(int z=1;z<(w==h?8:4);z++)if(transform(t,w,h,z)<t){canonical=false;break;}
  if(!canonical)continue;
  ++checked;
  if(search.tile(t,w,h)){
   ++found;printf("TILING n=%d w=%d h=%d shape=%llu moves",n,w,h,(unsigned long long)t);
   for(auto id:search.path){auto p=search.ps[id];printf(" %d,%d,%d",p.motion,p.x,p.y);}
   puts("");fflush(stdout);
   if(n==11)break;
  }else if(search.timed)++capped;
 }
 printf("done n=%d w=%d h=%d checked=%llu capped=%llu found=%llu\n",n,w,h,(unsigned long long)checked,(unsigned long long)capped,(unsigned long long)found);
}
