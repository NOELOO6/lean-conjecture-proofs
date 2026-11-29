module

public import Conjectures.SquareDiagonalFixedPoint
public import Conjectures.BinaryFrobenius
public import Mathlib.RingTheory.PowerSeries.Catalan

/-! # The binary solution expressed in terms of the Catalan series

In characteristic two, C = 1 + xC². The proposed unit series is
(1+x)²C³. For an odd diagonal exponent its geometric factor reduces
to 1+(C+1)³. For an even exponent the derivative reduces to F′ = FC.
In both cases only prohibited parity classes remain.
-/

@[expose] public section
namespace Conjectures.SquareDiagonal
open PowerSeries
open scoped PowerSeries
noncomputable section
abbrev B := (ZMod 2)⟦X⟧
abbrev E := Hanna.Binary.E
abbrev square := Hanna.Binary.square
abbrev two_zero := Hanna.Binary.two_zero

def cat : B := PowerSeries.map (Nat.castRingHom (ZMod 2)) catalanSeries
def target : B := (1+X)^2*cat^3

theorem cat_eq : cat=1+X*cat^2 := by
  have h:=congrArg (PowerSeries.map (Nat.castRingHom (ZMod 2))) catalanSeries_sq_mul_X_add_one
  simpa only [map_add,map_one,map_mul,map_X,map_pow,add_comm,mul_comm,cat] using h.symm

theorem cat_shift : cat+1=X*cat^2 := by linear_combination cat_eq+two_zero

theorem cat_derivative : derivative (ZMod 2) cat=cat^2 := by
  have h:=congrArg (derivative (ZMod 2)) cat_eq
  simpa only [map_add,derivative_one,zero_add,Derivation.leibniz,derivative_pow,
    derivative_X,smul_eq_mul,Nat.cast_ofNat,two_zero,zero_mul,mul_zero,mul_one,add_zero,zero_add] using h

theorem target_derivative : derivative (ZMod 2) target=target*cat := by
  have three : (3:B)=1 := by linear_combination two_zero
  simp only [target,Derivation.leibniz,smul_eq_mul,derivative_pow,Nat.cast_ofNat,two_zero,zero_mul,mul_zero,
    zero_add,add_zero,Nat.reduceSubDiff,cat_derivative,three,one_mul]
  ring

theorem target_const : constantCoeff target=1 := by
  have cc:=congrArg constantCoeff cat_eq
  simp only [map_add,map_mul,map_one,constantCoeff_X,zero_mul,add_zero] at cc
  simp [target,cc]

theorem target_geom : target*geom (1:ZMod 2)=1+(cat+1)^3 := by
  have g : (1+X)*geom (1:ZMod 2)=1 := by
    have h:=geom_inverse (1:ZMod 2)
    simp only [map_one,one_mul] at h
    linear_combination h+(X*geom 1)*two_zero
  have c : (1+X)*cat^3=1+(cat+1)^3 := by
    linear_combination -cat*cat_eq-(cat^2+2*cat+1)*two_zero
  unfold target
  linear_combination ((1+X)*cat^3)*g+c

theorem sparse_power (f : B) {L : ℕ} (hL : 2 ∣ L) (m : ℕ) (hm : 0<m) :
    coeff m (f^(m*L))=0 := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases h : 2 ∣ m
    · obtain ⟨s,rfl⟩ := h
      rw [Nat.mul_assoc,Hanna.Binary.double_pow,coeff_expand_mul]
      exact ih s (by omega) (by omega)
    · obtain ⟨t,ht⟩ := hL
      rw [show m*L=2*(m*t) by rw [ht]; ac_rfl,Hanna.Binary.double_pow]
      exact coeff_expand_of_not_dvd _ _ _ h

theorem odd_shift (f : B) (s m : ℕ) (hs : s%2=1) (hm : m%2=0) :
    coeff m (X^s*E f)=0 := by
  rw [coeff_X_pow_mul']
  split_ifs with h
  · exact coeff_expand_of_not_dvd _ _ _ (by omega)
  · rfl

theorem degree_nat (j : ℕ) : degree j=(j+1)*(j+3)+1 := by unfold degree; ring

theorem target_diagonal (j : ℕ) : diagonal target j=0 := by
  by_cases h : j%2=0
  · have hd : 2 ∣ degree j := by
      have e : 2 ∣ j+2 := by omega
      exact e.trans (by unfold degree; exact dvd_pow_self _ (by decide))
    have dz : (degree j:ZMod 2)=0 := (ZMod.natCast_eq_zero_iff ..).mpr hd
    have ji : (j:ZMod 2)=0 := (ZMod.natCast_eq_zero_iff ..).mpr (by omega)
    have e:=quotient_index target j
    simp only [ji,zero_add,one_mul,target_derivative] at e
    have dpos : 0<degree j := by unfold degree; positivity
    rw [← mul_assoc,← pow_succ,show degree j-1+1=degree j by omega] at e
    have gz : geom (0:ZMod 2)=1 := by simpa only [map_zero,zero_mul,add_zero] using geom_expand (0:ZMod 2)
    rw [diagonal,e,dz,gz,mul_one,← map_add,← mul_one (target^degree j)] 
    have p : target^degree j*cat+target^degree j=target^degree j*(cat+1) := by ring
    first | rw [mul_one,p] | rw [p]
    obtain ⟨t,ht⟩ := hd
    rw [ht,Hanna.Binary.double_pow,cat_shift,square]
    have q : E (target^t)*(X*E cat)=X^1*E (target^t*cat) := by rw [map_mul]; ring
    rw [q,odd_shift _ _ _ (by decide) h]
  · have odd : j%2=1 := by omega
    have m : (j+1)%2=0 := by omega
    have l : 2 ∣ j+3 := by omega
    have dm : degree j%2=1 := by rw [degree_nat,Nat.add_mod,Nat.mul_mod,m]; omega
    have one : (degree j:ZMod 2)=1 := by
      rw [← ZMod.natCast_mod (degree j) 2,dm]; rfl
    have e:=diagonal_mul target j
    rw [one,one_mul,degree_nat,pow_succ,mul_assoc,target_geom,mul_add,mul_one,map_add,
      sparse_power target l _ (by omega),zero_add] at e
    have div : 2 ∣ (j+1)*(j+3) := dvd_mul_of_dvd_right l _
    obtain ⟨t,ht⟩ := div
    rw [ht,Hanna.Binary.double_pow,cat_shift,square,mul_pow,← map_pow] at e
    have q : E (target^t)*(X^3*E (cat^3))=X^3*E (target^t*cat^3) := by rw [map_mul]; ring
    rw [q,odd_shift _ _ _ (by decide) m] at e
    exact e

theorem target_eq : unitSeries (canonical (ZMod 2))=target := by
  obtain ⟨v,hv⟩ := X_dvd_iff.mpr (show constantCoeff (target-1)=0 by simp [target_const])
  have e : unitSeries v=target := by unfold unitSeries; linear_combination -hv
  rw [← canonical_unique (v:=v) (by intro j; rw [e]; exact target_diagonal j),e]

end
end Conjectures.SquareDiagonal
