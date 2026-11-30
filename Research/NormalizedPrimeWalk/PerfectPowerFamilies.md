# Two families of perfect powers for A364297

Let $a$ and $b$ denote the two registered normalized prime walks. If the set bits of $x>0$ form one contiguous run, or if $x$ has at most two set bits, then for every $k>1$,
$$ a(x^k)\ne b(x^k). $$
Both conclusions hold for composite bases as well as primes. The first family is $x=2^j(2^s-1)$, $s\ge1$. The second is $x=2^j(2^s+1)$, $s\ge0$. [Kernel-checked Lean proof](Families.lean) · [Registered statement](https://github.com/lefttosolve2/open-math-agents/pull/73919)

The normalized walk preserves the prime multiplicities up to shifting prime indices. Hence a normalized equality would force $x^k$ into the binary language $S_k$ starting at $2^{k-1}$ and closed under $m\mapsto 2m+1$ and $m\mapsto 2^k m$. The binary family obstructions established for A163511 therefore apply to this separate walk. The same implication transfers the effective all-exponent finite census and the upper bound on the density of bases. [Multiplicity bridge](Powers.lean) · [Mathematical proof for the binary language](https://github.com/NOELOO6/lean-conjecture-proofs/blob/4c10f1fc1724e3810a66201c2245e795d29b006d/Research/BinaryPowers/BaseFamilies.md)

The same conclusion holds whenever the binary set-bit positions of $x$ form any finite arithmetic progression: $x=2^j\sum_{i=0}^{m-1}2^{si}$. Both the number of set bits and their spacing are arbitrary. The proof applies the necessary binary language to the top and bottom set-bit gaps. [Normalized-walk Lean theorem](Repunits.lean) · [Binary proof and generalization](https://github.com/NOELOO6/lean-conjecture-proofs/pull/33)
