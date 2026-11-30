import Conjectures.BinomialVectorModel

namespace Conjectures.BinomialVector
open Finset

/-- A truncated binomial transform of the input window beginning at h. -/
def kernel (x : ℕ → ℕ) (m h : ℕ) : ℕ :=
  ∑ i ∈ range (m+1), (m+1).choose i * x (h+i)

@[simp] lemma kernel_zero (x : ℕ → ℕ) (h : ℕ) : kernel x 0 h = x h := by simp [kernel]

/-- Pascal's identity for the transform, with the omitted top coefficient restored. -/
lemma kernel_succ (x : ℕ → ℕ) (m h : ℕ) :
    kernel x (m+1) h = kernel x m h + kernel x m (h+1) + x (h+m+1) := by
  let F := fun i => (m+1).choose i*x (h+i)
  have hh : (∑ i ∈ range (m+1), F (i+1)) + F 0 = kernel x m h + x (h+m+1) := by
    rw [←sum_range_succ',sum_range_succ]
    simp [F,kernel,Nat.add_assoc]
  simp only [F,Nat.choose_zero_right,Nat.add_zero,one_mul] at hh
  unfold kernel
  rw [sum_range_succ' (n:=m+1)]
  have hpas (i : ℕ) : (m+1+1).choose (i+1) = (m+1).choose i + (m+1).choose (i+1) := Nat.choose_succ_succ ..
  simp only [hpas, Nat.choose_zero_right, Nat.add_zero,one_mul,add_mul,Finset.sum_add_distrib]
  unfold kernel at hh
  simp only [show ∀ i, h+1+i=h+(i+1) by omega]
  omega

@[simp] lemma kernel_one (x : ℕ → ℕ) (h : ℕ) :
    kernel x 1 h = x h+2*x (h+1) := by rw [kernel_succ];simp;omega

/-- The quantity stored in the updated row at a given column. -/
def aggregate (v : ℕ → ℕ) (k : ℕ) : ℕ :=
  v 1 + k*v 2 + ∑ s ∈ Icc 3 k, v s

lemma aggregate_two (v : ℕ → ℕ) : aggregate v 2 = v 1+2*v 2 := by simp [aggregate]

lemma aggregate_succ (v : ℕ → ℕ) (k : ℕ) (hk : 2 ≤ k) :
    aggregate v (k+1) = aggregate v k + v 2 + v (k+1) := by
  simp only [aggregate]
  rw [sum_Icc_succ_top (by omega : 3≤k+1)]
  ring

lemma interval_eq (a b : ℕ) : Ico a (b+1)=Icc a b := by
  ext i
  simp only [mem_Ico,mem_Icc]
  omega

lemma inner_update (v3 : ℕ → ℕ) (st : (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ)) (j k : ℕ)
    (hk : 2≤k) (hj : k+1≤j) :
    (jStep v3 st j).1 (k+1) = aggregate st.2.2 k := by
  simp [jStep,aggregate,show k+1≠1 by omega,show k+1≠2 by omega,show 3≤k+1 by omega,hj,
    interval_eq,show k≠0 by omega]

/-- At inner iteration j the first k slots encode the transform of a sliding input window. -/
theorem inner_invariant (v3 : ℕ → ℕ) (st : (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ)) (j : ℕ)
    (hj : 2 ≤ j) (hprev : ∀ k, 2≤k → k<j →
      aggregate st.2.2 k = kernel (fun i => v3 (i+1)) (k-1) (j-1-k)) :
    ∀ k, 2 ≤ k → k ≤ j →
      aggregate (jStep v3 st j).1 k = kernel (fun i => v3 (i+1)) (k-1) (j-k) := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
    intro _
    rw [aggregate_two]
    simp only [jStep, if_true, show (2:ℕ)≠1 by decide, if_false, Nat.reduceSub, kernel_one]
    rw [show j-2+1+1=j by omega,show j-2+1=j-1 by omega]
  | succ k hk ih =>
    intro hjk
    rw [aggregate_succ _ k hk, ih (by omega), inner_update _ _ _ _ hk hjk,
      hprev k hk (by omega)]
    have ha : k+1-1=(k-1)+1 := by omega
    rw [ha,kernel_succ]
    have hb : j-1-k = j-(k+1) := by omega
    have hc : j-k = j-(k+1)+1 := by omega
    have hd : j-(k+1)+(k-1)+1+1=j := by omega
    rw [hb,hc,hd]
    change _ + v3 j + _ = _
    omega

end Conjectures.BinomialVector
