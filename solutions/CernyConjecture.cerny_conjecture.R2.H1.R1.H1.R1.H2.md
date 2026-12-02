# Proof of `CernyConjecture.cerny_conjecture.R2.H1.R1.H1.R1.H2`

## Statement
For a finite DFA `M : DFA α σ` in which every state `q : σ` has in-degree `|α|` (i.e. `Nat.card {t : σ × α // M.step t.1 t.2 = q} = Fintype.card α`), for every `m : ℕ` and `S : Set σ`,
`∑ v : Fin m → α, Nat.card {q : σ // M.evalFrom q (List.ofFn v) ∈ S} = Fintype.card α ^ m * Nat.card S`.

## Method
1. **One-step double counting:** For any `T : Set σ`, counting pairs `(q, a) : σ × α` with `M.step q a ∈ T` first by `a : α` and second by the image state `q' ∈ T` gives `∑ a : α, Nat.card {q // M.step q a ∈ T} = Fintype.card α * Nat.card T`.
2. **Induction on `m`:** The base case `m = 0` is immediate since `Fin 0 → α` is a singleton and `M.evalFrom q [] = q`. For `m + 1`, split `v : Fin (m + 1) → α` into `(a, w) : α × (Fin m → α)` via `Fin.cons`, apply the one-step identity to `T_w = {q' | M.evalFrom q' (List.ofFn w) ∈ S}`, factor out `Fintype.card α`, and apply the induction hypothesis.
