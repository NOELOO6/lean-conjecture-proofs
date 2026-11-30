import SuffixValues
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Defs

namespace A372846.SmallAutomata
open A372846.SuffixValues
abbrev Digit := Bool × Bool

/-- Pair of last digits and the two adjacent Fibonacci discrepancies. -/
structure Raw where
  a : Bool
  b : Bool
  d : ℤ
  e : ℤ
deriving DecidableEq, Repr, Inhabited

def fibCarry (d e : ℤ) : ℕ → ℤ
  | 0 => d
  | 1 => e
  | r+2 => fibCarry d e r + fibCarry d e (r+1)

def delta (n : ℕ) (c : Digit) : ℤ := (c.2.toNat : ℤ)-(n:ℤ)*c.1.toNat

def advance (n : ℕ) (s : Raw) (c : Digit) : Raw :=
  ⟨c.1,c.2,s.e+delta n c,s.d+s.e+2*delta n c⟩

def legal (s : Raw) (c : Digit) : Prop :=
  ¬(s.a=true ∧ c.1=true) ∧ ¬(s.b=true ∧ c.2=true)
instance (s : Raw) (c : Digit) : Decidable (legal s c) := by unfold legal; infer_instance

/-- Any later ratio stays outside the interval of admissible suffix values. -/
def escaped (n : ℕ) (s : Raw) : Prop :=
  (s.d ≤ -1 ∧ s.e ≤ -2) ∨ ((n:ℤ) ≤ s.d ∧ 2*(n:ℤ) ≤ s.e)
instance (n : ℕ) (s : Raw) : Decidable (escaped n s) := by unfold escaped; infer_instance

def tailOK (n : ℕ) (s : Raw) (w : List Digit) : Prop :=
  Valid (s.a::w.map Prod.fst) ∧ Valid (s.b::w.map Prod.snd) ∧
    fibCarry s.d s.e w.length =
      (n:ℤ)*value (w.map Prod.fst)-value (w.map Prod.snd)

private theorem shift (d e t : ℤ) (r : ℕ) :
    fibCarry (e+t) (d+e+2*t) r = fibCarry d e (r+1) + Nat.fib (r+2)*t := by
  induction r using Nat.twoStepInduction with
  | zero => simp [fibCarry,Nat.fib]
  | one => simp [fibCarry,Nat.fib]
  | more r hi hj =>
    rw [fibCarry,hi,hj,Nat.fib_add_two (n:=r+2)]
    change _ = (fibCarry d e (r+1)+fibCarry d e (r+1+1)) + _
    push_cast
    ring

private theorem signed_cons (n : ℕ) (s : Raw) (c : Digit) (w : List Digit) :
    tailOK n s (c::w) ↔ legal s c ∧ tailOK n (advance n s c) w := by
  unfold tailOK legal
  simp only [List.map_cons,valid_double,List.length_cons,value_cons,List.length_map,advance]
  rw [shift]
  rcases c with ⟨a,b⟩
  cases a <;> cases b <;> simp [delta] <;>
    constructor <;> rintro ⟨ha,hb,hd⟩ <;> simp_all <;> linarith

private theorem fib_le_upper (d e : ℤ) (t : ℤ) (h₀ : d ≤ t) (h₁ : e ≤ 2*t)
    (r : ℕ) : fibCarry d e r ≤ (Nat.fib (r+2):ℤ)*t := by
  induction r using Nat.twoStepInduction with
  | zero => simpa [fibCarry,Nat.fib] using h₀
  | one => simpa [fibCarry,Nat.fib] using h₁
  | more r hi hj =>
    rw [fibCarry,Nat.fib_add_two (n:=r+2),Nat.cast_add,add_mul]
    exact add_le_add hi hj

private theorem fib_le_lower (d e : ℤ) (t : ℤ) (h₀ : t ≤ d) (h₁ : 2*t ≤ e)
    (r : ℕ) : (Nat.fib (r+2):ℤ)*t ≤ fibCarry d e r := by
  induction r using Nat.twoStepInduction with
  | zero => simpa [fibCarry,Nat.fib] using h₀
  | one => simpa [fibCarry,Nat.fib] using h₁
  | more r hi hj =>
    rw [fibCarry,Nat.fib_add_two (n:=r+2),Nat.cast_add,add_mul]
    exact add_le_add hi hj

theorem escaped_rejects (n : ℕ) (hn : 0<n) (s : Raw) (hs : escaped n s)
    (w : List Digit) : ¬ tailOK n s w := by
  rintro ⟨ha,hb,hd⟩
  have ua := bounded_value ha
  have vb := bounded_value hb
  simp only [List.length_map] at ua vb
  have ua' : (value (w.map Prod.fst):ℤ)<Nat.fib (w.length+2) := by exact_mod_cast ua
  have vb' : (value (w.map Prod.snd):ℤ)<Nat.fib (w.length+2) := by exact_mod_cast vb
  rcases hs with ⟨h₀,h₁⟩ | ⟨h₀,h₁⟩
  · have h := fib_le_upper s.d s.e (-1) h₀ h₁ w.length
    have z : 0 ≤ (n:ℤ)*value (w.map Prod.fst) := by positivity
    linarith
  · have h := fib_le_lower s.d s.e n h₀ h₁ w.length
    have hn' : 0<(n:ℤ) := by exact_mod_cast hn
    have z := mul_lt_mul_of_pos_left ua' hn'
    have z' : 0 ≤ (value (w.map Prod.snd):ℤ) := by positivity
    linarith [mul_comm (n:ℤ) (Nat.fib (w.length+2):ℤ)]

