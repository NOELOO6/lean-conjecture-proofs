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

namespace LightsBits
open Polynomial
open scoped Polynomial
abbrev K := ZMod 2
abbrev Bits := List Bool

def bit (b : Bool) : K := if b then 1 else 0
noncomputable def poly : Bits → K[X]
  | [] => 0
  | b::s => C (bit b) + X*poly s

def digit : Bits → ℕ → Bool
  | [],_ => false
  | b::_,0 => b
  | _::s,k+1 => digit s k

theorem digit_out (s : Bits) (k : ℕ) (h : s.length≤k) : digit s k=false := by
  induction s generalizing k with
  | nil => rfl
  | cons b s ih =>
    cases k with
    | zero => simp at h
    | succ k => apply ih; simp at h; omega

theorem coeff (s : Bits) (k : ℕ) : (poly s).coeff k=bit (digit s k) := by
  induction s generalizing k with
  | nil => simp [poly,digit,bit]
  | cons a s ih =>
    cases k with
    | zero => simp [poly,digit]
    | succ k => simp [poly,digit,coeff_X_mul,ih]

def same (s t : Bits) : Bool :=
  (List.range (max s.length t.length)).all fun k => digit s k == digit t k

theorem same_iff (s t : Bits) : same s t=true ↔ poly s=poly t := by
  constructor
  · intro h
    ext k
    rw [coeff,coeff]
    by_cases hk : k<max s.length t.length
    · have de := List.all_eq_true.mp h k (List.mem_range.mpr hk)
      exact congrArg bit (beq_iff_eq.mp de)
    · rw [digit_out _ _ (by omega),digit_out _ _ (by omega)]
  · intro eq
    apply List.all_eq_true.mpr
    intro k _
    apply beq_iff_eq.mpr
    have e := congrArg (fun p : K[X] => p.coeff k) eq
    simp only [coeff] at e
    cases h : digit s k <;> cases h' : digit t k <;> simp_all [bit]

def trim : Bits → Bits
  | [] => []
  | b::s => let t:=trim s; if !b && t.isEmpty then [] else b::t

theorem poly_trim (s : Bits) : poly (trim s)=poly s := by
  induction s with
  | nil => rfl
  | cons b s ih =>
    cases b with
    | true => simp [trim,poly,ih]
    | false =>
      cases h : trim s with
      | nil => simp [h,poly] at ih; simp [trim,h,poly,bit,←ih]
      | cons x xs => simp [trim,h,poly,bit,←ih]

def plus : Bits → Bits → Bits
  | [],t => t
  | s,[] => s
  | b::s,c::t => (b.xor c)::plus s t

theorem poly_plus (s t : Bits) : poly (plus s t)=poly s+poly t := by
  induction s generalizing t with
  | nil => simp [plus,poly]
  | cons b s ih =>
    cases t with
    | nil => simp [plus,poly]
    | cons c t =>
      have hb : bit (b.xor c)=bit b+bit c := by cases b <;> cases c <;> decide
      simp only [plus,poly,ih,hb,map_add,mul_add]
      abel

def times : Bits → Bits → Bits
  | [],_ => []
  | b::s,t => plus (if b then t else []) (false::times s t)

theorem poly_times (s t : Bits) : poly (times s t)=poly s*poly t := by
  induction s with
  | nil => simp [times,poly]
  | cons b s ih =>
    cases b <;> simp [times,poly_plus,poly,bit,ih,add_mul,mul_assoc]

/-- Horner reduction. Every xor with g preserves the value in its quotient. -/
def reduce (g : Bits) : Bits → Bits
  | [] => []
  | b::s =>
    let z:=trim (b::reduce g s)
    if g.length≤z.length then trim (plus z g) else z

theorem mk_reduce (g s : Bits) :
    AdjoinRoot.mk (poly g) (poly (reduce g s))=AdjoinRoot.mk (poly g) (poly s) := by
  induction s with
  | nil => rfl
  | cons b s ih =>
    rw [reduce]
    split <;> simp only [poly_trim,poly_plus,map_add,AdjoinRoot.mk_self,add_zero,poly,map_mul,ih]

theorem short_ne {g r : Bits} (gdeg : ℕ) (hd : (poly g).natDegree=gdeg)
    (small : r.length≤gdeg) (nz : same r []=false) :
    AdjoinRoot.mk (poly g) (poly r)≠0 := by
  have hn : poly r≠0 := by
    intro e
    have t := (same_iff r []).mpr e
    simp [nz] at t
  intro zero
  have dvd := AdjoinRoot.mk_eq_zero.mp zero
  have lt := natDegree_le_of_dvd dvd hn
  have cz : (poly r).coeff (poly r).natDegree=0 := by
    rw [coeff,digit_out _ _ (by omega)]; rfl
  exact (leadingCoeff_ne_zero.mpr hn) (coeff_natDegree.symm.trans cz)

