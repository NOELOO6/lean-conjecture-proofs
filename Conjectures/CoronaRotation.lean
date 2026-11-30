import Conjectures.CoronaAngles

/-! # The half-turn on four core parameters -/

namespace Conjectures.Corona
open Finset
noncomputable section

lemma half_turn_sum {ι R : Type*} [Fintype ι] [CommRing R]
    (f : ι → ι → R) (hf : ∀ i j, i≠j → f i j+f j i=0) :
    (∑ i, ∑ j, f i j) = ∑ i, f i i := by
  classical
  have hs (s : Finset ι) : (∑ i ∈ s, ∑ j ∈ s, f i j) = ∑ i ∈ s, f i i := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert a s ha ih =>
      simp only [sum_insert ha,sum_add_distrib,ih]
      have he : (∑ j ∈ s, f a j) + ∑ j ∈ s, f j a = 0 := by
        rw [←sum_add_distrib]
        exact sum_eq_zero (fun j hj => hf a j (fun h => ha (h ▸ hj)))
      linear_combination he
  exact hs univ

abbrev Point (n : ℕ) := Fin (n-1) × Fin (n-1)

def core (n k : ℕ) (p q : Point n) := weight n k p.1.val p.2.val q.1.val q.2.val

private lemma single_in_row {n k : ℕ} (hn : 4≤n) (hk1 : 1≤k) (hk : k<n) (y : Fin (n-1)) :
    (∑ x : Fin (n-1), if (k:ℤ)+y.val-x.val=0 ∨ (k:ℤ)+y.val-x.val=n
      then (1:Modulus n) else 0) =
      if y.val=n-1-k then 0 else 1 := by
  classical
  have hy := y.isLt
  by_cases he : y.val=n-1-k
  · rw [if_pos he]
    apply sum_eq_zero
    intro x _
    have := x.isLt
    rw [if_neg (by omega)]
  rw [if_neg he]
  by_cases hs : k+y.val<n-1
  · let u : Fin (n-1) := ⟨k+y.val,hs⟩
    have h (x : Fin (n-1)) : ((k:ℤ)+y.val-x.val=0 ∨ (k:ℤ)+y.val-x.val=n) ↔ x=u := by
      rw [Fin.ext_iff]
      change _ ↔ x.val=k+y.val
      have := x.isLt; omega
    simp_rw [h]
    simp
  · have hz : n≤k+y.val := by omega
    let u : Fin (n-1) := ⟨k+y.val-n,by omega⟩
    have h (x : Fin (n-1)) : ((k:ℤ)+y.val-x.val=0 ∨ (k:ℤ)+y.val-x.val=n) ↔ x=u := by
      rw [Fin.ext_iff]
      change _ ↔ x.val=k+y.val-n
      have := x.isLt; omega
    simp_rw [h]
    simp

theorem sum_fixed {n k : ℕ} (hn : 4≤n) (hk1 : 1≤k) (hk : k<n) :
    (∑ p : Point n, (core n k p p : Modulus n)) = ((n-2 : ℕ) : Modulus n) := by
  classical
  rw [Fintype.sum_prod_type,Finset.sum_comm]
  simp only [core,fixed_cast hn,single_in_row hn hk1 hk]
  let bad : Fin (n-1) := ⟨n-1-k,by omega⟩
  have he (y : Fin (n-1)) : (if y.val=n-1-k then (0:Modulus n) else 1) =
      1 - (if y=bad then 1 else 0) := by
    have hh : y=bad ↔ y.val=n-1-k := Fin.ext_iff
    by_cases hy : y=bad
    · simp [hy,bad]
    · simp [hy,mt hh.mpr hy]
  simp_rw [he]
  rw [sum_sub_distrib]
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul, mul_one,
    Finset.sum_ite_eq',Finset.mem_univ,if_true]
  simp only [show n-2=(n-1)-1 by omega,Nat.cast_sub (by omega : 1≤n-1),
    Nat.cast_sub (by omega : 1≤n),Nat.cast_one]

theorem sum_core {n k : ℕ} (hn : 4≤n) (hk1 : 1≤k) (hk : k<n) :
    Nat.ModEq (2^(n-3)) (∑ p : Point n, ∑ q : Point n, core n k p q) (n-2) := by
  apply (ZMod.natCast_eq_natCast_iff ..).mp
  push_cast
  rw [half_turn_sum (fun p q : Point n => (core n k p q : Modulus n))]
  · exact sum_fixed hn hk1 hk
  · intro p q h
    apply turn_cancel hn hk1 hk p.1.isLt p.2.isLt q.1.isLt q.2.isLt
    by_contra! hh
    exact h (Prod.ext (Fin.ext hh.1) (Fin.ext hh.2))

end
end Conjectures.Corona
