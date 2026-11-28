module

public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Finset.Image
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Tactic

/-! # Consecutive partitions and staircase lengths

A partition into k consecutive positive parts is specified uniquely
by its smallest part. Its sum is k times that part plus 0+...+(k-1).
The length of the kth staircase segment is the difference between two
successive cumulative counts.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Finset

def tri (k : ℕ) := k*(k+1)/2
def base (k : ℕ) := k*(k-1)/2

theorem base_sum (k : ℕ) : base k=∑ i∈range k, i := (sum_range_id k).symm

theorem base_succ (k : ℕ) : base (k+1)=base k+k := by rw [base_sum,sum_range_succ,←base_sum]
theorem base_next (k : ℕ) : base (k+1)=tri k := by simp [base,tri,Nat.mul_comm]
theorem tri_succ (k : ℕ) : tri (k+1)=tri k+(k+1) := by rw [←base_next,base_succ,base_next]
theorem twice_tri (k : ℕ) : 2*tri k=k*(k+1) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [tri_succ,Nat.mul_add,ih]; ring
theorem tri_mono : Monotone tri := monotone_nat_of_le_succ fun k => by rw [tri_succ]; omega
theorem le_tri (k : ℕ) : k≤tri k := by cases k with | zero => decide | succ k => rw [tri_succ]; omega
theorem tri_add (k p : ℕ) : tri (k+p)=base k+k*(p+1)+tri p := by
  induction p with
  | zero => simp [tri,←base_succ,base_next]
  | succ p ih => rw [show k+(p+1)=k+p+1 by omega,tri_succ,ih,tri_succ p]; ring

def levels (n k : ℕ) := (n-base k)/k
def run (n k : ℕ) := levels n k-levels n (k+1)
def rank (n : ℕ) := Nat.findGreatest (fun k => tri k≤n) n

theorem rank_le (n : ℕ) : tri (rank n)≤n :=
  Nat.findGreatest_spec (P:=fun k => tri k≤n) (m:=0) (Nat.zero_le n) (Nat.zero_le n)

theorem le_rank {n k : ℕ} : k≤rank n ↔ tri k≤n :=
  ⟨fun h => (tri_mono h).trans (rank_le n),fun h => Nat.le_findGreatest ((le_tri k).trans h) h⟩

theorem rank_lt (n : ℕ) : n<tri (rank n+1) := by
  by_contra! h
  have := le_rank.mpr h
  omega

def starts (n k : ℕ) := (Icc 1 n).filter fun a => (List.range' a k).sum≤n

theorem part_sum (k a : ℕ) : (List.range' a k).sum=k*a+base k := by simp [List.sum_range',base]

theorem level_ge {n k a : ℕ} (hk : 0<k) (ha : 0<a) :
    a≤levels n k ↔ k*a+base k≤n := by
  rw [levels,Nat.le_div_iff_mul_le hk,Nat.mul_comm a k]
  have hp := Nat.mul_pos hk ha
  omega

theorem starts_eq (n k : ℕ) (hk : 0<k) : starts n k=Icc 1 (levels n k) := by
  ext a
  simp only [starts,mem_filter,mem_Icc,part_sum]
  by_cases ha : 1≤a
  · have h := level_ge (n:=n) hk ha
    have hh : a≤k*a := Nat.le_mul_of_pos_left _ hk
    omega
  · tauto

theorem count_starts (n k : ℕ) (hk : 0<k) : (starts n k).card=levels n k := by
  rw [starts_eq n k hk,Nat.card_Icc]
  omega

def consecutivePartitions (n k : ℕ) := (starts n k).image fun a => List.range' a k

theorem count_partitions (n k : ℕ) (hk : 0<k) : (consecutivePartitions n k).card=levels n k := by
  rw [consecutivePartitions,card_image_of_injective, count_starts n k hk]
  intro a b eq
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  simpa only [List.range'_succ,List.cons.injEq] using (show a=b from (List.cons.inj eq).1)

theorem levels_bounds {n k : ℕ} (hk : 0<k) (hb : base k≤n) :
    k*levels n k+base k≤n ∧ n<k*(levels n k+1)+base k := by
  have h := Nat.div_mul_le_self (n-base k) k
  unfold levels at *
  rw [Nat.mul_comm ((n-base k)/k) k] at h
  have hh := Nat.lt_mul_div_succ (n-base k) hk
  omega

theorem levels_eq {n k a : ℕ} (hk : 0<k) (lo : k*a+base k≤n)
    (hi : n<k*(a+1)+base k) : levels n k=a := by
  have ⟨h₁,h₂⟩ := levels_bounds hk (by omega : base k≤n)
  by_contra! hh
  obtain h|h := lt_or_gt_of_ne hh
  · have e := Nat.mul_le_mul_left k (show levels n k+1≤a by omega); omega
  · have e := Nat.mul_le_mul_left k (show a+1≤levels n k by omega); omega

theorem positive_run {n k : ℕ} (hk : 0<k) (hr : tri k≤n) : levels n (k+1)<levels n k := by
  have hb : base k≤n := by rw [←base_next,base_succ] at hr; omega
  have a := (levels_bounds hk hb).2
  have b := (levels_bounds (Nat.zero_lt_succ k) (base_next k ▸ hr)).1
  by_contra! h
  have e := Nat.mul_le_mul_left k h
  change (k+1)*levels n (k+1)+base (k+1)≤n at b
  rw [base_succ,Nat.add_mul,Nat.one_mul] at b
  rw [Nat.mul_add,Nat.mul_one] at a
  omega

theorem short_runs {n k : ℕ} (hk : 0<k) (hr : tri k≤n) (hn : n≤k*(k+1)) :
    run n k=1 ∨ run n k=2 := by
  have hp := positive_run hk hr
  have hb : base k≤n := by rw [←base_next,base_succ] at hr; omega
  have a := (levels_bounds hk hb).1
  have bs : base (k+1)≤n := (base_next k).le.trans hr
  have ⟨b,c⟩ := levels_bounds (Nat.zero_lt_succ k) bs
  change (k+1)*levels n (k+1)+base (k+1)≤n at b
  change n<(k+1)*(levels n (k+1)+1)+base (k+1) at c
  by_contra! h
  unfold run at h
  have cmp := Nat.mul_le_mul_left k (show levels n (k+1)+3≤levels n k by omega)
  have positive : 0<base (k+1) := by rw [base_succ]; omega
  simp only [base_succ,Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one] at c cmp
  have hk' : k≤levels n (k+1) := by omega
  have bad := Nat.mul_le_mul_left (k+1) hk'
  rw [Nat.mul_comm k (k+1)] at hn
  omega

end Conjectures.DivisorStaircase
