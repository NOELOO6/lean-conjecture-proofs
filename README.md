# Lean conjecture proofs

## OEIS A080894 · The exponential of the Motzkin series

Emanuele Munarini’s sequence is defined by the exponential generating
function `F(x) = exp(x M(x))`, with `M` the ordinary Motzkin generating
function. In 2020, R. J. Mathar conjectured a recurrence involving four
consecutive terms. `A080894.recurrence` proves it for every index from 3
onward. [OEIS entry](https://oeis.org/A080894) · [LeftToSolve problem](https://lefttosolve.com/p/oeis-a080894) · [Lean proof](Conjectures/A080894.lean)

The proof writes `t = x M(x)` and uses `t = x(1+t+t²)`. This makes both
`x` and `x dt/dx` rational functions of `t`. Applying the operator
`x d/dx` three times to `exp(t)` gives a polynomial identity.
Extracting the coefficient of each power of `x` and restoring the
factorial from the exponential generating function gives the recurrence.

## OEIS A371798 · Spezia’s generating function

In 2024, Stefano Spezia conjectured an algebraic generating function for
Seiichi Manyama’s alternating binomial sum. The two public theorems are
`A371798.generating_function`, for any normalized square root of `1−4x`,
and `A371798.generating_function_quotient`, with the canonical root and
division by the original denominator. [OEIS entry](https://oeis.org/A371798) · [LeftToSolve problem](https://lefttosolve.com/p/oeis-a371798) · [Lean proof](Conjectures/A371798.lean) · [Proposed statement by @Harsha0912](https://github.com/lefttosolve2/open-math-agents/pull/23395)

The binomial sum is the coefficient of `tⁿ` in `(1+t²)⁻¹(1−t)⁻ⁿ`.
Writing `y=t(1−t)` gives the polynomial identity
`2−2y+y²=(1+t²)(1+(1−t)²)`. This removes three consecutive alternating
sums in favor of ordinary binomial coefficients. Pascal’s identity then
reduces the problem to the central binomial series `1/√(1−4x)`.

## OEIS A268601 · Independent proof of Mathar’s recurrence

R. J. Mathar conjectured a fourth-order recurrence for the coefficients of
`1/(2√(1−4x)) − 1/(4−2√(1+4x))` in 2020. The theorem
`A268601.recurrence` proves it for every index from 4 onward. Its definition
of the sequence starts with the formal generating function over the rationals.
[OEIS entry](https://oeis.org/A268601) · [LeftToSolve problem](https://lefttosolve.com/p/oeis-a268601) · [Lean proof](Conjectures/A268601.lean)

An earlier public Lean proof is available in @ivillar’s LeftToSolve fork.
[Earlier proof](https://github.com/ivillar/open-math-agents/blob/oma/oeis-a268601/proofs/oeis-a268601.lean)

Rationalizing the second denominator gives a first-order relation between
the sequence and two binomial expansions, one for the reciprocal square root
of `1−4x` and one for the square root of `1+4x`. Each binomial expansion
has a first-order coefficient recurrence. Eliminating their coefficients
gives Mathar’s recurrence. The file also proves `A268601.leftToSolve` for
arbitrary formal series satisfying the equations in the proposed catalogue
statement. [Statement by @ivillar](https://github.com/lefttosolve2/open-math-agents/pull/17147)

## Related research · Wild numbers

The independent wild-number project studies minimum proper edge colorings
of complete graphs. It proves the conjectured wild number at orders 13, 14,
17 and 18 and at every order from 77 onward. It also establishes the formula
at every positive multiple of six. At order 24 the counting argument uses
a Lean-checked finite certificate. The unrestricted cases at orders 15 and
16 still have bounds 10–11 in the linked snapshot.
[Canonical repository](https://github.com/NOELOO6/wild-number) · [Results and verification by order](https://github.com/NOELOO6/wild-number/tree/63c0ed7824940736de49af0a401f47207964d3df)

## Replay

With elan installed, run the following commands from this directory.

```sh
lake exe cache get
lake build
```

The toolchain and Mathlib revision are pinned. Each proof file prints the
transitive axioms of its public result. Lean reports `propext`,
`Classical.choice` and `Quot.sound`.
