// MO511399: search for six points. Explores Pell convergents (no claim of exhaustive bounds).
#include<bits/stdc++.h>
#include<gmpxx.h>
using namespace std;using I=long;using J=__int128;using Z=mpz_class;
vector<I> primes;
vector<I> ds(I n,I avoid){
 vector<I> l={1};
 for(auto p:primes){
   if(n==1)break;
   if(p*p>n)p=n;
   if(n%p)continue;
   do n/=p;while(n%p==0);
   if(avoid%p)for(int j=int(l.size())-1;j>=0;j--)l.push_back(p*l[j]);
 }
 if(n>1 && avoid%n)for(int j=int(l.size())-1;j>=0;j--)l.push_back(n*l[j]);
 return l;
}
I root(J D){
 I f=sqrtl((long double)D);
 while(J(f)*f>D)f--;
 while(J(f+1)*(f+1)<=D)f++;
 return f;
}
int main(){
 vector<bool> composite(1000001);
 for(I p=2;p<1000001;p++)if(!composite[p]){
   primes.push_back(p);for(I q=p*p;q<=1000000;q+=p)composite[q]=true;
 }
 const I ms[9]={32,27,25,49,11,13,17,19,23};
 static unsigned long ok[9][50][50];
 for(int k=0;k<9;k++){
  I m=ms[k];
  for(int d=0;d<m;d++){
    vector<bool> squares(m);
    for(I y=0;y<m;y++)squares[d*y*y%m]=true;
    for(int a=0;a<m;a++)for(I x=0;x<m;x++)
     if(squares[(a*x+1)%m])ok[k][a][d]|=1ul<<x;
  }
 }
 I lines=0,miss=0;
 const I bound=10000000000000L;
 for(string l;getline(cin,l);){
   I a,b,c;istringstream in(l);in>>a>>b>>c;
   if(!(0<a && a<b && b<c && b<=1000 && c<=1000000000000L))return 2;
   vector<I> hs=ds(b-a,a),us=ds(c-a,a),vs=ds(c-b,b);
   set<Z> points;
   for(I H:hs)for(I U:us)if(gcd(H,U)==1)for(I V:vs)if(gcd(H*U,V)==1){
     bool allowed=true;
     for(int k=0;k<9;k++){
       I m=ms[k],u=U%m,v=V%m;
       if(!(ok[k][a%m][H*u%m] & ok[k][b%m][H*v%m] & ok[k][c%m][u*v%m])){
         allowed=false;break;
       }
     }
     if(!allowed)continue;
     I A=a*V,B=b*U,N=(b-a)/H;
     auto hit=[&](I g,I r){
       if(r<=0)return;
       Z x=Z(g)*g*r*r*H*U-1;
       if(x<=0 || x%a!=0)return;
       x/=a;
       Z z=(a*x+1)*(b*x+1)*(c*x+1);
       if(mpz_perfect_square_p(z.get_mpz_t()))points.insert(x);
     };
     J D=J(A)*B;
     if(D>N*N){
       I F=root(D),P=0,Q=B,p0=0,p1=1;
       bool high=false;
       while(Q){
         I u=(F+P)/Q;
         J v=J(u)*p1+p0;if(v>bound)break;
         p0=p1;p1=v;
         P=u*Q-P;Q=(D-J(P)*P)/Q;
         if(high && Q>0 && Q<=N && N%Q==0){
           I g=root(N/Q);if(g*g==N/Q)hit(g,p1);
         }
         high=!high;
       }
       continue;
     }
     for(I g=1;g*g<=N;g++)if(N%(g*g)==0){
       I n=N/(g*g);
       for(I t=1;t<=n;t++)if(n%t==0){
         I m=n/t;
         for(I j=1-m;j<=0;j++)if((B*j*j-A*t*t)%m==0){
           I E=t*t*I(D),F=root(E),P=-B*j,Q=B*m;
           bool rat=F*F==E;
           if(rat)P+=F;
           I s0=1,s1=0,r0=j,r1=m;
           while(Q){
             I h=rat?P/Q:(P+F+(Q<0))/Q;
             J nr=J(r1)*h+r0,ns=J(s1)*h+s0;
             if(nr>bound || ns>bound)break;
             r0=r1;r1=nr;s0=s1;s1=ns;
             if(rat){I z=P%Q;P=Q;Q=z;}
             else{P=h*Q-P;Q=(E-P*P)/Q;}
             if(r1>0 && J(B)*r1*r1-J(A)*t*t*s1*s1==n)hit(g,r1);
           }
         }
       }
     }
   }
   Z v;
   while(in>>v)if(!points.count(v)){
     if(++miss<=8)cerr<<"MISS "<<a<<" "<<b<<" "<<c<<" "<<v<<endl;
     points.insert(v);
   }
   if(points.size()>=4){
      cout<<a<<" "<<b<<" "<<c;
      for(auto &x:points)cout<<" "<<x;
      cout<<endl;
   }
   if(points.size()>=6)break;
   if(++lines%20000==0)cerr<<lines<<endl;
 }
 cerr<<"MISS count "<<miss<<endl;
}
