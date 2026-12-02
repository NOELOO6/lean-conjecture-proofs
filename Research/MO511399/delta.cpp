// MO 511399. For (ax+1)(bx+1)=D*h^2 with D squarefree,
// cx+1=D*r^2. Since D,h are units mod x, r=h*u mod x, u^2=1.
#include<bits/stdc++.h>
using namespace std;
using I=long long;
int main(int argc,char **argv){
 int B=atoi(argv[1]),X=atoi(argv[2]);I C=atoll(argv[3]);
 if(B<1||B>1000||X<1||X>30000||C<1||C>1000000000000LL)return 2;
 vector<vector<I>> roots(X+1);
 for(int x=1;x<=X;x++)for(int i=0;i<x;i++)if((i*i-1)%x==0) roots[x].push_back(i);
 vector<I> h(B*X+2,1);
 for(I j=2;j*j<I(h.size());j++)
   for(I k=j*j;k<I(h.size());k+=j*j)h[k]=j;
 vector<pair<I,I>> pts;
 for(I b=2;b<=B;b++)for(I a=1;a<b&&a==1;a++){
   pts.clear();
   for(I x=1;x<=X;x++){
     I y=a*x+1,z=b*x+1,g=gcd(y,z);
     I H=g*h[y/g]*h[z/g],D=y*z/H/H;
     I lim=(C*x+1)/D;
     for(I u:roots[x]){
       I r=(H*u)%x;
       for(;r*r<=lim;r+=x){
         I c=(D*r*r-1)/x;
         if(c>a+b && (c-a-b)%(a*b)==0 && c!=a+b+a*b*x)pts.emplace_back(c,x);
       }
     }
   }
   sort(pts.begin(),pts.end());
   for(size_t i=0,j;i<pts.size();i=j){
     I c=pts[i].first;
     for(j=i+1;j<pts.size()&&pts[j].first==c;j++);
     I t=(c-a-b)/(a*b);
     bool extra=t>0;
     if(j-i!=1)continue;
     cout<<a<<' '<<b<<' '<<c;
     for(size_t q=i;q<j;q++) cout<<' '<<pts[q].second;
     if(extra)cout<<' '<<t;
     cout<<endl;
   }
 }
}
