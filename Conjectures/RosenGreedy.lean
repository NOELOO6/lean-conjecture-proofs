import Mathlib

/-!
# OEIS A390642: a(n) ~ Pi/8 * n^2

Source: https://oeis.org/A390642

Credit: @max-otc

Claim: a(n) is asymptotically equivalent to (Pi/8) * n^2, where a(n) is the smallest integer k such that the number of sums a(i)+a(j) <= k with i <= j < n is less than k - n + 1.
Conventions: offset 1. The condition count < k - n + 1 is written as count + n <= k, which avoids truncated subtraction. Pairs (i,j) with i <= j < n are counted as index pairs. The terms are built by recursion as a list.
-/

namespace OMA.S_oeis_a390642

/-- `L m` is the list of the first `m` terms. The next term is the least `k` such that
(number of pairs i ≤ j < m with sum ≤ k) + (m+1) ≤ k. -/
noncomputable def L : ℕ → List ℕ
  | 0 => []
  | m + 1 => L m ++ [sInf {k : ℕ | ((Finset.range m ×ˢ Finset.range m).filter
      (fun p : ℕ × ℕ => p.1 ≤ p.2 ∧ (L m).getD p.1 0 + (L m).getD p.2 0 ≤ k)).card + (m + 1) ≤ k}]

/-- The sequence a(n), n ≥ 1. -/
noncomputable def a (n : ℕ) : ℕ := (L n).getD (n - 1) 0

end OMA.S_oeis_a390642


/-! The greedy rule makes the cumulative unordered pair count meet the identity
at every chosen term. The order-of-growth problem separates into relative
gaps and an ordinary Tauberian theorem for square roots of convolution measures. -/

namespace OMA.R_oeis_a390642_R1

open OMA.S_oeis_a390642 Filter
open scoped Topology

/-- Count pairs of positive terms in a prefix. Here the input sequence begins at index zero. -/
def pairs (u : ℕ → ℕ) (m x : ℕ) : ℕ :=
  ((Finset.range m ×ˢ Finset.range m).filter
    (fun ij : ℕ × ℕ => ij.1 ≤ ij.2 ∧ u ij.1 + u ij.2 ≤ x)).card

private theorem len (m : ℕ) : (L m).length = m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [L, ih]

private theorem prefix_get {i m : ℕ} (h : i < m) : (L m).getD i 0 = a (i+1) := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases hm : i < m
    · rw [L, List.getD_append _ _ _ _ (by simpa [len] using hm), ih hm]
    · obtain rfl : i=m := by omega
      simp [a]

/-- Positive terms with the natural zero-based indexing used in a list. -/
noncomputable def term (m : ℕ) : ℕ := a (m+1)

private theorem next (m : ℕ) :
    term m = sInf {x : ℕ | pairs term m x + (m+1) ≤ x} := by
  unfold term a
  simp only [Nat.add_sub_cancel, L, List.getD_append_right _ _ _ _ (by simp [len]),
    len, Nat.sub_self, List.getD_cons_zero]
  congr 1
  ext x
  change _ + (m+1) ≤ x ↔ _ + (m+1) ≤ x
  suffices hh : ((Finset.range m ×ˢ Finset.range m).filter
        (fun p : ℕ × ℕ => p.1 ≤ p.2 ∧ (L m).getD p.1 0 + (L m).getD p.2 0 ≤ x)) =
      ((Finset.range m ×ˢ Finset.range m).filter
        (fun p : ℕ × ℕ => p.1 ≤ p.2 ∧ a (p.1+1) + a (p.2+1) ≤ x)) by
    exact Iff.of_eq (congrArg (fun s : Finset (ℕ × ℕ) => s.card + (m+1) ≤ x) hh)
  apply Finset.filter_congr
  intro p hp
  obtain ⟨h₁,h₂⟩ := Finset.mem_product.mp hp
  rw [prefix_get (Finset.mem_range.mp h₁), prefix_get (Finset.mem_range.mp h₂)]

private theorem pair_bound (u : ℕ → ℕ) (m x : ℕ) : pairs u m x ≤ m*m := by
  simpa [pairs] using (Finset.card_filter_le (s:=Finset.range m ×ˢ Finset.range m)
    (fun ij : ℕ × ℕ => ij.1 ≤ ij.2 ∧ u ij.1 + u ij.2 ≤ x))

private theorem pair_mono {u : ℕ → ℕ} {m m' x x' : ℕ} (hm : m ≤ m') (hx : x ≤ x') :
    pairs u m x ≤ pairs u m' x' := by
  apply Finset.card_le_card
  intro z hz
  obtain ⟨hp,hz₁,hz₂⟩ := Finset.mem_filter.mp hz
  exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr
    ⟨Finset.range_mono hm (Finset.mem_product.mp hp).1,
    Finset.range_mono hm (Finset.mem_product.mp hp).2⟩,hz₁,hz₂.trans hx⟩

theorem contact (m : ℕ) : pairs term m (term m) + (m+1) = term m := by
  have he : ({x : ℕ | pairs term m x + (m+1) ≤ x}).Nonempty :=
    ⟨m*m+(m+1),Nat.add_le_add_right (pair_bound term m _) _⟩
  have hs : pairs term m (term m) + (m+1) ≤ term m := by
    simpa only [next m] using Nat.sInf_mem he
  apply Nat.le_antisymm hs
  by_contra! h
  have hm := pair_mono (u:=term) (m:=m) (m':=m) (x:=term m-1) (x':=term m)
    le_rfl (Nat.sub_le _ _)
  have good : term m-1 ∈ {x : ℕ | pairs term m x+(m+1)≤x} := by
    change _ ≤ _
    omega
  have bad := Nat.sInf_le good
  rw [← next m] at bad
  omega

theorem term_strict : StrictMono term := by
  apply strictMono_nat_of_lt_succ
  intro m
  by_contra! h
  have h₁ := contact (m+1)
  have h₂ := pair_mono (u:=term) (m:=m) (m':=m+1) (x:=term (m+1)) (x':=term (m+1))
    (by omega) le_rfl
  have good : term (m+1) ∈ {x : ℕ | pairs term m x + (m+1) ≤ x} := by
    change _ ≤ _
    omega
  have e := Nat.sInf_le good
  rw [← next m] at e
  have eq := Nat.le_antisymm h e
  rw [eq] at h₁ h₂
  have h₃ := contact m
  omega

end OMA.R_oeis_a390642_R1
