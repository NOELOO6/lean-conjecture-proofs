module

public import Mathlib.Data.List.TakeWhile
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Prod
public import Mathlib.Tactic

/-! # Words of bounded upward jumps and their unique tree decomposition

A nonempty word at level k starts at k, stays at least k, and may rise by
at most one at a step. Split it at its next occurrence of k. The intervening
word starts at k+1 if nonempty and the suffix again starts at k.
-/
@[expose] public section
namespace Conjectures.Rascoe
open Finset

def jumps (p : ℕ) : List ℕ → Prop
  | [] => True
  | h::t => h ≤ p+1 ∧ jumps h t

def good (k : ℕ) (w : List ℕ) : Prop :=
  (∀ a ∈ w, k ≤ a) ∧ (∀ a ∈ w.head?, a=k) ∧ jumps k w

@[simp] theorem good_nil (k : ℕ) : good k [] := by simp [good,jumps]

theorem good_cons_iff (k h : ℕ) (t : List ℕ) :
    good k (h::t) ↔ h=k ∧ (∀ a ∈ t, k ≤ a) ∧ jumps k t := by
  simp [good,jumps];aesop

theorem jumps_left {p : ℕ} {w z : List ℕ} (h : jumps p (w++z)) : jumps p w := by
  induction w generalizing p with
  | nil => trivial
  | cons a t ih => exact ⟨h.1,ih h.2⟩

theorem jumps_append {p k : ℕ} {w z : List ℕ} (hp : k ≤ p+1)
    (lo : ∀ a ∈ w, k ≤ a) (jw : jumps p w) (gz : good k z) : jumps p (w++z) := by
  induction w generalizing p with
  | nil =>
    cases z with
    | nil => trivial
    | cons a z =>
      obtain ⟨rfl,_,tail⟩ := (good_cons_iff ..).mp gz
      exact ⟨hp,tail⟩
  | cons a w ih =>
    have ha := lo a (by simp)
    exact ⟨jw.1,ih (by omega) (fun x hx => lo _ (by simp [hx])) jw.2⟩

theorem graft_good {k : ℕ} {w z : List ℕ} (hw : good (k+1) w) (hz : good k z) :
    good k (k::(w++z)) := by
  apply (good_cons_iff ..).mpr
  refine ⟨rfl,fun a ha => ?_,?_⟩
  · rcases List.mem_append.mp ha with h|h
    · exact (Nat.le_succ k).trans (hw.1 _ h)
    · exact hz.1 _ h
  · apply jumps_append (Nat.le_succ _) (fun a ha => (Nat.le_succ k).trans (hw.1 a ha)) _ hz
    cases w with
    | nil => trivial
    | cons a t =>
      obtain ⟨rfl,_,tail⟩ := (good_cons_iff ..).mp hw
      exact ⟨le_rfl,tail⟩

inductive Forest where
  | nil
  | node (children siblings : Forest)
  deriving DecidableEq, Repr

def Forest.word (k : ℕ) : Forest → List ℕ
  | .nil => []
  | .node c s => k::(c.word (k+1) ++ s.word k)

theorem Forest.word_good (f : Forest) (k : ℕ) : good k (f.word k) := by
  induction f generalizing k with
  | nil => exact good_nil _
  | node c s hc hs => exact graft_good (hc _) (hs _)

theorem Forest.split_unique {k : ℕ} {u v x y : List ℕ} (hu : good (k+1) u)
    (hv : good k v) (hx : good (k+1) x) (hy : good k y) (eqn : u++v=x++y) :
    u=x ∧ v=y := by
  have cut (l r : List ℕ) (hl : good (k+1) l) (hr : good k r) :
      (l++r).takeWhile (fun a => decide (k<a))=l := by
    have all : ∀ a∈l, decide (k<a)=true := fun a ha => decide_eq_true (hl.1 a ha)
    rw [List.takeWhile_append_of_pos all]
    cases r with
    | nil => simp
    | cons a r =>
      obtain ⟨rfl,_,_⟩ := (good_cons_iff ..).mp hr
      simp
  have same : u=x := (cut u v hu hv).symm.trans ((congrArg _ eqn).trans (cut x y hx hy))
  exact ⟨same,List.append_cancel_left (same ▸ eqn)⟩

theorem Forest.word_injective (k : ℕ) : Function.Injective (Forest.word k) := by
  intro f
  induction f generalizing k with
  | nil =>
    intro g h;cases g <;> simp_all [word]
  | node c s hc hs =>
    intro g h;cases g with
    | nil => simp [word] at h
    | node a b =>
      have hh := List.cons.inj h
      obtain ⟨eqc,eqs⟩ := split_unique (c.word_good _) (s.word_good _) (a.word_good _) (b.word_good _) hh.2
      rw [hc _ eqc,hs _ eqs]

theorem good_decompose {k : ℕ} {t : List ℕ} (lo : ∀ a ∈ t, k ≤ a) (j : jumps k t) :
    ∃ u z : List ℕ, t=u++z ∧ good (k+1) u ∧ good k z := by
  let test := fun a : ℕ => decide (k<a)
  let u := t.takeWhile test
  let z := t.dropWhile test
  have eqn : t=u++z := (List.takeWhile_append_dropWhile ..).symm
  have all : ∀ a∈u, k+1 ≤ a := by
    intro a ha
    have hh : test a = true := List.mem_takeWhile_imp (p:=test) (l:=t) ha
    exact of_decide_eq_true hh
  have pre : jumps k u := jumps_left (eqn ▸ j : jumps k (u++z))
  have suffix (l r : List ℕ) (p : ℕ) (h : jumps p (l++r)) : ∃ a, jumps a r := by
    induction l generalizing p with
    | nil => exact ⟨p,h⟩
    | cons a l ih => exact ih _ h.2
  refine ⟨u,z,eqn,?_,?_⟩
  · generalize hu : u = w at all pre ⊢
    cases w with
    | nil => exact good_nil _
    | cons a w =>
      have e : a=k+1 := Nat.le_antisymm pre.1 (all _ (by simp))
      apply (good_cons_iff ..).mpr;exact ⟨e,fun x hx => all _ (by simp [hx]),e ▸ pre.2⟩
  · have low (a : ℕ) (ha : a ∈ z) := lo a (eqn ▸ List.mem_append_right u ha)
    obtain ⟨p,jz⟩ := suffix u z k (eqn ▸ j)
    have zero_head := List.head?_dropWhile_not test t
    cases he : z with
    | nil => exact good_nil _
    | cons a z' =>
      rw [show t.dropWhile test=z from rfl,he] at zero_head
      have non : ¬ k<a := by simpa [test] using zero_head
      have e : a=k := Nat.le_antisymm (by omega) (low a (by simp [he]))
      rw [he] at jz
      exact (good_cons_iff ..).mpr ⟨e,fun x hx => low _ (by simp [he,hx]),e ▸ jz.2⟩

theorem good_has_forest (k : ℕ) (w : List ℕ) (h : good k w) : ∃ f : Forest, f.word k=w := by
  match w with
  | [] => exact ⟨.nil,rfl⟩
  | a::t =>
    obtain ⟨ea,lo,j⟩ := (good_cons_iff ..).mp h
    subst a
    obtain ⟨u,z,e,hu,hz⟩ := good_decompose lo j
    obtain ⟨c,hc⟩ := good_has_forest (k+1) u hu
    obtain ⟨s,hs⟩ := good_has_forest k z hz
    exact ⟨.node c s,by simp [Forest.word,hc,hs,e]⟩
termination_by w.length
decreasing_by all_goals simp only [e,List.length_cons,List.length_append];omega

end Conjectures.Rascoe
