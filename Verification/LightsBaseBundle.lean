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

/-! Exact polynomial Bézout certificates for the six base-board nullities. -/
namespace LightsBase
open LightsBits LightsRank LightsModFib LightsOut Polynomial
open scoped Polynomial

def bitsPair : ℕ → Bits × Bits
  | 0 => ([],[true])
  | n+1 =>
    let (a,b):=bitsPair n
    (b,plus (false::b) a)

theorem bitsPair_ok (n : ℕ) :
    poly (bitsPair n).1=fibP n ∧ poly (bitsPair n).2=fibP (n+1) := by
  induction n with
  | zero => simp [bitsPair,poly,bit,fibP]
  | succ n ih =>
    obtain ⟨a,b⟩:=ih
    simp only [bitsPair,poly_plus,poly,bit,Bool.false_eq_true,if_false,map_zero,zero_add,a,b]
    exact ⟨trivial,rfl⟩

def check (N d : ℕ) (g u v a b : Bits) : Bool :=
  let f:=(bitsPair N).1
  let s:=subst f varShift
  (degreeCode g == some d) && same (times g u) f && same (times g v) s &&
    same (plus (times a f) (times b s)) g

theorem check_sound {N d : ℕ} {g u v a b : Bits} (h : check N d g u v a b=true) :
    (common N).natDegree=d := by
  simp only [check,Bool.and_eq_true,beq_iff_eq,same_iff] at h
  obtain ⟨⟨⟨deg,left⟩,right⟩,bez⟩:=h
  simp only [poly_times,poly_plus,poly_subst,(bitsPair_ok N).1,poly_varShift] at left right bez
  have dl : poly g ∣ fibP N := ⟨_,left.symm⟩
  have dr : poly g ∣ translate (fibP N) := ⟨_,right.symm⟩
  have above : poly g ∣ common N := dvd_gcd dl dr
  have below : common N ∣ poly g := by
    rw [←bez]
    exact dvd_add (dvd_mul_of_dvd_right (gcd_dvd_left _ _) _) (dvd_mul_of_dvd_right (gcd_dvd_right _ _) _)
  have sp := degree_spec g
  rw [deg] at sp
  have nz : poly g ≠ 0 := by
    intro z
    have c : (poly g).coeff d≠0 := by simp [coeff,sp.1,bit]
    exact c (by simp [z])
  have gc : common N ≠ 0 := by intro z;rw [z] at below;exact nz (zero_dvd_iff.mp below)
  exact (le_antisymm (Polynomial.natDegree_le_of_dvd below nz)
    (Polynomial.natDegree_le_of_dvd above gc)).trans (natDegree_of_some deg)

theorem base_6 : (common 6).natDegree=2 :=
  check_sound (N:=6) (d:=2) (g:=(decode 3 6)) (u:=(decode 4 15)) (v:=(decode 4 8))
    (a:=(decode 2 3)) (b:=(decode 2 2)) (by decide +kernel)

theorem base_5 : (common 5).natDegree=4 :=
  check_sound (N:=5) (d:=4) (g:=(decode 5 21)) (u:=(decode 1 1)) (v:=(decode 1 1))
    (a:=(decode 0 0)) (b:=(decode 1 1)) (by decide +kernel)

theorem base_12 : (common 12).natDegree=6 :=
  check_sound (N:=12) (d:=6) (g:=(decode 7 120)) (u:=(decode 6 51)) (v:=(decode 6 32))
    (a:=(decode 4 15)) (b:=(decode 4 8)) (by decide +kernel)

theorem base_10 : (common 10).natDegree=8 :=
  check_sound (N:=10) (d:=8) (g:=(decode 9 273)) (u:=(decode 2 2)) (v:=(decode 2 3))
    (a:=(decode 1 1)) (b:=(decode 1 1)) (by decide +kernel)

theorem base_17 : (common 17).natDegree=8 :=
  check_sound (N:=17) (d:=8) (g:=(decode 9 261)) (u:=(decode 9 341)) (v:=(decode 9 321))
    (a:=(decode 5 16)) (b:=(decode 5 17)) (by decide +kernel)

theorem base_30 : (common 30).natDegree=10 :=
  check_sound (N:=30) (d:=10) (g:=(decode 11 1638)) (u:=(decode 20 1044495)) (v:=(decode 20 559240))
    (a:=(decode 6 51)) (b:=(decode 6 32)) (by decide +kernel)

#print axioms base_30
end LightsBase