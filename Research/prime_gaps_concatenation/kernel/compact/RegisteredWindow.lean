import Obstruction
import OMAStatements.S_oeis_a083677
import OMAStatements.S_oeis_a083684

/-!
Firoozbakht's conjectures, formalized by @Dugongue and Sudharsan Rajendiran.
The separator reduction builds on @jgx0's work in LeftToSolve PR 119725.
Both conclusions use the types of the original registered declarations.
-/
namespace FiroozCert

def ObstructedWindow : Prop :=
  ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n % 3 ≠ 1 ∧
    ∀ k, 11 ∣ Firoozbakht.primeConcat n k ∧ 11 < Firoozbakht.primeConcat n k

theorem no_separator (h : ObstructedWindow) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n % 3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime := by
  obtain ⟨n, hlo, _, h3, every⟩ := h
  refine ⟨n, by omega, by omega, h3, ?_⟩
  intro k hp
  obtain ⟨hd, hgt⟩ := every k
  have he := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 11) hp).mp hd
  omega

end FiroozCert

namespace OMA.S_oeis_a083677

theorem same_concat (n k : ℕ) : f n k = Firoozbakht.primeConcat n k := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n _ ih =>
    change concat10 (concat10 (f (n+1) k) k) _ = Firoozbakht.append (Firoozbakht.append _ k) _
    rw [ih]
    rfl

theorem refuted_by (bad : ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime) :
    ¬ (∀ n : ℕ, 1 ≤ n → n ≠ 3 → ¬ (n%3=1 ∧ sumFirstPrimes n%3=0) →
      ∃ k : ℕ, k < n * Nat.nth Nat.Prime (n-1) ∧ Nat.Prime (f n k)) := by
  intro claim
  obtain ⟨n,npos,h3,hm,all⟩ := bad
  obtain ⟨k,_,hp⟩ := claim n npos h3 (fun h => hm h.1)
  exact all k ((same_concat n k) ▸ hp)

theorem refuted_in_window (h : FiroozCert.ObstructedWindow) : ¬ (type_of% @OMA.S_oeis_a083677.main) :=
  refuted_by (FiroozCert.no_separator h)

end OMA.S_oeis_a083677
#print axioms OMA.S_oeis_a083677.refuted_in_window

namespace OMA.S_oeis_a083684

theorem cat_eq (x y : ℕ) : cat x y = Firoozbakht.append x y := by
  simp only [cat,len,Firoozbakht.append,Firoozbakht.width_eq_max]

theorem same_concat (n k : ℕ) : fp k n = Firoozbakht.primeConcat n k := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => exact Nat.nth_prime_zero_eq_two.symm
  | more n _ ih =>
    change cat (cat (fp k (n+1)) k) _ = Firoozbakht.append (Firoozbakht.append _ k) _
    rw [ih,cat_eq,cat_eq]

theorem refuted_by (bad : ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime) :
    ¬ (∀ n : ℕ, InSeq n → n=3 ∨ (n%3=1 ∧ 3 ∣ ∑ i ∈ Finset.range n, Nat.nth Nat.Prime i)) := by
  intro claim
  obtain ⟨n,npos,h3,hm,all⟩ := bad
  have inside : InSeq n := ⟨npos,fun k _ hp => all k ((same_concat n k) ▸ hp)⟩
  rcases claim n inside with h | h
  · exact h3 h
  · exact hm h.1

theorem refuted_in_window (h : FiroozCert.ObstructedWindow) : ¬ (type_of% @OMA.S_oeis_a083684.main) :=
  refuted_by (FiroozCert.no_separator h)

end OMA.S_oeis_a083684
#print axioms OMA.S_oeis_a083684.refuted_in_window
