/-
Kimberling’s Rule 1 with arbitrary starts

Does Kimberling’s first displacement rule visit every positive integer for every starting
value?

Every trajectory starting at 2 or higher misses 1. The strict lower bound on a downward
displacement forces its target above 1, and an upward step increases the position. This
disproves the permutation conjecture quantified over all starts. The permutation question
for the listed sequence starting at 1 remains open here.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A131388.md
-/

module

public import Mathlib.Tactic

/-! # Kimberling's Rule 1 for arbitrary starting values (OEIS A131388)

The position and displacement are indexed from zero here, representing
the first listed step by index zero. We use the strict inequalities
printed in Step 1 of the entry.
-/

@[expose] public section
namespace Conjectures.KimberlingRuleOne

structure State where
  current : Nat
  delta : Int
  positions : Finset Nat
  deltas : Finset Int

/-- Downward moves are parametrized by their target y. The source's
strict condition 1-current < h < 0 becomes 1 < y < current. -/
def down (s : State) : Finset Nat :=
  (Finset.range s.current).filter fun y => 1 < y ∧ y ∉ s.positions ∧
    (y:Int)-(s.current:Int) ∉ s.deltas

def upOK (s : State) (h : Nat) : Prop :=
  0 < h ∧ (h:Int) ∉ s.deltas ∧ s.current+h ∉ s.positions

/-- Choose the greatest allowed negative displacement, or the least
allowed positive displacement if no negative one is available. -/
noncomputable def target (s : State) : Nat := by
  classical
  exact if h : (down s).Nonempty then (down s).max' h else
    s.current+sInf {h | upOK s h}

noncomputable def next (s : State) : State :=
  let y := target s
  let h := (y:Int)-(s.current:Int)
  ⟨y,h,insert y s.positions,insert h s.deltas⟩

noncomputable def trajectory (a : Nat) (d : Int) : Nat → State
  | 0 => ⟨a,d,{a},{d}⟩
  | k+1 => next (trajectory a d k)

def enumerates {α : Type} (f : Nat → α) (p : α → Prop) : Prop :=
  Function.Injective f ∧ ∀ x, (∃ k, f k=x) ↔ p x

theorem exists_up (s : State) : ∃ h, upOK s h := by
  obtain ⟨a,ha⟩ := Finset.exists_nat_subset_range s.positions
  obtain ⟨d,hd⟩ := Finset.exists_nat_subset_range (s.deltas.image Int.natAbs)
  refine ⟨a+d+1,by omega,?_,?_⟩
  · intro mem
    have q := Finset.mem_range.mp (hd (Finset.mem_image_of_mem Int.natAbs mem))
    simp only [Int.natAbs_natCast] at q
    omega
  · intro mem
    have q := Finset.mem_range.mp (ha mem)
    omega

theorem least_up_is_admissible (s : State) : upOK s (sInf {h | upOK s h}) :=
  Nat.sInf_mem (exists_up s)

private theorem next_above_one (s : State) (hx : 1 < s.current) :
    1 < (next s).current := by
  change 1 < target s
  unfold target
  split
  next hn =>
    exact (Finset.mem_filter.mp ((down s).max'_mem hn)).2.1
  next =>
    omega

/-- Every start a≥2 permanently omits 1, regardless of the initial
displacement. This addresses the conjecture over arbitrary starts. -/
theorem above_one (a : Nat) (d : Int) (ha : 1 < a) (k : Nat) :
    1 < (trajectory a d k).current := by
  induction k with
  | zero => exact ha
  | succ k ih => exact next_above_one _ ih

theorem missing_one (a : Nat) (d : Int) (ha : 1 < a) :
    ¬ ∃ k, (trajectory a d k).current=1 := by
  rintro ⟨k,h⟩
  exact (ne_of_gt (above_one a d ha k)) h

theorem not_positive_permutation :
    ¬ enumerates (fun k => (trajectory 2 0 k).current) (fun y => 0 < y) := by
  intro h
  exact missing_one 2 0 (by decide) ((h.2 1).mpr (by decide))

end Conjectures.KimberlingRuleOne
