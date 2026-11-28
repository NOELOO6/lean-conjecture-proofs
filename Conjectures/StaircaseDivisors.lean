module

public import Conjectures.StaircaseFactors
public import Mathlib.NumberTheory.Divisors

/-! # Signed odd divisor weights

Divisor complementation permutes all divisors of m. On the even
divisors, d ↦ 2(m/d) is another involution. Splitting the first sum
by parity and using the second involution evaluates the signed sum.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Finset

private theorem even_partner {m d : ℕ} (h : d∈m.divisors.filter (fun i => ¬Odd i)) :
    2*(m/d)∈m.divisors.filter (fun i => ¬Odd i) ∧ 2*(m/(2*(m/d)))=d := by
  obtain ⟨hm,ho⟩ := mem_filter.mp h
  obtain ⟨dv,nz⟩ := Nat.mem_divisors.mp hm
  obtain ⟨b,eq⟩ := dv
  have hd : 0<d := Nat.pos_of_dvd_of_pos ⟨b,eq⟩ (by omega)
  have hb : 0<b := by
    by_contra! hh
    have hz : b=0 := by omega
    rw [hz,Nat.mul_zero] at eq
    exact nz eq
  have even : Even d := Nat.even_iff.mpr (by rw [Nat.odd_iff] at ho; omega)
  obtain ⟨a,ha⟩ := even
  have m₁ : m=(2*b)*a := by rw [eq,ha]; ring
  have quot : m/d=b := by rw [eq,Nat.mul_div_cancel_left _ hd]
  rw [quot]
  refine ⟨mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨⟨a,m₁⟩,nz⟩,?_⟩,?_⟩
  · rw [Nat.odd_iff]; omega
  · rw [m₁,Nat.mul_div_cancel_left _ (by omega)]; omega

theorem odd_weight (m : ℕ) :
    (∑ d∈m.divisors.filter Odd, (2*((m/d:ℕ):ℤ)-(d:ℤ)))=∑ d∈m.divisors, (d:ℤ) := by
  let E := m.divisors.filter (fun d => ¬Odd d)
  have ev : (∑ d∈E, 2*((m/d:ℕ):ℤ))=∑ d∈E, (d:ℤ) := by
    apply sum_bij' (fun d _ => 2*(m/d)) (fun d _ => 2*(m/d))
    · exact fun d h => (even_partner h).1
    · exact fun d h => (even_partner h).1
    · exact fun d h => (even_partner h).2
    · exact fun d h => (even_partner h).2
    · intro d _; push_cast; rfl
  have allq := Nat.sum_div_divisors m (fun d => (d:ℤ))
  have q := sum_filter_add_sum_filter_not m.divisors Odd (fun d => ((m/d:ℕ):ℤ))
  have a := sum_filter_add_sum_filter_not m.divisors Odd (fun d => (d:ℤ))
  change (∑ d∈E, 2*((m/d:ℕ):ℤ))=∑ d∈E, (d:ℤ) at ev
  rw [←mul_sum] at ev
  unfold E at ev
  rw [sum_sub_distrib,←mul_sum]
  linarith

theorem factors_by_total (n : ℕ) (F : ℕ×ℕ → ℤ) :
    (∑ p∈oddFactors n, F p)=∑ m∈Icc 1 n, ∑ d∈m.divisors.filter Odd, F (d,m/d) := by
  let prod := fun p : ℕ×ℕ => p.1*p.2
  have hm : ∀ p∈oddFactors n, prod p∈Icc 1 n := by
    rintro ⟨d,b⟩ h
    obtain ⟨o,hb,hn⟩ := mem_factors.mp h
    have hd : 0<d := by have := Nat.odd_iff.mp o; omega
    exact mem_Icc.mpr ⟨Nat.mul_pos hd hb,hn⟩
  rw [←sum_fiberwise_of_maps_to hm]
  apply sum_congr rfl
  intro m h
  obtain ⟨hp,hn⟩ := mem_Icc.mp h
  apply sum_bij' (fun p _ => p.1) (fun d _ => (d,m/d))
  · rintro ⟨d,b⟩ h
    obtain ⟨h,e⟩ := mem_filter.mp h
    obtain ⟨o,_,_⟩ := mem_factors.mp h
    exact mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨⟨b,e.symm⟩,by omega⟩,o⟩
  · intro d h
    obtain ⟨hd,o⟩ := mem_filter.mp h
    have dv := (Nat.mem_divisors.mp hd).1
    have e := Nat.mul_div_cancel' dv
    have hb : 0<m/d := Nat.div_pos (Nat.le_of_dvd hp dv) (Nat.pos_of_dvd_of_pos dv hp)
    exact mem_filter.mpr ⟨mem_factors.mpr ⟨o,hb,e.le.trans hn⟩,e⟩
  · rintro ⟨d,b⟩ h
    obtain ⟨h,e⟩ := mem_filter.mp h
    have o := (mem_factors.mp h).1
    have hd : 0<d := by have := Nat.odd_iff.mp o; omega
    change d*b=m at e
    simp [←e,Nat.mul_div_cancel_left _ hd]
  · intro _ _; rfl
  · rintro ⟨d,b⟩ h
    obtain ⟨h,e⟩ := mem_filter.mp h
    have o := (mem_factors.mp h).1
    have hd : 0<d := by have := Nat.odd_iff.mp o; omega
    change d*b=m at e
    simp [←e,Nat.mul_div_cancel_left _ hd]

end Conjectures.DivisorStaircase
