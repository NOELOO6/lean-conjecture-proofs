/-
Rows cut from Golomb’s sequence

Can the lengths and last entries of rows cut from Golomb’s sequence both be recovered
from Levine’s sequence?

Floor van Lamoen and Paul D. Hanna conjectured in 2005 that the row lengths are first
differences of Levine’s sequence and that the row ends recover the same sequence with a
repeated 2 removed. both_conjectures proves both claims at every index.

Removing one 2 makes the second triangle row start just after the Levine prefix [1,2].
Each deployment preserves the previous prefix. The new suffix has length equal to the sum
of the preceding suffix, which is exactly the triangle’s rule for cutting the next row.
The final label in a deployed prefix is the length of the preceding prefix.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A113676.md
-/

module

public import Mathlib.Tactic

/-! # Golomb's sequence split into rows, OEIS A113676

Floor van Lamoen and Paul D. Hanna proposed two identities for the row lengths
and the last entries in 2005. The finite prefixes below are the rows of
Levine's array A014643. Their limit is Golomb's self-describing sequence
A001462. See Claes and Miyamoto, *Golombic and Levine sequences*, §1,
https://arxiv.org/abs/2602.10992, for this prefix construction.
-/

@[expose] public section
namespace Conjectures.GolombRows
open List

/-- Deploy multiplicities starting with the label `s`. -/
def deploy : Nat → List Nat → List Nat
  | _, [] => []
  | s, x::xs => List.replicate x s ++ deploy (s+1) xs

/-- Beginning with the second row of A014643, successive deployments give
increasing prefixes of the self-describing Golomb word. -/
def levinePrefix : Nat → List Nat
  | 0 => [1,2]
  | k+1 => deploy 1 (levinePrefix k)

/-- The zero-based Golomb sequence. The chosen prefix has at least `i+2` terms. -/
def golomb (i : Nat) := ((levinePrefix i)[i]?).getD 0

def segment (start len : Nat) : List Nat :=
  (List.range len).map fun j => golomb (start+j)

/-- The state for row `k+2` is its start in the unmodified Golomb word and
its entries. Row one consists of 1. Skip the first of the two 2s before row
two. Each subsequent row takes as many consecutive terms as the previous sum. -/
def state : Nat → Nat × List Nat
  | 0 => (2,segment 2 1)
  | k+1 =>
    let (i,row) := state k
    (i+row.length,segment (i+row.length) row.sum)

def golombRow : Nat → List Nat
  | 0 => []
  | 1 => [1]
  | k+2 => (state k).2

/-- Final entry of Levine's one-based rows, starting with [1,1]. -/
def levine : Nat → Nat
  | 0 => 0
  | 1 => 1
  | k+2 => (levinePrefix k).getLastD 0

private theorem deploy_append (s : Nat) (u v : List Nat) :
    deploy s (u++v)=deploy s u ++ deploy (s+u.length) v := by
  induction u generalizing s with
  | nil => simp [deploy]
  | cons x xs ih =>
    simp [deploy,ih,List.append_assoc,show s+1+xs.length=s+(xs.length+1) by omega]

private theorem deploy_len (s : Nat) (xs : List Nat) : (deploy s xs).length=xs.sum := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [deploy,ih]

private theorem deploy_pos (s : Nat) (hs : 0<s) (xs : List Nat) : ∀ y∈deploy s xs,0<y := by
  induction xs generalizing s with
  | nil => simp [deploy]
  | cons x xs ih =>
    intro y hy
    rcases List.mem_append.mp hy with rep|rest
    · obtain ⟨_,rfl⟩ := List.mem_replicate.mp rep; exact hs
    · exact ih _ (by omega) _ rest

private theorem prefix_pos (k : Nat) : ∀ y∈levinePrefix k,0<y := by
  cases k with
  | zero => simp [levinePrefix]
  | succ k => exact deploy_pos 1 (by decide) _

private theorem next_prefix (k : Nat) : levinePrefix k <+: levinePrefix (k+1) := by
  induction k with
  | zero => exact ⟨[2],rfl⟩
  | succ k ih =>
    obtain ⟨ys,eq⟩ := ih
    refine ⟨deploy (1+(levinePrefix k).length) ys,?_⟩
    calc
      _ = deploy 1 (levinePrefix k ++ ys) := (deploy_append 1 _ _).symm
      _ = _ := congrArg (deploy 1) eq

private theorem monotone_prefix {i j : Nat} (le : i≤j) : levinePrefix i <+: levinePrefix j := by
  induction j,le using Nat.le_induction with
  | base => exact ⟨[],List.append_nil _⟩
  | succ j _ ih => exact ih.trans (next_prefix j)

private theorem sum_ge_length (xs : List Nat) (pos : ∀ y∈xs,0<y) : xs.length≤xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have a := pos x (by simp)
    have b := ih (fun y h => pos y (by simp [h]))
    simp only [List.length_cons,List.sum_cons]; omega

private theorem prefix_grows (k : Nat) : (levinePrefix k).length<(levinePrefix (k+1)).length := by
  obtain ⟨rest,eq⟩ := monotone_prefix (Nat.zero_le k)
  have pos : ∀ y∈rest,0<y := fun y h => prefix_pos k y (eq ▸ List.mem_append_right _ h)
  have bound := sum_ge_length rest pos
  change _<(deploy 1 (levinePrefix k)).length
  rw [deploy_len,←eq]
  simp only [levinePrefix,List.cons_append,List.nil_append,List.length_cons,List.sum_cons]
  omega

