#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <utility>
#include <set>
using Point=std::pair<int,int>;
using Shape=std::vector<Point>;
using Mask=std::array<uint64_t,7>;
Mask operator&(Mask a,const Mask& b){for(int i=0;i<7;i++)a[i]&=b[i];return a;}
Mask operator^(Mask a,const Mask& b){for(int i=0;i<7;i++)a[i]^=b[i];return a;}
void setbit(Mask& m,int n){m[n/64]|=1ull<<(n%64);}
bool bit(const Mask& m,int n){return (m[n/64]>>(n%64))&1;}
Point rot(Point p){return {-p.second,p.first};}
struct Move{int motion,x,y;Mask cover;};
struct Solver{
 int n,sym,w,h,norb=0,limit;
 std::vector<std::vector<int>> by;
 std::vector<int> orb,chosen;
 std::vector<Move> moves;
 Mask board{};
 long long nodes=0;
 Solver(int n_,int s,int w_,int h_,int lim):n(n_),sym(s),w(w_),h(h_),limit(lim),orb(n*n,-1){
  for(int z=0;z<n*n;z++)if(orb[z]<0){
   int x=z%n,y=z/n;
   for(int j=0;j<sym;j++){
    orb[x+n*y]=norb;
    int a=n-1-y,b=x; x=a;y=b;
    if(sym==2){a=n-1-y;b=x;x=a;y=b;}
   }
   setbit(board,norb++);
  }
  by.resize(norb);
 }
 bool dfs(Mask remaining){
  if(remaining==Mask{})return true;
  if(++nodes>limit)return false;
  int pick=-1,count=100000;
  for(int u=0;u<norb;u++)if(bit(remaining,u)){
   int c=0;
   for(int j:by[u])if((moves[j].cover&remaining)==moves[j].cover&&++c>=count)break;
   if(!c)return false;
   if(c<count){pick=u;count=c;}
  }
  for(int j:by[pick])if((moves[j].cover&remaining)==moves[j].cover){
   chosen.push_back(j);if(dfs(remaining^moves[j].cover))return true;
   chosen.pop_back();if(nodes>limit)return false;
  }
  return false;
 }
 bool solve(Shape pts){
  moves.clear();chosen.clear();for(auto& x:by)x.clear();nodes=0;
  Mask central{};int mid=n/2;
  for(auto [a,b]:pts)setbit(central,orb[mid+a+(mid+b)*n]);
  Mask rem=board^central;
  // Each placement represents its orbit under a rotation of the whole board.
  std::set<Shape> seen;
  for(int g=0;g<8;g++){
   Shape orient;int wx=(g&4)?h:w,hy=(g&4)?w:h;
   for(auto [a,b]:pts){if(g&4)std::swap(a,b);orient.push_back({g&1?-a:a,g&2?-b:b});}
   std::sort(orient.begin(),orient.end());if(!seen.insert(orient).second)continue;
   for(int y=hy;y+hy<n;y++)for(int x=wx;x+wx<n;x++){
    int c=x+n*y,other=n*n-1-c;
    if(c>=other)continue;
    if(sym==4){int r=n-1-y+x*n;if(c>r||c>n*n-1-r)continue;}
    Mask cov{};bool ok=true;
    for(auto [a,b]:orient){
     int u=orb[x+a+(y+b)*n];if(!bit(rem,u)||bit(cov,u)){ok=false;break;}setbit(cov,u);
    }
    if(!ok)continue;
    int id=moves.size();moves.push_back({g,x,y,cov});
    for(auto [a,b]:orient)by[orb[x+a+(y+b)*n]].push_back(id);
   }
  }
  return dfs(rem);
 }
};
int main(int argc,char**argv){
 if(argc<6)return 2;
 int n=atoi(argv[1]),s=atoi(argv[2]),w=atoi(argv[3]),h=atoi(argv[4]),cap=atoi(argv[5]);
 int lane=argc>6?atoi(argv[6]):0,lanes=argc>7?atoi(argv[7]):1;
 if(n%2==0||n*n/s+1>448||w>(n-1)/2||h>w||h<1||((n-1)%s)||(s==4&&w!=h))return 2;
 Solver sol(n,s,w,h,cap);
 std::vector<Shape> orbits;std::set<Point> occupied;
 for(int y=-h;y<=h;y++)for(int x=-w;x<=w;x++){
  if((x==0&&y==0)||occupied.count({x,y}))continue;
  Shape sh;Point p{x,y};for(int i=0;i<s;i++){sh.push_back(p);occupied.insert(p);p=rot(p);if(s==2)p=rot(p);}
  orbits.push_back(sh);
 }
 // Any tiling covering the top-left board corner has a corner in the pattern's box.
 Shape active{{0,0}};active.insert(active.end(),orbits[0].begin(),orbits[0].end());
 int needed=(n-1)/s-1;uint64_t total=0,checked=0,capped=0;
 auto gen=[&](auto& self,int pos,int left)->bool{
  if(left==0){
   if(total++%lanes!=static_cast<unsigned>(lane))return false;
   int bal=0;for(auto [x,y]:active)bal+=((x+y)%2)?1:-1;
   if(abs(bal)!=1)return false;
   ++checked;
   if(sol.solve(active)){
    std::cout<<"WITNESS "<<n<<" sym "<<s<<" shape";
    for(auto [x,y]:active)std::cout<<" "<<x<<","<<y;
    std::cout<<" moves";for(int j:sol.chosen){auto m=sol.moves[j];std::cout<<" "<<m.motion<<","<<m.x<<","<<m.y;}
    std::cout<<std::endl;return true;
   }
   if(sol.nodes>cap)++capped;
   return false;
  }
  for(int j=pos;j+left<=(int)orbits.size();j++){
   active.insert(active.end(),orbits[j].begin(),orbits[j].end());
   if(self(self,j+1,left-1))return true;
   active.resize(active.size()-s);
  }
  return false;
 };
 gen(gen,1,needed);std::cout<<"finished "<<n<<" "<<s<<" "<<w<<" "<<h<<" cases "<<checked<<" cutoffs "<<capped<<std::endl;
}
