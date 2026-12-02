# `Erdos78.erdos_78.variants.cohen.R3.H1`

Proves the bridge from the iterated base-3 integer logarithm core `2 ^ (Nat.log 3 (Nat.log 3 n) ^ C)` to the real threshold `⌈2 ^ (Real.log (Real.log n)) ^ C⌉₊` using `1 < Real.log 3` and `3 ^ Nat.log 3 m ≤ m` twice (for `n ≥ 27`) together with monotonicity of `SimpleGraph.CliqueFree`.
