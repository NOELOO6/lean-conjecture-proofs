import Mathlib.Data.Int.Interval
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-! # Free polyplets and rooted growth on the king lattice

Every rooted connected shape can be grown by adding one adjacent site at a time.
A rooted tree can be grown by single-contact additions, equivalently by reversing
leaf deletion away from the root. An orbit lists all eight square symmetries
with every possible choice of the site moved to the origin.
-/
namespace Conjectures.Polyplet
open Finset
abbrev Cell := ℤ × ℤ
abbrev Shape := Finset Cell
abbrev Shapes := Finset Shape
noncomputable section
open Classical

def Adj (u v : Cell) : Prop := u ≠ v ∧ u.1-1 ≤ v.1 ∧ v.1 ≤ u.1+1 ∧ u.2-1 ≤ v.2 ∧ v.2 ≤ u.2+1
theorem adj_symm {u v : Cell} (h : Adj u v) : Adj v u := by
  obtain ⟨hn,h1,h2,h3,h4⟩ := h
  exact ⟨Ne.symm hn,by omega,by omega,by omega,by omega⟩
def box (u : Cell) : Shape := (Icc (u.1-1) (u.1+1)) ×ˢ (Icc (u.2-1) (u.2+1))
theorem box_card (u : Cell) : (box u).card = 9 := by
  have h (x : ℤ) : x+1+1-(x-1)=3 := by ring
  simp [box, Int.card_Icc,h]
theorem mem_box {u v : Cell} (h : Adj u v) : v ∈ box u :=
  mem_product.mpr ⟨mem_Icc.mpr ⟨h.2.1,h.2.2.1⟩,mem_Icc.mpr h.2.2.2⟩
theorem self_box (v : Cell) : v ∈ box v := by simp [box]
def fringe (s : Shape) : Shape := s.biUnion box
theorem fringe_bound (s : Shape) : (fringe s).card ≤ 9*s.card := calc
  _ ≤ ∑ u ∈ s, (box u).card := card_biUnion_le
  _ = _ := by simp [box_card, Nat.mul_comm]

def child (tree : Bool) (s : Shape) : Shapes :=
  ((fringe s).filter fun v => v ∉ s ∧ (∃ u ∈ s, Adj u v) ∧
    (tree = true → ∀ u ∈ s, ∀ w ∈ s, Adj u v → Adj w v → u = w)).image fun v => insert v s

def grown (tree : Bool) : ℕ → Shapes
  | 0 => ∅
  | 1 => {{(0,0)}}
  | n+2 => (grown tree (n+1)).biUnion (child tree)

theorem mem_child {t : Bool} {s a : Shape} : a ∈ child t s ↔
    ∃ v ∉ s, (∃ u ∈ s, Adj u v) ∧
      (t = true → ∀ u ∈ s, ∀ w ∈ s, Adj u v → Adj w v → u = w) ∧ insert v s = a := by
  classical
  constructor
  · intro h
    obtain ⟨v,hv,eq⟩ := mem_image.mp h
    obtain ⟨_,hn,ha,hu⟩ := mem_filter.mp hv
    exact ⟨v,hn,ha,hu,eq⟩
  · rintro ⟨v,hn,ha,hu,rfl⟩
    obtain ⟨u,hs,had⟩ := ha
    exact mem_image.mpr ⟨v,mem_filter.mpr ⟨mem_biUnion.mpr ⟨u,hs,mem_box had⟩,hn,⟨u,hs,had⟩,hu⟩,rfl⟩

