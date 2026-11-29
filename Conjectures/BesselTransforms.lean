module

public import Conjectures.ReversionContinuity
public import Mathlib.RingTheory.PowerSeries.Inverse

/-! # Binomial and padded INVERT transforms

The ordinary generating series of the binomial transform is
`(1-X)⁻¹ f(X/(1-X))`. Prepending a 1 before and after the INVERT
operation gives `(1-X-X² f)⁻¹`, with the indexing of OEIS A153197.
The parameterized version prepends the integer b in the linear term.
-/

@[expose] public section
namespace Conjectures.Bessel
open PowerSeries Conjectures.Reversion
open scoped PowerSeries
noncomputable section
abbrev S := ℚ⟦X⟧

def geom : S := (1-X)⁻¹
def binom (f : S) : S := geom * subst (X*geom) f
def strip (b : ℕ) (f : S) : S := (1-(b:S)*X-X^2*f)⁻¹

theorem geom_spec : (1-X)*geom=1 := PowerSeries.mul_inv_cancel _ (by simp)
theorem strip_spec (b : ℕ) (f : S) : (1-(b:S)*X-X^2*f)*strip b f=1 :=
  PowerSeries.mul_inv_cancel _ (by simp)

theorem strip_unique (b : ℕ) (f t : S) (h : (1-(b:S)*X-X^2*f)*t=1) : t=strip b f := by
  calc
    t = ((1-(b:S)*X-X^2*f)*strip b f)*t := by rw [strip_spec,one_mul]
    _ = ((1-(b:S)*X-X^2*f)*t)*strip b f := by ring
    _ = _ := by rw [h,one_mul]

theorem strip_close {n : ℕ} (b : ℕ) {f g : S} (h : Close n f g) :
    Close (n+2) (strip b f) (strip b g) := by
  obtain ⟨u,hu⟩ := h
  refine ⟨u*strip b f*strip b g,?_⟩
  calc
    strip b f-strip b g =
      ((1-(b:S)*X-X^2*g)*strip b g)*strip b f-
      ((1-(b:S)*X-X^2*f)*strip b f)*strip b g := by rw [strip_spec,strip_spec];ring
    _ = X^2*(f-g)*strip b f*strip b g := by ring
    _ = _ := by rw [hu,pow_add];ring

private theorem arg_zero : constantCoeff (X*geom)=0 := by simp

theorem binom_close {n : ℕ} {f g : S} (h : Close n f g) : Close n (binom f) (binom g) :=
  close_const_mul _ (close_comp arg_zero arg_zero (close_refl ..) h)

theorem binom_zero : binom 0=0 := by
  have hs := HasSubst.of_constantCoeff_zero' arg_zero
  simp [binom,← coe_substAlgHom hs]

theorem binom_strip (b : ℕ) (f : S) : binom (strip b f)=strip (b+1) (binom f) := by
  apply strip_unique
  have hs := HasSubst.of_constantCoeff_zero' arg_zero
  let H : S →ₐ[ℚ] S := substAlgHom hs
  have e := congrArg H (strip_spec b f)
  simp only [map_mul,map_sub,map_one,map_pow,map_natCast] at e
  have hx : H X = X*geom := by rw [show H X = subst (X*geom) (X:S) by simp [H,coe_substAlgHom],subst_X hs]
  rw [hx] at e
  simp only [binom,← coe_substAlgHom hs]
  change (1-((b+1:ℕ):S)*X-X^2*(geom*H f))*(geom*H (strip b f))=1
  push_cast
  calc
    _ = (1-(b:S)*(X*geom)-(X*geom)^2*H f)*H (strip b f) := by
      linear_combination (H (strip b f))*geom_spec
    _ = _ := e

end
end Conjectures.Bessel