private theorem ample (k : Nat) : k+2≤(levinePrefix k).length := by
  induction k with
  | zero => decide
  | succ k ih => have h := prefix_grows k; omega

private theorem at_prefix (k i : Nat) (h : i<(levinePrefix k).length) : golomb i=(levinePrefix k)[i] := by
  have a := ample i
  have hi : i<(levinePrefix i).length := by omega
  simp only [golomb,List.getElem?_eq_getElem hi,Option.getD_some]
  rcases le_total i k with le|le
  · exact (monotone_prefix le).getElem hi
  · exact ((monotone_prefix le).getElem h).symm

private theorem segment_suffix (k : Nat) (u v : List Nat) (eq : levinePrefix k=u++v) :
    segment u.length v.length=v := by
  apply List.ext_getElem
  · simp [segment]
  · intro i hu hv
    have inside : u.length+i<(levinePrefix k).length := by rw [eq,List.length_append]; omega
    simp only [segment,List.getElem_map,List.getElem_range]
    rw [at_prefix k _ inside]
    simp [eq,List.getElem_append_right]

private theorem state_diff (k : Nat) :
    ∃ v,levinePrefix (k+1)=levinePrefix k++v ∧ state k=((levinePrefix k).length,v) := by
  induction k with
  | zero => exact ⟨[2],rfl,by decide⟩
  | succ k ih =>
    obtain ⟨v,eq,st⟩ := ih
    let extra := deploy (1+(levinePrefix k).length) v
    have later : levinePrefix (k+2)=levinePrefix (k+1)++extra := by
      calc
        _ = deploy 1 (levinePrefix k++v) := congrArg (deploy 1) eq
        _ = _ := deploy_append 1 _ _
    have ext : (levinePrefix k).length+v.length=(levinePrefix (k+1)).length := by rw [eq,List.length_append]
    have size : extra.length=v.sum := deploy_len _ _
    refine ⟨extra,later,?_⟩
    simp only [state,st,ext,←size,segment_suffix _ _ _ later]

private theorem last_append (u : List Nat) {v : List Nat} (ne : v≠[]) :
    (u++v).getLastD 0=v.getLastD 0 := by
  simp [List.getLastD_eq_getLast?,List.getLast?_eq_some_getLast ne]

private theorem last_deploy (s : Nat) (xs : List Nat) (non : xs≠[]) (pos : ∀ y∈xs,0<y) :
    (deploy s xs).getLastD 0=s+xs.length-1 := by
  induction xs generalizing s with
  | nil => contradiction
  | cons x xs ih =>
    have xp := pos x (by simp)
    cases xs with
    | nil =>
      obtain ⟨a,rfl⟩ : ∃ a,x=a+1 := ⟨x-1,by omega⟩
      simp [deploy,List.getLast?_replicate]
    | cons y ys =>
      have yp := pos y (by simp)
      have pp : ∀ v∈y::ys,0<v := fun v h => pos v (by simp [h])
      have ne : deploy (s+1) (y::ys)≠[] := by
        intro eq; have l := deploy_len (s+1) (y::ys); rw [eq] at l; simp at l; omega
      rw [deploy,last_append _ ne,ih (s+1) (by simp) pp]
      simp; omega

private theorem last_prefix (k : Nat) : (levinePrefix (k+1)).getLastD 0=(levinePrefix k).length := by
  have ne : levinePrefix k≠[] := by have a := ample k; intro eq; rw [eq] at a; simp at a
  change (deploy 1 (levinePrefix k)).getLastD 0=_
  rw [last_deploy 1 _ ne (prefix_pos k)]
  omega

theorem row_formulas (k : Nat) :
    (golombRow (k+2)).length+levine (k+3)=levine (k+4) ∧
    (golombRow (k+2)).getLastD 0=levine (k+3) := by
  obtain ⟨v,eq,st⟩ := state_diff k
  have non : v≠[] := by have g := prefix_grows k; rintro rfl; simp [eq] at g
  have cnt := congrArg List.length eq
  rw [List.length_append] at cnt
  have fin := congrArg (fun l : List Nat => l.getLastD 0) eq
  rw [last_append _ non] at fin
  change (state k).2.length+(levinePrefix (k+1)).getLastD 0=(levinePrefix (k+2)).getLastD 0 ∧
    (state k).2.getLastD 0=(levinePrefix (k+1)).getLastD 0
  rw [st]; change v.length + _ = _ ∧ v.getLastD 0 = _
  exact ⟨by rw [last_prefix,last_prefix]; omega,fin.symm⟩

theorem both_conjectures : (∀ k : Nat, (golombRow (k+2)).length + levine (k+3) = levine (k+4)) ∧
    ((golombRow 1).getLastD 0 = levine 1 ∧
      ∀ k : Nat, (golombRow (k+2)).getLastD 0 = levine (k+3)) :=
  ⟨fun k => (row_formulas k).1, rfl, fun k => (row_formulas k).2⟩

end Conjectures.GolombRows
