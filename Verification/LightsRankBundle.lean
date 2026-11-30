import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Data.Nat.Init
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic


namespace LightsOut
open Polynomial
open scoped Polynomial

/-- The Fibonacci polynomial evaluated at an arbitrary ring element. -/
def fibEval {R : Type*} [Semiring R] (x : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n+2 => x*fibEval x (n+1)+fibEval x n

@[simp] theorem fib_zero {R : Type*} [Semiring R] (x : R) : fibEval x 0=0 := rfl
@[simp] theorem fib_one {R : Type*} [Semiring R] (x : R) : fibEval x 1=1 := rfl
theorem fib_next {R : Type*} [Semiring R] (x : R) (n : ℕ) :
    fibEval x (n+2)=x*fibEval x (n+1)+fibEval x n := rfl

theorem fib_map {R S : Type*} [Semiring R] [Semiring S] (g : R →+* S) (x : R) :
    ∀ n, g (fibEval x n)=fibEval (g x) n :=
  Nat.twoStepInduction (by simp) (by simp) (fun n a b => by simp only [fib_next,map_add,map_mul,a,b])

theorem fib_add {R : Type*} [CommSemiring R] (x : R) (m : ℕ) : ∀ n,
    fibEval x (m+n+1) = fibEval x (m+1)*fibEval x (n+1)+fibEval x m*fibEval x n :=
  Nat.twoStepInduction (by simp) (by
      change fibEval x (m+2) = fibEval x (m+1)*fibEval x 2+fibEval x m*fibEval x 1
      rw [fib_next x m,fib_next x 0]
      simp [mul_comm])
    (fun n a b => by
      change fibEval x ((m+n+1)+2) = _
      rw [fib_next]
      change x*fibEval x (m+(n+1)+1)+fibEval x (m+n+1) = _
      rw [a,b]
      rw [show n+2+1=(n+1)+2 by omega,fib_next x (n+1),fib_next x n]
      ring)

/-- A zero of the sequence gives a projective period. -/
theorem shift_at_zero {R : Type*} [CommSemiring R] (x : R) (m : ℕ)
    (hm : fibEval x m=0) : ∀ n, fibEval x (m+n)=fibEval x (m+1)*fibEval x n := by
  intro n
  cases n with
  | zero => simp [hm]
  | succ n => simpa [hm,Nat.add_assoc] using fib_add x m n

/-- If the first positive zero occurs at m and the next value is a unit,
then all the zeros have indices divisible by m. -/
theorem zero_index {R : Type*} [CommSemiring R]
    (x : R) (m : ℕ) (hm : 0 < m) (zero_m : fibEval x m=0)
    (unit_m : IsUnit (fibEval x (m+1))) (small : ∀ j, 0<j → j<m → fibEval x j ≠ 0) :
    ∀ n, fibEval x n=0 ↔ m ∣ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases short : n<m
    · by_cases zn : n=0
      · simp [zn]
      · exact iff_of_false (small n (by omega) short) (fun h => (not_le_of_gt short) (Nat.le_of_dvd (by omega) h))
    · have eqn : m+(n-m)=n := by omega
      have shift := shift_at_zero x m zero_m (n-m)
      rw [eqn] at shift
      rw [shift,unit_m.mul_right_eq_zero,ih (n-m) (by omega)]
      constructor
      · intro h; exact eqn ▸ dvd_add dvd_rfl h
      · intro h; exact Nat.dvd_sub h dvd_rfl

#print axioms zero_index
end LightsOut

namespace LightsRank
open LightsOut Polynomial
open scoped Polynomial
abbrev K := ZMod 2

theorem consecutive {R : Type*} [CommRing R] (x : R) : ∀ n,
    IsCoprime (fibEval x n) (fibEval x (n+1)) := by
  intro n
  induction n with
  | zero => simp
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
  have short (i : ℕ) (hi : 0<i) (lt : i<j) : fibEval x i≠0 := by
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
        simpa [translate_twice,translate] using ht)
      have one (y : K) (hy : y≠0) : y=1 := by fin_cases y <;> simp_all
      rw [one _ (leadingCoeff_ne_zero.mpr tz),one _ (leadingCoeff_ne_zero.mpr z)]

#print axioms certify_period
#print axioms common_invariant
end LightsRank