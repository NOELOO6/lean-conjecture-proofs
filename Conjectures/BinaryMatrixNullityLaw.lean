module

public import Conjectures.BinaryGeneralLinearMass

/-! # Finite law of the stable nullity -/
@[expose] public section
namespace Conjectures.BinaryNullity
open Finset Module
noncomputable section

def coefficient (k : ℕ) : ℝ := nilCount k/(gl k:ℝ)

theorem scaled_count (n k : ℕ) (hk : k≤n) : (count n k:ℝ)=(gl n:ℝ)*coefficient k := by
  unfold coefficient
  have hg : (gl k:ℝ)≠0 := by exact_mod_cast (gl_pos k).ne'
  have h := exact_count k (n-k)
  rw [Nat.add_sub_of_le hk] at h
  field_simp
  exact_mod_cast h

theorem sum_coefficients (n : ℕ) : (∑ k∈range (n+1),coefficient k)=(mass n)⁻¹ := by
  have h : (∑ k∈range (n+1),(count n k:ℝ))=(2:ℝ)^(n*n) := by exact_mod_cast sum_counts n
  rw [sum_congr rfl (fun k hk => scaled_count n k (by have := mem_range.mp hk;omega)),
    ← mul_sum] at h
  have hg : (gl n:ℝ)≠0 := by exact_mod_cast (gl_pos n).ne'
  rw [mass,inv_div]
  apply (eq_div_iff hg).mpr
  rwa [mul_comm]

theorem coefficient_balances (k : ℕ) : coefficient k*(2:ℝ)^k*mass k=1 := by
  cases k with
  | zero => simpa [mass_zero] using sum_coefficients 0
  | succ k =>
    have h := sum_coefficients (k+1)
    rw [sum_range_succ,sum_coefficients] at h
    have hm := (mass_pos k).ne'
    have hs := (mass_pos (k+1)).ne'
    have e : coefficient (k+1)=(mass (k+1))⁻¹-(mass k)⁻¹ := by linarith
    rw [e,sub_mul,sub_mul]
    have f : (mass (k+1))⁻¹*2^(k+1)*mass (k+1)=(2:ℝ)^(k+1) := by field_simp
    rw [f,mass_next]
    field_simp <;> ring

theorem coefficient_eq (k : ℕ) : coefficient k=ratio k := by
  have h := (coefficient_balances k).trans (ratio_balances k).symm
  exact mul_right_cancel₀ (by positivity : (2:ℝ)^k≠0)
    (mul_right_cancel₀ (mass_pos k).ne' h)

/-- The numerator counts the actual matrices with the specified nullity of their nth power. -/
def probability (n k : ℕ) : ℝ := (Nat.card {A : Matrix (Fin n) (Fin n) (ZMod 2) //
    Module.finrank (ZMod 2) (LinearMap.ker (Matrix.toLin' (A^n)))=k}:ℝ)/(2:ℝ)^(n*n)

theorem probability_law (n k : ℕ) (hk : k≤n) : probability n k=ratio k*mass n := by
  let e : Mat n ≃ₐ[F] End n := Matrix.toLinAlgEquiv'
  have h (A : Mat n) : Matrix.toLin' (A^n)=(e A)^n := map_pow e A n
  have c := Nat.card_congr (Equiv.subtypeEquiv e.toEquiv (p:=fun A =>
      Module.finrank F (LinearMap.ker (Matrix.toLin' (A^n)))=k)
    (q:=fun f => Module.finrank F (stableKer f)=k) (fun A => by rw [stableKer,h];rfl))
  unfold probability
  change _=ratio k*((gl n:ℝ)/2^(n*n))
  rw [c,← count,scaled_count n k hk,coefficient_eq]
  ring

end
end Conjectures.BinaryNullity
