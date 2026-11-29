/-
Consecutive partitions and the divisor staircase

What does the area of the staircase formed from consecutive-partition counts measure
arithmetically?

Enumerate the lists of k consecutive positive integers whose sum is at most n. The
differences in counts between lengths k and k+1 give the successive up and left steps of
a polygon. Its shoelace area equals one half of the sum of all positive divisors of the
integers 1 through n. Höft previously proved the divisor-area identity. The Lean proof
pairs each list with an odd divisor and accounts for its signed contribution.

Every run in the conjectured square-root range has length 1 or 2. For every fixed k ≥ 1
the ratio of column k+1 to column k converges to k/(k+2), proving all four limits
observed by Pol.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A237591.md
-/

module

public import Conjectures.StaircaseArea
public import Conjectures.StaircaseRatios
public import Conjectures.StaircaseInversions

@[expose] public section
/-!
# Area and short segments of the consecutive-partition staircase
Source: https://oeis.org/A237591 (Omar E. Pol and Hartmut F. W. Höft)
Credit: @NOELOO6

Enumerate actual partitions into consecutive positive integers. Their
cumulative counts determine the lengths of the alternating vertical
and horizontal segments. The closed polygon has twice its area equal
to the absolute shoelace sum. Höft gave an earlier divisor-area proof.
The short-segment range uses the equivalent integer bound n ≤ k(k+1).
The final limit specializes to the four ratios observed by Pol.
-/
namespace Conjectures.StaircaseStatement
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
def polygon (n : ℕ) : List Point :=
  ((n:ℤ),0)::walk (n,0) true (lengths n 1 (r n))++[(0,0)]

open Conjectures.DivisorStaircase
private theorem same_run {n k : ℕ} (hk : 0<k) : Conjectures.StaircaseStatement.f n k=run n k := by
  change (consecutivePartitions n k).card-(consecutivePartitions n (k+1)).card=_
  rw [count_partitions n k hk,count_partitions n (k+1) (by omega)]
  rfl
private theorem same_lengths (n k m : ℕ) (hk : 0<k) : Conjectures.StaircaseStatement.lengths n k m=entries n k m := by
  induction m generalizing k with
  | zero => rfl
  | succ m ih => simp only [Conjectures.StaircaseStatement.lengths,entries,same_run hk,ih (k+1) (by omega)]
private theorem same_walk (p : Conjectures.DivisorStaircase.Point) (v : Bool) (ds : List ℕ) : Conjectures.StaircaseStatement.walk p v ds=vertices p v ds := by
  induction ds generalizing p v with
  | nil => rfl
  | cons d ds ih => simp only [Conjectures.StaircaseStatement.walk,vertices,ih]; rfl
private theorem same_cross (p : Conjectures.DivisorStaircase.Point) (qs : List Conjectures.DivisorStaircase.Point) : Conjectures.StaircaseStatement.crossSum p qs=edgeSum p qs := by
  induction qs generalizing p with
  | nil => rfl
  | cons q qs ih => simp only [Conjectures.StaircaseStatement.crossSum,edgeSum,ih,det]
theorem main :
    (∀ n, |crossSum (0,0) (polygon n)|=∑ m∈Icc 1 n, ∑ d∈m.divisors, (d:ℤ)) ∧
    (∀ n k, 0<k → k≤r n → n≤k*(k+1) → f n k=1 ∨ f n k=2) ∧
    ∀ k : ℕ, 0<k → Tendsto (fun n : ℕ => (f n (k+1):ℝ)/(f n k:ℝ))
      atTop (𝓝 ((k:ℝ)/(k+2))) := by
  refine ⟨?_,?_,?_⟩
  · intro n
    rw [same_cross,Conjectures.StaircaseStatement.polygon,same_lengths n 1 _ (by decide),same_walk,
      show Conjectures.StaircaseStatement.r n=rank n from (rank_sqrt n).symm]
    exact area_formula n
  · intro n k hk hr hn
    rw [same_run hk]
    exact short_runs hk (le_rank.mp (hr.trans (rank_sqrt n).ge)) hn
  · intro k hk
    simpa only [same_run hk,same_run (show 0<k+1 by omega)] using column_ratio (k:=k) hk

end Conjectures.StaircaseStatement
