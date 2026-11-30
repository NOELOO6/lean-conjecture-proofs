import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.CharP.Two
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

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
