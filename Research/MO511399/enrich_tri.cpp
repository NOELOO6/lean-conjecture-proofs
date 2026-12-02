// @NOELOO6 with Codex. Chord and tangent search. All square claims
// are rechecked on the original cubic using exact integer arithmetic.
#include <gmpxx.h>
#include <iostream>
#include <sstream>
#include <map>
#include <set>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using Z=mpz_class;using Q=mpq_class;
using key=tuple<long,long,long>;
struct Point {Q x,y;};
int main(){
 map<key,set<Z>> rows;
 for(string line;getline(cin,line);){
  istringstream s(line);
  long a,b,c;if(!(s>>a>>b>>c)||a<=0||a>=b||b>=c)return 2;
  auto g=gcd(gcd(a,b),c);auto &pts=rows[{a/g,b/g,c/g}];
  Z v;while(s>>v)pts.insert(v*g);
 }
 int n=0,stats[7]={};
 for(auto &[abc,xs]:rows){
  auto [a,b,c]=abc;
  Z h=Z(a)*b*c,l=Z(a)*b+Z(b)*c+Z(c)*a,j=Z(a)+b+c;
  auto F=[&](const Z &x)->Z{return ((h*x+l)*x+j)*x+1;};
  vector<Point> base={{0,1},{-Q(1)/a,0},{-Q(1)/b,0},{-Q(1)/c,0}};
  for(auto &x:xs){
   Z y=sqrt(F(x));
   if(y*y!=F(x)||x<=0)return 3;
   base.push_back({Q(x),Q(y)});
  }
  set<Q> seen;
  for(auto &p:base)seen.insert(p.x);
  auto layer=base;
  // For x=n/d the existence of a rational ordinate is equivalent to
  // d(an+d)(bn+d)(cn+d) being square. Negative coordinates are also useful.
  long bound=xs.size()>=5?2200:500;
  size_t additional=0;
  for(long d=1;d<=bound;d++)for(long v=-d/a;v<=bound;v++){
    if(!v||gcd(v,d)!=1)continue;
    Z hval=Z(d)*(Z(a)*v+d)*(Z(b)*v+d)*(Z(c)*v+d);
    if(!mpz_perfect_square_p(hval.get_mpz_t()))continue;
    Q x(v,d);
    if(d==1&&v>0)xs.insert(Z(v));
    if(!seen.insert(x).second)continue;
    Q y=Q(Z(sqrt(hval)),Z(d*d));y.canonicalize();
    layer.push_back({x,y});additional++;
  }
  // Also combine pairs of auxiliary points before adding original points.
  auto regular=base;base=layer;
  cerr<<a<<" "<<b<<" "<<c<<" auxiliary "<<additional<<endl;
  for(int depth=2;depth<=(xs.size()>=5?5:4)&&xs.size()<6;++depth){
    vector<Point> next;
    for(const auto &p:layer)for(const auto &q:base)for(int sign:{1,-1}){
     if(!q.y&&sign<0)continue;
     Q k;
     if(p.x==q.x){
       if(p.y+q.y*sign==0)continue;
       k=((3*h*p.x+2*l)*p.x+j)/(2*p.y);
     }else k=(p.y-sign*q.y)/(p.x-q.x);
     Q x=(k*k-l)/h-p.x-q.x;
     if(!seen.insert(x).second)continue;
     Q y=p.y+k*(x-p.x);
     if(x>0&&x.get_den()==1){
        if(y.get_den()!=1||y.get_num()*y.get_num()!=F(x.get_num()))return 4;
        xs.insert(x.get_num());
     }
     next.push_back({move(x),move(y)});
    }
    layer=move(next); if(depth==2)base=regular; if(seen.size()>300000)break;
  }
  if(xs.size()>=4){
   cout<<a<<' '<<b<<' '<<c;for(auto &x:xs)cout<<' '<<x;cout<<endl;
  }
  stats[min(size_t(6),xs.size())]++;
  if(xs.size()>=6)break;
  if(++n%2000==0)cerr<<n<<" of "<<rows.size()<<endl;
 }
 for(int i=3;i<7;i++)cerr<<stats[i]<<" with "<<i<<endl;
}
