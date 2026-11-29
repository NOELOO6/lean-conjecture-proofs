module

public import Conjectures.SkewValidity

/-! # The finite path count in the conjecture

Reading the indexed steps as a list preserves every prefix coordinate and
every adjacency test. Partition the legal paths of semilength n by their
number j of northeast steps. Each then has precisely n-j northwest steps. -/
@[expose] public section
namespace Conjectures.Skew
open Finset

def posX {m : ℕ} (w : Fin m → Fin 3) (i : ℕ) : ℤ :=
  ∑ j : Fin m, if j.val < i then dx (w j) else 0

def posY {m : ℕ} (w : Fin m → Fin 3) (i : ℕ) : ℤ :=
  ∑ j : Fin m, if j.val < i then dy (w j) else 0

def IsPath {m : ℕ} (w : Fin m → Fin 3) : Prop :=
  (∀ i ≤ m, 0 ≤ posX w i ∧ 0 ≤ posY w i) ∧ posY w m=0 ∧
    ∀ i j : Fin m, j.val=i.val+1 → ¬(w i=1 ∧ w j=2) ∧ ¬(w i=2 ∧ w j=1)

open Classical in
noncomputable def a (n : ℕ) : ℕ :=
  (Finset.univ.filter fun w : Fin (2*n) → Fin 3 => IsPath w).card

theorem take_coordinate {m : ℕ} (w : Fin m → Step) (f : Step → ℤ) (i : ℕ) :
    total f ((List.ofFn w).take i) = ∑ j : Fin m, if j.val < i then f (w j) else 0 := by
  induction i with
  | zero => simp [total]
  | succ i ih =>
    by_cases hi : i < m
    · rw [List.take_succ_eq_append_getElem (by simpa using hi),total_snoc,ih,List.getElem_ofFn]
      have split (j : Fin m) : (if j.val < i+1 then f (w j) else 0) =
          (if j.val < i then f (w j) else 0)+(if j=⟨i,hi⟩ then f (w j) else 0) := by
        rcases lt_trichotomy j.val i with hl|he|hg
        · rw [if_pos (by omega),if_pos hl,if_neg (fun hj => hl.ne (congrArg Fin.val hj))]
          simp
        · rw [if_pos (by omega),if_neg (by omega),if_pos (Fin.ext he),zero_add]
        · rw [if_neg (by omega),if_neg (by omega),if_neg (fun hj => hg.ne' (congrArg Fin.val hj))]
          simp
      simp_rw [split];simp [Finset.sum_add_distrib]
    · have hb : (List.ofFn w).length ≤ i+1 := by simp;omega
      rw [List.take_of_length_le hb]
      simp [total,List.map_ofFn,Fin.sum_ofFn,show ∀ j : Fin m,j.val < i+1 from fun j => by omega]

theorem path_iff {m : ℕ} (w : Fin m → Step) :
    IsPath w ↔ legalWord (List.ofFn w) ∧ total dy (List.ofFn w)=0 := by
  have endY : posY w m=total dy (List.ofFn w) := by
    simpa only [posY,List.take_of_length_le (show (List.ofFn w).length ≤ m by simp)] using (take_coordinate w dy m).symm
  have walls_iff : walls (List.ofFn w) ↔ ∀ i ≤ m, 0 ≤ posX w i ∧ 0 ≤ posY w i := by
    simp only [walls,List.length_ofFn,take_coordinate,posX,posY]
  rw [IsPath,legalWord,walls_iff,endY,List.isChain_ofFn]
  constructor
  · rintro ⟨hw,he,hn⟩
    exact ⟨⟨hw,fun i hi => hn ⟨i,by omega⟩ ⟨i+1,hi⟩ rfl⟩,he⟩
  · rintro ⟨⟨hw,hn⟩,he⟩
    refine ⟨hw,he,fun i j hj => ?_⟩
    obtain ⟨b,hb⟩:=j
    dsimp at hj;subst b
    exact hn i.val hb

def fixedWords (n j : ℕ) := (words j 0).filter (fun w => w.count 2=n-j)

open Classical in
theorem image_paths (n : ℕ) :
    ((univ.filter (fun w : Fin (2*n) → Step => IsPath w)).image
      (fun w => (List.ofFn w).reverse)) = (range (n+1)).biUnion (fixedWords n) := by
  classical
  ext v
  simp only [mem_image,mem_filter,mem_univ,true_and,mem_biUnion,mem_range,Nat.lt_succ_iff,
    fixedWords]
  constructor
  · rintro ⟨w,hw,rfl⟩
    obtain ⟨hl,he⟩:=(path_iff _).mp hw
    obtain ⟨j,k,hr⟩:=legal_reach _ hl
    have hy:=(coords hr).2
    rw [total_rev,he] at hy
    have : k=0 := by omega
    subst k
    have hm:=reach_words hr
    have hlen:=terminal_length hm
    simp only [List.length_reverse,List.length_ofFn] at hlen
    exact ⟨j,by omega,hm,by omega⟩
  · rintro ⟨j,hj,hv,hn⟩
    have len : v.length=2*n := by have:=terminal_length hv;omega
    let w : Fin (2*n) → Step := fun i => v.reverse[i.val]'(by simp [len])
    have he : List.ofFn w=v.reverse := by
      apply List.ext_getElem
      · simp [len]
      · intro i hi hv';simp [w]
    refine ⟨w,(path_iff _).mpr ?_,by simp [he]⟩
    have hr:=words_reach hv
    rw [he]
    exact ⟨reach_legal hr,by simpa using (coords hr).2⟩

theorem count_partition (n : ℕ) : a n=∑ j∈range (n+1),(fixedWords n j).card := by
  classical
  have h:=congrArg Finset.card (image_paths n)
  rw [card_image_of_injective _ (fun x y hxy => List.ofFn_injective
    (List.reverse_injective hxy)),card_biUnion] at h
  · exact h
  · intro i _ j _ hne
    apply disjoint_left.mpr
    intro w hi hj
    exact hne (((words_stats (mem_filter.mp hi).1).1).symm.trans (words_stats (mem_filter.mp hj).1).1)

end Conjectures.Skew
