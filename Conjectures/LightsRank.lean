import Conjectures.LightsPolynomial
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.CharP.Two
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

namespace LightsRank
open LightsOut Polynomial
open scoped Polynomial
abbrev K := ZMod 2

theorem consecutive {R : Type*} [CommRing R] (x : R) : ∀ n,
    IsCoprime (fibEval x n) (fibEval x (n+1)) := by
  intro n
  induction n with
  | zero => exact isCoprime_one_right
  | succ n ih =>
    rw [show n+1+1=n+2 by omega,fib_next]
    exact ih.symm.mul_add_right_right x

theorem multiple_zero {R : Type*} [CommSemiring R] (x : R) {m n : ℕ}
    (h : fibEval x m=0) (d : m ∣ n) : fibEval x n=0 := by
  obtain ⟨k,rfl⟩ := d
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ,Nat.add_comm,shift_at_zero x m h,ih,mul_zero]

/-- Testing the maximal proper divisors certifies the first zero and every
subsequent zero, even if the coefficient ring has zero divisors. -/
theorem certify_period {R : Type*} [CommRing R] (x : R) (m : ℕ) (pos : 0<m)
    (zero : fibEval x m=0)
    (primeTests : ∀ p, p.Prime → p ∣ m → fibEval x (m/p)≠0) :
    ∀ N, fibEval x N=0 ↔ m ∣ N := by
  classical
  let ex : ∃ j, 0<j ∧ fibEval x j=0 := ⟨m,pos,zero⟩
  let j := Nat.find ex
  have hj : 0<j ∧ fibEval x j=0 := Nat.find_spec ex
  have unit : IsUnit (fibEval x (j+1)) := by
    have cp := consecutive x j
    rw [hj.2,isCoprime_zero_left] at cp
    exact cp
  have short (i : ℕ) (hi : 0 < i) (lt : i<j) : fibEval x i≠0 := by
    intro e
    have h := Nat.find_min' ex ⟨hi,e⟩
    omega
  have all := zero_index x j hj.1 hj.2 unit short
  have div := (all m).mp zero
  obtain ⟨c,hc⟩ := div
  have c1 : c=1 := by
    by_contra neq
    let p := c.minFac
    have hprime : p.Prime := Nat.minFac_prime neq
    have pc : p ∣ c := Nat.minFac_dvd _
    have pm : p ∣ m := hc ▸ dvd_mul_of_dvd_right pc _
    apply primeTests p hprime pm
    apply (all _).mpr
    rw [hc,Nat.mul_div_assoc j pc]
    exact dvd_mul_right _ _
  have jm : j=m := by simpa [c1] using hc.symm
  simpa [←jm] using all

theorem fib_odd_double {R : Type*} [CommSemiring R] (x : R) (n : ℕ) :
    fibEval x (2*n+1) = fibEval x n ^2 + fibEval x (n+1)^2 := by
  rw [show 2*n+1=n+n+1 by omega,fib_add]
  ring

theorem fib_even_double {R : Type*} [CommSemiring R] (x : R) (two : ∀a:R, a+a=0) (n : ℕ) :
    fibEval x (2*n)=x*fibEval x n^2 := by
  cases n with
  | zero => simp
  | succ n =>
    rw [show 2*(n+1)=(n+1)+n+1 by omega,fib_add, fib_next x n]
    calc
      _ = x*fibEval x (n+1)^2 + (fibEval x n*fibEval x (n+1)+fibEval x n*fibEval x (n+1)) := by ring
      _ = _ := by rw [two,add_zero]

noncomputable def fibP (N : ℕ) : K[X] := fibEval X N
noncomputable def translate (f : K[X]) := f.comp (X+1)
noncomputable def common (N : ℕ) := GCDMonoid.gcd (fibP N) (translate (fibP N))

theorem translate_twice (f : K[X]) : translate (translate f)=f := by
  simp [translate,comp_assoc,add_comp,add_assoc,CharTwo.add_self_eq_zero]

theorem translate_dvd {f g : K[X]} (h : f ∣ g) : translate f ∣ translate g := by
  obtain ⟨a,rfl⟩ := h
  exact ⟨translate a,mul_comp _ _ _⟩

theorem common_invariant (N : ℕ) : translate (common N)=common N := by
  have p : common N ∣ fibP N := gcd_dvd_left _ _
  have q : common N ∣ translate (fibP N) := gcd_dvd_right _ _
  have r := translate_dvd q
  rw [translate_twice] at r
  have d : translate (common N) ∣ common N := dvd_gcd r (translate_dvd p)
  apply eq_of_dvd_of_natDegree_le_of_leadingCoeff d
  · simp only [translate,natDegree_comp,show (X+1 : K[X]).natDegree=1 from natDegree_X_add_C 1,mul_one,le_refl]
  · by_cases z : common N=0
    · simp [z,translate]
    · have tz : translate (common N)≠0 := fun eq => z (by
        have ht := congrArg translate eq
        rw [translate_twice] at ht
        simpa [translate] using ht)
      have only : ∀ y : K, y≠0 → y=1 := by decide
      have one := only
      rw [one _ (leadingCoeff_ne_zero.mpr tz),one _ (leadingCoeff_ne_zero.mpr z)]

#print axioms certify_period
#print axioms common_invariant
end LightsRank
