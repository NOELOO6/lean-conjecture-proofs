/-
Congruences for multiple sequence alignments

What congruence and periodicity laws hold for the number of ways to align strings of
length four?

Peter Bala conjectured that the number of alignments of n strings of length four is
always 1 modulo 80, and that the counts are eventually periodic modulo each positive
integer. The proof counts alignments directly. Each row chooses four ordered positions
among the alignment columns, and each column must contain at least one letter.

Inclusion-exclusion over empty columns expresses each count as a sum of integer multiples
of powers. On a finite residue ring the functions x ↦ xⁿ eventually repeat. Modulo 80 the
fourth and eighth powers agree, so checking the first eight alignment counts settles all
indices.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A062205.md
-/

import Conjectures.AlignmentCounts
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pigeonhole

/-! # Peter Bala's two alignment conjectures, OEIS A062205

Inclusion-exclusion expresses the number of alignments as an integer linear
combination of powers. Powers of every residue class simultaneously repeat
modulo a positive integer. Modulo 80 the fourth and eighth powers coincide;
four initial and four periodic values settle the proposed congruence.
-/

namespace A062205
open Finset Conjectures.Alignment
noncomputable section

def widthMod (k r n j : ℕ) : ZMod k :=
  ∑ u ∈ range (j+1), (j.choose u : ZMod k)*((-1:ZMod k)^u*((j-u).choose r : ZMod k)^n)

private theorem width_mod (k r n j : ℕ) : ((covers r n j).card : ZMod k) = widthMod k r n j := by
  have h := congrArg (Int.castRingHom (ZMod k)) (width_formula r n j)
  simpa [widthMod] using h

/-- A pointwise power congruence transfers to alignments of strings of any fixed length. -/
theorem transfer {k r n m : ℕ} (hpow : ∀ x : ZMod k, x^n=x^m) :
    (alignmentCount r n : ZMod k) = (alignmentCount r m : ZMod k) := by
  let J := max (r*n) (r*m)
  rw [← count_to (J := J) (le_max_left ..),← count_to (J := J) (le_max_right ..)]
  push_cast
  apply sum_congr rfl
  intro j _
  rw [width_mod,width_mod]
  exact sum_congr rfl fun u _ => by rw [hpow]

private theorem repeat_from {k i j : ℕ} (hij : i<j)
    (h : ∀ x : ZMod k, x^i=x^j) : ∀ n≥i, ∀ x : ZMod k, x^(n+(j-i))=x^n := by
  intro n hn x
  calc
    x^(n+(j-i)) = x^j*x^(n-i) := by rw [← pow_add]; congr 1; omega
    _ = x^i*x^(n-i) := by rw [h x]
    _ = x^n := by rw [← pow_add]; congr 1; omega

/-- The sequence modulo k has a positive eventual period for every k>0. -/
theorem eventually_periodic (r k : ℕ) (hk : 0<k) :
    ∃ N P : ℕ, 0<P ∧ ∀ n≥N, alignmentCount r (n+P) ≡ alignmentCount r n [MOD k] := by
  let : NeZero k := ⟨hk.ne'⟩
  obtain ⟨i,j,hne,heq⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ => fun x : ZMod k => x^n)
  have step {a b : ℕ} (hab : a<b) (h : ∀ x : ZMod k, x^a=x^b) :
      ∃ N P : ℕ, 0<P ∧ ∀ n≥N, alignmentCount r (n+P) ≡ alignmentCount r n [MOD k] :=
    ⟨a,b-a,by omega,fun n hn => (ZMod.natCast_eq_natCast_iff ..).mp
      (transfer (repeat_from hab h n hn))⟩
  rcases lt_or_gt_of_ne hne with hij | hji
  · exact step hij (congrFun heq)
  · exact step hji (congrFun heq.symm)

private theorem fourth_eighth : ∀ x : ZMod 80,x^4=x^8 := by decide +kernel

private theorem mod_eighty_step (n : ℕ) (hn : 4≤n) :
    (alignmentCount 4 (n+4) : ZMod 80) = (alignmentCount 4 n : ZMod 80) :=
  transfer (repeat_from (i := 4) (j := 8) (by decide) fourth_eighth n hn)

private theorem small_width_sums : ∀ z : Fin 8,
    ∑ j ∈ range (4*z.val+1), widthMod 80 4 z.val j = 1 := by
  simp only [widthMod,Nat.choose_eq_fast_choose]
  decide +kernel

private theorem small {n : ℕ} (hn : n<8) : (alignmentCount 4 n : ZMod 80)=1 := by
  rw [alignmentCount,Nat.cast_sum]
  simp_rw [width_mod]
  exact small_width_sums ⟨n,hn⟩

theorem mod_eighty (n : ℕ) : alignmentCount 4 n ≡ 1 [MOD 80] := by
  apply (ZMod.natCast_eq_natCast_iff ..).mp
  simp only [Nat.cast_one]
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n<8
    · exact small hn
    · have h := mod_eighty_step (n-4) (by omega)
      rw [show n-4+4=n by omega] at h
      exact h.trans (ih (n-4) (by omega))

theorem conjectures : (∀ n : ℕ, alignmentCount 4 n ≡ 1 [MOD 80]) ∧
    ∀ k : ℕ, 0<k → ∃ N P : ℕ, 0<P ∧
      ∀ n≥N, alignmentCount 4 (n+P) ≡ alignmentCount 4 n [MOD k] :=
  ⟨mod_eighty,eventually_periodic 4⟩

#print axioms conjectures
end
end A062205
