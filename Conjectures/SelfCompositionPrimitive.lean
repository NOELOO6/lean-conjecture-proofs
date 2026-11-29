module

public import Conjectures.SelfCompositionFixedPoint
public import Conjectures.ReversionDifferential

/-! # An integral primitive of the self-composition fixed point

Put B = X + A(A), so A = B^b. Integration by parts gives
H = B^(b+1) − (b+1) A A(A) + H(A), with H' = (b+1) A.
The first identity constructs H without coefficient denominators. The
formal chain rule then proves the derivative identity over the integers.
-/

@[expose] public section
namespace Conjectures.SelfComposition
open PowerSeries Reversion
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]

def force (b : ℕ) (a : PS R) : PS R := (inner a)^(b+1)-C ((b+1:ℕ):R)*a*subst a a

def primStep (b : ℕ) (a f : PS R) : PS R := force b a + subst a (strip f)

theorem prim_close {b : ℕ} (hb : 2≤b) {a : PS R} (ha : Defines b a) :
    SeriesFixedPoint.Contracting (primStep b a) := by
  have hs:=HasSubst.of_constantCoeff_zero' ha.1
  have ax : X^2∣a := by
    obtain ⟨p,ep⟩:=X_dvd_iff.mpr (inner_zero ha.1)
    rw [ha.2,ep,mul_pow]
    exact (pow_dvd_pow X hb).trans (dvd_mul_right ..)
  intro n f g hg
  apply close_add (close_refl _ _)
  cases n with
  | zero =>
    apply (close_iff ..).mpr
    intro i hi
    have hz : i=0:=by omega
    simp only [hz,coeff_zero_eq_constantCoeff_apply,comp_constant ha.1,strip_zero]
  | succ n =>
    obtain ⟨v,hv⟩:=strip_close hg
    change X^(n+1+1)∣subst a (strip f)-subst a (strip g)
    rw [← subst_sub hs,hv,subst_mul hs,subst_pow hs,subst_X hs]
    have hd : (X^2)^(n+1)∣a^(n+1) := pow_dvd_pow_of_dvd ax _
    rw [← pow_mul] at hd
    exact (pow_dvd_pow X (by omega : n+1+1≤2*(n+1))).trans (hd.trans (dvd_mul_right ..))

theorem force_zero {b : ℕ} {a : PS R} (ha : Vanish a) : Vanish (force b a) := by
  simp [force,Vanish,inner_zero ha,ha]

theorem primitive_exists {b : ℕ} (hb : 2≤b) {a : PS R} (ha : Defines b a) :
    ∃ h : PS R, Vanish h ∧ h=force b a+subst a h := by
  let h:=SeriesFixedPoint.limit (primStep b a)
  have e : h=primStep b a h := SeriesFixedPoint.fixed (prim_close hb ha)
  have vh : Vanish h := by
    have hc:=congrArg constantCoeff e
    simpa only [primStep,map_add,force_zero ha.1,comp_constant ha.1,strip_zero,add_zero] using hc
  exact ⟨h,vh,by simpa only [primStep,strip_eq vh] using e⟩

theorem derivative_primitive {b : ℕ} (hb : 2≤b) {a h : PS R} (ha : Defines b a)
    (eq : h=force b a+subst a h) : derivative R h=C ((b+1:ℕ):R)*a := by
  have hs:=HasSubst.of_constantCoeff_zero' ha.1
  have innerD : derivative R (inner a)=1+subst a (derivative R a)*derivative R a := by
    rw [inner,map_add,derivative_X,derivative_subst hs]
  have d:=congrArg (derivative R) eq
  simp only [force,map_add,map_sub,derivative_pow,derivative_subst hs,Derivation.leibniz,smul_eq_mul,
    derivative_C,mul_zero,add_zero,Nat.add_sub_cancel,innerD] at d
  rw [← ha.2] at d
  have c : C ((b+1:ℕ):R)=((b+1:ℕ):PS R) := by simp
  rw [c] at d ⊢
  apply sub_eq_zero.mp
  apply error_zero ha.1 (w:=derivative R a)
  · rw [ha.2,derivative_pow]
    simp only [Vanish,map_mul,map_pow,inner_zero ha.1,zero_pow (by omega : b-1≠0),mul_zero,zero_mul]
  · rw [subst_sub hs,subst_mul hs,← c,subst_C,c]
    simp only [show (MvPowerSeries.C ((b+1:ℕ):R) : PS R)=((b+1:ℕ):PS R) from c]
    linear_combination d

theorem coeff_ratio {b : ℕ} (hb : 2≤b) {a : PS ℤ} (ha : Defines b a) (j : ℕ) :
    (((b-1)*j+1:ℕ):ℤ) ∣ coeff ((b*b-1)*j+b) a := by
  obtain ⟨h,_,eq⟩:=primitive_exists hb ha
  let n:=(b*b-1)*j+b
  have d:=congrArg (coeff n) (derivative_primitive hb ha eq)
  rw [coeff_derivative,coeff_C_mul] at d
  have e : n+1=(b+1)*((b-1)*j+1) := by
    obtain ⟨s,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : b≠0)
    dsimp [n]
    rw [show (s+1)*(s+1)=s*s+2*s+1 by ring,Nat.add_sub_cancel]
    ring
  have val : (n:ℤ)+1=((b+1:ℕ):ℤ)*(((b-1)*j+1:ℕ):ℤ) := by exact_mod_cast e
  refine ⟨coeff (n+1) h,?_⟩
  change coeff n a=_
  apply mul_left_cancel₀ (show ((b+1:ℕ):ℤ)≠0 by positivity)
  rw [← d,val];ring

end
end Conjectures.SelfComposition
