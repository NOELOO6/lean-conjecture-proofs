module

public import Conjectures.DivisorQuarterBound
public import Mathlib.Algebra.BigOperators.Intervals

/-! # Row, square and triangular sums over a multiplication table -/

@[expose] public section
namespace Conjectures.DivisorRows
open Finset

def count (m : ℕ) := m.divisors.card
def mass (m : ℕ) := ∑ d∈m.divisors,d
def row (f : ℕ → ℕ) (n : ℕ) := ∑ k∈range n,f (n*(k+1))
def square (f : ℕ → ℕ) (n : ℕ) := ∑ j∈range n,∑ k∈range n,f ((j+1)*(k+1))
def diagonal (f : ℕ → ℕ) (n : ℕ) := ∑ j∈range n,f ((j+1)*(j+1))
def triangle (f : ℕ → ℕ) (n : ℕ) := ∑ j∈range n,row f (j+1)

theorem half_identity (f : ℕ → ℕ) (n : ℕ) : 2*triangle f n=square f n+diagonal f n := by
  induction n with
  | zero => simp [triangle,square,diagonal]
  | succ n ih =>
    have box : square f (n+1)=square f n+2*(∑ k∈range n, f ((n+1)*(k+1)))+f ((n+1)*(n+1)) := by
      simp only [square,sum_range_succ,sum_add_distrib]
      rw [show (∑ j∈range n,f ((j+1)*(n+1)))=∑ j∈range n,f ((n+1)*(j+1)) by
        apply sum_congr rfl;intro j _;rw [Nat.mul_comm]]
      omega
    rw [box]
    change 2*(∑ j∈range (n+1),row f (j+1))=square f n+_+_+(∑ j∈range (n+1),f ((j+1)*(j+1)))
    rw [sum_range_succ,sum_range_succ]
    change 2*(triangle f n+row f (n+1))=square f n+_+_+(diagonal f n+_)
    rw [row,sum_range_succ]
    omega

theorem mass_le (m : ℕ) : mass m ≤ m*count m := calc
  _ ≤ ∑ _∈m.divisors,m := sum_le_sum (fun _ h => Nat.divisor_le h)
  _ = _ := by simp [count,Nat.mul_comm]

theorem count_one {m : ℕ} (h : 0 < m) : 1 ≤ count m := by
  exact Finset.card_pos.mpr ⟨1,Nat.one_mem_divisors.mpr h.ne'⟩

theorem mass_self {m : ℕ} (h : 0 < m) : m ≤ mass m :=
  single_le_sum (f:=id) (fun _ _ => Nat.zero_le _) (Nat.mem_divisors_self _ h.ne')

theorem square_count_lower (n : ℕ) : n^2 ≤ square count n := calc
  _ = ∑ _j∈range n,∑ _k∈range n,1 := by simp [pow_two]
  _ ≤ _ := sum_le_sum fun j _ => sum_le_sum fun k _ => count_one (by positivity)

theorem square_mass_lower (n : ℕ) : n^4 ≤ 4*square mass n := by
  let s:=∑ i∈range n,(i+1)
  have sum_twice (m : ℕ) : 2*(∑ i∈range m,(i+1))=m*(m+1) := by
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ];nlinarith
  have le : n*n ≤ 2*s := by rw [sum_twice];nlinarith
  have square_le : s*s ≤ square mass n := calc
    _ = ∑ j∈range n,∑ k∈range n,(j+1)*(k+1) := by simp only [s,Finset.sum_mul,Finset.mul_sum];apply Finset.sum_congr rfl;intro j _;apply Finset.sum_congr rfl;intro k _;exact Nat.mul_comm _ _
    _ ≤ _ := sum_le_sum fun j _ => sum_le_sum fun k _ => mass_self (by positivity)
  calc
    _ = (n*n)*(n*n) := by ring
    _ ≤ (2*s)*(2*s) := Nat.mul_le_mul le le
    _ = 4*(s*s) := by ring
    _ ≤ _ := Nat.mul_le_mul_left _ square_le

def cap (n : ℕ) := factorAllowance*(n.sqrt+1)

theorem count_cap {j k n : ℕ} (hj : j ≤ n) (hk : k ≤ n) : count (j*k) ≤ cap n :=
  box_divisors (Nat.mul_le_mul hj hk)

theorem mass_cap {j k n : ℕ} (hj : j ≤ n) (hk : k ≤ n) : mass (j*k) ≤ n^2*cap n :=
  (mass_le _).trans (Nat.mul_le_mul (by simpa [pow_two] using Nat.mul_le_mul hj hk) (count_cap hj hk))

theorem row_le_cap (f : ℕ → ℕ) (n b : ℕ) (h : ∀ j ≤ n, ∀ k ≤ n, f (j*k) ≤ b) :
    row f n ≤ n*b ∧ diagonal f n ≤ n*b := by
  constructor
  · calc
      _ ≤ ∑ _k∈range n,b := sum_le_sum fun k hk => h n le_rfl _ (mem_range.mp hk)
      _ = _ := by simp
  · calc
      _ ≤ ∑ _k∈range n,b := sum_le_sum fun k hk => h _ (mem_range.mp hk) _ (mem_range.mp hk)
      _ = _ := by simp

end Conjectures.DivisorRows
