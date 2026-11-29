module

public import Conjectures.FloorQuotientLimits
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

/-! # Reindexing the divisors in A356459 -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Finset Filter Topology

def weightedSum (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Icc 1 n, ∑ d ∈ k.divisors, d * (n.factorial / (k / d).factorial)

theorem hyperbola {R : Type*} [AddCommMonoid R] (n : ℕ) (F : ℕ → ℕ → R) :
    (∑ m∈Icc 1 n,∑ d∈m.divisors,F (m/d) d)=∑ j∈Icc 1 n,∑ d∈Icc 1 (n/j),F j d := by
  rw [sum_sigma' (Icc 1 n) Nat.divisors, sum_sigma' (Icc 1 n) (fun j => Icc 1 (n/j))]
  refine sum_bij' (fun p _ => ⟨p.1/p.2,p.2⟩) (fun p _ => ⟨p.1*p.2,p.2⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨m,d⟩ h
    simp only [mem_sigma,mem_Icc,Nat.mem_divisors] at h ⊢
    obtain ⟨⟨hm,hmn⟩,dv,_⟩:=h
    have dp:=Nat.pos_of_dvd_of_pos dv hm
    have qpos:=Nat.div_pos (Nat.le_of_dvd hm dv) dp
    exact ⟨⟨qpos,(Nat.div_le_self ..).trans hmn⟩,dp,
      (Nat.le_div_iff_mul_le qpos).mpr (by rw [Nat.mul_div_cancel' dv];exact hmn)⟩
  · rintro ⟨j,d⟩ h
    simp only [mem_sigma,mem_Icc,Nat.mem_divisors] at h ⊢
    obtain ⟨⟨hj,_⟩,hd,hdl⟩:=h
    have hp : 0 < j*d := Nat.mul_pos hj hd
    exact ⟨⟨hp,by rw [mul_comm];exact (Nat.le_div_iff_mul_le hj).mp hdl⟩,dvd_mul_left _ _,hp.ne'⟩
  · rintro ⟨m,d⟩ h
    have dv:=(Nat.mem_divisors.mp (mem_sigma.mp h).2).1
    dsimp only
    rw [Nat.div_mul_cancel dv]
  · rintro ⟨j,d⟩ h
    have dp:=(mem_Icc.mp (mem_sigma.mp h).2).1
    dsimp only
    rw [Nat.mul_div_cancel _ dp]
  · intro p _;rfl

theorem weighted_expand (n : ℕ) : (weightedSum n:ℝ)=(n.factorial:ℝ)*
    ∑ j∈Icc 1 n, ∑ d∈Icc 1 (n/j), (d:ℝ)/(j.factorial:ℝ) := by
  rw [← hyperbola]
  simp only [weightedSum,Nat.cast_sum,Nat.cast_mul,mul_sum]
  refine sum_congr rfl (fun k hk => sum_congr rfl (fun d hd => ?_))
  have hle : k/d ≤ n := (Nat.div_le_self ..).trans (mem_Icc.mp hk).2
  rw [Nat.cast_div (Nat.factorial_dvd_factorial hle) (by positivity)]
  ring

theorem triangular_Icc (b : ℕ) : (∑ d∈Icc 1 b,(d:ℝ))=(b:ℝ)*(b+1)/2 := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [sum_Icc_succ_top (by omega),ih]
    push_cast
    ring

noncomputable def weightedTerm (n i : ℕ) : ℝ :=
  flRatio n (i+1)*(flRatio n (i+1)+(n:ℝ)⁻¹)/(2*((i+1).factorial:ℝ))

noncomputable def weightedLimit (i : ℕ) : ℝ :=
  1/(2*(i+1:ℝ)^2*((i+1).factorial:ℝ))

theorem weighted_term_limit (i : ℕ) :
    Tendsto (fun n => weightedTerm n i) atTop (𝓝 (weightedLimit i)) := by
  have term:=flRatio_limit (i+1) (by omega)
  have inv : Tendsto (fun n : ℕ => (n:ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  have res:=(term.mul (term.add inv)).div_const (2*((i+1).factorial:ℝ))
  unfold weightedTerm weightedLimit
  convert res using 2 <;> push_cast <;> field_simp <;> ring

end Conjectures.FactorialAverages
