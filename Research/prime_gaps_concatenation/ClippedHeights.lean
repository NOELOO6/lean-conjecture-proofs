import PrimeHyperbola
namespace FiroozCount
open Finset

/-- Count a symmetric rectangle with one coordinate bounded by n. Outside the
square below the diagonal, the transpose counts the clipped part of each row. -/
theorem clipped_heights (h : ℕ→ℕ) {n k : ℕ} (size : k≤n)
    (symmetric : ∀ i<n,∀ j<n,(j<h i ↔ i<h j))
    (inside : ∀ i<k,∀ j<k,j<h i)
    (late : ∀ i,k ≤ i → i<n → h i≤k) :
    linearSum h 0 n+k*k=linearSum (fun i=>h i+min (h i) n) 0 k := by
  let c (i : ℕ) := min (h i) n
  have bound : ∀ i<n,c i≤n := fun i _=>Nat.min_le_right _ _
  have eq := symmetric_heights c size bound (by
    intro i hi j hj
    simpa [c,lt_min_iff,hi,hj] using symmetric i hi j hj)
    (fun i hi j hj=>lt_min (inside _ hi _ hj) (by omega))
    (fun i hi hin j hj _ hij=>by have := (Nat.min_le_left (h i) n); have := late i hi hin
                                 change j<min (h i) n at hij;omega)
  let r:=n-k
  have full : k+r=n := by dsimp [r];omega
  have suffix : linearSum c k r=linearSum h k r := by
    simp only [linear_fin]
    apply sum_congr rfl
    intro i hi
    have H:=mem_range.mp hi
    exact min_eq_left ((late _ (by omega) (by omega)).trans size)
  have he := linear_add h 0 k r
  have ce := linear_add c 0 k r
  rw [full,Nat.zero_add] at he ce
  rw [suffix] at ce
  have add : linearSum (fun i=>h i+min (h i) n) 0 k=linearSum h 0 k+linearSum c 0 k := by
    simp [linear_fin,c,sum_add_distrib]
  omega

theorem height_entry_iff (x a i j : ℕ) :
    j<primeHeight x a i ↔ Nat.nth Nat.Prime (a+j)*Nat.nth Nat.Prime (a+i)≤x := by
  unfold primeHeight
  have hf : j<(x/Nat.nth Nat.Prime (a+i)).primeCounting-a ↔ a+j<(x/Nat.nth Nat.Prime (a+i)).primeCounting := by omega
  rw [hf,nth_le_primeCount,Nat.le_div_iff_mul_le (Nat.prime_nth_prime (a+i)).pos]

theorem prime_clipped_hyperbola {x a y : ℕ} (starts : a≤x.sqrt.primeCounting) (ends : x.sqrt≤y) :
    linearSum (primeHeight x a) 0 (y.primeCounting-a)+(x.sqrt.primeCounting-a)^2=
      linearSum (fun i=>primeHeight x a i+min (primeHeight x a i) (y.primeCounting-a)) 0
        (x.sqrt.primeCounting-a) := by
  let k:=x.sqrt.primeCounting-a
  let n:=y.primeCounting-a
  have mono:=Nat.count_monotone Nat.Prime (Nat.succ_le_succ ends)
  have small : k≤n := Nat.sub_le_sub_right mono a
  have early {i : ℕ} (h : i<k) : Nat.nth Nat.Prime (a+i)≤x.sqrt :=
    (nth_le_primeCount _ _).mp (by dsimp [k] at h;omega)
  have after {i : ℕ} (h : k ≤ i) : x.sqrt+1≤Nat.nth Nat.Prime (a+i) := by
    have neg : ¬ a+i<x.sqrt.primeCounting := by dsimp [k] at h;omega
    rw [nth_le_primeCount] at neg;omega
  rw [pow_two]
  apply clipped_heights (primeHeight x a) small
  · intro i _ j _;rw [height_entry_iff,height_entry_iff,Nat.mul_comm]
  · intro i hi j hj
    rw [height_entry_iff]
    exact (Nat.mul_le_mul (early hj) (early hi)).trans (Nat.sqrt_le _)
  · intro i hi _
    by_contra! h
    have prod := (height_entry_iff _ _ _ _).mp h
    exact (Nat.lt_succ_sqrt x).not_ge ((Nat.mul_le_mul (after (i:=k) le_rfl) (after hi)).trans prod)

/-- If the hyperbola diagonal lies beyond the entire finite table, all entries
of its clipped square are active. This also covers the intervening prime rows. -/
theorem prime_cut_hyperbola {x a y : ℕ} (start : a≤(min y x.sqrt).primeCounting) :
    linearSum (primeHeight x a) 0 (y.primeCounting-a)+((min y x.sqrt).primeCounting-a)^2=
      linearSum (fun i=>primeHeight x a i+min (primeHeight x a i) (y.primeCounting-a)) 0
        ((min y x.sqrt).primeCounting-a) := by
  by_cases le : x.sqrt≤y
  · rw [min_eq_right le] at start ⊢
    exact prime_clipped_hyperbola start le
  have ly : y≤x.sqrt := by omega
  rw [min_eq_left ly] at start ⊢
  let n:=y.primeCounting-a
  have fit (i : ℕ) (h : i<n) : Nat.nth Nat.Prime (a+i)≤x.sqrt :=
    ((nth_le_primeCount _ _).mp (by dsimp [n] at h;omega)).trans ly
  have tall (i : ℕ) (h : i<n) : n≤primeHeight x a i := by
    by_contra! less
    have low:=fit _ less
    have prod:=(Nat.mul_le_mul low (fit i h)).trans (Nat.sqrt_le _)
    have impossible := (height_entry_iff x a i (primeHeight x a i)).mpr prod
    omega
  change linearSum (primeHeight x a) 0 n+n^2=linearSum _ 0 n
  simp only [linear_fin,Nat.zero_add]
  rw [Finset.sum_add_distrib]
  have square : (∑ i∈range n,min (primeHeight x a i) n)=n*n := by
    rw [sum_congr rfl (fun i hi=>min_eq_right (tall i (mem_range.mp hi)))]
    simp
  rw [square,pow_two]

end FiroozCount
#print axioms FiroozCount.prime_clipped_hyperbola
