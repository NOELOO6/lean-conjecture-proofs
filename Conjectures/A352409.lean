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

import Conjectures.HannaImplicit
import Conjectures.HannaBinary

/-! # The four coefficient congruences for OEIS A352409

The original diagonal equations determine one integral series. Modulo two
it is the geometric series with all coefficients one. Modulo three it is
the Catalan series at X³, equivalently the cube of the Catalan series.
OEIS A039969 is the sequence of Catalan residues modulo three.
-/

namespace Conjectures.Hanna
open PowerSeries
open scoped PowerSeries
noncomputable section

private theorem fixed_mod (p : ℕ) (v : ℤ⟦X⟧)
    (h : ∀ n : ℕ, 0<n → (normalized (F v) n : ZMod p)=0) :
    reduce p implicitSeries=reduce p v := by
  apply unique_residue
  ext j
  simp only [coeff_reduce,step,coeff_mk,Int.cast_add,h (j+1) (Nat.succ_pos _),add_zero]

theorem implicit_ternary : reduce 3 implicitSeries=Ternary.E cat₃ := by
  have h := fixed_mod 3 (expand 3 (by decide) catalanZ)
    (fun n hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr (divisible n hn))
  simpa only [reduce,map_expand,cat₃] using h

theorem implicit_binary : reduce 2 implicitSeries=Binary.g :=
  (fixed_mod 2 Binary.ones Binary.normalized_even).trans (Binary.ones_reduce 2)

theorem implicit_cube : reduce 3 implicitSeries=cat₃^3 :=
  implicit_ternary.trans (Ternary.cube _).symm

theorem implicit_quadratic :
    reduce 3 implicitSeries=1+X^3*(reduce 3 implicitSeries)^2 := by
  have h := congrArg Ternary.E cat₃_eq
  rw [implicit_ternary]
  simpa only [map_one,map_add,map_mul,map_pow,expand_X] using h

theorem implicit_three (n : ℕ) :
    ((coeff (3*n) implicitSeries:ℤ):ZMod 3)=(catalan n:ZMod 3) ∧
    ((coeff (3*n+1) implicitSeries:ℤ):ZMod 3)=0 ∧
    ((coeff (3*n+2) implicitSeries:ℤ):ZMod 3)=0 := by
  rw [← coeff_reduce,← coeff_reduce,← coeff_reduce,implicit_ternary,coeff_expand_mul,
    coeff_expand_of_not_dvd _ _ _ (show ¬3∣3*n+1 by omega),
    coeff_expand_of_not_dvd _ _ _ (show ¬3∣3*n+2 by omega)]
  simp [cat₃,reduce,catalanZ,coeff_map]

theorem implicit_two (n : ℕ) : ((coeff n implicitSeries:ℤ):ZMod 2)=1 := by
  rw [← coeff_reduce,implicit_binary]
  simp [Binary.g,Binary.ones]

#print axioms implicit_three
#print axioms implicit_two
end
end Conjectures.Hanna
