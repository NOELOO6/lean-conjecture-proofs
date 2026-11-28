import Conjectures.A352408
import Conjectures.PowerSeriesFixedPoint

/-! # The integral sequence defined by Hanna's diagonal equations

At degree j+2 the jth input coefficient enters linearly with multiplier
−D. The integral normalization cancels this factor and gives a contracting
iteration, including at primes which divide D.
-/

namespace Conjectures.Hanna
open PowerSeries SeriesFixedPoint
open scoped PowerSeries
noncomputable section

theorem power_difference {R : Type*} [CommRing R] {v w t : R⟦X⟧}
    (hv : constantCoeff v=1) (hw : constantCoeff w=1)
    {m : ℕ} (ht : v-w=X^m*t) (d : ℕ) :
    ∃ u : R⟦X⟧, v^d-w^d=X^m*u ∧ constantCoeff u=d*constantCoeff t := by
  induction d with
  | zero => exact ⟨0,by simp,by simp⟩
  | succ d ih =>
    obtain ⟨u,hu,hu₀⟩ := ih
    refine ⟨u*v+w^d*t,?_,?_⟩
    · calc
        v^(d+1)-w^(d+1) = (v^d-w^d)*v+w^d*(v-w) := by ring
        _ = _ := by rw [hu,ht]; ring
    · simp only [map_add,map_mul,map_pow,hv,hw,hu₀,one_pow,mul_one,one_mul,Nat.cast_succ]
      ring

theorem leading (j : ℕ) (v : ℤ⟦X⟧) : coeff j (X^j*v)=constantCoeff v := by
  rw [coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,coeff_zero_eq_constantCoeff_apply]

/-- The fixed point of this iteration satisfies every diagonal equation. -/
def step (v : ℤ⟦X⟧) : ℤ⟦X⟧ :=
  mk fun j => coeff j v+normalized (F v) (j+1)

theorem step_same {a b : ℤ⟦X⟧} (j : ℕ) (h : Agree j a b) :
    coeff j (step a)=coeff j (step b) := by
  obtain ⟨t,ht⟩ := h
  have hd : F a-F b=X^(j+2)*(-t) := by
    calc F a-F b = -X^2*(a-b) := by unfold F; ring
         _ = _ := by rw [ht,pow_add]; ring
  have hcc (g : ℤ⟦X⟧) : constantCoeff (F g)=1 := by simp [F]
  obtain ⟨u,hu,hu₀⟩ := power_difference (hcc a) (hcc b) hd (expnt (j+1))
  have hj := congrArg (coeff j) ht
  rw [map_sub,leading] at hj
  have hpow := congrArg (coeff (j+2)) hu
  rw [map_sub,leading,hu₀,map_neg,← normalized_mul (F a) (Nat.succ_pos j),
    ← normalized_mul (F b) (Nat.succ_pos j)] at hpow
  have hneq : (expnt (j+1):ℤ)≠0 := by
    exact_mod_cast (show expnt (j+1)≠0 by simp [expnt])
  have h' : normalized (F a) (j+1)-normalized (F b) (j+1) = -constantCoeff t := by
    apply mul_left_cancel₀ hneq
    simpa only [mul_sub] using hpow
  simp only [step,coeff_mk]
  omega

theorem step_contracting : Contracting step := by
  intro n a b h
  apply (coefficients ..).mpr
  intro j hj
  apply step_same
  apply (coefficients ..).mpr
  intro i hi
  exact (coefficients ..).mp h i (by omega)

def implicitSeries := limit step

def diagonal (v : ℤ⟦X⟧) := ∀ n : ℕ, coeff (n+1) ((F v)^expnt n)=0

theorem diagonal_iff (v : ℤ⟦X⟧) : diagonal v ↔ v=step v := by
  constructor
  · intro h
    ext j
    simp only [step,coeff_mk]
    have hj := h (j+1)
    simp [normalized,hj]
  · intro h n
    cases n with
    | zero => simp [expnt]
    | succ j =>
      have hj := congrArg (coeff j) h
      simp only [step,coeff_mk] at hj
      rw [← normalized_mul _ (Nat.succ_pos j),show normalized (F v) (j+1)=0 by omega,mul_zero]

theorem implicit_diagonal : diagonal implicitSeries :=
  (diagonal_iff _).mpr (fixed step_contracting)

theorem unique_diagonal {v : ℤ⟦X⟧} (hv : diagonal v) : v=implicitSeries :=
  unique step_contracting ((diagonal_iff _).mp hv)

theorem F_reduce {p : ℕ} {a b : ℤ⟦X⟧} (h : reduce p a=reduce p b) :
    reduce p (F a)=reduce p (F b) := by simp only [F,map_add,map_sub,map_pow,map_mul,h]

theorem step_reduce {p : ℕ} {a b : ℤ⟦X⟧} (h : reduce p a=reduce p b) :
    reduce p (step a)=reduce p (step b) := by
  ext j
  simp only [coeff_reduce,step,coeff_mk,Int.cast_add]
  have hcoeff := congrArg (coeff j) h
  simp only [coeff_reduce] at hcoeff
  rw [hcoeff,normalized_congr_of_reduce (F_reduce h) _ (Nat.succ_pos _)]

/-- A candidate that satisfies the iteration modulo p must agree in every
coefficient with the reduction of the unique integral solution. -/
theorem unique_residue (p : ℕ) (v : ℤ⟦X⟧) (hv : reduce p v=reduce p (step v)) :
    reduce p implicitSeries=reduce p v := by
  ext j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    let u : ℤ⟦X⟧ := mk fun i => if i<j then coeff i implicitSeries else coeff i v
    have hu : Agree j implicitSeries u := by
      apply (coefficients ..).mpr
      intro i hi
      simp [u,hi]
    have huv : reduce p u=reduce p v := by
      ext i
      by_cases hi : i<j
      · simpa only [coeff_reduce,u,coeff_mk,if_pos hi] using ih i hi
      · simp only [coeff_reduce,u,coeff_mk,if_neg hi]
    calc
      coeff j (reduce p implicitSeries) = coeff j (reduce p (step implicitSeries)) := by
        exact congrArg (fun g => coeff j (reduce p g)) (fixed step_contracting)
      _ = coeff j (reduce p (step u)) := by rw [coeff_reduce,coeff_reduce,step_same j hu]
      _ = coeff j (reduce p (step v)) := by rw [step_reduce huv]
      _ = _ := by rw [← hv]

#print axioms implicit_diagonal
#print axioms unique_diagonal
end
end Conjectures.Hanna
