module

public import Conjectures.SkewWords

/-! # Legal paths and the block decomposition

The two coordinates at diagonal j and height k are 2j-k and k. These
local rules enforce the two walls and prohibit the two immediate
backtracks. Runs between northeast steps can be recovered from the
initial and final height, proving completeness of the finite word sets. -/
@[expose] public section
namespace Conjectures.Skew
open Finset

inductive Reach : ℕ → ℕ → List Step → Prop where
  | empty : Reach 0 0 []
  | north {j k w} : Reach j k w → Reach (j+1) (k+1) (0::w)
  | down {j k w} : Reach j (k+1) w → w.head?≠some 2 → Reach j k (1::w)
  | anti {j k w} : Reach j k w → k < 2*j → w.head?≠some 1 → Reach j (k+1) (2::w)

theorem reach_bound {j k w} (h : Reach j k w) : k ≤ 2*j := by
  induction h <;> omega

theorem down_run {j k r w} (h : Reach j (k+r) w) (hh : w.head?≠some 2) :
    Reach j k (List.replicate r 1 ++ w) := by
  induction r generalizing k with
  | zero => simpa using h
  | succ r ih =>
    rw [List.replicate_succ,List.cons_append]
    apply Reach.down
    · apply ih (k:=k+1)
      simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h
    · cases r <;> simp_all [List.replicate_succ]

theorem anti_run {j k r w} (h : Reach j k w) (hh : w.head?≠some 1) (bound : k+r ≤ 2*j) :
    Reach j (k+r) (List.replicate r 2 ++ w) := by
  induction r with
  | zero => simpa using h
  | succ r ih =>
    rw [List.replicate_succ,List.cons_append]
    apply Reach.anti (ih (by omega)) (by omega)
    cases r <;> simp_all [List.replicate_succ]

theorem block_reach {j l k w} (h : Reach j l w) (hk : k ≤ 2*(j+1)) :
    Reach (j+1) k (block l k w) := by
  have hh:=Reach.north h
  unfold block travel
  split
  · rename_i hl
    have he : l+1+(k-(l+1))=k := by omega
    simpa only [he] using anti_run (r:=k-(l+1)) hh (by simp) (by omega)
  · rename_i hl
    apply down_run (r:=(l+1)-k) _ (by simp)
    simpa only [show k+(l+1-k)=l+1 by omega] using hh

theorem words_reach {j k w} (h : w∈words j k) : Reach j k w := by
  induction j generalizing k w with
  | zero =>
    have : k=0 := by have:=index_bound h;omega
    subst k;simp [words] at h;subst w;exact .empty
  | succ j ih =>
    obtain ⟨hk,l,_,v,hv,rfl⟩:=mem_succ.mp h
    exact block_reach (ih hv) hk

theorem block_north (l : ℕ) (w : List Step) : block l (l+1) w=0::w := by simp [block,travel]

theorem block_down {l k : ℕ} {w : List Step} (hh : (block l (k+1) w).head?≠some 2) :
    block l k w=1::block l (k+1) w := by
  have le : k+1 ≤ l+1 := by
    by_contra! h
    obtain ⟨r,hr⟩:=Nat.exists_eq_succ_of_ne_zero (show k+1-(l+1)≠0 by omega)
    simp [block,travel,show l+1 ≤ k+1 by omega,hr,List.replicate_succ] at hh
  have he : l+1-k=(l+1-(k+1))+1 := by omega
  by_cases heq : l+1=k+1
  · simp [block,travel,show ¬l+1 ≤ k by omega,show l+1 ≤ k+1 by omega,heq]
  · simp [block,travel,show ¬l+1 ≤ k by omega,show ¬l+1 ≤ k+1 by omega,he,List.replicate_succ]

theorem block_anti {l k : ℕ} {w : List Step} (hh : (block l k w).head?≠some 1) :
    block l (k+1) w=2::block l k w := by
  have le : l+1 ≤ k := by
    by_contra! h
    obtain ⟨r,hr⟩:=Nat.exists_eq_succ_of_ne_zero (show l+1-k≠0 by omega)
    simp [block,travel,show ¬l+1 ≤ k by omega,hr,List.replicate_succ] at hh
  simp [block,travel,le,show l+1 ≤ k+1 by omega,show k+1-(l+1)=(k-(l+1))+1 by omega,
    List.replicate_succ]

theorem reach_words {j k w} (h : Reach j k w) : w∈words j k := by
  induction h with
  | empty => simp [words]
  | @north j k w h ih =>
    exact mem_succ.mpr ⟨by have:=reach_bound h;omega,k,reach_bound h,w,ih,block_north ..⟩
  | @down j k w h hh ih =>
    cases j with
    | zero => have:=reach_bound h;omega
    | succ j =>
      obtain ⟨hb,l,hl,v,hv,rfl⟩:=mem_succ.mp ih
      exact mem_succ.mpr ⟨by omega,l,hl,v,hv,block_down hh⟩
  | @anti j k w _ hb hh ih =>
    cases j with
    | zero => omega
    | succ j =>
      obtain ⟨_,l,hl,v,hv,rfl⟩:=mem_succ.mp ih
      exact mem_succ.mpr ⟨by omega,l,hl,v,hv,block_anti hh⟩

end Conjectures.Skew
