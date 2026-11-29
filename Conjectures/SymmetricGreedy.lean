module

public import Mathlib.Order.Bounds.Basic
public import Mathlib.Tactic

/-! # Greedy matching for a symmetric relation on the natural numbers

If each row takes its least eligible unused column and the eligibility
matrix is symmetric, the resulting assignment is an involution.
-/

@[expose] public section
namespace Conjectures.GreedyMatching

theorem involution (f : ℕ → ℕ) (r : ℕ → ℕ → Prop)
    (symm : ∀ {i j}, r i j → r j i) (rel : ∀ i, r i (f i))
    (inj : Function.Injective f)
    (least : ∀ i j, r i j → (∀ k < i, f k ≠ j) → f i ≤ j) :
    Function.Involutive f := by
  have inverseBelow (n : ℕ) : ∀ i < n, f i < n → f (f i)=i := by
    induction n with
    | zero => omega
    | succ n ih =>
      have close (i : ℕ) (hi : i < n) (e : f i=n) : f n=i := by
        have avail : ∀ k < n, f k≠i := by
          intro k hk eq
          have h:=ih k hk (eq ▸ hi)
          rw [eq,e] at h
          omega
        have le:=least n i (e ▸ symm (rel i)) avail
        by_contra he
        have lt : f n < i := by omega
        have q:=least (f n) n (symm (rel n)) (by
          intro k hk eq
          have := inj (eq.trans e.symm)
          omega)
        rcases lt_or_eq_of_le q with small|eq
        · have hh:=ih (f n) (by omega) small
          have same:=inj hh
          omega
        · have := inj (eq.trans e.symm)
          omega
      intro i hi hout
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hi|hei
      · rcases lt_or_eq_of_le (Nat.le_of_lt_succ hout) with h|h
        · exact ih i hi h
        · simpa [h] using close i hi h
      · subst i
        rcases lt_or_eq_of_le (Nat.le_of_lt_succ hout) with h|h
        · have existsEarlier : ∃ k < n, f k=n := by
            by_contra! missing
            have le:=least (f n) n (symm (rel n)) (fun k hk => missing k (by omega))
            have strict : f (f n)<n := lt_of_le_of_ne le (missing _ h)
            have eq:=inj (ih (f n) h strict)
            omega
          obtain ⟨k,hk,e⟩:=existsEarlier
          rw [close k hk e,e]
        · rw [h,h]
  intro i
  exact inverseBelow (max i (f i)+1) i (by omega) (by omega)

end Conjectures.GreedyMatching
