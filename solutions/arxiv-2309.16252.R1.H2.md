# Proof of `arxiv-2309.16252.R1.H2`

## Statement
For any `n : ℕ` and `w : Fin n → commutator (FreeGroup (Fin n))`, letting `R = Set.range (fun i => FreeGroup.of i * (w i).val⁻¹)`:
1. `commutator (PresentedGroup R) = ⊤` (the presented group is perfect).
2. For any group `H` and surjective homomorphism `f : FreeGroup (Fin n) →* H` satisfying `f (FreeGroup.of i) = f (w i).val` for all `i`, there exists a surjective homomorphism `g : PresentedGroup R →* H`.

## Method
1. Since `PresentedGroup.mk R` is a group homomorphism, it sends `commutator (FreeGroup (Fin n))` into `commutator (PresentedGroup R)`. Each relator forces `mk (FreeGroup.of i) = mk (w i).val ∈ commutator (PresentedGroup R)`. By `FreeGroup.induction_on` and surjectivity of `PresentedGroup.mk R`, every element of `PresentedGroup R` lies in its commutator subgroup.
2. Since `f` sends every relator `FreeGroup.of i * (w i).val⁻¹` to `1`, `Subgroup.normalClosure R ≤ f.ker`, so `QuotientGroup.lift` yields a homomorphism `g : PresentedGroup R →* H` satisfying `g (mk R x) = f x`, which is surjective because `f` is surjective.