#print axioms mk_reduce
#print axioms short_ne
end LightsBits

namespace LightsModFib
open LightsBits LightsRank LightsOut Polynomial
open scoped Polynomial

/-- Fast doubling, with a fixed number of binary digits. Doubling is checked
in the quotient by an arbitrary binary polynomial. -/
def pair (g x : Bits) : ℕ → ℕ → Bits × Bits
  | 0,_ => ([],[true])
  | h+1,n =>
    let (a,b):=pair g x h (n/2)
    let aa:=reduce g (times a a)
    let bb:=reduce g (times b b)
    let mid:=reduce g (plus aa bb)
    if n%2=0 then (reduce g (times x aa),mid) else (mid,reduce g (times x bb))

noncomputable def atRoot (g s : Bits) := AdjoinRoot.mk (poly g) (poly s)

theorem weak_two (g : Bits) (a : AdjoinRoot (poly g)) : a+a=0 := by
  obtain ⟨p,rfl⟩ := AdjoinRoot.mk_surjective a
  rw [←map_add,CharTwo.add_self_eq_zero,map_zero]

theorem pair_ok (g x : Bits) (h n : ℕ) (size : n<2^h) :
    atRoot g (pair g x h n).1 = fibEval (atRoot g x) n ∧
    atRoot g (pair g x h n).2 = fibEval (atRoot g x) (n+1) := by
  induction h generalizing n with
  | zero =>
    have z : n=0 := by simpa using size
    subst n
    simp [pair,atRoot,poly,bit]
  | succ h ih =>
    have limit : n/2<2^h := by rw [pow_succ] at size; omega
    obtain ⟨a,b⟩ := ih (n/2) limit
    have add (s t : Bits) : atRoot g (reduce g (plus s t)) = atRoot g s+atRoot g t := by
      unfold atRoot; rw [mk_reduce,poly_plus,map_add]
    have mul (s t : Bits) : atRoot g (reduce g (times s t)) = atRoot g s*atRoot g t := by
      unfold atRoot; rw [mk_reduce,poly_times,map_mul]
    by_cases even : n%2=0
    · have e : n=2*(n/2) := by omega
      have e1 : n+1=2*(n/2)+1 := by omega
      simp only [pair,if_pos even,mul,add,a,b]
      constructor
      · conv_rhs => rw [e,fib_even_double _ (weak_two g)]
        ring
      · conv_rhs => rw [e1,fib_odd_double]
        ring
    · have e : n=2*(n/2)+1 := by omega
      have e1 : n+1=2*(n/2+1) := by omega
      simp only [pair,if_neg even,mul,add,a,b]
      constructor
      · conv_rhs => rw [e,fib_odd_double]
        ring
      · conv_rhs => rw [e1,fib_even_double _ (weak_two g)]
        ring

def remFib (g x : Bits) (n : ℕ) := (pair g x 12 n).1

theorem remFib_ok (g x : Bits) (n : ℕ) (bound : n<4096) :
    atRoot g (remFib g x n)=fibEval (atRoot g x) n :=
  (pair_ok g x 12 n bound).1

def var : Bits := [false,true]
def varShift : Bits := [true,true]

@[simp] theorem poly_var : poly var= X := by simp [var,poly,bit]
@[simp] theorem poly_varShift : poly varShift = X+1 := by simp [varShift,poly,bit,add_comm]

theorem mk_fibP (g : Bits) (n : ℕ) :
    AdjoinRoot.mk (poly g) (fibP n)=fibEval (atRoot g var) n := by
  simpa [fibP,atRoot] using fib_map (AdjoinRoot.mk (poly g)) (X : LightsBits.K[X]) n

theorem translate_fibP (n : ℕ) : translate (fibP n)=fibEval (X+1) n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [fibP,translate]
  | one => simp [fibP,translate]
  | more n a b =>
    simp only [fibP,translate,fib_next,add_comp,mul_comp,X_comp] at *
    rw [a,b]

theorem mk_shifted (g : Bits) (n : ℕ) :
    AdjoinRoot.mk (poly g) (translate (fibP n)) = fibEval (atRoot g varShift) n := by
  rw [translate_fibP]
  simpa [atRoot] using fib_map (AdjoinRoot.mk (poly g)) (X+1) n

#print axioms remFib_ok
end LightsModFib