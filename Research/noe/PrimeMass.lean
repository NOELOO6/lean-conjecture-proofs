import UpperForm
import NoeStatement
import Mathlib.NumberTheory.Chebyshev

open Finset Nat Real ArithmeticFunction OMA.S_oeis_a192820
open scoped Chebyshev
namespace NoeDyadic
noncomputable section

def window (x : ℕ) := (Ioc (x/2) x).filter Nat.Prime

theorem window_card (x : ℕ) : (window x).card = halfCount x := by
  have he : window x = Nat.primesLE x \ Nat.primesLE (x/2) := by
    ext p; simp only [window,mem_filter,mem_Ioc,mem_sdiff,Nat.mem_primesLE]; tauto <;> omega
  have sub : Nat.primesLE (x/2) ⊆ Nat.primesLE x := by
    intro p hp; obtain ⟨hl,pr⟩ := Nat.mem_primesLE.mp hp
    exact Nat.mem_primesLE.mpr ⟨hl.trans (Nat.div_le_self _ _),pr⟩
  rw [he,card_sdiff_of_subset sub,Nat.primesLE_card_eq_primeCounting,Nat.primesLE_card_eq_primeCounting,halfCount]

theorem mass_logs {x : ℕ} (ht : 1≤x) :
    mass x ≤ (halfCount x:ℝ)*Real.log x + (ψ (x:ℝ)-θ (x:ℝ)) := by
  let A := Ioc (x/2) x
  have part := Finset.sum_filter_add_sum_filter_not A Nat.Prime (fun d => vonMangoldt d)
  have low : (∑ d ∈ A.filter Nat.Prime, vonMangoldt d) ≤ (halfCount x:ℝ)*Real.log x := by
    rw [← window_card]
    change _ ≤ ((A.filter Nat.Prime).card:ℝ)*Real.log x
    rw [← nsmul_eq_mul,← sum_const]
    apply sum_le_sum; intro d hd; obtain ⟨hm,hp⟩ := mem_filter.mp hd
    rw [vonMangoldt_apply_prime hp]
    exact Real.log_le_log (by exact_mod_cast hp.pos) (by exact_mod_cast (mem_Ioc.mp hm).2)
  have rest : (∑ d ∈ A.filter (fun d => ¬d.Prime), vonMangoldt d) ≤ ψ (x:ℝ)-θ (x:ℝ) := by
    rw [Chebyshev.psi_sub_theta_eq_sum_not_prime,Nat.floor_natCast]
    apply sum_le_sum_of_subset_of_nonneg _ (fun _ _ _ => vonMangoldt_nonneg)
    intro d hd; obtain ⟨hm,np⟩ := mem_filter.mp hd
    obtain ⟨hl,hu⟩ := mem_Ioc.mp hm
    exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨by omega,hu⟩,np⟩
  change (∑ d ∈ A, vonMangoldt d) ≤ _
  rw [← part]; exact add_le_add low rest

theorem logs_mass (x : ℕ) {u : ℝ} (hu : 0 < u) (hl : ∀ p∈window x, u≤p) :
    (halfCount x:ℝ)*Real.log u ≤ mass x := by
  have h : (∑ p ∈ window x, Real.log u) ≤ ∑ p ∈ window x, vonMangoldt p := by
    apply sum_le_sum; intro p hp
    rw [vonMangoldt_apply_prime (mem_filter.mp hp).2]
    exact Real.log_le_log hu (hl p hp)
  rw [sum_const,nsmul_eq_mul,window_card] at h
  exact h.trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => vonMangoldt_nonneg))

theorem log_on_window {x p : ℕ} (hp : p∈window x) : (x:ℝ)/2 ≤ p := by
  have h := (mem_Ioc.mp (mem_filter.mp hp).1).1
  have hh : x ≤ 2*p := by omega
  have hr : (x:ℝ) ≤ 2*p := by exact_mod_cast hh
  linarith

theorem log_on_half {x p : ℕ} (hp : p∈window (x/2)) : (x:ℝ)/4 ≤ p := by
  have h := (mem_Ioc.mp (mem_filter.mp hp).1).1
  have hh : x ≤ 4*p := by omega
  have hr : (x:ℝ) ≤ 4*p := by exact_mod_cast hh
  linarith
end
end NoeDyadic
