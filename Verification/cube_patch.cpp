#define main cube_first_main
#include "cube_holes.cpp"
#undef main
bool patch(int n,const Pairs&pairs,std::ostream&out){
 N kmax=root(base(n+1)-1)+1,kmin=root(base(n)-1)+1;
 for(int q=3;q<=35;q++){
  int m=n+q;
  for(N k=kmax;k>=kmin;k--){
   N total=base(m)-cb(k);if(total<=0 || total>base(m)-base(m-q))continue;
   int mu=root(total/q),l=std::max(1,mu-std::max(n/4,10)),h=m;
   for(int iter=0;iter<(q<=8?180000:30000)+22*n;iter++){
    int x[40],xx=0,yy=0;N rest=total;bool ok=true;
    for(int j=0;j<q-2;j++){x[j]=l+(int)(random_word()%(h-l+1));for(int t=0;t<j;t++)if(x[t]==x[j])ok=false;rest-=(N)cb(x[j]);}
    if(!ok)continue;
    std::array<int,8> empty{};if(!pairs.pair(rest,m,empty,0,xx,yy))continue;
    if(std::find(x,x+q-2,xx)!=x+q-2||std::find(x,x+q-2,yy)!=x+q-2)continue;
    x[q-2]=xx;x[q-1]=yy;std::sort(x,x+q);out<<n<<' '<<k<<' '<<m;for(int j=0;j<q;j++)out<<' '<<x[j];out<<'\n';return true;
   }
  }
 }
 return false;
}
int main(int argc,char**argv){std::ifstream in(argv[1]);std::ofstream out(argv[2]),miss(argv[3]);int n;while(in>>n){int low=std::max({1,n-2400,n/5});Pairs pairs(low,n+40);if(!patch(n,pairs,out)){miss<<n<<std::endl;}out.flush();}return 0;}
