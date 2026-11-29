module

public import Conjectures.RascoeArea

/-! # The original indexed Boolean definition of a Dyck path

The step function, partial heights, peak-height statistic and finite count
are those in the proposed LeftToSolve statement. The comparisons below
connect their finite-index definitions to the run decomposition.
-/
@[expose] public section
namespace Conjectures.Rascoe
open Finset
noncomputable section

def step {m : ℕ} (w : Fin m → Bool) (i : ℕ) : ℤ :=
  if h : i < m then (if w ⟨i, h⟩ then 1 else -1) else 0

def ht {m : ℕ} (w : Fin m → Bool) (i : ℕ) : ℤ := ∑ j ∈ Finset.range i, step w j

def IsDyck {m : ℕ} (w : Fin m → Bool) : Prop :=
  (∀ i ∈ Finset.range (m + 1), 0 ≤ ht w i) ∧ ht w m = 0

def peakSum {m : ℕ} (w : Fin m → Bool) : ℤ :=
  ∑ j ∈ Finset.range m, if step w j = 1 ∧ step w (j + 1) = -1 then ht w (j + 1) else 0

open Classical in
def T (m k : ℕ) : ℕ :=
  (Finset.univ.filter fun w : Fin (2 * m) → Bool => IsDyck w ∧ peakSum w = k).card

def readStep (w : List Bool) (i : ℕ) : ℤ := ((w[i]?).map sign).getD 0

theorem readStep_eq {m : ℕ} (w : Fin m → Bool) (i : ℕ) : readStep (List.ofFn w) i=step w i := by
  by_cases h : i < m
  · simp [readStep,step,h,List.getElem?_eq_getElem (show i < (List.ofFn w).length by simpa),sign]
  · simp [readStep,step,h,List.getElem?_eq_none (show (List.ofFn w).length ≤ i by simpa using Nat.le_of_not_gt h)]

theorem height_next (w : List Bool) (i : ℕ) :
    height (w.take (i+1))=height (w.take i)+readStep w i := by
  by_cases h : i < w.length
  · rw [List.take_succ_eq_append_getElem h,height_append,readStep,List.getElem?_eq_getElem h]
    simp
  · have le := Nat.le_of_not_gt h
    simp [List.take_of_length_le le,List.take_of_length_le (by omega : w.length ≤ i+1),
      readStep,List.getElem?_eq_none le]

theorem ht_eq {m : ℕ} (w : Fin m → Bool) (i : ℕ) : ht w i = height ((List.ofFn w).take i) := by
  induction i with
  | zero => simp [ht]
  | succ i ih => rw [ht,sum_range_succ,← ht,ih,height_next,readStep_eq]

theorem isDyck_iff {m : ℕ} (w : Fin m → Bool) :
    IsDyck w ↔ valid 0 (List.ofFn w) ∧ height (List.ofFn w)=0 := by
  simp only [IsDyck,ht_eq,mem_range,valid_prefix,zero_add,List.take_of_length_le (show (List.ofFn w).length ≤ m by simp)]
  constructor
  · rintro ⟨h,e⟩;refine ⟨fun i => ?_,e⟩
    by_cases hi : i < m+1
    · exact h i hi
    · rw [List.take_of_length_le (by simp;omega),e]
  · rintro ⟨h,e⟩;exact ⟨fun i _=>h i,e⟩

theorem peaks_sum_list (w : List Bool) (z : ℤ) :
    peaks z w = ∑ j∈range w.length,
      if readStep w j=1 ∧ readStep w (j+1)= -1 then z+height (w.take (j+1)) else 0 := by
  induction w generalizing z with
  | nil => simp [peaks]
  | cons b w ih =>
    rw [List.length_cons,sum_range_succ',peaks,ih]
    have head (b : Bool) (w : List Bool) : (readStep (b::w) 0=1 ∧ readStep (b::w) 1= -1) ↔ b=true ∧ w.head?=some false := by
      cases b <;> cases w with
      | nil => decide
      | cons a w => cases a <;> simp [readStep,sign]
    simp only [head b w]
    have rest (j : ℕ) : readStep (b::w) (j+1)=readStep w j := rfl
    simp only [rest,List.take_succ_cons,height_cons]
    rw [add_comm]
    congr 1
    · apply sum_congr rfl;intro i hi
      split_ifs <;> ring
    · split_ifs with h
      · rw [h.1];simp [sign]
      · rfl

theorem peakSum_eq {m : ℕ} (w : Fin m → Bool) : peakSum w=peaks 0 (List.ofFn w) := by
  simp only [peaks_sum_list,List.length_ofFn,readStep_eq,zero_add,← ht_eq,peakSum]

theorem total_length_le (l : List ℕ) : l.length ≤ total l := by
  induction l with
  | nil => simp
  | cons a l ih => simp;omega

theorem peak_upper (r : Runs) (z : ℤ) :
    peakRuns z r ≤ (r.length:ℤ)*(z+total (r.map Prod.fst)-r.length+1) := by
  induction r generalizing z with
  | nil => simp [peakRuns]
  | cons p r ih =>
    obtain ⟨u,d⟩:=p
    have hr:=ih (z+u-d)
    have hle : (r.length:ℤ) ≤ total (r.map Prod.fst) := by
      exact_mod_cast (by simpa only [List.length_map] using total_length_le (r.map Prod.fst) :
        r.length ≤ total (r.map Prod.fst))
    simp only [peakRuns,List.map_cons,Prod.fst,total_cons,List.length_cons]
    push_cast;nlinarith [mul_nonneg (Int.natCast_nonneg r.length) (Int.natCast_nonneg d)]

theorem peak_square (r : Runs) :
    4*peaks 0 (bits r) ≤ ((total (r.map Prod.fst):ℤ)+1)^2 := by
  have h:=peak_upper r 0
  rw [bits_peaks];nlinarith [sq_nonneg ((total (r.map Prod.fst):ℤ)+1-2*r.length)]

theorem peaks_at_least (r : Runs) (z : ℤ) (hz : runSafe z r) :
    total (r.map Prod.fst) ≤ peakRuns z r := by
  induction r generalizing z with
  | nil => simp [peakRuns]
  | cons p r ih =>
    obtain ⟨u,d⟩:=p
    have h:=ih _ hz.2
    have pos:=hz.1
    simp [peakRuns];omega

end
end Conjectures.Rascoe
