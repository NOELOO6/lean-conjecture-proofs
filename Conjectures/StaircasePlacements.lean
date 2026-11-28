module

public import Mathlib.Logic.Equiv.Fin.Basic
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.SetTheory.Cardinal.Finite

/-! # Staircase placements with distinct positive entries

A row of capacity c may contain any integer between zero and c.
Each positive entry can occur only once. Removing a row with a fixed
last entry is equivalent to forbidding that entry in the earlier rows.
-/

@[expose] public section
namespace Conjectures.Superprimorial
noncomputable section

structure Placement {ι : Type*} (cap : ι → ℕ) where
  val : ι → ℕ
  bounded : ∀ i, val i ≤ cap i
  unique : ∀ i j, val i ≠ 0 → val i = val j → i = j

theorem Placement.ext {ι : Type*} {cap : ι → ℕ} {a b : Placement cap}
    (h : a.val=b.val) : a=b := by
  cases a
  cases b
  cases h
  rfl

instance {ι : Type*} [Finite ι] (cap : ι → ℕ) : Finite (Placement cap) := by
  let f (v : Placement cap) (i : ι) : Fin (cap i+1) := ⟨v.val i,Nat.lt_succ_of_le (v.bounded i)⟩
  apply Finite.of_injective f
  intro a b h
  apply Placement.ext
  funext i
  exact congrArg Fin.val (congrFun h i)

abbrev Board (n : ℕ) := Placement (fun i : Fin (n+1) => i.val)
abbrev Exact (n k : ℕ) := {v : Board n // v.val (Fin.last n)=k}
abbrev Partial (n k : ℕ) := {v : Board n // v.val (Fin.last n)≤k}
abbrev Avoid (n k : ℕ) := {v : Board n // k≠0 → ∀ i, v.val i ≠ k}

def insertLast {n k : ℕ} (hk : k≤n+1) (v : Avoid n k) : Exact (n+1) k := by
  let w : Fin (n+2) → ℕ := Fin.snoc v.1.val k
  have wb : ∀ i, w i ≤ i.val := by
    intro i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simpa [w] using hk
    · simpa [w] using v.1.bounded j
  have wu : ∀ i j, w i≠0 → w i=w j → i=j := by
    intro i
    induction i using Fin.lastCases with
    | last =>
      intro j
      induction j using Fin.lastCases with
      | last => simp
      | cast j =>
        simp only [w,Fin.snoc_last,Fin.snoc_castSucc]
        intro hk h
        exact False.elim (v.2 hk j h.symm)
    | cast i =>
      intro j
      induction j using Fin.lastCases with
      | last =>
        simp only [w,Fin.snoc_last,Fin.snoc_castSucc]
        intro hi h
        exact False.elim (v.2 (h ▸ hi) i h)
      | cast j =>
        intro hi h
        apply congrArg Fin.castSucc
        apply v.1.unique i j
        · simpa [w] using hi
        · simpa [w] using h
  exact ⟨⟨w,wb,wu⟩,by simp [w]⟩

def removeLast {n k : ℕ} (v : Exact (n+1) k) : Avoid n k := by
  let b : Board n := ⟨fun i => v.1.val i.castSucc,fun i => v.1.bounded i.castSucc,
    fun i j hi h => Fin.castSucc_injective _ (v.1.unique _ _ hi h)⟩
  refine ⟨b,?_⟩
  intro hk i h
  have e := v.1.unique i.castSucc (Fin.last (n+1))
    (show v.1.val i.castSucc≠0 from fun hz => hk (h.symm.trans hz)) (h.trans v.2.symm)
  exact Fin.castSucc_ne_last i e

def removeEquiv {n k : ℕ} (hk : k≤n+1) : Exact (n+1) k ≃ Avoid n k where
  toFun := removeLast
  invFun := insertLast hk
  left_inv v := by
    apply Subtype.ext
    apply Placement.ext
    funext i
    induction i using Fin.lastCases with
    | last => simpa [insertLast,removeLast] using v.2.symm
    | cast i => simp [removeLast,insertLast] 
  right_inv v := by
    apply Subtype.ext
    apply Placement.ext
    funext i
    simp [removeLast,insertLast]

/-- Removing the forbidden value k+1 and closing the gap. -/
def down (k x : ℕ) := if x≤k then x else x-1
def up (k x : ℕ) := if x≤k then x else x+1

theorem down_up (k x : ℕ) : down k (up k x)=x := by
  unfold down up
  split_ifs <;> omega

theorem up_down (k x : ℕ) (hx : x≠k+1) : up k (down k x)=x := by
  unfold up down
  split_ifs <;> omega

def gapEquiv (n k : ℕ) : Avoid n (k+1) ≃ Placement (fun i : Fin (n+1) => down k i.val) := by
  let f (v : Avoid n (k+1)) : Placement (fun i : Fin (n+1) => down k i.val) :=
    ⟨fun i => down k (v.1.val i), by
      intro i
      have hi := v.1.bounded i
      unfold down
      split_ifs <;> omega, by
      intro i j hi h
      apply v.1.unique i j
      · intro hz
        simp [hz,down] at hi
      · have := congrArg (up k) h
        rwa [up_down _ _ (v.2 (by omega) i),up_down _ _ (v.2 (by omega) j)] at this⟩
  let g (v : Placement (fun i : Fin (n+1) => down k i.val)) : Avoid n (k+1) := by
    refine ⟨⟨fun i => up k (v.val i),?_,?_⟩,?_⟩
    · intro i
      have hi := v.bounded i
      unfold up down at *
      split_ifs at * <;> omega
    · intro i j hi h
      apply v.unique i j
      · intro hz
        simp [hz,up] at hi
      · simpa only [down_up] using congrArg (down k) h
    · intro _ i
      change up k (v.val i)≠k+1
      unfold up
      split_ifs <;> omega
  exact ⟨f,g,fun v => Subtype.ext (Placement.ext (funext fun i => up_down _ _ (v.2 (by omega) i))),
    fun v => Placement.ext (funext fun i => down_up _ _)⟩

end
end Conjectures.Superprimorial
