module

public import Conjectures.SquareDiagonalCore

/-! # Unique solution of the square-exponent diagonal equations

Changing one coefficient of F changes the normalized equation in that
degree by precisely the same amount. The associated iteration gains
one known coefficient at each step and commutes with maps of rings.
-/

@[expose] public section
namespace Conjectures.SquareDiagonal
open PowerSeries SeriesFixedPoint
open scoped PowerSeries
noncomputable section
variable {R S : Type*} [CommRing R] [CommRing S]

def unitSeries (v : PowerSeries R) : PowerSeries R := 1+X*v

theorem unitSeries_const (v : PowerSeries R) : constantCoeff (unitSeries v)=1 := by simp [unitSeries]

theorem leading_coeff (n : ℕ) (v : PowerSeries R) : coeff n (X^n*v)=constantCoeff v := by
  rw [coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,coeff_zero_eq_constantCoeff_apply]

theorem lower_coeff (j : ℕ) (v : PowerSeries R) : coeff j (X^(j+1)*v)=0 := by
  rw [coeff_X_pow_mul',if_neg (by omega)]

private theorem leading_power_difference {R : Type*} [CommRing R] {v w t : R⟦X⟧}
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

theorem diagonal_difference {a b t : PowerSeries R} (ha : constantCoeff a=1) (hb : constantCoeff b=1)
    (j : ℕ) (h : a-b=X^(j+1)*t) :
    diagonal a j-diagonal b j=constantCoeff t := by
  obtain ⟨u,hu,hu₀⟩ := leading_power_difference ha hb h (degree j)
  obtain ⟨v,hv,_⟩ := leading_power_difference ha hb h (degree j-1)
  have raw := congrArg (coeff (j+1)) hu
  rw [map_sub,leading_coeff,hu₀] at raw
  have low : a^degree j*geom (degree j:R)-b^degree j*geom (degree j:R)=
      X^(j+1)*(u*geom (degree j:R)) := by rw [← sub_mul,hu,mul_assoc]
  have last := congrArg (coeff j) low
  rw [map_sub,lower_coeff] at last
  have hd := congrArg (derivative R) h
  simp only [map_sub,Derivation.leibniz,derivative_pow,derivative_X,mul_one,smul_eq_mul] at hd
  have lead : a^(degree j-1)*derivative R a-b^(degree j-1)*derivative R b=
      X^j*(((j+1:ℕ):PowerSeries R)*b^(degree j-1)*t)+
      X^(j+1)*(v*derivative R a+b^(degree j-1)*derivative R t) := by
    calc _ = (a^(degree j-1)-b^(degree j-1))*derivative R a+
          b^(degree j-1)*(derivative R a-derivative R b) := by ring
         _ = _ := by rw [hv,hd]; simp only [Nat.add_sub_cancel]; ring
  have curr := congrArg (coeff j) lead
  rw [map_sub,map_add,leading_coeff,lower_coeff,add_zero] at curr
  simp only [map_mul,map_add,map_one,map_natCast,map_pow,hb,one_pow,mul_one,Nat.cast_succ] at curr
  unfold diagonal quotient
  linear_combination raw+last-((j:R)+3)*curr+constantCoeff t*degree_eq (R:=R) j

def step (v : PowerSeries R) : PowerSeries R :=
  mk fun j => coeff j v-diagonal (unitSeries v) j

theorem step_same (j : ℕ) {a b : PowerSeries R} (h : Agree j a b) :
    coeff j (step a)=coeff j (step b) := by
  obtain ⟨t,ht⟩ := h
  have d : unitSeries a-unitSeries b=X^(j+1)*t := by
    calc _ = X*(a-b) := by unfold unitSeries; ring
         _ = _ := by rw [ht,pow_succ']; ring
  have f:=diagonal_difference (unitSeries_const a) (unitSeries_const b) j d
  have e:=congrArg (coeff j) ht
  rw [map_sub,leading_coeff] at e
  simp only [step,coeff_mk]
  linear_combination e-f

theorem contracting : Contracting (step (R:=R)) := by
  intro n a b h
  apply (coefficients ..).mpr
  intro j hj
  apply step_same
  exact (coefficients ..).mpr (fun i hi => (coefficients ..).mp h i (by omega))

def canonical (R : Type*) [CommRing R] : PowerSeries R := limit step

theorem fixed_diagonal (v : PowerSeries R) :
    v=step v ↔ ∀ j, diagonal (unitSeries v) j=0 := by
  constructor
  · intro h j
    have e:=congrArg (coeff j) h
    simp only [step,coeff_mk] at e
    linear_combination e
  · intro h
    ext j
    simp only [step,coeff_mk,h,sub_zero]

theorem canonical_diagonal (j : ℕ) : diagonal (unitSeries (canonical R)) j=0 :=
  (fixed_diagonal _).mp (fixed contracting) j

theorem canonical_unique {v : PowerSeries R} (h : ∀ j,diagonal (unitSeries v) j=0) :
    v=canonical R := unique contracting ((fixed_diagonal _).mpr h)

theorem unitSeries_map (φ : R →+* S) (v : PowerSeries R) :
    map φ (unitSeries v)=unitSeries (map φ v) := by simp [unitSeries]

theorem canonical_map (φ : R →+* S) : map φ (canonical R)=canonical S := by
  apply canonical_unique
  intro j
  rw [← unitSeries_map,diagonal_map,canonical_diagonal,map_zero]

end
end Conjectures.SquareDiagonal
