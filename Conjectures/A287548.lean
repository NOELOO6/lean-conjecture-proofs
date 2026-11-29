/-
Catalan formulas for five arch-triangle columns

How many noncrossing matchings survive the successive arch reductions defining columns
two through six?

Roger Ford's triangle starts with noncrossing matchings and counts how many survive each
successive arch reduction. Theorems column2 through column6 prove the five proposed
fixed-column formulas, including Hunter Hogan's October 2026 formulas for columns five
and six.

After each bottom arch joins its two endpoints, a configuration survives exactly when the
new edge connects two different components. The proof checks the possible first ten
endpoints and counts every possible suffix by reflection. For column six, the surviving
prefix counts at heights 2, 4, 6, 8 and 10 are respectively 24, 36, 24, 8 and 1.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A287548.md
-/

module

public import Mathlib.Combinatorics.Enumerative.Catalan.Basic
public import Mathlib.Tactic

/-! # Roger Ford’s noncrossing arch triangle, OEIS A287548

The upper arches form a noncrossing perfect matching. After rotating the circle,
the first `r` nested lower arches occupy the first `2*r` endpoints. A configuration
reaches column `r+1` precisely when adding those lower arches has formed no loop.
The upper matching on these endpoints is a Dyck prefix. Each unmatched opening
can close later, and the number of valid completions depends only on the height.

Ford proposed the initial columns in 2017. Hunter Hogan proposed the fifth and
sixth columns in October 2026. Source: https://oeis.org/A287548
-/

@[expose] public section
namespace Conjectures.ArchTriangle

/-- Number of suffixes of length `steps` that close `height` outstanding arches
without ever closing an arch when the stack is empty. -/
def finishes : Nat → Nat → Nat
  | 0, h => if h = 0 then 1 else 0
  | l+1, 0 => finishes l 1
  | l+1, h+1 => finishes l h + finishes l (h+2)

/-- Start with singleton components and add the matching edges. Joining two
vertices already in one component is exactly the elimination of a closed loop. -/
def forest (component : Nat → Nat) : List (Nat × Nat) → Bool
  | [] => true
  | (a,b)::edges =>
    if component a = component b then false
    else forest (fun v => if component v = component b then component a else component v) edges

/-- Across the seam the first `r` bottom arches are nested, with endpoints
`r-1-i` and `r+i`. The upper arch matching is encoded by a Dyck word. -/
def bottom (r : Nat) := (List.range r).map fun i => (r-1-i, r+i)

/-- Enumerate the possible prefixes in the ordinary left-to-right order on
the circle cut immediately before the bottom arches. The stack stores the
positions of the opening steps. Each surviving prefix contributes its height. -/
def heights (r : Nat) : Nat → Nat → List Nat → List (Nat × Nat) → List Nat
  | 0, _, stack, top =>
    if forest id (top ++ bottom r) then [stack.length] else []
  | l+1, i, stack, top =>
    heights r l (i+1) (i::stack) top ++
      match stack with
      | [] => []
      | j::rest => heights r l (i+1) rest ((j,i)::top)

/-- Each bin counts the surviving prefixes with a given number of unclosed arches. -/
def profile (r : Nat) : List Nat :=
  let hs := heights r (2*r) 0 [] []
  (List.range (2*r+1)).map fun h => hs.count h

def countCompletions (steps : Nat) : Nat → List Nat → Nat
  | _, [] => 0
  | h, a::as => a * finishes steps h + countCompletions steps (h+1) as

/-- Column `r+1` after advancing through `r` of the lower arches. The
remaining `2*(n-r)` upper endpoints may complete any surviving prefix. -/
def entry (n r : Nat) := countCompletions (2*(n-r)) 0 (profile r)

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

private theorem finishes_short (l h : Nat) (small : l<h) : finishes l h=0 := by
  induction l generalizing h with
  | zero => simp [finishes,show h≠0 by omega]
  | succ l ih =>
    obtain ⟨b,rfl⟩ : ∃ b,h=b+1 := ⟨h-1,by omega⟩
    rw [finishes,ih b (by omega),ih (b+2) (by omega)]

private theorem finishes_diag (h : Nat) : finishes h h=1 := by
  induction h with
  | zero => rfl
  | succ h ih => rw [finishes,ih,finishes_short _ _ (by omega),Nat.add_zero]

