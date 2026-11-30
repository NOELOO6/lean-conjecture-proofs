#ifndef BINARY_POWERS_INTEGER_LOG_HPP
#define BINARY_POWERS_INTEGER_LOG_HPP

// Bound D log(c/d) using y=(c-d)/(c+d) and log(c/d)=2 atanh(y).
// Here 1<=c/d<=2, hence 0<=y<=1/3. Integer division is directed outward.
struct IntegerLogBounds {
    mpz_class D=mpz_class(1)<<PREC, twoLo,twoHi;
    IntegerLogBounds() { logarithm(2,1,twoLo,twoHi); }
    void logarithm(unsigned long c,unsigned long d,mpz_class& low,mpz_class& high) {
        assert(d<=c && c<=2*d);
        unsigned long a=c-d,b=c+d,aa=a*a,bb=b*b;
        mpz_class powerLow=D*a/b,powerHigh=(D*a+b-1)/b;
        low=0; high=0;
        for (unsigned long j=0;j<80;++j) {
            unsigned long l=2*j+1;
            low+=powerLow/l;
            high+=(powerHigh+l-1)/l;
            powerLow=powerLow*aa/bb;
            powerHigh=(powerHigh*aa+bb-1)/bb;
        }
        // 2*sum_{j>=80} y^(2j+1)/(2j+1) <= (9/4)*3^-161 < 2^-192.
        low*=2; high=2*high+1;
    }
    void sandwich(unsigned long n,mpz_class& lo,mpz_class& hi) {
        const unsigned long a=std::bit_width(n)-1;
        mpz_class l,h;
        logarithm(n,1UL<<a,l,h);
        lo=D*a+D*l/twoHi;
        hi=D*a+(D*h+twoLo-1)/twoLo;
    }
};
#endif
