// Certify all centered sums of the golden rotation using rational enclosing endpoints.
#include <cassert>
#include <iostream>
using Wide=__int128_t;
int main() {
    const Wide D=100000000000000000LL, P=61803398874989484LL;
    assert((2*P+D)*(2*P+D)<5*D*D && (2*P+2+D)*(2*P+2+D)>5*D*D);
    Wide sum=0;
    for(Wide k=1;k<=10000012;++k) {
        Wide l=k*P/D, u=k*(P+1)/D;
        assert(l==u);
        sum+=l;
        Wide base=D*(2*sum+k);
        assert(P*k*(k+1)-base>=-4*D);
        assert((P+1)*k*(k+1)-base<=4*D);
    }
    std::cout<<"Certified centered golden-rotation sums in [-2,2] through 10000012.\n";
}
