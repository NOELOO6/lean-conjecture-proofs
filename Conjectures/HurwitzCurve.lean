import Conjectures.HurwitzRaising

/-! # The corrected annihilator and a counterexample to the displayed operator

The generating function and the normalization of its exponent come from MathOverflow 335398.
The proof works in formal series in h and x, with each x-coefficient in the fraction field
of ℂ⟦h⟧. The general dressing calculation also applies to complex numerical weights.
-/

namespace Conjectures.HurwitzCurve
open Finset PowerSeries
noncomputable section

abbrev FormalField := FractionRing (PowerSeries ℂ)

instance formalCharZero : CharZero FormalField :=
  charZero_of_injective_ringHom (f := (algebraMap (PowerSeries ℂ) FormalField).comp (C (R:=ℂ)))
    ((IsFractionRing.injective (PowerSeries ℂ) FormalField).comp PowerSeries.C_injective)

def hvar : FormalField := algebraMap (PowerSeries ℂ) FormalField X

def liftParameter (a : ℂ) : FormalField :=
  algebraMap (PowerSeries ℂ) FormalField (C a)

/-- The exponent H(d) with independent coefficients w₁,w₂,... and the question's factorial. -/
def potential (w : ℕ → ℂ) (d : ℕ) : PowerSeries ℂ :=
  mk fun r => if r=0 then 0 else w r / ((r+1).factorial : ℂ) *
    (((d:ℂ)-1/2)^(r+1) - (-(1/2:ℂ))^(r+1))

def diagonal (w : ℕ → ℂ) (d : ℕ) : FormalField :=
  algebraMap (PowerSeries ℂ) FormalField ((PowerSeries.exp ℂ).subst (potential w d))

lemma diagonal_ne_zero (w : ℕ → ℂ) (d : ℕ) : diagonal w d ≠ 0 := by
  have h0 : constantCoeff (potential w d) = 0 := by
    rw [←coeff_zero_eq_constantCoeff_apply]
    simp [potential]
  change algebraMap (PowerSeries ℂ) FormalField _ ≠ 0
  apply (map_ne_zero_iff _ (IsFractionRing.injective (PowerSeries ℂ) FormalField)).mpr
  intro h
  have hc := congrArg (constantCoeff (R := ℂ)) h
  rw [subst_constant h0,constantCoeff_exp,map_zero] at hc
  exact one_ne_zero hc

lemma hvar_ne_zero : hvar ≠ 0 := by
  exact (map_ne_zero_iff _ (IsFractionRing.injective (PowerSeries ℂ) FormalField)).mpr X_ne_zero

/-- The question's arbitrary sequence of weights is interpreted formally in h. -/
theorem formal_curve (q w : ℕ → ℂ) :
    let p := fun j => liftParameter (q j)
    let W := diagonal w
    hEuler hvar (wave p W hvar) = raisedSum p W hvar (wave p W hvar) :=
  annihilator (fun j => liftParameter (q j)) (diagonal w) (diagonal_ne_zero w) hvar

/-- At e=1, q₁=h=1 and w=0, Ψ=exp(x) and the proposed x·A is multiplication by x². -/
theorem literal_fails : hEuler (1:ℚ) (PowerSeries.exp ℚ) ≠ X * (X * PowerSeries.exp ℚ) := by
  intro he
  have hc := congrArg (coeff 1) he
  rw [show 1=0+1 by decide,hEuler_succ,coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply] at hc
  norm_num [coeff_exp] at hc

/-- In the zero-weight specialization the ordinary one-row generating series reduces to exp(x). -/
theorem zero_specialization : wave (fun j : ℕ => if j=1 then (1:ℚ) else 0) (fun _ => 1) 1 =
    PowerSeries.exp ℚ := by
  let p : ℕ → ℚ := fun j => if j=1 then 1 else 0
  have hl : schurLog p = X := by
    ext n
    rw [schurLog,coeff_mk,coeff_X]
    by_cases h : n=1
    · subst n; norm_num [p]
    · by_cases h0 : n=0 <;> simp [p,h,h0,Ne.symm h]
  have hr : oneRow p = PowerSeries.exp ℚ := by
    rw [oneRow,hl,PowerSeries.X_subst]
    ext j
    simp only [coeff_exp]
    exact RingHom.congr_fun (Subsingleton.elim _ _) _
  ext n
  change coeff n (wave p (fun _ => 1) 1) = _
  simp [wave,hr]

/-- Even with a single degree shift per step, omitting h^(1-j) fails at j=2. -/
theorem unscaled_second_fails :
    let p := fun j : ℕ => if j=2 then (1:ℚ) else 0
    let f := wave p (fun _ => 1) 2
    hEuler 2 f ≠ X * (X * f) := by
  let p : ℕ → ℚ := fun j => if j=2 then 1 else 0
  change hEuler 2 (wave p (fun _ => 1) 2) ≠ X * (X * (wave p (fun _ => 1) 2))
  have hb := newton p 1
  have hzero := oneRow_zero p
  norm_num [Finset.sum_range_succ,p] at hb
  change 2 * coeff 2 (oneRow p) = constantCoeff (oneRow p) at hb
  rw [←coeff_zero_eq_constantCoeff_apply,hzero] at hb
  intro hh
  have hc := congrArg (coeff 2) hh
  rw [show 2=1+1 by decide,hEuler_succ,coeff_succ_X_mul,show 1=0+1 by decide,
    coeff_succ_X_mul] at hc
  norm_num [wave,coeff_mk,hzero] at hc
  linarith

end
end Conjectures.HurwitzCurve
