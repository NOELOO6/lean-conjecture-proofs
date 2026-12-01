# Prime-count parity from divisor sums

For an integer `x ≥ 4`, define `H(q) = ∑_{a=1}^{⌊√q⌋} ⌊q/a⌋`. The number of prime powers up to `x` has the same parity as the sum of `H(⌊x/d²⌋)` over squarefree `d ≤ √x`. Subtracting the higher prime powers gives the parity of the prime count. This uses the divisor-sum method from Section 2 of D.H.J. Polymath’s [Deterministic methods to find primes](https://terrytao.wordpress.com/wp-content/uploads/2011/02/polymath.pdf).

Lean checks the general identity, the contribution from higher powers, the squarefree masks, and a packed binary division routine. The end-to-end example proves that the number of primes below 100,000 is even. For the larger boundary, the replay checks the first 1,572,864 floor divisions for `x = 10^15 − 1`, the complete contribution for `d = 241`, and three further groups of quotient intervals. The native calculation predicts an odd number of primes between `10^14` and `10^15`. The certificate in this directory establishes the example and the listed large subcalculations.

From the root of the pinned Lean project run `lake env python3 Research/prime_gaps_concatenation/counts/prime-parity/replay.py`. The replay reconstructs the candidate groups, checks the source hashes, and compiles the complete Lean dependency chain.