theorem grown_props (t : Bool) (n : ℕ) {s : Shape} (h : s ∈ grown t n) :
    s.card = n ∧ (0,0) ∈ s ∧
      (2 ≤ n → ∀ v ∈ s, ∃ u ∈ s, Adj u v) := by
  induction n using Nat.strong_induction_on generalizing s with
  | h n ih =>
    match n with
    | 0 => simp [grown] at h
    | 1 =>
      simp only [grown, mem_singleton] at h
      subst s
      simp
    | n+2 =>
      obtain ⟨a,ha,hc⟩ := mem_biUnion.mp h
      obtain ⟨w,hw,⟨u,hu,had⟩,_,rfl⟩ := mem_child.mp hc
      obtain ⟨hsize,hzero,hold⟩ := ih (n+1) (by omega) ha
      refine ⟨by simp [hw,hsize], mem_insert_of_mem hzero, ?_⟩
      intro _ v hv
      rcases mem_insert.mp hv with rfl|hv
      · exact ⟨u,mem_insert_of_mem hu,had⟩
      · by_cases htwo : 2 ≤ n+1
        · obtain ⟨z,hz,hzv⟩ := hold htwo v hv
          exact ⟨z,mem_insert_of_mem hz,hzv⟩
        · have he : v=u := Finset.card_le_one.mp (by omega) _ hv _ hu
          exact ⟨w,mem_insert_self ..,he ▸ adj_symm had⟩

theorem tree_sub (n : ℕ) : grown true n ⊆ grown false n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 | 1 => exact fun _ h => h
    | n+2 =>
      intro a ha
      obtain ⟨s,hs,hc⟩ := mem_biUnion.mp ha
      obtain ⟨v,hn,had,_,rfl⟩ := mem_child.mp hc
      exact mem_biUnion.mpr ⟨s,ih (n+1) (by omega) hs,mem_child.mpr ⟨v,hn,had,by simp,rfl⟩⟩

def Triangle (s : Shape) (v : Cell) : Prop :=
  ∃ u ∈ s, ∃ w ∈ s, Adj u w ∧ Adj u v ∧ Adj w v
theorem tree_no_triangle (n : ℕ) {s : Shape} (hs : s ∈ grown true n) :
    ∀ v ∈ s, ¬Triangle s v := by
  induction n using Nat.strong_induction_on generalizing s with
  | h n ih =>
    match n with
    | 0 => simp [grown] at hs
    | 1 =>
      simp only [grown,mem_singleton] at hs
      subst s
      simp [Triangle,Adj]
    | n+2 =>
      obtain ⟨a,ha,hc⟩ := mem_biUnion.mp hs
      obtain ⟨q,hq,_,hu,rfl⟩ := mem_child.mp hc
      intro v hv ht
      obtain ⟨u,hus,w,hws,huw,huv,hwv⟩ := ht
      rcases mem_insert.mp hv with rfl|hva
      · have ua := (mem_insert.mp hus).resolve_left huv.1
        have wa := (mem_insert.mp hws).resolve_left hwv.1
        exact huw.1 (hu rfl _ ua _ wa huv hwv)
      rcases mem_insert.mp hus with rfl|hua
      · have wa := (mem_insert.mp hws).resolve_left (Ne.symm huw.1)
        exact hwv.1 (hu rfl _ wa _ hva (adj_symm huw) (adj_symm huv))
      rcases mem_insert.mp hws with rfl|hwa
      · exact huv.1 (hu rfl _ hua _ hva huw (adj_symm hwv))
      exact ih (n+1) (by omega) ha v hva ⟨u,hua,w,hwa,huw,huv,hwv⟩

def orient (i : Fin 8) (v : Cell) : Cell :=
  let (a,b) := if i.val < 4 then v else v.swap
  (if i.val % 2 = 0 then a else -a, if i.val / 2 % 2 = 0 then b else -b)
def orbit (s : Shape) : Shapes := s.biUnion fun u =>
  (univ : Finset (Fin 8)).image fun i => s.image fun v => orient i (v-u)
theorem orbit_self {s : Shape} (h : (0,0) ∈ s) : s ∈ orbit s := by
  apply mem_biUnion.mpr
  refine ⟨(0,0),h,mem_image.mpr ⟨0,mem_univ _,?_⟩⟩
  simpa [orient, Prod.ext_iff] using (Finset.image_id (s:=s))
theorem orbit_bound (s : Shape) : (orbit s).card ≤ 8*s.card := calc
  _ ≤ _ := card_biUnion_le
  _ ≤ ∑ _ ∈ s, 8 := by
    apply sum_le_sum
    intro u _
    exact Finset.card_image_le.trans (by simp)
  _ = _ := by simp [Nat.mul_comm]
def count (t : Bool) (n : ℕ) : ℕ := ((grown t n).image orbit).card

end
end Conjectures.Polyplet
