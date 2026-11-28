module

public import Conjectures.HerscoviciInsertions
public import Mathlib.Algebra.Polynomial.Derivation

/-! # Weighted insertion and the autonomous differential operator

Write L=1+x and M=1+tx. When Dx=L²M², differentiating a power
of L gives one type of insertion, and differentiating a power
of M gives the other. The coefficients count the insertion slots.
-/

@[expose] public section
namespace Conjectures.Herscovici
open Finset
noncomputable section

def fieldPoly {A : Type*} [CommSemiring A] (t x : A) := (1+x)^2*(1+t*x)^2

def monomial {A : Type*} [CommSemiring A] (t x : A) (n k : ℕ) :=
  (1+x)^(n+2+k)*(1+t*x)^(2*n+2-k)*t^k

section
variable {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
  (D : Derivation R A A) (t x : A) (ht : D t=0) (hx : D x=fieldPoly t x)

include ht hx in
theorem product_step (p q k : ℕ) :
    D ((1+x)^(p+1)*(1+t*x)^(q+1)*t^k)=
      ((p+1 : ℕ) : A)*((1+x)^(p+2)*(1+t*x)^(q+3)*t^k)+
      ((q+1 : ℕ) : A)*((1+x)^(p+3)*(1+t*x)^(q+2)*t^(k+1)) := by
  simp only [Derivation.leibniz,Derivation.leibniz_pow,map_add,Derivation.map_one_eq_zero,
    ht,hx,zero_add,smul_zero,add_zero,Nat.add_sub_cancel,nsmul_eq_mul,smul_eq_mul,
    mul_zero,fieldPoly,Nat.cast_add,Nat.cast_one]
  simp only [pow_succ]
  ring

include ht hx in
theorem monomial_step (n k : ℕ) (hk : k ≤ n) :
    D (monomial t x n k)=
      (n+2+k) • monomial t x (n+1) k+
      (2*n+2-k) • monomial t x (n+1) (k+1) := by
  have h := product_step D t x ht hx (n+1+k) (2*n+1-k) k
  rw [show n+1+k+1=n+2+k by omega,
    show 2*n+1-k+1=2*n+2-k by omega,
    show n+1+k+2=(n+1)+2+k by omega,
    show 2*n+1-k+3=2*(n+1)+2-k by omega,
    show n+1+k+3=(n+1)+2+(k+1) by omega,
    show 2*n+1-k+2=2*(n+1)+2-(k+1) by omega] at h
  simpa only [monomial,nsmul_eq_mul] using h

def stateSum (n : ℕ) := ∑ h : History n, monomial t x n (ascents n h).card

include ht hx in
theorem differential_count (n : ℕ) : D^[n] (fieldPoly t x)=stateSum t x n := by
  induction n with
  | zero =>
    change fieldPoly t x = ∑ _ : Unit, monomial t x 0 0
    simp [fieldPoly,monomial]
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih]
    change D (∑ h : History n, monomial t x n (ascents n h).card)=
      ∑ p : History n × Slot n, monomial t x (n+1) (extend (ascents n p.1) p.2).card
    rw [map_sum,Fintype.sum_prod_type]
    apply sum_congr rfl
    intro h _
    rw [insertion_sum (ascents n h) (monomial t x (n+1))]
    apply monomial_step D t x ht hx
    simpa only [Fintype.card_fin] using (ascents n h).card_le_univ

end

end
end Conjectures.Herscovici
