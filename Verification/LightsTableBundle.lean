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
    if (trim g).length≤z.length then trim (plus z (trim g)) else z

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

def degreeCode : Bits → Option ℕ
  | [] => none
  | b::s => match degreeCode s with
    | some k => some (k+1)
    | none => if b then some 0 else none

theorem degree_spec (s : Bits) :
    match degreeCode s with
    | none => ∀ i, digit s i=false
    | some k => digit s k=true ∧ ∀ i, k < i → digit s i=false := by
  induction s with
  | nil => intro _; rfl
  | cons b s ih =>
    cases h : degreeCode s with
    | none =>
      rw [h] at ih
      cases b with
      | false =>
        simp only [degreeCode,h,Bool.false_eq_true,if_false]
        intro i; cases i with | zero => rfl | succ k => exact ih k
      | true =>
        simp only [degreeCode,h,if_true]
        refine ⟨rfl,?_⟩
        intro i hi
        cases i with | zero => omega | succ k => exact ih k
    | some k =>
      rw [h] at ih
      simp only [degreeCode,h]
      refine ⟨ih.1,?_⟩
      intro i hi
      cases i with | zero => omega | succ t => exact ih.2 t (by omega)

theorem poly_eq_zero_of_none {s : Bits} (h : degreeCode s=none) : poly s=0 := by
  have sp := degree_spec s
  rw [h] at sp
  ext i
  simp [coeff,sp,bit]

theorem natDegree_of_some {s : Bits} {k : ℕ} (h : degreeCode s=some k) :
    (poly s).natDegree=k := by
  have sp := degree_spec s
  rw [h] at sp
  have c : (poly s).coeff k ≠ 0 := by simp [coeff,sp.1,bit]
  apply Nat.le_antisymm _ (le_natDegree_of_ne_zero c)
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  simp [coeff,sp.2 i hi,bit]

def subst (s x : Bits) : Bits := s.foldr (fun b rest =>
  plus (if b then [true] else []) (times x rest)) []

theorem poly_subst (s x : Bits) : poly (subst s x)=(poly s).comp (poly x) := by
  induction s with
  | nil => simp [subst,poly]
  | cons b s ih =>
    change poly (plus (if b then [true] else []) (times x (subst s x)))=_
    cases b <;> simp [poly_plus,poly_times,poly,bit,ih,add_comp,mul_comp]

def asNat : Bits → ℕ
  | [] => 0
  | a::s => a.toNat+2*asNat s

def decode : ℕ → ℕ → Bits
  | 0,_ => []
  | n+1,k => decide (k%2=1)::decode n (k/2)

theorem decode_asNat (s : Bits) : decode s.length (asNat s)=s := by
  induction s with
  | nil => rfl
  | cons b s ih =>
    cases b <;> simp [asNat,decode,ih,Nat.add_mul_div_left]

theorem asNat_lt (s : Bits) : asNat s < 2^s.length := by
  induction s with
  | nil => decide
  | cons b s ih =>
    cases b <;> simp only [asNat,List.length_cons,pow_succ,Bool.toNat_false,Bool.toNat_true] <;> omega

theorem digit_get (s : Bits) (i : ℕ) : digit s i = (s[i]?).getD false := by
  induction s generalizing i with
  | nil => simp [digit]
  | cons b s ih => cases i <;> simp [digit,ih]

theorem represent (p : K[X]) (h : p.natDegree<11) :
    ∃ u : Fin 2048, poly (decode 11 u.val)=p := by
  let v (i : Fin 11) := decide (p.coeff i.val=1)
  let s := List.ofFn v
  have len : s.length=11 := List.length_ofFn
  have small := asNat_lt s
  rw [len] at small
  refine ⟨⟨asNat s,small⟩,?_⟩
  rw [←len,decode_asNat]
  ext k
  rw [coeff]
  by_cases hk : k<11
  · have digitV : digit s k=v ⟨k,hk⟩ := by
      rw [digit_get]
      change ((List.ofFn v)[k]?).getD false = _
      simp only [List.getElem?_ofFn,dif_pos hk,Option.getD_some]
    rw [digitV]
    have eq : ∀ a : K, a=0 ∨ a=1 := by decide
    rcases eq (p.coeff k) with e | e <;> simp [v,bit,e]
  · rw [digit_out _ _ (by omega), coeff_eq_zero_of_natDegree_lt (by omega : p.natDegree<k)]
    rfl

