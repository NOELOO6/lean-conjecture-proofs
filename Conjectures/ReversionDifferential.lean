module

public import Conjectures.ReversionFixedPoint

/-! # Recovering the derivative and both substitution inverses

The integrated equation is the formal identity
B = 2xA − A² + B(A)ᵖ. Differentiation forces B′ = 2A, since the error
is its own substitution times a factor of positive order. Conversely,
over the rationals equal derivatives and constant terms recover this
identity from the original equations.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries
noncomputable section
variable {R : Type*} [CommRing R]

def argument (k : ℕ) (a b : PS R) : PS R := X-C ((k+1:ℕ):R)*(a*b^k)

def Defines (k : ℕ) (p : Pair R) : Prop :=
  Normal p ∧ derivative R p.2=2*p.1 ∧
    subst p.1 (argument k p.1 p.2)=X ∧ subst (argument k p.1 p.2) p.1=X

theorem first_eq_iff {k : ℕ} {a b : PS R} (ha : Vanish a) :
    subst a (argument k a b)=X ↔ a=(step k (a,b)).1 := by
  have h := HasSubst.of_constantCoeff_zero' ha
  simp only [argument,step,subst_sub h,subst_mul h,subst_X h,subst_pow h,subst_C]
  change a-C ((k+1:ℕ):R)*(subst a a*subst a b^k)=X ↔ _
  constructor <;> intro e <;> linear_combination e

theorem reverse_inverse {a u : PS R} (ha : Vanish a) (h₁ : coeff 1 a=1) (e : subst a u=X) :
    subst u a=X := by
  have unit : IsUnit (coeff 1 a) := h₁ ▸ isUnit_one
  let v := a.substInvOfIsUnit unit
  have hvs : HasSubst v := HasSubst.substInvOfIsUnit ..
  have hl : subst v a=X := subst_substInvOfIsUnit_right _ ha _
  have eq := congrArg (subst v) e
  rw [subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' ha) hvs,hl,X_subst,subst_X hvs] at eq
  rw [eq,hl]

theorem linear_coeff {k : ℕ} (hk : 0<k) {p : Pair R} (hn : Normal p) (f : p=step k p) :
    coeff 1 p.1=1 := by
  have e:=congrArg Prod.fst f
  change p.1=X+C ((k+1:ℕ):R)*(subst p.1 p.1*(subst p.1 p.2)^k) at e
  have ha := (comp_constant hn.1 p.1).trans hn.1
  have hb := vanish_pow ((comp_constant hn.1 p.2).trans hn.2) hk
  rw [e,map_add,coeff_C_mul,coeff_one_mul,ha,hb]
  simp

theorem error_zero {a w e : PS R} (ha : Vanish a) (hw : Vanish w)
    (eq : e=w*subst a e) : e=0 := by
  have small (n : ℕ) : Close n e 0 := by
    induction n with
    | zero => simp [Close]
    | succ n ih =>
      have sub := close_comp ha ha (close_refl n a) ih
      have zs : subst a (0:PS R)=0 := by
        rw [← coe_substAlgHom (R:=R) (HasSubst.of_constantCoeff_zero' ha)]
        exact map_zero _
      rw [zs] at sub
      have p := close_prod (close_refl n w) sub hw (by simp [Vanish] : Vanish (0:PS R))
      simpa only [mul_zero,← eq] using p
  ext n
  exact (close_iff ..).mp (small (n+1)) n (by omega)

private theorem subst_two {a : PS R} (h : HasSubst a) : subst a (2:PS R)=2 :=
  by
    rw [← coe_substAlgHom (R:=R) h]
    exact map_ofNat _ 2

theorem derivative_fixed {k : ℕ} (hk : 0<k) {p : Pair R} (hn : Normal p) (f : p=step k p) :
    derivative R p.2=2*p.1 := by
  obtain ⟨a,b⟩ := p
  obtain ⟨ha,hb⟩ := hn
  have fa:=congrArg Prod.fst f
  have fb:=congrArg Prod.snd f
  change a=X+C ((k+1:ℕ):R)*(subst a a*(subst a b)^k) at fa
  change b=X^2-(a-X)^2+(subst a b)^(k+1) at fb
  have h := HasSubst.of_constantCoeff_zero' ha
  have der := congrArg (derivative R) fb
  simp only [map_add,map_sub,derivative_pow,derivative_X,derivative_subst h,Nat.add_sub_cancel,
    Nat.reduceSubDiff,Nat.cast_ofNat,pow_one,mul_one] at der
  rw [show (C ((k+1:ℕ):R):PS R)=((k+1:ℕ):PS R) by simp] at fa
  apply sub_eq_zero.mp
  apply error_zero ha (w:=((k+1:ℕ):PS R)*(subst a b)^k*derivative R a)
  · simp only [Vanish,map_mul,map_pow,comp_constant ha,hb,zero_pow hk.ne',mul_zero,zero_mul]
  · rw [subst_sub h,subst_mul h,subst_two h]
    linear_combination der - 2*(derivative R a)*fa

theorem canonical_defines {k : ℕ} (hk : 0<k) : Defines k (canonical R k) := by
  let p := canonical R k
  have hn : Normal p := canonical_normal _
  have f : p=step k p := canonical_fixed hk
  have harg := (first_eq_iff hn.1).mpr (congrArg Prod.fst f)
  exact ⟨hn,derivative_fixed hk hn f,harg,reverse_inverse hn.1 (linear_coeff hk hn f) harg⟩

theorem eq_of_deriv {a b : PS ℚ} (hc : constantCoeff a=constantCoeff b)
    (hd : derivative ℚ a=derivative ℚ b) : a=b := by
  ext n
  cases n with
  | zero => simpa only [coeff_zero_eq_constantCoeff_apply] using hc
  | succ n =>
    have h:=congrArg (coeff n) hd
    simp only [coeff_derivative] at h
    exact mul_right_cancel₀ (by positivity : (n:ℚ)+1≠0) h

theorem original_fixed {k : ℕ} {p : Pair ℚ} (h : Defines k p) : p=step k p := by
  obtain ⟨a,b⟩ := p
  obtain ⟨⟨ha,hb⟩,hd,hinv,_⟩ := h
  have fa := (first_eq_iff ha).mp hinv
  change a=X+C ((k+1:ℕ):ℚ)*(subst a a*(subst a b)^k) at fa
  apply Prod.ext fa
  apply eq_of_deriv
  · simp [step,comp_constant ha,ha,hb]
  · have hs:=HasSubst.of_constantCoeff_zero' ha
    change derivative ℚ b=derivative ℚ (X^2-(a-X)^2+(subst a b)^(k+1))
    change derivative ℚ b=2*a at hd
    simp only [map_add,map_sub,derivative_pow,derivative_X,derivative_subst hs,hd,subst_mul hs,subst_two hs,
      Nat.add_sub_cancel,Nat.reduceSubDiff,Nat.cast_ofNat,pow_one,mul_one]
    rw [show (C ((k+1:ℕ):ℚ):PS ℚ)=((k+1:ℕ):PS ℚ) by simp] at fa
    linear_combination 2*(derivative ℚ a)*fa

theorem integer_origin {k : ℕ} (hk : 0<k) {p : Pair ℚ} (h : Defines k p) :
    p=transfer (Int.castRingHom ℚ) (canonical ℤ k) := by
  rw [transfer_canonical _ hk]
  exact fixed_unique hk h.1 (canonical_normal _) (original_fixed h) (canonical_fixed hk)

end
end Conjectures.Reversion
