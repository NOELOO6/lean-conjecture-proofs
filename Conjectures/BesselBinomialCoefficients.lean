module

public import Conjectures.BesselTransforms
public import Mathlib.RingTheory.PowerSeries.WellKnown

/-! The generating-series transform used in the two-cycle is the ordinary
binomial transform, term by term. -/

@[expose] public section
namespace Conjectures.Bessel
open PowerSeries Finset Conjectures.Reversion
open scoped PowerSeries
noncomputable section

private theorem geom_eq : geom=(mk 1:S) := by
  have h := mk_one_mul_one_sub_eq_one (S:=ℚ)
  calc
    geom = ((mk 1:S)*(1-X))*geom := by rw [h,one_mul]
    _ = _ := by rw [mul_assoc,geom_spec,mul_one]

private def segment (f : S) (n : ℕ) : S := ∑ j ∈ range (n+1),C (coeff j f)*X^j

private theorem segment_close (f : S) (n : ℕ) : Close (n+1) f (segment f n) := by
  apply (close_iff ..).mpr
  intro i hi
  simp [segment,map_sum,coeff_C_mul,coeff_X_pow,mem_range.mpr hi]

theorem binomial_coefficients (f : S) (n : ℕ) :
    coeff n (binom f)= ∑ j ∈ range (n+1),(n.choose j:ℚ)*coeff j f := by
  have hc := (close_iff ..).mp (binom_close (segment_close f n)) n (by omega)
  rw [hc]
  have hs : HasSubst (X*geom) := HasSubst.of_constantCoeff_zero' (by simp)
  let H : S →ₐ[ℚ] S := substAlgHom hs
  have hx : H X=X*geom := by rw [show H X = subst (X*geom) (X:S) by simp [H,coe_substAlgHom],subst_X hs]
  have hC (v : ℚ) : H (C v)=C v := H.commutes v
  simp only [binom,← coe_substAlgHom hs]
  change coeff n (geom * H (∑ j ∈ range (n+1),C (coeff j f)*X^j))=_
  simp only [map_sum,map_mul,map_pow,hC,hx,mul_sum]
  apply sum_congr rfl
  intro j hj
  have le : j ≤ n := by simpa using hj
  rw [show geom*(C (coeff j f)*(X*geom)^j)=C (coeff j f)*(X^j*geom^(j+1)) by ring]
  rw [coeff_C_mul,coeff_X_pow_mul',if_pos le,geom_eq,mk_one_pow_eq_mk_choose_add,coeff_mk,
    Nat.add_sub_of_le le,mul_comm]

end
end Conjectures.Bessel