#print axioms represent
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
  rw [fib_map (AdjoinRoot.mk (poly g)) (X+1)]
  change _=fibEval (AdjoinRoot.mk _ (poly varShift)) n
  rw [poly_varShift]

#print axioms remFib_ok
end LightsModFib

namespace LightsObstruction
open LightsBits LightsModFib LightsRank LightsOut Polynomial
open scoped Polynomial

abbrev ZeroCheck (g x : Bits) (i : ℕ) : Prop := i<4096 ∧ same (remFib g x i) []=true

theorem zero_sound {g x : Bits} {i : ℕ} (check : ZeroCheck g x i) :
    fibEval (atRoot g x) i=0 := by
  rw [←remFib_ok _ _ _ check.1]
  unfold atRoot
  rw [(same_iff ..).mp check.2]
  exact map_zero _

abbrev PeriodCheck (g : Bits) (d m : ℕ) : Prop :=
  0<m ∧ ZeroCheck g var m ∧ ∀ p : Fin (m+1), p.val ∣ m → p.val.Prime →
    let s := remFib g var (m/p.val)
    s.length≤d ∧ same s []=false

theorem period_sound {g : Bits} {d m : ℕ} (hd : (poly g).natDegree=d)
    (check : PeriodCheck g d m) (N : ℕ) :
    poly g ∣ fibP N ↔ m ∣ N := by
  rw [←AdjoinRoot.mk_eq_zero,mk_fibP]
  apply certify_period _ m check.1 (zero_sound check.2.1) _ N
  intro p hp pm
  have le := Nat.le_of_dvd check.1 pm
  obtain ⟨small,nz⟩ := check.2.2 ⟨p,by omega⟩ pm hp
  rw [←remFib_ok _ _ _ (lt_of_le_of_lt (Nat.div_le_self ..) check.2.1.1)]
  exact short_ne d hd small nz

abbrev ObstructionCheck (w : Bits) (d m : ℕ) : Prop :=
  d<(degreeCode w).getD 0 ∧ ZeroCheck w var m ∧ ZeroCheck w varShift m

theorem obstruction_sound {w : Bits} {d m N : ℕ} (hn : common N≠0)
    (hd : (common N).natDegree=d) (check : ObstructionCheck w d m) : ¬m ∣ N := by
  intro dvd
  have a : poly w ∣ fibP N := by
    rw [←AdjoinRoot.mk_eq_zero,mk_fibP]
    exact multiple_zero _ (zero_sound check.2.1) dvd
  have b : poly w ∣ translate (fibP N) := by
    rw [←AdjoinRoot.mk_eq_zero,mk_shifted]
    exact multiple_zero _ (zero_sound check.2.2) dvd
  have le := natDegree_le_of_dvd (show poly w ∣ common N from dvd_gcd a b) hn
  have lt := check.1
  cases h : degreeCode w with
  | none => simp [h] at lt
  | some k =>
    have he := natDegree_of_some h
    simp [h] at lt
    omega

#print axioms period_sound
#print axioms obstruction_sound
end LightsObstruction

namespace LightsTable
open LightsBits LightsModFib LightsObstruction LightsRank Polynomial
open scoped Polynomial

structure Entry where
  dimension : ℕ
  mask : ℕ
  period : ℕ
  reject : ℕ
  doubleWitness : ℕ
deriving DecidableEq, Repr

