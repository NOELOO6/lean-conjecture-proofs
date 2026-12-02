# Six square values of a cubic

[MO 511399](https://mathoverflow.net/questions/511399) asks for distinct positive integers
a, b, c with six or more positive integers x such that (ax+1)(bx+1)(cx+1) is a square.
**Open in this investigation.** The ten Lean theorems certify five values apiece.
No assertion of maximality or priority is made. See the linked question for
Petričević's prior examples and Sadowski's infinite family.

## Reproduction

Run `python3 cubic_trials.py <controls.txt >CubicTrials.lean` in this directory.
From a Mathlib environment on Lean 4.33.1, run `lake env lean` on
`CubicTrials.lean`. The ten axiom reports appear in `cubiccheck.txt`.
The certificates check the explicit square roots independently of the search.

[Seed generation](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46986429974)
and [larger search](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46987211168)
produced the controls. Nine admit the extra integer t=(c−a−b)/(ab),
which works because ct+1=(at+1)(bt+1).

## Continued fractions

The scripts cf_tri.py and lattice_tri.py use Python and SymPy.
Run `python3 lattice_tri.py 30 <controls.txt` to test recovery from
the triples. The program prints MISS to stderr for any supplied point
that it fails to recover. The argument bounds a convergent coordinate
by a power of ten. The program includes supplied points in its output.

At any solution the squarefree parts of the three factors are HU, HV and UV
for pairwise coprime squarefree H, U, V. Each prime dividing two factors
divides the difference of their coefficients. Thus enumerate H dividing b−a,
U dividing c−a and V dividing c−b. Write ax+1=HU r² and bx+1=HV s².
Eliminating x gives B r²−A s²=N with B=bU, A=aV and N=(b−a)/H.

For AB>N², r/s in lowest terms is a continued-fraction convergent to
√(A/B) by Legendre's criterion. For the other cases, remove g=gcd(r,s),
set n=N/g², t=gcd(s/g,n), m=n/t and v=s/(gt). Then v is coprime to m.
Write r/g=mw+jv, choosing 1−m≤j≤0. It suffices to try residues with
Bj²≡At² modulo m. The fraction w/v is reduced and exceeds
(t√(A/B)−j)/m by less than 1/(2√(AB)v²), again giving a convergent.
This guides the search. The Lean file certifies the witnesses only.
