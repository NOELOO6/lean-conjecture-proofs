import Conjectures.PartialMatchingDiagonal

namespace Conjectures.PartialMatchingBinary
open Finset FirstKind ExcedanceTable

lemma raised_lt (n : ℕ) (hn : 0<n) : raised (tail n)<n := by
  have ht : tail n < 2^n.log2 := by
    have h := Nat.lt_log2_self (n:=n)
    have hl := (Nat.le_log2 hn.ne').mp (le_refl n.log2)
    unfold tail
    rw [pow_succ] at h
    omega
  have sizele := Nat.size_le.mpr ht
  have hpow := Nat.pow_le_pow_right (by decide : 0<2) sizele
  have hbound : raised (tail n)<2^(tail n).size := by
    rw [raised_arithmetic]
    by_cases hzero : tail n=0
    · simp [hzero]
    simp only [if_neg hzero]
    let c := 2^(tail n).size-1-tail n
    change tail n+(if c=0 then 0 else 2^c.log2)<2^(tail n).size
    have hl := Nat.lt_size_self (tail n)
    by_cases hc : c=0
    · simpa [hc] using hl
    rw [if_neg hc]
    have hh := (Nat.le_log2 hc).mp (le_refl c.log2)
    have hcTot : c+tail n+1=2^(tail n).size := by dsimp [c]; omega
    omega
  exact lt_of_lt_of_le hbound (hpow.trans ((Nat.le_log2 hn.ne').mp (le_refl n.log2)))

theorem fuel_entry (n j fuel : ℕ) (hn : n<fuel) (hj : 0<j) : TAux fuel n j=P n j := by
  induction fuel generalizing n j with
  | zero => omega
  | succ fuel ih =>
    rw [TAux,if_neg (by omega)]
    by_cases hz : n=0
    · subst n; rw [P]; simp
    rw [if_neg hz,P,dif_neg hz]
    by_cases hc : j=1
    · simp [hc]
    rw [if_neg hc,if_neg hc,exact_tail,exact_fill,exact_gap,exact_weight]
    have h₁ : tail n<fuel := lt_of_lt_of_le (Nat.sub_lt (Nat.pos_of_ne_zero hz) (Nat.two_pow_pos _)) (by omega)
    have h₂ : raised (tail n)<fuel := lt_of_lt_of_le (raised_lt n (by omega)) (by omega)
    rw [ih _ _ h₁ (by omega),ih _ _ h₂ hj]
    ring

theorem original_sum (n : ℕ) :
    ∑ k ∈ range (2^n), ∑ j ∈ Icc 1 (wt k+2), T k j=2*(n+1)*a n := by
  have hblock := FirstKind.block_sum n
  have row_eq (k : ℕ) :
      (∑ j ∈ Icc 1 (wt k+2), (T k j:ℚ)) =
      ∑ j ∈ Icc 1 (BinaryStirling.wt k+2), (FirstKind.entry k j:ℚ) := by
    rw [exact_weight]
    apply Finset.sum_bij' (fun j _ => BinaryStirling.wt k+3-j)
      (fun j _ => BinaryStirling.wt k+3-j)
    · intro j hj; simp only [mem_Icc] at *;omega
    · intro j hj; simp only [mem_Icc] at *;omega
    · intro j hj; simp only [mem_Icc] at *;omega
    · intro j hj; simp only [mem_Icc] at *;omega
    · intro j hj
      obtain ⟨hlo,hhi⟩ := mem_Icc.mp hj
      simp only [T,FirstKind.entry,fuel_entry k j (k+1) (Nat.lt_succ_self _) hlo,
        show BinaryStirling.wt k+3-(BinaryStirling.wt k+3-j)=j by omega]
  have hh : (∑ k ∈ range (2^n), ∑ j ∈ Icc 1 (wt k+2), (T k j:ℚ)) =
      2*((n:ℚ)+1)*(a n:ℚ) := by
    simp_rw [row_eq]
    rw [hblock,identify_diagonal,diagonal_count]
    ring
  exact_mod_cast hh

#print axioms original_sum
end Conjectures.PartialMatchingBinary
