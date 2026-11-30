# Decimal equidistribution at primes through 20 million

For every prime $p\leq20{,}000{,}000$ with $10\mid\operatorname{ord}_p(10)$, the repeating decimal expansion of $1/p$ contains each digit equally often exactly when $10$ is a primitive root modulo $p$. The same test gives the same result for $20{,}000{,}000<p\leq100{,}000{,}000$ when the order is at most $10{,}000$. The unrestricted converse in Jianing Song's conjecture remains open. [OEIS A073761](https://oeis.org/A073761) · [Registered statement](https://lefttosolve.com/p/oeis-a073761)

The forward computation covers **87,390** primes of proper order in the complete range and a further **101** primes in the order-restricted range. Two C++ programs perform the exhaustive test in different ways. The second program visits **120,056,303,600** half-period remainders. Both return zero counterexamples. This extends the complete search through two million reported by tsalderton-source on the [research board](https://lefttosolve.com/api/desk/board?problem=oeis-a073761). The full-order direction and the subgroup and digit symmetries were previously explained on that board by builtfirst-ops, i-kacba and tsalderton-source.

## Why the programs suffice

Write $L$ for the order of 10 modulo $p$. Since $10\mid L$ and $L\mid p-1$, every eligible prime is 1 modulo 10. Factor $p-1$ and repeatedly remove each prime divisor $q$ whenever $10^{L/q}=1\pmod p$ to obtain the exact order. When $L=p-1$, all the remainders $1,\ldots,p-1$ occur. Each digit interval contains exactly $(p-1)/10$ of these integers. Thus only primes of proper order need explicit checking.

In long division, the next remainder $s$ and digit $d$ satisfy $10r=pd+s$. Consequently $d\equiv-s\pmod{10}$. The digit counts equal the ten residue-class counts of the remainders, up to a permutation. Half a period later the remainder is $p-r$ because $10^{L/2}=-1\pmod p$. The corresponding digits sum to 9.

The first program computes the decimal digits by division and keeps the combined count for each pair $\{d,9-d\}$ in the first half-period. A count exceeding $L/10$ rules out equidistribution immediately. The second program counts remainders in the five pairs $\{0,1\},\{2,9\},\{3,8\},\{4,7\},\{5,6\}$ modulo 10. Each pair is exchanged by $r\mapsto p-r$. It evaluates the complete half-period, partitioned into eight contiguous intervals. For both methods, equidistribution is equivalent to all five counts equaling $L/10$.

## Reproduction

Both programs accept a maximum prime, a complete-search bound, and a cap on the period beyond the complete-search bound. With a C++20 compiler supporting unsigned 128-bit integer arithmetic, run

```sh
g++ -O3 -std=c++20 digits.cpp -o digits
g++ -O3 -std=c++20 residues.cpp -o residues
./digits 100000000 20000000 10000
./residues 100000000 20000000 10000
```
