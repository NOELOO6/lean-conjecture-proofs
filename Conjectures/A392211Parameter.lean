import Conjectures.PowerSeriesFixedPoint
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Manyama’s algebraic generating series A392211

The rational parametrization is X = t(1−4t²)/(1+t²)² and
A = (t+t²)/(1+t²). The parameter is odd. The listed quartic singles out
the desired series with constant coefficient zero. The construction also
recovers the square root relating A(X) and A(−X).
-/

namespace A392211
open PowerSeries Conjectures.SeriesFixedPoint
open scoped PowerSeries
noncomputable section

private def update (u : ℚ⟦X⟧) := 1+X^2*(2*u^2+X^2*u^4+4*u^3)

private theorem contracts : Contracting update := by
  rintro n a b ⟨c,hc⟩
  let p := 2*(a+b)+X^2*(a^3+a^2*b+a*b^2+b^3)+4*(a^2+a*b+b^2)
  refine ⟨X*c*p,?_⟩
  simp only [update,pow_succ X n]
  dsimp only [p]
  linear_combination X^2*(2*(a+b)+X^2*(a^3+a^2*b+a*b^2+b^3)+4*(a^2+a*b+b^2))*hc

private def u : ℚ⟦X⟧ := limit update
private theorem eu : u=1+X^2*(2*u^2+X^2*u^4+4*u^3) := fixed contracts

/-- Odd parameter with leading term X. -/
def t : ℚ⟦X⟧ := X*u

def d : ℚ⟦X⟧ := 1+t^2
def v : ℚ⟦X⟧ := 1-15*t^2+4*t^4
def r : ℚ⟦X⟧ := t*(1-4*t^2)

theorem t_zero : constantCoeff t = 0 := by simp [t]
theorem d_zero : constantCoeff d = 1 := by simp [d,t_zero]
theorem v_zero : constantCoeff v = 1 := by simp [v,t_zero,map_ofNat]

theorem d_ne : d ≠ 0 := by
  intro h
  have := d_zero
  simp [h] at this

theorem v_ne : v ≠ 0 := by
  intro h
  have := v_zero
  simp [h] at this

theorem parameter_equation : X*d^2=r := by
  dsimp [d,r,t]
  linear_combination -X*eu

private theorem u_even : rescale (-1) u=u := by
  apply unique contracts
  have h := congrArg (rescale (-1:ℚ)) eu
  simp only [map_add,map_mul,map_pow,map_ofNat,map_one,rescale_neg_one_X,even_two.neg_pow] at h
  exact h

theorem t_odd : rescale (-1) t = -t := by
  simp only [t,map_mul,rescale_neg_one_X,u_even,neg_mul]

/-- The zero-constant branch of the source's quartic equation. -/
def F : ℚ⟦X⟧ := (t+t^2)*d⁻¹

theorem F_zero : constantCoeff F=0 := by simp [F,t_zero]
theorem F_eq : d*F=t+t^2 := by
  rw [F,mul_left_comm,PowerSeries.mul_inv_cancel _ (by simp [d_zero]),mul_one]

theorem F_neg : d*rescale (-1) F=t^2-t := by
  have h := congrArg (rescale (-1:ℚ)) F_eq
  have hd : rescale (-1) d = d := by simp [d,t_odd]
  simp only [map_mul,hd,map_add,map_pow,t_odd,even_two.neg_pow] at h
  linear_combination h

def quartic (S : ℚ⟦X⟧) : ℚ⟦X⟧ :=
  25*S^4-35*S^3+(7+20*X)*S^2+(3-14*X)*S-(3*X-4*X^2)

theorem algebraic : quartic F=0 := by
  apply mul_left_cancel₀ (a := d^4) (pow_ne_zero _ d_ne)
  rw [mul_zero]
  calc
    d^4*quartic F =
        25*(d*F)^4-35*d*(d*F)^3+7*d^2*(d*F)^2+20*(X*d^2)*(d*F)^2+
        3*d^3*(d*F)-14*(X*d^2)*d*(d*F)-3*(X*d^2)*d^2+4*(X*d^2)^2 := by
          dsimp [quartic]; ring
    _ = 0 := by rw [F_eq,parameter_equation]; dsimp [d,r]; ring

theorem unique_quartic {S : ℚ⟦X⟧} (hc : constantCoeff S=0) (hs : quartic S=0) : S=F := by
  let H := 25*(S^3+S^2*F+S*F^2+F^3)-35*(S^2+S*F+F^2)+(7+20*X)*(S+F)+(3-14*X)
  have hH : H≠0 := by
    intro h
    have := congrArg (constantCoeff (R := ℚ)) h
    norm_num [H,hc,F_zero,map_ofNat] at this
  have h : (S-F)*H=0 := by
    calc _ = quartic S-quartic F := by dsimp [H,quartic]; ring
         _ = 0 := by rw [hs,algebraic,sub_zero]
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hH)

/-- The square root in the original functional equation, normalized at X=0. -/
theorem original_radical : ∃! R : ℚ⟦X⟧,
    constantCoeff R=1 ∧ R^2=1+4*rescale (-1) F-4*(rescale (-1) F)^2 ∧ 2*F=1-R := by
  refine ⟨1-2*F,⟨by simp [F_zero,map_ofNat],?_,by ring⟩,?_⟩
  · apply mul_left_cancel₀ (a := d^2) (pow_ne_zero _ d_ne)
    calc
      d^2*(1-2*F)^2=(d-2*(d*F))^2 := by ring
      _ = d^2+4*d*(d*rescale (-1) F)-4*(d*rescale (-1) F)^2 := by
        rw [F_eq,F_neg]; dsimp [d]; ring
      _ = _ := by ring
  · rintro R ⟨_,_,h⟩
    linear_combination h

abbrev E : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧ := (X : ℚ⟦X⟧) • derivative ℚ

theorem velocity : v*E t=r*d := by
  have ex : E X=X := by simp [E,Derivation.smul_apply,smul_eq_mul]
  have e4 : E 4=0 := E.map_natCast 4
  have h := congrArg E parameter_equation
  simp only [d,r,Derivation.leibniz,Derivation.leibniz_pow,map_add,map_sub,ex,
    Derivation.map_one_eq_zero,e4,smul_eq_mul,nsmul_eq_mul,zero_add,add_zero,mul_zero] at h
  have hp := parameter_equation
  dsimp only [d,r,v] at hp ⊢
  linear_combination -(1+t^2)*h + (4*t*(E t)+1+t^2)*hp

#print axioms algebraic
#print axioms original_radical
#print axioms velocity
end
end A392211
