# Proof of `Erdos101.erdos_101.R3.H2.R10.H2.R1.H3.R1.H1`

## Statement
For any finite family `F` of 4-element sets `row e : Finset P`, there exists a 4-coloring `color : P → Fin 4` and a subfamily `G ⊆ F` with `F.card ≤ 16 * G.card` such that every `e ∈ G` is rainbow (each color `i : Fin 4` occurs on exactly one element of `row e`).

## Method
Let `U = F.biUnion row` and consider the uniform finite space of all 4-colorings `c : ↥U → Fin 4` (extended by `0` outside `U`). For each `e ∈ F`:
1. Splitting `↥U → Fin 4` along `row e ⊆ U` into `(↥(row e) → Fin 4) × ({u : ↥U // u.1 ∉ row e} → Fin 4)` shows `Fintype.card (↥U → Fin 4) = 256 * K`.
2. Since `(row e).card = 4`, composing permutations `Equiv.Perm (Fin 4)` with an equivalence `↥(row e) ≃ Fin 4` produces `4! = 24` bijective colorings of `row e`, each yielding a rainbow coloring of `row e` for all `K` choices outside `row e`.
3. Thus at least `24 * K` colorings make `row e` rainbow, and `256 * K ≤ 16 * (24 * K) = 384 * K`.
4. Summing over `e ∈ F` and swapping the finite double sum gives `F.card * Fintype.card (↥U → Fin 4) ≤ ∑ c, 16 * (G c).card`, so some `c : ↥U → Fin 4` satisfies `F.card ≤ 16 * (G c).card`.

## Verification
Verified locally via `upstream-lts/tools/check.sh` with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).
