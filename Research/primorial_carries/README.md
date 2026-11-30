# Arithmetic derivative and primorial carries in A379240

Antti Karttunen conjectured that two restricted-growth transforms agree. The registered statement compares three invariants of a positive integer: its arithmetic derivative, its greatest common divisor with that derivative, and the difference between the integer and its primorial normalization. A carry replaces a factor of `p^p` by the next prime. [OEIS A379240](https://oeis.org/A379240) · [Registered statement](https://github.com/lefttosolve2/open-math-agents/blob/288c894678c9dbe0ac5e4a4d66ef64be3c14e29f/statements/oeis-a379240.lean)

`RoundTrip.lean` proves that the normalization fixes exactly the positive integers whose prime exponents are all smaller than their corresponding primes. It proves the forward implication of the registered conjecture for every input and identifies the remaining question. For two inputs with the same strictly positive normalization difference, arithmetic derivative and greatest common divisor, must the inputs be equal? Karttunen identified that question in the OEIS entry. The file checks its equivalence to the registered Lean statement.

`DerivativeGcd.lean` restricts any possible counterexample. Write the two inputs as `A*t` and `B*t`, where `t` is their greatest common divisor. Equal derivative-gcd invariants force both `A` and `B` to be squarefree. At every prime where the two original exponents differ, they differ by one and the prime divides the smaller exponent.

Both files use the registered definitions in `OMAStatements/S_oeis_a379240.lean`. They were checked with Lean 4.33.1 and the registry's mathlib revision. In that environment, compile the statement module and place its compiled `OMAStatements` directory on `LEAN_PATH`, then run `lean DerivativeGcd.lean` and `lean RoundTrip.lean`. The axiom checks report `propext`, `Classical.choice` and `Quot.sound`.

The conjecture remains open. The formalizations were produced by NOELOO6's Codex mathematics team. The OEIS entry records Karttunen's correction to an earlier proposed disproof involving a different interpretation of the normalization difference.
