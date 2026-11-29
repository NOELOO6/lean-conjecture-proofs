module

public import Conjectures.SkewReach
public import Mathlib.Data.List.ChainOfFn
public import Mathlib.Algebra.BigOperators.Fin

/-! # Reading the original step predicates

All prefixes of a chronological word must stay inside the two walls.
The admissible-word condition is equivalent to the local rules on
reverse words. The two coordinates are recovered from diagonal and height. -/
@[expose] public section
namespace Conjectures.Skew

def dx (s : Fin 3) : ℤ := if s=2 then -1 else 1
def dy (s : Fin 3) : ℤ := if s=1 then -1 else 1

def total (f : Step → ℤ) (w : List Step) := (w.map f).sum

@[simp] theorem total_rev (f : Step → ℤ) (w : List Step) : total f w.reverse=total f w := by
  simp [total]
@[simp] theorem total_cons (f : Step → ℤ) (s : Step) (w : List Step) :
    total f (s::w)=f s+total f w := rfl
@[simp] theorem total_snoc (f : Step → ℤ) (s : Step) (w : List Step) :
    total f (w++[s])=total f w+f s := by simp [total]

def compatible (s t : Step) := ¬(s=1 ∧ t=2) ∧ ¬(s=2 ∧ t=1)

def walls (w : List Step) := ∀ i ≤ w.length,
  0 ≤ total dx (w.take i) ∧ 0 ≤ total dy (w.take i)

def legalWord (w : List Step) := walls w ∧ w.IsChain compatible

theorem walls_snoc (w : List Step) (s : Step) : walls (w++[s]) ↔
    walls w ∧ 0 ≤ total dx w+dx s ∧ 0 ≤ total dy w+dy s := by
  constructor
  · intro h
    refine ⟨fun i hi => ?_,?_⟩
    · simpa only [List.take_append_of_le_length hi] using
        h i (by simp;omega)
    · simpa only [List.take_length,total_snoc] using h _ le_rfl
  · rintro ⟨h,hx,hy⟩ i hi
    by_cases he : i ≤ w.length
    · simpa only [List.take_append_of_le_length he] using h i he
    · have : (w++[s]).length=i := by simp at hi ⊢;omega
      simpa only [List.take_of_length_le this.le,total_snoc] using And.intro hx hy

theorem legal_snoc (w : List Step) (s : Step) : legalWord (w++[s]) ↔
    legalWord w ∧ (0 ≤ total dx w+dx s ∧ 0 ≤ total dy w+dy s) ∧
      ∀ u∈w.getLast?,compatible u s := by
  simp [legalWord,walls_snoc,List.isChain_append,and_assoc,and_left_comm,and_comm]

theorem coords {j k w} (h : Reach j k w) :
    total dx w=2*(j:ℤ)-k ∧ total dy w=k := by
  induction h <;> simp_all [total,dx,dy] <;> omega

@[simp] theorem legal_nil : legalWord [] := by simp [legalWord,walls,total]

theorem reach_legal {j k w} (h : Reach j k w) : legalWord w.reverse := by
  induction h with
  | empty => simpa
  | @north j k w hw ih =>
    rw [List.reverse_cons,legal_snoc]
    have ⟨hx,hy⟩:=coords hw
    have hb:=reach_bound hw
    refine ⟨ih,?_,?_⟩
    · simp [hx,hy,dx,dy];omega
    · intro u _;simp [compatible]
  | @down j k w hw hh ih =>
    rw [List.reverse_cons,legal_snoc]
    have ⟨hx,hy⟩:=coords hw
    have hb:=reach_bound hw
    refine ⟨ih,?_,?_⟩
    · simp [hx,hy,dx,dy];omega
    · intro u hu
      simp [compatible];intro he;subst u
      exact hh (by simpa using hu)
  | @anti j k w hw hk hh ih =>
    rw [List.reverse_cons,legal_snoc]
    have ⟨hx,hy⟩:=coords hw
    refine ⟨ih,?_,?_⟩
    · simp [hx,hy,dx,dy];omega
    · intro u hu
      simp [compatible];intro he;subst u
      exact hh (by simpa using hu)

theorem legal_reach (w : List Step) (h : legalWord w) : ∃ j k, Reach j k w.reverse := by
  induction w using List.reverseRecOn with
  | nil => exact ⟨0,0,.empty⟩
  | append_singleton w s ih =>
    obtain ⟨hw,⟨hx,hy⟩,hc⟩:=(legal_snoc w s).mp h
    obtain ⟨j,k,hr⟩:=ih hw
    have ⟨ex,ey⟩:=coords hr
    rw [total_rev] at ex ey
    rw [ex] at hx;rw [ey] at hy
    rw [List.reverse_append];change ∃ j k, Reach j k (s::w.reverse)
    fin_cases s
    · exact ⟨_,_,.north hr⟩
    · have hn : 0 < k := by simp [dy] at hy;omega
      obtain ⟨t,rfl⟩:=Nat.exists_eq_succ_of_ne_zero hn.ne'
      refine ⟨j,t,.down hr (fun hh => ?_)⟩
      have hlast : (2:Step)∈w.getLast? := by simpa using hh
      exact (hc 2 hlast).2 ⟨rfl,rfl⟩
    · have hn : k < 2*j := by simp [dx] at hx;omega
      refine ⟨j,k+1,.anti hr hn (fun hh => ?_)⟩
      have hlast : (1:Step)∈w.getLast? := by simpa using hh
      exact (hc 1 hlast).1 ⟨rfl,rfl⟩

end Conjectures.Skew
