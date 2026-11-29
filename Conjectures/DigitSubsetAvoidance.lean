module

public import Mathlib.Data.Nat.Digits.Lemmas
public import Mathlib.Data.Nat.Nth
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity

/-! # Decimal numbers avoiding all positive digit-subset divisors -/
@[expose] public section
namespace Conjectures.DigitSubset
open Finset

/-- Subset sums of the digit positions, with repeated digits kept as separate choices. -/
def sums : List ℕ → Finset ℕ
  | [] => {0}
  | d :: ds => sums ds ∪ (sums ds).image (d + ·)

def admissible (n : ℕ) : Prop :=
  0 < n ∧ ∀ s ∈ sums (Nat.digits 10 n), s ≠ 0 → ¬s ∣ n

private theorem zero_mem (ds : List ℕ) : 0 ∈ sums ds := by
  induction ds with
  | nil => simp [sums]
  | cons d ds ih => exact mem_union_left _ ih

private theorem digit_mem {d : ℕ} {ds : List ℕ} (h : d ∈ ds) : d ∈ sums ds := by
  induction ds with
  | nil => simp at h
  | cons e ds ih =>
    rcases List.mem_cons.mp h with rfl | h
    · exact mem_union_right _ (mem_image.mpr ⟨0,zero_mem _,Nat.add_zero _⟩)
    · exact mem_union_left _ (ih h)

theorem no_one {n : ℕ} (h : admissible n) : 1 ∉ Nat.digits 10 n :=
  fun h1 => h.2 1 (digit_mem h1) (by decide) (one_dvd n)

private theorem sums_zeroes (k : ℕ) (ds : List ℕ) :
    sums (List.replicate k 0 ++ ds) = sums ds := by
  induction k with
  | zero => rfl
  | succ k ih => simp [List.replicate_succ, sums, ih]

private theorem witness (k : ℕ) : admissible (3 + 10^(1+k)*2) := by
  have h := Nat.digits_append_zeroes_append_digits (b:=10) (k:=k) (n:=3) (m:=2)
    (by decide) (by decide)
  have h3 : Nat.digits 10 3 = [3] := by decide
  have h2 : Nat.digits 10 2 = [2] := by decide
  rw [h3,h2] at h
  change [3] ++ List.replicate k 0 ++ [2] = Nat.digits 10 (3+10^(1+k)*2) at h
  refine ⟨by positivity, ?_⟩
  rw [← h]
  intro s hs hp
  change s ∈ sums (List.replicate k 0 ++ [2]) ∪
    (sums (List.replicate k 0 ++ [2])).image (3+·) at hs
  rw [sums_zeroes] at hs
  have e : sums [2] ∪ (sums [2]).image (3+·) = {0,2,3,5} := by decide
  rw [e] at hs
  simp only [mem_insert, mem_singleton] at hs
  rcases hs with rfl | rfl | rfl | rfl
  · contradiction
  · omega
  · have hmod : (3+10^(1+k)*2)%3=2 := by
      simp [Nat.mul_mod, Nat.pow_mod 10 _ 3]
    omega
  · rw [pow_add]; simp; omega

theorem infinite_admissible : (Set.ofPred admissible).Infinite := by
  apply Set.infinite_of_forall_exists_gt
  intro k
  refine ⟨_,witness k,?_⟩
  have h : 1+k < 10^(1+k) := Nat.lt_pow_self (by decide)
  omega

/-- Values representable by a padded decimal string of length k without a one. -/
def words : ℕ → Finset ℕ
  | 0 => {0}
  | k+1 => ((words k) ×ˢ ((range 10).erase 1)).image (fun p => 10*p.1+p.2)

private theorem words_card (k : ℕ) : (words k).card ≤ 9^k := by
  induction k with
  | zero => simp [words]
  | succ k ih =>
    have hd : ((range 10).erase 1).card = 9 := by decide
    calc
      _ ≤ _ := Finset.card_image_le
      _ = (words k).card * 9 := by rw [card_product,hd]
      _ ≤ 9^(k+1) := by rw [pow_succ]; omega

private theorem word_of_no_one {n k : ℕ} (hn : n < 10^k) (h : 1 ∉ Nat.digits 10 n) :
    n ∈ words k := by
  induction k generalizing n with
  | zero =>
    have : n=0 := by simpa using hn
    subst n
    simp [words]
  | succ k ih =>
    have hq : n/10 < 10^k := by rw [Nat.div_lt_iff_lt_mul (by decide), ← pow_succ]; exact hn
    have hh : n%10 ≠ 1 ∧ 1 ∉ Nat.digits 10 (n/10) := by
      by_cases hn0 : n=0
      · simp [hn0]
      · rw [Nat.digits_eq_cons_digits_div (by decide) hn0,List.mem_cons,not_or] at h
        exact ⟨Ne.symm h.1,h.2⟩
    exact mem_image.mpr ⟨(n/10,n%10),mem_product.mpr
      ⟨ih hq hh.2,mem_erase.mpr ⟨hh.1,mem_range.mpr (Nat.mod_lt _ (by decide))⟩⟩,
      Nat.div_add_mod n 10⟩

theorem few (k : ℕ) : @Nat.count admissible (Classical.decPred _) (10^k) ≤ 9^k := by
  classical
  rw [Nat.count_eq_card_filter_range]
  exact (Finset.card_le_card (fun n hn => word_of_no_one (mem_range.mp (mem_filter.mp hn).1)
    (no_one (mem_filter.mp hn).2))).trans (words_card k)

end Conjectures.DigitSubset