def origin : Raw := ⟨false,false,0,0⟩

theorem origin_iff (n : ℕ) (w : List Digit) : tailOK n origin w ↔
    Valid (w.map Prod.fst) ∧ Valid (w.map Prod.snd) ∧
    value (w.map Prod.snd)=n*value (w.map Prod.fst) := by
  have z (r : ℕ) : fibCarry 0 0 r=0 := by
    induction r using Nat.twoStepInduction <;> simp_all [fibCarry]
  simp only [tailOK,origin,valid_false_cons,z]
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  rw [eq_comm,sub_eq_zero,eq_comm]
  exact_mod_cast Iff.rfl


def code (c : Digit) : ℕ := 2*c.1.toNat+c.2.toNat

def respectsEdge {I Q : ℕ} (n : ℕ) (raw : Fin I → Raw)
    (label : Fin I → Option (Fin Q)) (dest : Fin I → Digit → Option (Fin I))
    (step : Fin Q → Digit → Option (Fin Q)) (i : Fin I) (c : Digit) : Prop :=
  match dest i c with
  | none => (¬legal (raw i) c ∨ escaped n (advance n (raw i) c)) ∧
      (label i).bind (fun q => step q c)=none
  | some j => legal (raw i) c ∧ raw j=advance n (raw i) c ∧
      (label i).bind (fun q => step q c)=label j

instance {I Q : ℕ} (n : ℕ) (raw : Fin I → Raw)
    (label : Fin I → Option (Fin Q)) (dest : Fin I → Digit → Option (Fin I))
    (step : Fin Q → Digit → Option (Fin Q)) (i : Fin I) (c : Digit) :
    Decidable (respectsEdge n raw label dest step i c) := by
  unfold respectsEdge
  split <;> infer_instance

/-- A finite pointwise transition certificate proves semantic correctness for
arbitrarily long words. Several raw states may carry the same quotient label. -/
theorem checked_language {I Q n : ℕ} (hn : 0<n) (raw : Fin I → Raw)
    (label : Fin I → Option (Fin Q)) (dest : Fin I → Digit → Option (Fin I))
    (step : Fin Q → Digit → Option (Fin Q)) (accept : Fin Q → Bool)
    (baseCase : ∀ i, (label i).any accept = true ↔ (raw i).d=0)
    (edges : ∀ i c, respectsEdge n raw label dest step i c)
    (w : List Digit) (i : Fin I) :
    (w.foldl (fun q c => q.bind fun j => step j c) (label i)).any accept = true
      ↔ tailOK n (raw i) w := by
  have dead (l : List Digit) : l.foldl (fun q c => q.bind fun j => step j c)
      (none : Option (Fin Q))=none := by
    induction l <;> simp_all
  induction w generalizing i with
  | nil =>
    have ok (a : Bool) : Valid [a] := by
      intro u v h
      have h' := congrArg List.length h
      simp at h'
      omega
    simpa [tailOK,fibCarry,value,ok] using baseCase i
  | cons c w ih =>
    rw [List.foldl_cons,signed_cons]
    have he := edges i c
    unfold respectsEdge at he
    cases hnext : dest i c with
    | none =>
      rw [hnext] at he
      rw [he.2,dead]
      simp only [Option.any_none,Bool.false_eq_true,false_iff,not_and]
      intro hak
      rcases he.1 with hillegal | hcone
      · exact False.elim (hillegal hak)
      · exact escaped_rejects n hn _ hcone w
    | some j =>
      rw [hnext] at he
      rw [he.2.2,←he.2.1]
      simpa [he.1] using ih j

/-- Convert a verified quotient table into the recognizer required by the statement. -/
theorem certified_recognizer {I Q n : ℕ} (hn : 0<n) (raw : Fin I → Raw)
    (label : Fin I → Option (Fin Q)) (dest : Fin I → Digit → Option (Fin I))
    (step : Fin Q → Digit → Option (Fin Q)) (accept : Fin Q → Bool)
    (baseCase : ∀ i, (label i).any accept = true ↔ (raw i).d=0)
    (edges : ∀ i c, respectsEdge n raw label dest step i c)
    (i₀ : Fin I) (q₀ : Fin Q) (hi : raw i₀=origin) (hq : label i₀=some q₀)
    (w : List Digit) :
    (∃ q ∈ {q | accept q=true}, w.foldl (fun s c => s.bind fun j => step j c) (some q₀)=some q) ↔
      Valid (w.map Prod.fst) ∧ Valid (w.map Prod.snd) ∧
        value (w.map Prod.snd)=n*value (w.map Prod.fst) := by
  have hs := checked_language hn raw label dest step accept baseCase edges w i₀
  rw [hi,hq,origin_iff] at hs
  rw [←hs]
  generalize w.foldl _ _ = z
  cases z <;> simp

end A372846.SmallAutomata
