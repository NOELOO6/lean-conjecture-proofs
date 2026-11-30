import Mathlib

/-! # Peak color prefixes on Schröder paths -/

namespace Conjectures.SchroderPeaks

/-- Unique first-return representation of a nonnegative excursion. -/
inductive Path where
  | empty
  | level (tail : Path)
  | arch (inside tail : Path)
  deriving DecidableEq, Repr

namespace Path

def size : Path → ℕ
  | .empty => 0
  | .level t => t.size+1
  | .arch u t => u.size+t.size+1

def rises : Path → ℕ
  | .empty => 0
  | .level t => t.rises
  | .arch u t => u.rises+t.rises+1

def vertical : Path → Bool
  | .empty => false
  | .level t => t.vertical
  | .arch _ _ => true

def levels (h : ℕ) : Path → Multiset ℕ
  | .empty => 0
  | .level t => h ::ₘ t.levels h
  | .arch u t => u.levels (h+1)+t.levels h

def upSteps (h : ℕ) : Path → Multiset ℕ
  | .empty => 0
  | .level t => t.upSteps h
  | .arch u t => h ::ₘ (u.upSteps (h+1)+t.upSteps h)

def peaks (h : ℕ) : Path → Multiset ℕ
  | .empty => 0
  | .level t => t.peaks h
  | .arch u t => (if u.vertical then u.peaks (h+1) else {h+1})+t.peaks h

def valleys (h : ℕ) : Path → Multiset ℕ
  | .empty => 0
  | .level t => t.valleys h
  | .arch u t => u.valleys (h+1)+t.valleys h+(if t.vertical then {h} else 0)

lemma flat_only (p : Path) (hp : p.vertical=false) (h : ℕ) :
    p.peaks h=0 ∧ p.valleys h=0 ∧ p.upSteps h=0 := by
  induction p with
  | empty => simp [peaks,valleys,upSteps]
  | level t ih => exact ih hp
  | arch u t _ _ => simp [vertical] at hp

end Path

/-- All height slots in a multiset of peak or valley prefixes. -/
def slots (a : Multiset ℕ) : Multiset ℕ := a.bind Multiset.range

@[simp] lemma slots_zero : slots 0=0 := by simp [slots]
@[simp] lemma slots_add (a b : Multiset ℕ) : slots (a+b)=slots a+slots b := by simp [slots]
@[simp] lemma slots_cons (h : ℕ) (a : Multiset ℕ) : slots (h ::ₘ a)=Multiset.range h+slots a := by simp [slots]
@[simp] lemma slots_single (h : ℕ) : slots {h}=Multiset.range h := by simp [slots]

/-- Every rise accounts for one peak-prefix slot left after the valley identifications. -/
theorem slot_balance (p : Path) (h : ℕ) :
    slots (p.peaks h) = p.upSteps h+slots (p.valleys h)+
      (if p.vertical then Multiset.range h else 0) := by
  induction p generalizing h with
  | empty => simp [Path.peaks,Path.valleys,Path.upSteps,Path.vertical]
  | level t ih => exact ih h
  | arch u t hu ht =>
    have hu' := hu (h+1)
    have ht' := ht h
    cases hU : u.vertical with
    | false =>
      obtain ⟨e₁,e₂,e₃⟩ := u.flat_only hU (h+1)
      cases hT : t.vertical <;> simp_all [Path.peaks,Path.valleys,Path.upSteps,Path.vertical,
        Multiset.range_succ,Multiset.cons_add,add_assoc,add_comm,add_left_comm]
    | true =>
      cases hT : t.vertical <;> simp_all [Path.peaks,Path.valleys,Path.upSteps,Path.vertical,
        Multiset.range_succ,Multiset.cons_add,add_assoc,add_comm,add_left_comm]

theorem free_slots (p : Path) : slots (p.peaks 0)-slots (p.valleys 0)=p.upSteps 0 := by
  rw [slot_balance]
  cases p.vertical <;> simp

end Conjectures.SchroderPeaks
