/-
Hanna’s Catalan congruences

What divisibility property makes Hanna’s quotient of Catalan-series coefficients an
integer?

For every n ≥ 1, set D = n(2n+1). The coefficient of xⁿ⁺¹ in (1 + x − x²C(x³))ᴰ is an
integer multiple of 3D, where C is the Catalan generating function. This establishes
divisibility even when 3 divides the denominator in Hanna’s original quotient.

The companion sequence replaces C(x³) by an unknown integral series so that every
diagonal coefficient vanishes. The proof constructs its unique solution and shows that
every coefficient is odd. Modulo three, the coefficients at 3n are the Catalan residues.
The coefficients at 3n+1 and 3n+2 are zero. The generating series therefore equals both
C(x³) and C(x)³ modulo three and satisfies the proposed quadratic equation.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A352408.md
-/

module

public import Conjectures.HannaDescent

/-! # OEIS A352408

Paul D. Hanna's coefficient is integral and divisible by three for every
positive index. The proof either extracts the original coefficient or first
differentiates, according to which integer factor is invertible modulo three.
-/
@[expose] public section

namespace Conjectures.Hanna
open PowerSeries
open scoped PowerSeries
noncomputable section

abbrev reduce (p : ℕ) := PowerSeries.map (Int.castRingHom (ZMod p))

theorem reduce_derivative (p : ℕ) (v : ℤ⟦X⟧) :
    reduce p (derivative ℤ v)=derivative (ZMod p) (reduce p v) := by
  ext n
  simp [reduce,coeff_map,coeff_derivative]

theorem coeff_reduce (p : ℕ) (n : ℕ) (v : ℤ⟦X⟧) :
    coeff n (reduce p v)=((coeff n v : ℤ) : ZMod p) := by simp [reduce,coeff_map]

theorem reduce_raw (p : ℕ) (v : ℤ⟦X⟧) (n : ℕ) (hn : 0<n) :
    (expnt n : ZMod p)*(normalized v n : ZMod p)=coeff (n+1) ((reduce p v)^expnt n) := by
  rw [← map_pow,coeff_reduce,← normalized_mul v hn]
  push_cast
  rfl

theorem reduce_diff (p : ℕ) (v : ℤ⟦X⟧) (n : ℕ) (hn : 0<n) :
    ((n:ZMod p)+1)*(normalized v n : ZMod p)=
      coeff n ((reduce p v)^(expnt n-1)*derivative (ZMod p) (reduce p v)) := by
  rw [← reduce_derivative,← map_pow,← map_mul,coeff_reduce,← normalized_derivative v hn]
  push_cast
  rfl

theorem normalized_bezout (v : ℤ⟦X⟧) (n : ℕ) (hn : 0<n) :
    normalized v n=coeff (n+1) (v^expnt n)-
      (2*(n:ℤ)-1)*coeff n (v^(expnt n-1)*derivative ℤ v) := by
  rw [← normalized_mul v hn,← normalized_derivative v hn,exponent_identity]
  ring

/-- Reduction of the normalized integral coefficient depends only on the
reduced series, even when the prime divides the denominator. -/
theorem normalized_congr_of_reduce {p : ℕ} {v w : ℤ⟦X⟧}
    (h : reduce p v=reduce p w) (n : ℕ) (hn : 0<n) :
    (normalized v n:ZMod p)=(normalized w n:ZMod p) := by
  rw [normalized_bezout v n hn,normalized_bezout w n hn]
  push_cast
  have raw (g : ℤ⟦X⟧) : ((coeff (n+1) (g^expnt n):ℤ):ZMod p)=
      coeff (n+1) ((reduce p g)^expnt n) := by rw [← coeff_reduce p,map_pow]
  have diff (g : ℤ⟦X⟧) : ((coeff n (g^(expnt n-1)*derivative ℤ g):ℤ):ZMod p)=
      coeff n ((reduce p g)^(expnt n-1)*derivative (ZMod p) (reduce p g)) := by
    rw [← coeff_reduce p,map_mul,map_pow,reduce_derivative]
  rw [raw v,raw w,diff v,diff w,h]

def cat₃ : Ternary.R := reduce 3 catalanZ

theorem cat₃_eq : cat₃=1+X*cat₃^2 := by
  have h := congrArg (fun g : ℕ⟦X⟧ => reduce 3 (PowerSeries.map (Nat.castRingHom ℤ) g))
    catalanSeries_sq_mul_X_add_one
  simpa only [cat₃,catalanZ,map_add,map_one,map_mul,map_X,map_pow,add_comm,mul_comm] using h.symm

theorem target_reduce : reduce 3 target=Ternary.f cat₃ := by
  simp [target,F,Ternary.f,cat₃,reduce,map_expand]

theorem divisible (n : ℕ) (hn : 0<n) : (3:ℤ) ∣ normalized target n := by
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp
  by_cases hr : n%3=2
  · have h := reduce_raw 3 target n hn
    rw [target_reduce,Ternary.raw_vanish _ _ hr] at h
    apply (mul_eq_zero.mp h).resolve_left
    rw [ZMod.natCast_eq_zero_iff]
    intro hz
    have he := Nat.mod_eq_zero_of_dvd hz
    rw [expnt,Nat.mul_mod,hr] at he
    omega
  · have h := reduce_diff 3 target n hn
    rw [target_reduce,Ternary.differentiated_vanish _ cat₃_eq _ hn hr] at h
    apply (mul_eq_zero.mp h).resolve_left
    rw [← Nat.cast_one,← Nat.cast_add,ZMod.natCast_eq_zero_iff]
    omega

#print axioms divisible
end
end Conjectures.Hanna
