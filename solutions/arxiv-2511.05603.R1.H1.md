# Proof of `arxiv-2511.05603.R1.H1`

## Summary
Proves that for every integer $n$ with $1 \le n \le 100$, the open interval $(n^2, (n+1)^2)$ contains at least two prime numbers.

## Proof Idea
We provide an explicit witness table of 100 pairs $(p_n, q_n)$ of primes in $(n^2, (n+1)^2)$ for $1 \le n \le 100$. A structurally recursive Boolean trial-division checker `isPrimeB` is proved sound for all $m < 10201 = 101^2$ via `Nat.minFac_sq_le_self`, and a single kernel decision (`decide +kernel`) verifies $n^2 < p_n < q_n < (n+1)^2$ and primality of both witnesses for all 100 indices.
