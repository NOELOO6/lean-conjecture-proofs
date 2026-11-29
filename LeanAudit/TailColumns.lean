import TailSetup
namespace Conjectures.KimberlingWythoffTails
open OMA.S_oeis_a357097 Conjectures.WythoffProduct
open scoped goldenRatio
noncomputable section

def testValue (n : ℕ) : ℝ := (2*φ-1)*fraction n

private theorem gap_succ (n j : ℕ) :
    gap (secondPair n (j+1))=(1-φ)*gap (secondPair n j) := by
  simp [secondPair,Function.iterate_succ_apply',gap_step]

theorem gap_two_more (n j : ℕ) :
    gap (secondPair n (j+2))=(2-φ)*gap (secondPair n j) := by
  rw [gap_succ n (j+1),gap_succ,← mul_assoc]
  rw [show (1-φ)*(1-φ)=2-φ by nlinarith [phi_eq]]

private theorem frac_split (n : ℕ) :
    (1 < testValue n ∧ gap (seed n) < φ) ∨ (testValue n < 1 ∧ φ < gap (seed n)) := by
  have he := gap_threshold n
  change gap (seed n)-φ=(φ-1)*(1-testValue n) at he
  have hne : gap (seed n) ≠ φ := by simpa using gap_strict (seed_shape n).1.le 0
  have hp : 0<φ-1 := by linarith [phi_bounds.1]
  rcases lt_or_gt_of_ne hne with h|h
  · refine Or.inl ⟨?_,h⟩
    by_contra! hb
    have := mul_nonneg hp.le (show 0≤1-testValue n by linarith)
    linarith
  · refine Or.inr ⟨?_,h⟩
    by_contra! hb
    have := mul_nonpos_of_nonneg_of_nonpos hp.le (show 1-testValue n≤0 by linarith)
    linarith

/-- The first two pairs always lie outside the strip. The third pair enters
precisely at the indicated threshold. If it misses, the fourth also misses.
The fifth is strictly inside in all cases. -/
theorem second_gaps (n : ℕ) :
    φ-1 < gap (secondPair n 0) ∧ gap (secondPair n 1) < φ-2 ∧
    0 < gap (secondPair n 2) ∧
    (1<testValue n → gap (secondPair n 2)<φ-1) ∧
    (testValue n≤1 → φ-1<gap (secondPair n 2) ∧ gap (secondPair n 3)<φ-2) ∧
    (0<gap (secondPair n 4) ∧ gap (secondPair n 4)<φ-1) := by
  let u := gap (seed n)
  have hu := gap_range n
  have hu₀ : gap (secondPair n 0)=u := rfl
  have hu₁ : gap (secondPair n 1)=(1-φ)*u := gap_succ n 0
  have hu₂ : gap (secondPair n 2)=(2-φ)*u := gap_two_more n 0
  have hu₃ := gap_succ n 2
  have hu₄ := gap_two_more n 2
  have hpos : 0<u := by dsimp [u]; linarith [hu.1,phi_bounds.1]
  have hm : 0<2-φ := by linarith [phi_bounds.2]
  have hn : 1-φ<0 := by linarith [phi_bounds.1]
  have hq : (2-φ)*φ=φ-1 := by nlinarith [phi_eq]
  have hq' : (1-φ)*(φ-1)=φ-2 := by nlinarith [phi_eq]
  have h₁ := mul_lt_mul_of_neg_left hu.1 hn
  have h₂ := mul_pos hm hpos
  have hsmall : gap (secondPair n 2)<1 := by
    have a : u < 2.4 := by dsimp [u]; linarith [hu.2,phi_bounds.2]
    have b := mul_lt_mul_of_pos_left a hm
    rw [hu₂]; linarith [phi_bounds.1]
  refine ⟨hu.1,?_,by rwa [hu₂],?_,?_,?_⟩
  · rw [hu₁]; change (1-φ)*gap (seed n)<_; linarith
  · intro ht
    rcases frac_split n with h|h
    · rw [hu₂,← hq]; exact mul_lt_mul_of_pos_left h.2 hm
    · linarith [h.1]
  · intro ht
    rcases frac_split n with h|h
    · linarith [h.1]
    · have hthird : φ-1<gap (secondPair n 2) := by
        rw [hu₂,←hq]; exact mul_lt_mul_of_pos_left h.2 hm
      exact ⟨hthird,by rw [hu₃,←hq']; exact mul_lt_mul_of_neg_left hthird hn⟩
  · rw [hu₄]
    have hp : 0<gap (secondPair n 2) := by rwa [hu₂]
    have hh := mul_lt_mul_of_pos_left hsmall hm
    exact ⟨mul_pos hm hp,by linarith [phi_bounds.1]⟩

private theorem first_second_generic (n : ℕ) (P : ℕ → Prop)
    (enter : ∀ j, 0<gap (secondPair n j) → gap (secondPair n j)<φ-1 → P j)
    (leave : ∀ j, P j → φ-2<gap (secondPair n j) ∧ gap (secondPair n j)<φ-1) :
    firstAt P (if 1<testValue n then 2 else 4) := by
  obtain ⟨h₀,h₁,h₂,he,hl,h₄⟩ := second_gaps n
  have n₀ : ¬P 0 := fun h => (not_lt_of_ge h₀.le) (leave _ h).2
  have n₁ : ¬P 1 := fun h => (not_lt_of_ge h₁.le) (leave _ h).1
  split
  · next h =>
    exact ⟨enter 2 h₂ (he h),fun j hj => by
      rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;> assumption⟩
  · next h =>
    obtain ⟨h₂',h₃⟩ := hl (le_of_not_gt h)
    have n₂ : ¬P 2 := fun h => (not_lt_of_ge h₂'.le) (leave _ h).2
    have n₃ : ¬P 3 := fun h => (not_lt_of_ge h₃.le) (leave _ h).1
    exact ⟨enter 4 h₄.1 h₄.2,fun j hj => by
      rcases (show j=0 ∨ j=1 ∨ j=2 ∨ j=3 by omega) with rfl|rfl|rfl|rfl <;> assumption⟩

theorem second_adjacent (n : ℕ) :
    firstAt (fun j => adjacent (secondPair n j)) (if 1<testValue n then 2 else 4) := by
  apply first_second_generic
  · intro j hl hu
    exact (adjacent_iff (second_shape n j).1).mpr ⟨by linarith [phi_bounds.2],hu⟩
  · exact fun j => (adjacent_iff (second_shape n j).1).mp

theorem second_game (n : ℕ) :
    firstAt (fun j => gamePair (secondPair n j)) (if 1<testValue n then 2 else 4) := by
  apply first_second_generic
  · intro j hl hu
    exact (game_iff (second_shape n j).2).mpr ⟨hl.le,hu⟩
  · intro j h
    have h := (game_iff (second_shape n j).2).mp h
    exact ⟨by linarith [h.1,phi_bounds.2],h.2⟩

theorem first_pair_zero (n : ℕ) : (adjacent (firstPair n 0) ↔ n=0) ∧
    (gamePair (firstPair n 0) ↔ n=0) := by
  rw [adjacent_iff (first_shape n 0).1,game_iff (first_shape n 0).2]
  by_cases hn : n=0
  · subst n
    have h : a 0=1 := by
      unfold a; norm_num; apply Int.floor_eq_iff.mpr; push_cast
      constructor <;> linarith [phi_bounds.1,phi_bounds.2]
    have g : gap (firstPair 0 0) = 2-φ := by simp [firstPair,seed,gap,h]
    rw [g]
    constructor <;> constructor
    · simp
    · intro; constructor <;> linarith [phi_bounds.1,phi_bounds.2]
    · simp
    · intro; constructor <;> linarith [phi_bounds.1,phi_bounds.2]
  · have h₁ : (1:ℤ) ≤ a n := by
      unfold a; apply Int.le_floor.mpr; push_cast
      have hnR : 0 ≤ (n:ℝ) := by positivity
      nlinarith [mul_nonneg hnR Real.goldenRatio_pos.le,phi_bounds.1]
    have hx : 3 ≤ (seed n).2 := by simp only [seed]; omega
    have hx' : (3:ℝ) ≤ (seed n).2 := by exact_mod_cast hx
    have h := mul_le_mul_of_nonpos_left hx' (show 1-φ≤0 by linarith [phi_bounds.1])
    have he : gap (firstPair n 0)=1+(1-φ)*(seed n).2 := by simp [gap,firstPair]; ring
    have ho : gap (firstPair n 0)<φ-2 := by rw [he]; linarith [phi_bounds.1]
    constructor <;> constructor
    · rintro ⟨hh,_⟩; linarith
    · intro hh; contradiction
    · rintro ⟨hh,_⟩; linarith [phi_bounds.2]
    · intro hh; contradiction

theorem first_pair_one (n : ℕ) : (adjacent (firstPair n 1) ↔ testValue n<φ) ∧
    (gamePair (firstPair n 1) ↔ testValue n<1) := by
  rw [adjacent_iff (first_shape n 1).1,game_iff (first_shape n 1).2]
  have he : gap (firstPair n 1) = gap (seed n)-φ := by simp [gap,firstPair]; ring
  have hhi : gap (firstPair n 1)<φ-1 := by
    have hne : gap (firstPair n 1) ≠ φ-1 := by simpa using gap_strict (first_shape n 1).1.le 1
    apply lt_of_le_of_ne _ hne
    rw [he]; linarith [(gap_range n).2]
  rw [he,gap_threshold] at hhi ⊢
  change (((φ-2 < (φ-1)*(1-testValue n) ∧ (φ-1)*(1-testValue n)<φ-1) ↔ _) ∧
    ((0 ≤ (φ-1)*(1-testValue n) ∧ (φ-1)*(1-testValue n)<φ-1) ↔ _))
  have hq : φ-2=(φ-1)*(1-φ) := by nlinarith [phi_eq]
  have hp : 0<φ-1 := by linarith [phi_bounds.1]
  constructor
  · rw [hq,mul_lt_mul_iff_right₀ hp]
    constructor
    · rintro ⟨h,_⟩; linarith
    · intro h; exact ⟨by linarith,hhi⟩
  · rcases frac_split n with h|h
    · have hh := mul_neg_of_pos_of_neg hp (show 1-testValue n<0 by linarith [h.1])
      constructor
      · rintro ⟨g,_⟩; linarith
      · intro ht; linarith [h.1]
    · exact ⟨fun _ => h.1,fun _ => ⟨mul_nonneg hp.le (by linarith [h.1]),hhi⟩⟩
end
end Conjectures.KimberlingWythoffTails
