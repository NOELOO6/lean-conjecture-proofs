// Search A246915 in a sparse family k=u*p, k+sigma(k)=w*r for prime p,r.
// Then sigma(k+sigma(k)) = (A*k+B)/C. Match a second line at k+1.
#include <bits/stdc++.h>
using namespace std;
using I=long long; using J=__int128_t;
struct L {double a; int u,w;};
int main(int argc,char**argv) {
 int n=atoi(argv[1]); I lo=atoll(argv[2]);
 vector<I>s(n+1);
 for(int i=1;i<=n;i++) for(int j=i;j<=n;j+=i)s[j]+=i;
 vector<L> lines[2]; double ma=0,mb=0;
 for(I w=1;w<=n;w++) {
  if(s[w]%6==0) continue;
  for(I u=2-w%2;u<=n;u+=2){
   // (u+sigma(u))*p+sigma(u) = w*r; both large primes are odd.
   I g=gcd(u+s[u],2*w);
   if ((w-s[u])%g)continue;
   double a=double((u+s[u])*s[w])/(u*w),b=double((s[u]+w)*s[w])/w;
   ma=max(ma,a);mb=max(mb,b);
   lines[w%2].push_back({a,int(u),int(w)});
  }
 }
 for(auto &v:lines)sort(v.begin(),v.end(),[](L x,L y){return x.a<y.a;});
 double eps=(ma+mb)/lo+1.e-11;
 cerr<<lines[0].size()<<" "<<lines[1].size()<<" "<<eps<<endl;
 size_t j=0; I count=0,ids=0;
 for(auto x:lines[0]){
  I u=x.u,w=x.w,C=u*w,A=(u+s[u])*s[w],B=(s[u]+w)*s[w]*u;
  auto &l=lines[1];
  while(j<l.size() && l[j].a<x.a-eps)j++;
  for(size_t i=j;i<l.size() && l[i].a<x.a+eps;i++) {
   I v=l[i].u,z=l[i].w;
   if(s[w]%3==0 || s[z]%3==0) if((s[w]&s[z]&1)==0)continue;
   I F=v*z,D=(v+s[v])*s[z],E=(s[v]+z)*s[z]*v;
   J den=J(A)*F-J(D)*C, h=J(E)*C-J(B)*F;
   for(int d:{-1,1}){
    J num=h+d*J(D)*C;
    if(!den){
     if(!num && gcd(u,v)==1){cout<<"ID "<<u<<" "<<w<<" "<<v<<" "<<z<<" "<<d<<endl;ids++;}
     continue;
    }
    if((den<0? num>den*lo:num<den*lo) || num%(den*u))continue;
    J k=num/den;
    if((k+d)%v || k>1000000000000000000LL)continue;
    I p=k/u,q=(k+d)/v;
    J y=J(u+s[u])*p+s[u],t=J(v+s[v])*q+s[v];
    if(y%w||t%z || (y/w+1)*s[w]%12==0)continue;
    cout<<I(min(k,k+d))<<" "<<p<<" "<<q<<" "<<I(y/w)<<" "<<I(t/z)<<endl;count++;
   }
  }
 }
 cerr<<"candidates "<<count<<", identities "<<ids<<endl;
}
