/-
Nested symmetric Dyck paths

Are the reflected staircase paths nested, and what is the area between two consecutive
paths?

Reflecting the consecutive-partition staircase across the diagonal completes a Dyck path.
Its area is the sum of all positive divisors of the integers 1 through n. Consecutive
paths never cross, and the area between them is the sum of the divisors of n. The Lean
statement compares the two polygonal paths at every real diagonal coordinate they share.
Höft discussed noncrossing and gave an earlier proof of the area formula.

At a fixed distance from the diagonal, the height records the vertical steps already
taken. Write m as a power of two times an odd number u. For each odd divisor d of m,
pairing d with u/d makes the combined change in this height nonnegative at every cutoff.
Linear interpolation gives the inequality along the edges. Reversing and reflecting the
first half doubles its shoelace sum.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A237593.md
-/

module

public import Conjectures.StaircaseInversions
public import Conjectures.StaircaseReflection

@[expose] public section
/-!
# Nested symmetric Dyck paths and the sum of divisors
Source: https://oeis.org/A237593 (Omar E. Pol, 2014)
Credit: @NOELOO6

The half path starts at (n,0) and takes the run lengths computed from
partitions into consecutive positive parts, alternating up and left.
The other half is its reflection traversed in reverse. The ordinate
on x−y=s is min(x,y). Each unit step changes that diagonal coordinate
by one, so linear interpolation recovers the full edges. Taking |s|
uses the symmetry. The shoelace sum is twice the ordinary area.
Höft previously studied these paths and proved the divisor-area result.
-/
namespace Conjectures.SymmetricStaircase
open Finset Filter
open scoped Topology

def parts (n k : ℕ) : Finset (List ℕ) :=
  ((Icc 1 n).filter fun a => (List.range' a k).sum≤n).image fun a => List.range' a k
def f (n k : ℕ) := (parts n k).card-(parts n (k+1)).card
def r (n : ℕ) := ((8*n+1).sqrt-1)/2
def lengths (n k : ℕ) : ℕ → List ℕ
  | 0 => []
  | m+1 => f n k::lengths n (k+1) m

abbrev Point := ℤ×ℤ
def step (p : Point) (up : Bool) (d : ℕ) : Point :=
  if up then (p.1,p.2+d) else (p.1-d,p.2)
def walk (p : Point) (up : Bool) : List ℕ → List Point
  | [] => []
  | d::ds => step p up d::walk (step p up d) (!up) ds
def crossSum (p : Point) : List Point → ℤ
  | [] => 0
  | q::qs => (p.1*q.2-p.2*q.1)+crossSum q qs
def half (n : ℕ) : List (ℤ×ℤ) := ((n:ℤ),0)::walk (n,0) true (lengths n 1 (r n))
def full (n : ℕ) : List (ℤ×ℤ) := half n++(half n).reverse.map Prod.swap++[(0,0)]
def area2 (n : ℕ) := |crossSum (0,0) (full n)|

def upSteps (v : Bool) : List ℕ → ℕ → ℕ
  | [],_ => 0
  | d::ds,j => (if v then min d j else 0)+upSteps (!v) ds (j-d)
def y (n t : ℕ) := upSteps true (lengths n 1 (r n)) (n-t)
noncomputable def ordinate (n : ℕ) (s : ℝ) : ℝ :=
  let t := ⌊|s|⌋₊
  let z := |s|-(t:ℝ)
  (1-z)*y n t+z*y n (t+1)
open Conjectures.DivisorStaircase
private theorem same_run {n k : ℕ} (hk : 0<k) : Conjectures.SymmetricStaircase.f n k=run n k := by
  change (consecutivePartitions n k).card-(consecutivePartitions n (k+1)).card=_
  rw [count_partitions n k hk,count_partitions n (k+1) (by omega)]
  rfl
private theorem same_lengths (n k m : ℕ) (hk : 0<k) : Conjectures.SymmetricStaircase.lengths n k m=entries n k m := by
  induction m generalizing k with
  | zero => rfl
  | succ m ih => simp only [Conjectures.SymmetricStaircase.lengths,entries,same_run hk,ih (k+1) (by omega)]
private theorem same_walk (p : Conjectures.DivisorStaircase.Point) (v : Bool) (ds : List ℕ) : Conjectures.SymmetricStaircase.walk p v ds=vertices p v ds := by
  induction ds generalizing p v with
  | nil => rfl
  | cons d ds ih => simp only [Conjectures.SymmetricStaircase.walk,vertices,ih]; rfl
private theorem same_cross (p : Conjectures.DivisorStaircase.Point) (qs : List Conjectures.DivisorStaircase.Point) : Conjectures.SymmetricStaircase.crossSum p qs=edgeSum p qs := by
  induction qs generalizing p with
  | nil => rfl
  | cons q qs ih => simp only [Conjectures.SymmetricStaircase.crossSum,edgeSum,ih,det]
private theorem same_up (v : Bool) (ds : List ℕ) (j : ℕ) : Conjectures.SymmetricStaircase.upSteps v ds j=climb v ds j := by
  induction ds generalizing v j with
  | nil => rfl
  | cons d ds ih => simp only [Conjectures.SymmetricStaircase.upSteps,climb,ih]
private theorem same_y (n t : ℕ) : Conjectures.SymmetricStaircase.y n t=yVertex n t := by
  rw [Conjectures.SymmetricStaircase.y,same_up,same_lengths n 1 _ (by decide),show Conjectures.SymmetricStaircase.r n=rank n from (rank_sqrt n).symm]
  rfl
private theorem same_full (n : ℕ) : Conjectures.SymmetricStaircase.full n=fullPath n := by
  unfold Conjectures.SymmetricStaircase.full Conjectures.SymmetricStaircase.half fullPath halfPath
  rw [same_walk,same_lengths n 1 _ (by decide),show Conjectures.SymmetricStaircase.r n=rank n from (rank_sqrt n).symm]
  rfl
private theorem same_area (n : ℕ) : Conjectures.SymmetricStaircase.area2 n=2*sigmaSum n := by
  rw [Conjectures.SymmetricStaircase.area2,same_cross,same_full,complete_area,abs_of_nonneg]
  unfold sigmaSum
  positivity

theorem main : (∀ n, area2 n=2*∑ m∈Icc 1 n, ∑ d∈m.divisors, (d:ℤ)) ∧
    (∀ (n : ℕ) (s : ℝ), |s|≤n → ordinate n s≤ordinate (n+1) s) ∧
    ∀ n, area2 (n+1)-area2 n=2*∑ d∈(n+1).divisors, (d:ℤ) := by
  refine ⟨fun n => same_area n,?_,?_⟩
  · intro n s _
    simp only [Conjectures.SymmetricStaircase.ordinate,same_y]
    exact path_nesting n s
  · intro n
    rw [same_area,same_area]
    unfold sigmaSum
    rw [Finset.sum_Icc_succ_top (by omega)]
    ring

end Conjectures.SymmetricStaircase
