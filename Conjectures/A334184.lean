/-
Widths of prime-divisor descent

Can the widths in prime-divisor descent have repeated peaks, including three peaks above
the earlier search threshold?

De Vlieger’s published counterexample at 57 has widths 1, 2, 3, 2, 3, 2, 2, 1, 1. The
same construction answers the follow-up question about three peaks above 710. Row 1467
has widths 1, 2, 4, 3, 4, 3, 4, 4, 4, 3, 3, 2, 2, 1, 1. Lean computes each finite set of
reachable values in the kernel.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A334184.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.PrimeFin

/-! # Row widths in Kagey’s prime-divisor descent

Michael De Vlieger recorded the counterexample at 57 in OEIS A334238
in April 2020. That entry also asks whether a row above 710 has more
than two peaks. Here row 1467 has three.
-/

@[expose] public section
namespace Conjectures.PrimeDivisorLevels

/-- Values reachable after exactly k prime-divisor moves from n. -/
def level (n : Nat) : Nat → Finset Nat
  | 0 => {n}
  | k+1 => (level n k).biUnion (fun x => x.primeFactors.image (fun p => x-x/p))

def width (n k : Nat) := (level n k).card

/-- The finite row is extended by zeros after its last nonempty level. -/
def unimodal (n : Nat) : Prop :=
  ∃ peak : Nat, (∀ i < peak, width n i ≤ width n (i+1)) ∧
    (∀ i ≥ peak, width n (i+1) ≤ width n i)

/-- The first witness listed by De Vlieger in A334238. -/
theorem row57 : (List.range 10).map (width 57)=[1,2,3,2,3,2,2,1,1,0] := by
  decide +kernel

theorem not_unimodal_57 : ¬ unimodal 57 := by
  have d : width 57 3 < width 57 2 := by decide +kernel
  have u : width 57 3 < width 57 4 := by decide +kernel
  rintro ⟨p,up,down⟩
  by_cases h : 2 < p
  · exact (not_le.mpr d) (up 2 h)
  · exact (not_le.mpr u) (down 3 (by omega))

/-- Three peaks (the third is a plateau), answering the question in
A334238 about the existence of rows above 710 with more than two peaks. -/
theorem row1467 : (List.range 16).map (width 1467)=
    [1,2,4,3,4,3,4,4,4,3,3,2,2,1,1,0] := by
  decide +kernel

theorem three_peaks : ∃ n > 710,
    width n 1 < width n 2 ∧ width n 2 > width n 3 ∧
    width n 3 < width n 4 ∧ width n 4 > width n 5 ∧
    width n 5 < width n 6 ∧ width n 6=width n 7 ∧
    width n 7=width n 8 ∧ width n 8 > width n 9 := by
  exact ⟨1467,by decide,by decide +kernel⟩

end Conjectures.PrimeDivisorLevels
