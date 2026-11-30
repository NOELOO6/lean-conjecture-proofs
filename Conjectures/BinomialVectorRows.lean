import Conjectures.BinomialVectorKernel

namespace Conjectures.BinomialVector
open Finset

abbrev VecState := (ℕ → ℕ) × (ℕ → ℕ) × (ℕ → ℕ)

def rows (v3 old : ℕ → ℕ) (A : ℕ) : VecState :=
  (List.range A).foldl (fun s t => jStep v3 s (t+2)) ((fun _ => 0), v3, old)

lemma rows_succ (v3 old : ℕ → ℕ) (A : ℕ) :
    rows v3 old (A+1) = jStep v3 (rows v3 old A) (A+2) := by
  simp [rows,List.range_succ]

lemma rows_valid (v3 old : ℕ → ℕ) (A : ℕ) :
    (∀ k, 2 ≤ k → k ≤ A+1 → aggregate (rows v3 old A).2.2 k =
      kernel (fun i => v3 (i+1)) (k-1) (A+1-k)) ∧
    (∀ k, 1 ≤ k → k ≤ A+1 → (rows v3 old A).2.1 k =
      kernel (fun i => v3 (i+1)) (k-1) 0) := by
  induction A with
  | zero =>
    constructor
    · intro k hk hk'; omega
    · intro k hk hk'
      obtain rfl : k=1 := by omega
      simp [rows]
  | succ A ih =>
    rw [rows_succ]
    have hi := inner_invariant v3 (rows v3 old A) (A+2) (by omega)
      (fun k hk hk' => by simpa [show A+2-1=A+1 by omega] using ih.1 k hk (by omega))
    refine ⟨hi,?_⟩
    intro k hl hu
    by_cases h : k=A+2
    · subst k
      have hh := hi (A+2) (by omega) le_rfl
      change Function.update (rows v3 old A).2.1 (A+2) (aggregate (jStep v3 (rows v3 old A) (A+2)).1 (A+2)) (A+2) = _
      simpa using hh
    · change Function.update (rows v3 old A).2.1 (A+2) _ k = _
      rw [Function.update_of_ne h]
      exact ih.2 k hl (by omega)

lemma kernel_congr {x y : ℕ → ℕ} {m : ℕ} (h : ∀ (i : ℕ), (i ≤ m) → x i = y i) :
    kernel x m 0 = kernel y m 0 := by
  simp only [kernel,Nat.zero_add]
  exact sum_congr rfl fun i hi => by rw [h i (by have := mem_range.mp hi;omega)]

lemma rows_correct (a : ℕ → ℕ) (ha : ∀ m k, a (2^m*(2*k+1)) =
      ∑ i ∈ range (m+1),(m+1).choose i*a (2^i*k))
    (v3 old : ℕ → ℕ) (A b : ℕ) (hv : ∀ i,i≤A → v3 (i+1)=a (2^i*b))
    (j : ℕ) (hj : j≤A) : (rows v3 old A).2.1 (j+1) = a (2^j*(2*b+1)) := by
  rw [(rows_valid v3 old A).2 _ (by omega) (by omega),Nat.add_sub_cancel,ha]
  simpa only [kernel,Nat.zero_add] using (kernel_congr (m:=j) (x:=fun i => v3 (i+1))
    (y:=fun i => a (2^i*b)) (fun i hi => hv i (by omega)))

lemma rows_output (v3 old : ℕ → ℕ) (A : ℕ) (hA : 0<A) :
    (∑ s ∈ Icc 1 (A+1), (rows v3 old A).1 s) + A*(rows v3 old A).1 2 =
      (rows v3 old A).2.1 (A+1) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hA.ne'
  rw [rows_succ]
  let v := (jStep v3 (rows v3 old k) (k+2)).1
  change (∑ s ∈ Icc 1 (k+2),v s)+(k+1)*v 2 = Function.update (rows v3 old k).2.1 (k+2) (aggregate v (k+2)) (k+2)
  rw [Function.update_self]
  unfold aggregate
  simp only [←interval_eq]
  rw [sum_eq_sum_Ico_succ_bot (by omega : 1<k+2+1),sum_eq_sum_Ico_succ_bot (by omega : 2<k+2+1)]
  ring

end Conjectures.BinomialVector
