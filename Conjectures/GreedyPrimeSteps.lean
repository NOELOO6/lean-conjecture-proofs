module

public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Tactic.Positivity

/-! # The EKG variant with priority for newly introduced prime factors -/
@[expose] public section
namespace Conjectures.GreedyPrimeSteps
open Finset Filter
noncomputable section

def newPrime (y x p : ℕ) : Prop := p.Prime ∧ p ∣ x ∧ ¬p ∣ y

/-- If the difference of prime-factor sets is empty, every prime divisor is eligible. -/
def allowed (y x p : ℕ) : Prop :=
  p.Prime ∧ p ∣ x ∧ ∀ q, newPrime y x q → newPrime y x p ∧ p ≤ q

def candidate (s : Finset ℕ) (y x m : ℕ) : Prop :=
  1 < m ∧ m ∉ s ∧ ∃ p, allowed y x p ∧ p ∣ m

open Classical in
def pick (s : Finset ℕ) (y x : ℕ) : ℕ :=
  if h : ∃ m, candidate s y x m then Nat.find h else 0

/-- After n transitions the state holds the used numbers and the last two terms. -/
def state : ℕ → Finset ℕ × ℕ × ℕ
  | 0 => ({1,2},1,2)
  | n+1 =>
    let z := state n
    let m := pick z.1 z.2.1 z.2.2
    (insert m z.1,z.2.2,m)

def a : ℕ → ℕ
  | 0 => 1
  | n+1 => (state n).2.2

theorem a_zero : a 0 = 1 := rfl
theorem a_one : a 1 = 2 := rfl

private theorem exists_allowed (y : ℕ) {x : ℕ} (hx : 1<x) : ∃ p, allowed y x p := by
  classical
  by_cases h : ∃ q, newPrime y x q
  · have hp := Nat.find_spec h
    exact ⟨_,hp.1,hp.2.1,fun q hq => ⟨hp,Nat.find_min' h hq⟩⟩
  · exact ⟨x.minFac,Nat.minFac_prime (by omega),Nat.minFac_dvd _,fun q hq => (h ⟨q,hq⟩).elim⟩

private theorem exists_candidate (s : Finset ℕ) (y : ℕ) {x : ℕ} (hx : 1<x) :
    ∃ m, candidate s y x m := by
  obtain ⟨p,hp⟩ := exists_allowed y hx
  let K := s.sup id + 2
  have hK : 1<K := by dsimp [K]; omega
  have hmul : K ≤ K*p := Nat.le_mul_of_pos_right K hp.1.pos
  refine ⟨K*p,by omega,?_,p,hp,dvd_mul_left p K⟩
  intro hm
  have hb : K*p ≤ s.sup id := Finset.le_sup (f:=id) hm
  change s.sup id + 2 ≤ K*p at hmul
  omega

private theorem pick_spec (s : Finset ℕ) (y : ℕ) {x : ℕ} (hx : 1<x) :
    candidate s y x (pick s y x) ∧ ∀ m, candidate s y x m → pick s y x ≤ m := by
  classical
  have ex := exists_candidate s y hx
  rw [pick,dif_pos ex]
  exact ⟨Nat.find_spec ex,fun _ h => Nat.find_min' ex h⟩

private theorem last_big (n : ℕ) : 1 < (state n).2.2 := by
  induction n with
  | zero => decide
  | succ n ih => exact (pick_spec _ _ ih).1.1

theorem big (n : ℕ) : 1 < a (n+1) := last_big n

private theorem previous (n : ℕ) : (state n).2.1 = a n := by cases n <;> rfl

theorem used {n m : ℕ} : m ∈ (state n).1 ↔ ∃ i, i < n+2 ∧ a i=m := by
  induction n with
  | zero =>
    change m ∈ ({1,2} : Finset ℕ) ↔ _
    simp only [mem_insert,mem_singleton]
    constructor
    · rintro (rfl|rfl)
      · exact ⟨0,by decide,rfl⟩
      · exact ⟨1,by decide,rfl⟩
    · rintro ⟨i,hi,rfl⟩
      have : i=0 ∨ i=1 := by omega
      rcases this with rfl|rfl <;> decide
  | succ n ih =>
    change m ∈ insert (a (n+2)) (state n).1 ↔ _
    rw [mem_insert,ih]
    constructor
    · rintro (rfl|⟨i,hi,e⟩)
      · exact ⟨_,by omega,rfl⟩
      · exact ⟨i,by omega,e⟩
    · rintro ⟨i,hi,rfl⟩
      by_cases e : i=n+2
      · exact Or.inl (congrArg a e)
      · exact Or.inr ⟨i,by omega,rfl⟩

theorem step (n : ℕ) : candidate (state n).1 (a n) (a (n+1)) (a (n+2)) ∧
    ∀ m, candidate (state n).1 (a n) (a (n+1)) m → a (n+2) ≤ m := by
  have h := pick_spec (state n).1 (state n).2.1 (last_big n)
  have e : a (n+2) = pick (state n).1 (a n) (a (n+1)) := by
    change pick (state n).1 (state n).2.1 _ = _
    rw [previous]
    rfl
  rw [e,← previous n]
  exact h

theorem fresh {i j : ℕ} (h : i<j) : a i ≠ a j := by
  cases j with
  | zero => omega
  | succ j =>
    cases j with
    | zero =>
      have : i=0 := by omega
      subst i
      decide
    | succ j => exact fun e => (step j).1.2.1 (used.mpr ⟨i,h,e⟩)

theorem injective : Function.Injective a := by
  intro i j e
  rcases lt_trichotomy i j with h|h|h
  · exact (fresh h e).elim
  · exact h
  · exact (fresh h e.symm).elim

theorem escapes (m : ℕ) : ∃ N, ∀ i ≥ N, m < a i :=
  eventually_atTop.mp (injective.nat_tendsto_atTop.eventually_gt_atTop m)

def pivot (n : ℕ) := Classical.choose (step n).1.2.2

theorem pivot_allowed (n : ℕ) : allowed (a n) (a (n+1)) (pivot n) :=
  (Classical.choose_spec (step n).1.2.2).1

theorem pivot_dvd (n : ℕ) : pivot n ∣ a (n+2) :=
  (Classical.choose_spec (step n).1.2.2).2

theorem least {n m p : ℕ} (hp : allowed (a n) (a (n+1)) p) (hm : 1<m)
    (hd : p∣m) (hu : ∀ i<n+2, a i≠m) : a (n+2) ≤ m :=
  (step n).2 m ⟨hm,fun h => by obtain ⟨i,hi,e⟩ := used.mp h; exact hu i hi e,p,hp,hd⟩

end
end Conjectures.GreedyPrimeSteps
