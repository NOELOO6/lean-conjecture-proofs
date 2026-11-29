import Mathlib

namespace Conjectures.KimberlingPrefix

/-- Kimberling's A185725 with both coordinates indexed from zero. -/
def shell (u v : ℕ) : ℤ :=
  if u ≤ v then (v:ℤ)^2+2*u+1 else (u:ℤ)^2+2*v+2

def box (h w : ℕ) : ℤ :=
  ∑ u ∈ Finset.range h, ∑ v ∈ Finset.range w, shell u v

private lemma column (i j : ℕ) (h : i ≤ j+1) :
    ∑ u ∈ Finset.range i,shell u j = (i:ℤ)*j^2+i^2 := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [Finset.sum_range_succ,ih (by omega),shell,if_pos (by omega)]
    push_cast;ring

private lemma row (i j : ℕ) (h : j ≤ i) :
    ∑ v ∈ Finset.range j,shell i v = (j:ℤ)*i^2+j*((j:ℤ)+1) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Finset.sum_range_succ,ih (by omega),shell,if_neg (by omega)]
    push_cast;ring

theorem add_column (i j : ℕ) (h : i ≤ j+1) :
    box i (j+1)=box i j+(i:ℤ)*j^2+i^2 := by
  unfold box
  rw [Finset.sum_comm (s:=Finset.range i) (t:=Finset.range (j+1)),Finset.sum_range_succ,
    Finset.sum_comm (s:=Finset.range j),column i j h]
  ring

theorem add_row (i j : ℕ) (h : j ≤ i) :
    box (i+1) j=box i j+(j:ℤ)*i^2+j*((j:ℤ)+1) := by
  unfold box;rw [Finset.sum_range_succ,row i j h];ring

theorem diagonal (n : ℕ) : 2*box n n=(n:ℤ)^2*((n:ℤ)^2+1) := by
  induction n with
  | zero => simp [box]
  | succ n ih =>
    rw [add_column (n+1) n (by omega),add_row n n (by omega)]
    push_cast;linear_combination ih

/-- A081489, including the empty first-row prefix. -/
theorem first_row (n : ℕ) : 6*box 1 n=(n:ℤ)*(2*(n:ℤ)^2-3*n+7) := by
  induction n with
  | zero => simp [box]
  | succ n ih => rw [add_column _ _ (by omega)];push_cast;linear_combination ih

/-- A049480 at every positive index. -/
theorem first_column (n : ℕ) : 6*box (n+1) 1 =
    (2*((n:ℤ)+1)-1)*(((n:ℤ)+1)^2-((n:ℤ)+1)+6) := by
  induction n with
  | zero => decide
  | succ n ih => rw [add_row (n+1) 1 (by omega)];push_cast;linear_combination ih

theorem row_recurrence (i j : ℕ) (h : i ≤ j+1) :
    box i (j+4)-4*box i (j+3)+6*box i (j+2)-4*box i (j+1)+box i j=0 := by
  rw [add_column i (j+3) (by omega),add_column i (j+2) (by omega),
      add_column i (j+1) (by omega),add_column i j h]
  push_cast;ring

def entries : List ℤ := ((List.range 14).flatMap fun s =>
  (List.range (s+1)).map fun i => box (i+1) (s+1-i)).take 96

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
theorem all_published : entries = [1, 3, 4, 8, 10, 10, 18, 22, 24, 21, 35, 44, 45, 48, 39, 61, 80, 81, 84, 86, 66, 98, 134, 138, 136, 144, 142, 104, 148, 210, 222, 216, 220, 231, 220, 155, 213, 312, 339, 332, 325, 340, 351, 324, 221, 295, 444, 495, 492, 475, 480, 504, 510, 458, 304, 396, 610, 696, 704, 680, 666, 690, 720, 714, 626, 406, 518, 814, 948, 976, 950, 918, 924, 965, 996, 969, 832, 529, 663, 1060, 1257, 1316, 1295, 1248, 1225, 1260, 1315, 1340, 1281, 1080, 675, 833, 1352, 1629, 1732, 1725] := by decide

#print axioms all_published
#print axioms first_row
#print axioms first_column
#print axioms row_recurrence
end Conjectures.KimberlingPrefix