def rows : List Entry := [
  ⟨2,6,6,0,8⟩,
  ⟨2,7,5,21,0⟩,
  ⟨4,18,30,126,0⟩,
  ⟨4,19,17,261,0⟩,
  ⟨4,20,12,40,0⟩,
  ⟨4,21,5,0,107⟩,
  ⟨6,106,102,1566,0⟩,
  ⟨6,107,10,273,0⟩,
  ⟨6,108,60,216,0⟩,
  ⟨6,109,63,991,0⟩,
  ⟨6,120,12,0,128⟩,
  ⟨6,121,85,367,0⟩,
  ⟨6,126,30,378,0⟩,
  ⟨6,127,63,889,0⟩,
  ⟨8,258,126,2838,0⟩,
  ⟨8,259,315,1801,0⟩,
  ⟨8,260,60,520,0⟩,
  ⟨8,261,17,0,4959⟩,
  ⟨8,272,24,544,0⟩,
  ⟨8,273,10,0,1911⟩,
  ⟨8,278,510,1890,0⟩,
  ⟨8,279,255,1893,0⟩,
  ⟨8,360,60,1560,0⟩,
  ⟨8,361,255,1567,0⟩,
  ⟨8,366,126,2242,0⟩,
  ⟨8,367,85,5441,0⟩,
  ⟨8,378,30,1638,0⟩,
  ⟨8,379,257,89141,0⟩,
  ⟨8,380,204,760,0⟩,
  ⟨8,381,315,1651,0⟩,
  ⟨10,1546,630,4662,0⟩,
  ⟨10,1547,341,57159,0⟩,
  ⟨10,1548,252,3096,0⟩,
  ⟨10,1549,170,4643,0⟩,
  ⟨10,1560,60,4680,0⟩,
  ⟨10,1561,33,57767,0⟩,
  ⟨10,1566,102,27586,0⟩,
  ⟨10,1567,255,4701,0⟩,
  ⟨10,1632,24,3264,0⟩,
  ⟨10,1633,1285,4903,0⟩,
  ⟨10,1638,30,0,4680⟩,
  ⟨10,1639,1071,14737,0⟩,
  ⟨10,1650,510,4958,0⟩,
  ⟨10,1651,315,14605,0⟩,
  ⟨10,1652,1020,3304,0⟩,
  ⟨10,1653,31,64381,0⟩,
  ⟨10,1800,204,31128,0⟩,
  ⟨10,1801,315,12627,0⟩,
  ⟨10,1806,630,5418,0⟩,
  ⟨10,1807,205,5421,0⟩,
  ⟨10,1818,1542,510142,0⟩,
  ⟨10,1819,85,5441,0⟩,
  ⟨10,1820,60,3640,0⟩,
  ⟨10,1821,1023,63689,0⟩,
  ⟨10,1890,510,5166,0⟩,
  ⟨10,1891,1025,5161,0⟩,
  ⟨10,1892,252,3784,0⟩,
  ⟨10,1893,255,5179,0⟩,
  ⟨10,1904,120,3808,0⟩,
  ⟨10,1905,1071,12827,0⟩,
  ⟨10,1910,510,5186,0⟩,
  ⟨10,1911,20,5189,0⟩]

/-- The only periods that survive at each dimension. -/
def allowed (d m : ℕ) : Bool :=
  [(2,6),(4,5),(6,12),(8,10),(8,17),(10,30)].contains (d,m)

def smallDimension (d : ℕ) : Bool := [2,4,6,8,10].contains d

def covered (u : ℕ) : Bool :=
  let s:=decode 11 u
  let d:=(degreeCode s).getD 0
  if smallDimension d && same (subst s varShift) s then
    rows.any (fun e => e.dimension==d && e.mask==u)
  else true

abbrev Valid (e : Entry) : Prop :=
  PeriodCheck (decode 11 e.mask) e.dimension e.period ∧
  (if e.reject=0 then
    allowed e.dimension e.period=true ∧ ObstructionCheck (decode 20 e.doubleWitness) e.dimension (2*e.period)
   else ObstructionCheck (decode 20 e.reject) e.dimension e.period)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem cover_verified : (List.range 2048).all covered=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem interaction_verified : ObstructionCheck (decode 20 4643) 8 170 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem all_verified : rows.all (fun e => decide (Valid e))=true := by decide +kernel

