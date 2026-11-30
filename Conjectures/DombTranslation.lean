import Conjectures.HankelConclusion
import Conjectures.DombIdentity
import Mathlib.Data.Nat.Choose.Vandermonde

namespace HankelPrime
open Finset

private def atom (n k i : ℕ) :=
  if i ≤ 3*k then n.choose i*k.choose (3*k-i) else 0

private theorem sum_atom (n k : ℕ) : ∑ i ∈ range (n+1), atom n k i=(n+k).choose (3*k) := by
  have vand : ∑ i ∈ range (3*k+1),atom n k i=(n+k).choose (3*k) := by
    rw [Nat.add_choose_eq,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    apply sum_congr rfl
    intro i hi
    simp [atom,mem_range_succ_iff.mp hi]
  rw [← vand]
  by_cases small : n≤3*k
  · apply sum_subset (range_mono (by omega))
    intro i _ hi
    have lt : n < i := by simpa [mem_range] using hi
    simp [atom,Nat.choose_eq_zero_of_lt lt]
  · symm
    apply sum_subset (range_mono (by omega))
    intro i _ hi
    have lt : 3*k < i := by simpa [mem_range] using hi
    simp [atom,show ¬i ≤ 3*k by omega]

private theorem factor_term (n k i : ℕ) (hi : i ≤ n) (hk : 2*k≤n) :
    n.choose i*4^(n-i)*rogersTerm i k=
      (4^(n-2*k)*((2*k).choose k^2*(3*k).choose k))*atom n k i := by
  by_cases a : 2*k ≤ i
  · by_cases b : i ≤ 3*k
    · simp only [rogersTerm,if_pos (And.intro a b),atom,if_pos b]
      have sym : k.choose (3*k-i)=k.choose (i-2*k) := by
        rw [show 3*k-i=k-(i-2*k) by omega,Nat.choose_symm (by omega)]
      rw [sym,show n-2*k=(n-i)+(i-2*k) by omega,pow_add]
      ring
    · simp [rogersTerm,atom,b]
  · have b : i ≤ 3*k := by omega
    simp [rogersTerm,atom,a,b,Nat.choose_eq_zero_of_lt (show k < 3*k-i by omega)]

theorem sum_centered (n : ℕ) : (∑ i ∈ range (n+1), n.choose i*4^(n-i)*centeredDomb i) =
    ∑ k ∈ range (n/2+1),4^(n-2*k)*((2*k).choose k^2*(3*k).choose k)*((n+k).choose (3*k)) := by
  have pad (i : ℕ) (hi : i ≤ n) : centeredDomb i=∑ k ∈ range (n/2+1),rogersTerm i k := by
    apply sum_subset (range_mono (by omega))
    intro k _ hk
    simp only [mem_range] at hk
    simp [rogersTerm,show ¬2*k ≤ i by omega]
  calc
    _ = ∑ i ∈ range (n+1), ∑ k ∈ range (n/2+1), n.choose i*4^(n-i)*rogersTerm i k := by
      apply sum_congr rfl
      intro i hi
      rw [pad i (mem_range_succ_iff.mp hi),mul_sum]
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro k hk
      have fits : 2*k≤n := by have := mem_range.mp hk;omega
      rw [← sum_atom n k,mul_sum]
      exact sum_congr rfl fun i hi => factor_term n k i (mem_range_succ_iff.mp hi) fits

theorem original_translation (n : ℕ) : DombTelescoping.domb n=
    ∑ i ∈ range (n+1),(n.choose i:ℤ)*4^(n-i)*(centeredDomb i:ℤ) := by
  rw [DombTelescoping.sun_identity]
  exact_mod_cast (sum_centered n).symm

theorem domb_inert {p : ℕ} (hp : p.Prime) (hi : p%3=2) :
    (p:ℤ)^2 ∣ (hankel DombTelescoping.domb p).det := by
  by_cases h : 5≤p
  · exact inert_from_rogers _ original_translation hp hi h
  · have eq : p=2 := by have := hp.two_le;omega
    subst p
    rw [Matrix.det_fin_two]
    norm_num [hankel,DombTelescoping.domb,Finset.sum_range_succ,Nat.choose]

#print axioms domb_inert
end HankelPrime
