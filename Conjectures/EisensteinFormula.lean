module

public import Conjectures.EisensteinSectors
public import Conjectures.EisensteinDistance

/-! # Coordination numbers of every quotient of the triangular grid -/

@[expose] public section
namespace Conjectures.Eisenstein
open Finset

def formula (n k : ℕ) :=
  if k=0 then 1 else if 2*k<n then 6*k else if 2*k=n then 6*k-3
  else if 3*k<2*n then 6*(2*n-3*k) else if 3*k=2*n then 2 else 0

private theorem axis_card {k h : ℕ} (hk : 0<k) (hh : 0<h) :
    (axis (k+h) k).card=if k<h then 2 else if k=h then 1 else 0 := by
  rcases lt_trichotomy k h with lt|e|gt
  · have eq : axis (k+h) k={k,h} := by
      ext t
      simp only [axis,mem_filter,mem_Ico,mem_insert,mem_singleton]
      omega
    simp [eq,lt,lt.ne]
  · subst h
    have eq : axis (k+k) k={k} := by
      ext t
      simp only [axis,mem_filter,mem_Ico,mem_singleton]
      omega
    simp [eq]
  · have eq : axis (k+h) k=∅ := by
      ext t
      simp only [axis,mem_filter,mem_Ico,notMem_empty,iff_false]
      omega
    simp [eq,gt.ne',gt.not_gt]

private theorem core {k h : ℕ} (hk : 0<k) (hh : 0<h) :
    (shell (k+h) k).card=formula (k+h) k := by
  rw [regions hk hh,axis_card hk hh,inside_card hk hh]
  simp only [window,Nat.card_Icc,formula,if_neg hk.ne']
  rcases lt_trichotomy k h with lt|e|gt
  · simp only [if_pos lt,if_pos (show 2*k<k+h by omega)]
    omega
  · subst h
    simp only [lt_irrefl,if_false,if_pos rfl,if_neg (show ¬2*k<k+k by omega),
      if_pos (show 2*k=k+k by omega),ite_true]
    omega
  · simp only [if_neg gt.not_gt,if_neg gt.ne',if_neg (show ¬2*k<k+h by omega),
      if_neg (show 2*k≠k+h by omega)]
    split_ifs <;> omega

noncomputable def count (m k : ℕ) : ℕ := by
  classical exact ((univ : Finset (Vertex m)).filter fun p =>
    (graph m).dist (origin m) p=k).card

private theorem count_shell (m k : ℕ) : count m k=(shell (m+1) k).card := by
  classical
  unfold count
  refine card_bij' (fun p _ => (p.1.val,p.2.val)) (fun p hp =>
    (⟨p.1,(mem_product.mp (mem_filter.mp hp).1).1 |> mem_range.mp⟩,
     ⟨p.2,(mem_product.mp (mem_filter.mp hp).1).2 |> mem_range.mp⟩)) ?_ ?_ ?_ ?_
  · intro p hp
    exact mem_filter.mpr ⟨mem_product.mpr ⟨mem_range.mpr p.1.isLt,mem_range.mpr p.2.isLt⟩,
      (distance p).symm.trans (mem_filter.mp hp).2⟩
  · intro p hp
    apply mem_filter.mpr
    exact ⟨mem_univ _,(distance _).trans (mem_filter.mp hp).2⟩
  · intro p _; rfl
  · intro p _; rfl

theorem coordination (m k : ℕ) : count m k=formula (m+1) k := by
  classical
  by_cases z : k=0
  · subst k
    have eq : (univ.filter fun p : Vertex m => (graph m).dist (origin m) p=0)={origin m} := by
      ext p
      simp only [mem_filter,mem_univ,true_and,mem_singleton,distance]
      constructor
      · apply eq_origin
      · rintro rfl; exact origin_rad m
    unfold count
    rw [eq,card_singleton]
    simp [formula]
  rw [count_shell]
  by_cases h : k<m+1
  · have eq := core (k:=k) (h:=m+1-k) (by omega) (by omega)
    simpa only [show k+(m+1-k)=m+1 by omega] using eq
  · have empty : shell (m+1) k=∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro ⟨a,b⟩ hp
      obtain ⟨hab,he⟩ := mem_filter.mp hp
      obtain ⟨ha,hb⟩ := mem_product.mp hab
      have ha := mem_range.mp ha
      have hb := mem_range.mp hb
      change m+1-max (min a b) (max (max a b-min a b) (m+1-max a b))=k at he
      have z : 0<m+1-max a b := by omega
      have v := le_max_right (max a b-min a b) (m+1-max a b)
      have u := le_max_right (min a b) (max (max a b-min a b) (m+1-max a b))
      omega
    rw [empty,card_empty]
    simp only [formula,if_neg z]
    split_ifs <;> omega

theorem full {m k : ℕ} (hk : 0<k) : count m k=6*k ↔ 2*k<m+1 := by
  rw [coordination]
  unfold formula
  split_ifs <;> omega

theorem support (m k : ℕ) : 0<count m k ↔ k≤2*(m+1)/3 := by
  rw [coordination]
  unfold formula
  split_ifs <;> omega

theorem trailing (m : ℕ) : m-(2*(m+1)/3)=m/3 := by omega

end Conjectures.Eisenstein
