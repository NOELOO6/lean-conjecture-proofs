// MO511399. Any squarefree part of ax+1 must divide (b-a)(c-a).
// Test the remaining square by residue sieves followed by exact GMP.
#include<bits/stdc++.h>
#include<gmpxx.h>
using namespace std;
using I=long;
using Z=mpz_class;
int main(int argc,char**argv){
 I lim=atol(argv[1]);
 vector<I> mods={15015,12673,33263,10403,1763,2491,3599};
 for(string line;getline(cin,line);){
  istringstream s(line);I a,b,c;s>>a>>b>>c;
  if(a<=0||b<=a||c<=b||lim>LONG_MAX/a-1||b>LONG_MAX/c)return 2;
  set<Z> xs;Z v;while(s>>v)xs.insert(v);
  vector<I> ds={1};I f=(b-a)*(c-a);
  for(I p=2;f>1;p++){
   if(p>f/p)p=f;
   if(f%p)continue;
   do f/=p;while(f%p==0);
   if(a%p)for(int j=int(ds.size())-1;j>=0;j--)ds.push_back(p*ds[j]);
  }
  vector<vector<bool>> ok;
  for(I m:mods){
   vector<bool> sq(m),w(m);
   for(I i=0;i<m;i++)sq[(i*i)%m]=true;
   for(I i=0;i<m;i++)w[i]=sq[((a%m*i+1)%m*((b%m*i+1)%m)*((c%m*i+1)%m))%m];
   ok.push_back(w);
  }
  I ymax=a*lim+1;
  for(I d:ds){
   I upper=sqrt((long double)(ymax/d));while((upper+1)*(upper+1)<=ymax/d)upper++;
   while(upper*upper>ymax/d)upper--;
   for(I h=1;h<=a;h++){
    if((d%a*h*h)%a!=1%a)continue;
    for(I r=h;r<=upper;r+=a){
     I x=(d*r*r-1)/a;
     if(!x || !ok[0][x%15015])continue;
     int j=1;while(j<int(mods.size())&&ok[j][x%mods[j]])j++;
     if(j<int(mods.size()))continue;
     Z t=Z(d)*(Z(b)*x+1)*(Z(c)*x+1);
     if(mpz_perfect_square_p(t.get_mpz_t()))xs.insert(Z(x));
    }
   }
  }
  cout<<a<<' '<<b<<' '<<c;
  for(auto &u:xs)cout<<' '<<u;
  cout<<endl;
  if(xs.size()>=6)return 0;
 }
}
