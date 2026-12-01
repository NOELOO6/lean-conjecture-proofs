import ClusteredSlices
namespace FiroozCount
open Finset

theorem linear_fin (f : ℕ→ℕ) (lo len : ℕ) :
    linearSum f lo len=∑ i∈range len,f (lo+i) := by
  induction len with
  | zero => simp [linearSum]
  | succ k ih => rw [linearSum,ih,sum_range_succ]

private theorem initial_row (a n : ℕ) (fit : a≤n) :
    (∑ j∈range n,if j<a then 1 else 0)=a := by
  induction n with
  | zero => simp_all
  | succ n ih =>
    rw [sum_range_succ]
    by_cases low : a≤n
    · rw [ih low,if_neg (by omega),Nat.add_zero]
    · have eq : a=n+1:=by omega
      subst a
      have all (i : ℕ) (h : i∈range n) : i<n+1:=by have := mem_range.mp h;omega
      rw [sum_congr rfl (fun i h=>if_pos (all i h)),if_pos (by omega)]
      simp

/-- Count a symmetric family of ordered pairs by a single side of the hyperbola. -/
theorem symmetric_heights (h : ℕ→ℕ) {n k : ℕ} (size : k≤n)
    (bound : ∀ i<n,h i≤n)
    (symmetric : ∀ i<n,∀ j<n,(j<h i ↔ i<h j))
    (inside : ∀ i<k,∀ j<k,j<h i)
    (outside : ∀ i, k ≤ i → i < n → ∀ j, k ≤ j → j < n → ¬ j < h i) :
    linearSum h 0 n+k*k=2*linearSum h 0 k := by
  let f (i j : ℕ) := if j<h i then 1 else 0
  let r:=n-k
  have full : k+r=n := by dsimp [r];omega
  have row (i : ℕ) (iN : i<n) : h i=∑ j∈range (k+r),f i j := by
    rw [full];exact (initial_row _ _ (bound i iN)).symm
  have north (i : ℕ) (ik : i<k) : ∑ j∈range k,f i j=k := by
    rw [sum_congr rfl (fun j hj=>show f i j=1 from if_pos (inside i ik j (mem_range.mp hj)))]
    simp
  have south (i : ℕ) (ir : i<r) : ∑ j∈range r,f (k+i) (k+j)=0 := by
    apply sum_eq_zero
    intro j jr;exact if_neg (outside _ (by omega) (by omega) _ (by omega) (by have :=mem_range.mp jr;omega))
  have transpose : (∑ i∈range r,∑ j∈range k,f (k+i) j)=∑ j∈range k,∑ i∈range r,f j (k+i) := by
    rw [sum_comm]
    apply sum_congr rfl
    intro j jk;apply sum_congr rfl
    intro i ir
    have hr:=mem_range.mp ir;have hk:=mem_range.mp jk
    exact if_congr (symmetric _ (by omega) _ (by omega)) rfl rfl
  have lower : (∑ i∈range k,h i)=k*k+∑ i∈range k,∑ j∈range r,f i (k+j) := by
    calc _ = ∑ i∈range k,(k+∑ j∈range r,f i (k+j)) := by
           apply sum_congr rfl
           intro i hi;have ik:=mem_range.mp hi
           rw [row i (by omega),sum_range_add,north i ik]
         _ = _ := by simp [sum_add_distrib]
  have upper : (∑ i∈range r,h (k+i))=∑ i∈range k,∑ j∈range r,f i (k+j) := by
    rw [←transpose]
    apply sum_congr rfl
    intro i hi;have hr:=mem_range.mp hi
    rw [row (k+i) (by omega),sum_range_add,south i hr,Nat.add_zero]
  simp only [linear_fin,Nat.zero_add]
  conv_lhs => lhs;rw [←full,sum_range_add]
  rw [lower,upper];omega

theorem nth_le_primeCount (i t : ℕ) : i<t.primeCounting ↔ Nat.nth Nat.Prime i≤t := by
  constructor
  · intro h;have le:=Nat.nth_lt_of_lt_count h;exact Nat.le_of_lt_succ le
  · intro h
    let p:=Nat.nth Nat.Prime i
    have hp : p.Prime:=Nat.prime_nth_prime i
    have step := Nat.count_succ Nat.Prime p
    have eq : Nat.count Nat.Prime p=i := Nat.primeCounting'_nth_eq i
    rw [if_pos hp,eq] at step
    have mono : Nat.count Nat.Prime (p+1)≤Nat.count Nat.Prime (t+1) := Nat.count_monotone _ (Nat.succ_le_succ h)
    change i<Nat.count Nat.Prime (t+1);omega

end FiroozCount
#print axioms FiroozCount.symmetric_heights