private theorem reflection (a h : Nat) :
    finishes (2*a+h) h+(2*a+h).choose (a+h+1)=(2*a+h).choose (a+h) := by
  induction a using Nat.strong_induction_on generalizing h with
  | h a ia =>
    cases a with
    | zero => simp [finishes_diag]
    | succ a =>
      induction h with
      | zero =>
        have prev := ia a (by omega) 1
        have sym : (2*a+1).choose a=(2*a+1).choose (a+1) := by
          simpa only [show 2*a+1-a=a+1 by omega] using (Nat.choose_symm (n:=2*a+1) (k:=a) (by omega)).symm
        simp only [Nat.add_zero] at *
        rw [show 2*(a+1)=2*a+1+1 by omega,finishes,Nat.choose_succ_succ' (2*a+1) (a+1),Nat.choose_succ_succ' (2*a+1) a]
        omega
      | succ h ih =>
        have up := ia a (by omega) (h+2)
        let N := 2*(a+1)+h
        let k := a+1+h
        change finishes (N+1) (h+1)+(N+1).choose (k+1+1)=(N+1).choose (k+1)
        rw [finishes,Nat.choose_succ_succ',Nat.choose_succ_succ']
        change finishes N h+N.choose (k+1)=N.choose k at ih
        have up' : finishes N (h+2)+N.choose (k+1+1)=N.choose (k+1) := by
          simpa only [N,k,show 2*a+(h+2)=2*(a+1)+h by omega,show a+(h+2)=a+1+h+1 by omega] using up
        omega

theorem finishes_catalan (n : Nat) : finishes (2*n) 0=catalan n := by
  have h := reflection n 0
  simp only [Nat.add_zero] at h
  have next := Nat.choose_succ_right_eq (2*n) n
  rw [show 2*n-n=n by omega] at next
  have prod : finishes (2*n) 0*(n+1)=(2*n).choose n := by
    have eq := congrArg (·*(n+1)) h
    rw [Nat.add_mul,next] at eq
    nlinarith only [eq]
  rw [catalan_eq_centralBinom_div,Nat.centralBinom_eq_two_mul_choose,←prod,Nat.mul_div_cancel _ (by omega)]

private theorem profile1 : profile 1 = [0,0,1] := by decide
private theorem profile2 : profile 2 = [0,0,2,0,1] := by decide
private theorem profile3 : profile 3 = [0,0,4,0,4,0,1] := by decide
private theorem profile4 : profile 4 = [0,0,10,0,12,0,6,0,1] := by decide
private theorem profile5 : profile 5 = [0,0,24,0,36,0,24,0,8,0,1] := by decide

theorem column2 (m : Nat) : entry (m+1) 1 + catalan m = catalan (m+1) := by
  simp only [entry,profile1,Nat.add_sub_cancel,countCompletions,Nat.zero_mul,Nat.one_mul,Nat.add_zero,Nat.zero_add]
  simp only [←finishes_catalan, Nat.mul_add, Nat.reduceMul, finishes, Nat.reduceAdd]
  omega

theorem column3 (m : Nat) : entry (m+2) 2 + catalan (m+1) + catalan m = catalan (m+2) := by
  simp only [entry,profile2,Nat.add_sub_cancel,countCompletions,Nat.zero_mul,Nat.one_mul,Nat.add_zero,Nat.zero_add]
  simp only [←finishes_catalan, Nat.mul_add, Nat.reduceMul, finishes, Nat.reduceAdd]
  omega

theorem column4 (m : Nat) : entry (m+3) 3 + catalan (m+2) + 2*catalan (m+1) + catalan m = catalan (m+3) := by
  simp only [entry,profile3,Nat.add_sub_cancel,countCompletions,Nat.zero_mul,Nat.one_mul,Nat.add_zero,Nat.zero_add]
  simp only [←finishes_catalan, Nat.mul_add, Nat.reduceMul, finishes, Nat.reduceAdd]
  omega

theorem column5 (m : Nat) : entry (m+4) 4 + catalan (m+3) + 3*catalan (m+2) + 3*catalan m = catalan (m+4) := by
  simp only [entry,profile4,Nat.add_sub_cancel,countCompletions,Nat.zero_mul,Nat.one_mul,Nat.add_zero,Nat.zero_add]
  simp only [←finishes_catalan, Nat.mul_add, Nat.reduceMul, finishes, Nat.reduceAdd]
  omega

theorem column6 (m : Nat) : entry (m+5) 5 + catalan (m+4) + 4*catalan (m+3) + 5*catalan (m+1) + 5*catalan m = catalan (m+5) + catalan (m+2) := by
  simp only [entry,profile5,Nat.add_sub_cancel,countCompletions,Nat.zero_mul,Nat.one_mul,Nat.add_zero,Nat.zero_add]
  simp only [←finishes_catalan, Nat.mul_add, Nat.reduceMul, finishes, Nat.reduceAdd]
  omega

end Conjectures.ArchTriangle