theorem classify (N d : ℕ) (deg : (common N).natDegree=d) (small : smallDimension d=true) :
    ∃ m, allowed d m=true ∧ m ∣ N ∧ ¬(2*m) ∣ N := by
  have ds : d=2 ∨ d=4 ∨ d=6 ∨ d=8 ∨ d=10 := by simpa [smallDimension] using small
  have nonzero : common N≠0 := by intro z; rw [z] at deg; simp at deg; omega
  obtain ⟨u,repr⟩ := represent (common N) (by omega)
  let s:=decode 11 u.val
  change poly s=common N at repr
  have sdeg : (poly s).natDegree=d := repr ▸ deg
  have top : (degreeCode s).getD 0=d := by
    cases eq : degreeCode s with
    | none => exact (nonzero (repr.symm.trans (poly_eq_zero_of_none eq))).elim
    | some k => simpa [eq] using (natDegree_of_some eq).symm.trans sdeg
  have fixed : same (subst s varShift) s=true := by
    apply (same_iff ..).mpr
    rw [poly_subst,poly_varShift,repr]
    exact common_invariant N
  have cov := List.all_eq_true.mp cover_verified u.val (List.mem_range.mpr u.isLt)
  change (if smallDimension ((degreeCode s).getD 0) && same (subst s varShift) s then _ else true)=true at cov
  rw [top,small,fixed] at cov
  obtain ⟨e,em,match_e⟩ := List.any_eq_true.mp cov
  obtain ⟨ed,eu⟩ : e.dimension=d ∧ e.mask=u.val := by simpa using match_e
  have val := of_decide_eq_true (List.all_eq_true.mp all_verified e em)
  obtain ⟨period,more⟩ := val
  have pdeg : (poly (decode 11 e.mask)).natDegree=e.dimension := by rw [eu,ed]; exact sdeg
  have div : e.period ∣ N := (period_sound pdeg period N).mp (by
    rw [eu]; change poly s ∣ _; rw [repr]; exact gcd_dvd_left _ _)
  rw [ed] at more
  by_cases skip : e.reject=0
  · rw [if_pos skip] at more
    exact ⟨e.period,more.1,div,obstruction_sound nonzero deg more.2⟩
  · rw [if_neg skip] at more
    exact (obstruction_sound nonzero deg more div).elim

theorem no_intersection (N : ℕ) (h : (common N).natDegree=8) : ¬170 ∣ N := by
  apply obstruction_sound _ h interaction_verified
  intro z; simp [z] at h

theorem size_factor {N m : ℕ} (hd : m ∣ N) (even : ¬(2*m) ∣ N) :
    ∃ k, Odd k ∧ N=m*k := by
  obtain ⟨k,hk⟩ := hd
  refine ⟨k,?_,hk⟩
  rcases Nat.even_or_odd k with ⟨t,ht⟩ | h
  · exact (even ⟨t,by rw [hk,ht]; ring⟩).elim
  · exact h

theorem five_cases (N : ℕ) :
  ((common N).natDegree=2 → ∃ k, Odd k ∧ N=6*k) ∧
  ((common N).natDegree=4 → ∃ k, Odd k ∧ N=5*k) ∧
  ((common N).natDegree=6 → ∃ k, Odd k ∧ N=12*k) ∧
  ((common N).natDegree=8 → (∃ k, Odd k ∧ N=10*k ∧ ¬17 ∣ N) ∨
    (∃ k, Odd k ∧ N=17*k ∧ ¬10 ∣ N)) ∧
  ((common N).natDegree=10 → ∃ k, Odd k ∧ N=30*k) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 2 h (by decide)
    have eq : m=6 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 4 h (by decide)
    have eq : m=5 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 6 h (by decide)
    have eq : m=12 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 8 h (by decide)
    have eq : m=10 ∨ m=17 := by simpa [allowed] using fit
    have no_both (a : 10 ∣ N) (b : 17 ∣ N) : False :=
      no_intersection N h (show 170 ∣ N from Nat.lcm_dvd a b)
    obtain ⟨k,hk,hN⟩ := size_factor hd ne
    rcases eq with rfl | rfl
    · exact Or.inl ⟨k,hk,hN,no_both hd⟩
    · exact Or.inr ⟨k,hk,hN,fun a => no_both a hd⟩
  · intro h
    obtain ⟨m,fit,hd,ne⟩ := classify N 10 h (by decide)
    have eq : m=30 := by simpa [allowed] using fit
    subst m; exact size_factor hd ne

#print axioms five_cases
end LightsTable