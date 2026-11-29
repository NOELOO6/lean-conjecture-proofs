import Conjectures.A357097

/-!
# First Wythoff pairs in the two Lucas–Wythoff arrays

Clark Kimberling asked in section 2 of “Lucas Representations of Positive
Integers” where each Lucas–Wythoff row first joins an ordinary Wythoff row.
This module gives closed formulas for both arrays, including the exceptional
inserted column of the first array. It also gives the first cold Wythoff-game
pair, which can differ from the first consecutive pair in an ordinary row.

In the source definitions n and j are zero-based. For a paper row N=n+1,
testValue n equals √5 times the fractional part of Nφ. In the second
array the first common tail starts in column 3 if this exceeds 1, and in
column 5 otherwise. In the first array it starts one column later. Isolated
earlier pairs in the first array are classified separately.

Source: https://cs.uwaterloo.ca/journals/JIS/VOL23/Kimberling/kimber12.pdf
-/

namespace Conjectures.KimberlingWythoffTails

open Conjectures.WythoffProduct.Model Conjectures.WythoffProduct
open scoped goldenRatio
noncomputable section

/-- n is one less than the paper's row number. -/
def a (n : ℕ) : ℤ := ⌊((n:ℝ)+1)*φ⌋
def fraction (n : ℕ) : ℝ := ((n:ℝ)+1)*φ - a n

/-- The first pair in the second Lucas–Wythoff array, from Kimberling's
Theorem 5 with L₀=2, L₁=1, L₂=3. Pairs are (right, left). -/
def seed (n : ℕ) : ℤ × ℤ := (3*a n+n,a n+2*n)
def secondPair (n j : ℕ) := (step^[j]) (seed n)

/-- The first array inserts its exceptional column immediately after the
first entry of the second array. j counts the starting column from zero. -/
def firstPair (n : ℕ) : ℕ → ℤ × ℤ
  | 0 => ((seed n).2+1,(seed n).2)
  | 1 => ((seed n).1,(seed n).2+1)
  | j+2 => secondPair n (j+1)

/-- A consecutive pair in the ordinary Wythoff array, in columns ≥2 of
the extended convention used for A019586. -/
def adjacent (p : ℤ × ℤ) := ∃ r d : ℕ, (step^[d+2]) (basePair r)=p

/-- A cold position for the Wythoff game in the ordinary Beatty sense. -/
def gamePair (p : ℤ × ℤ) := ∃ m : ℤ, 0<m ∧ p.2=⌊(m:ℝ)*φ⌋ ∧ p.1=p.2+m

def firstAt (P : ℕ → Prop) (k : ℕ) := P k ∧ ∀ i < k, ¬ P i

theorem fraction_bounds (n : ℕ) : 0≤fraction n ∧ fraction n<1 := by
  have hl := Int.floor_le (((n:ℝ)+1)*φ)
  have hu := Int.lt_floor_add_one (((n:ℝ)+1)*φ)
  unfold fraction a
  constructor <;> linarith

theorem gap_strict {p : ℤ × ℤ} (hp : 0≤p.2) (m : ℤ) : gap p ≠ φ - (m:ℝ) := by
  intro h
  have h₁ := Real.goldenRatio_irrational.mul_intCast (m:=p.2+1) (by omega)
  apply h₁.ne_int (p.1+m)
  simp only [Int.cast_add,Int.cast_one]
  unfold gap at h
  linarith

theorem adjacent_iff {p : ℤ × ℤ} (hp : 0 < p.2) :
    adjacent p ↔ φ-2 < gap p ∧ gap p < φ-1 := by
  constructor
  · rintro ⟨r,d,h⟩
    have H := gap_at_two r d
    rw [h] at H
    have h₁ : gap p ≠ φ-2 := by simpa using gap_strict hp.le 2
    have h₂ : gap p ≠ φ-1 := by simpa using gap_strict hp.le 1
    exact ⟨lt_of_le_of_ne H.1 h₁.symm,lt_of_le_of_ne H.2 h₂⟩
  · rintro ⟨h₁,h₂⟩
    have hpR : (1:ℝ)≤p.2 := by exact_mod_cast (by omega : 1≤p.2)
    have ht := mul_le_mul_of_nonneg_left hpR Real.goldenRatio_pos.le
    have hj : 0≤p.1 := by
      by_contra! hh
      have h' : (p.1:ℝ)<0 := by exact_mod_cast hh
      unfold gap at h₁; linarith [phi_bounds.1]
    have je : (p.1.toNat:ℤ)=p.1 := Int.toNat_of_nonneg hj
    have ke : (p.2.toNat:ℤ)=p.2 := Int.toNat_of_nonneg hp.le
    have jr : (p.1.toNat:ℝ)=(p.1:ℝ) := by exact_mod_cast je
    have kr : (p.2.toNat:ℝ)=(p.2:ℝ) := by exact_mod_cast ke
    obtain ⟨r,d,he⟩ := row_exists_of_gap p.1.toNat p.2.toNat (by omega)
      (by simpa [jr,kr,gap] using h₁) (by simpa [jr,kr,gap] using h₂)
    exact ⟨r,d,by simpa [je,ke] using he⟩

theorem game_iff {p : ℤ × ℤ} (hp : p.2<p.1) :
    gamePair p ↔ 0 ≤ gap p ∧ gap p < φ-1 := by
  have hA : ((p.1:ℝ)-(p.2:ℝ))*φ-p.2=φ*gap p := by
    unfold gap; nlinarith only [congrArg (· * (p.2:ℝ)) phi_eq]
  have hB : φ*(φ-1)=1 := by nlinarith [phi_eq]
  constructor
  · rintro ⟨m,_,hm,he⟩
    have e : m = p.1-p.2 := by omega
    rw [e,eq_comm,Int.floor_eq_iff] at hm
    push_cast at hm
    refine ⟨?_,?_⟩
    · by_contra! hc
      have := mul_neg_of_pos_of_neg Real.goldenRatio_pos hc
      linarith [hm.1]
    · by_contra! hc
      have := mul_le_mul_of_nonneg_left hc Real.goldenRatio_pos.le
      linarith [hm.2]
  · rintro ⟨hl,hu⟩
    refine ⟨p.1-p.2,by omega,?_,by omega⟩
    symm
    apply Int.floor_eq_iff.mpr
    push_cast
    have h₁ := mul_nonneg Real.goldenRatio_pos.le hl
    have h₂ := mul_lt_mul_of_pos_left hu Real.goldenRatio_pos
    constructor <;> linarith

theorem seed_shape (n : ℕ) : 0 < (seed n).2 ∧ (seed n).2 < (seed n).1 := by
  have hn : 0 ≤ (n:ℝ) := by positivity
  have ht := mul_le_mul_of_nonneg_left (show 1 ≤ φ by linarith [phi_bounds.1]) (show 0≤(n:ℝ)+1 by positivity)
  have h : (n:ℤ)+1 ≤ a n := by
    unfold a
    apply Int.le_floor.mpr
    push_cast; linarith
  simp only [seed]; omega

theorem second_shape (n j : ℕ) : 0 < (secondPair n j).2 ∧ (secondPair n j).2 < (secondPair n j).1 := by
  induction j with
  | zero => exact seed_shape n
  | succ j ih =>
    simp only [secondPair,Function.iterate_succ_apply',step] at ih ⊢
    omega

theorem first_shape (n j : ℕ) : 0 < (firstPair n j).2 ∧ (firstPair n j).2 < (firstPair n j).1 := by
  have ⟨hl,hu⟩ := seed_shape n
  match j with
  | 0 => exact ⟨hl,by simp [firstPair]⟩
  | 1 =>
    have hn : (n:ℤ)+1≤a n := by
      unfold a; apply Int.le_floor.mpr; push_cast
      have := mul_le_mul_of_nonneg_left (show 1 ≤ φ by linarith [phi_bounds.1]) (show 0≤(n:ℝ)+1 by positivity)
      linarith
    simp [firstPair,seed] at *; omega
  | j+2 => exact second_shape n (j+1)

theorem gap_seed (n : ℕ) : gap (seed n) = 2*φ-1-(3-φ)*fraction n := by
  simp [gap,seed,fraction]
  nlinarith only [phi_eq,congrArg (· * (n:ℝ)) phi_eq]

theorem gap_threshold (n : ℕ) :
    gap (seed n) - φ = (φ-1)*(1-(2*φ-1)*fraction n) := by
  rw [gap_seed]
  nlinarith only [congrArg (· * fraction n) phi_eq]

theorem gap_range (n : ℕ) : φ-1 < gap (seed n) ∧ gap (seed n) ≤ 2*φ-1 := by
  obtain ⟨hl,hu⟩ := fraction_bounds n
  have hl' := mul_nonneg (show 0≤3-φ by linarith [phi_bounds.2]) hl
  have hu' := mul_lt_mul_of_pos_left hu (show 0<3-φ by linarith [phi_bounds.2])
  rw [gap_seed]
  constructor <;> linarith [phi_bounds.1]
end

open Conjectures.WythoffProduct.Model Conjectures.WythoffProduct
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

open Conjectures.WythoffProduct.Model Conjectures.WythoffProduct
open scoped goldenRatio
noncomputable section

private theorem first_generic (n : ℕ) (P : ℤ × ℤ → Prop) (t : ℝ)
    (h₀ : P (firstPair n 0) ↔ n=0) (h₁ : P (firstPair n 1) ↔ testValue n<t)
    (hn : ¬P (secondPair n 1)) (hy : t≤testValue n → P (secondPair n 2)) :
    firstAt (fun j => P (firstPair n j)) (if n=0 then 0 else if testValue n<t then 1 else 3) := by
  by_cases h : n=0
  · simp only [if_pos h]; exact ⟨h₀.mpr h,fun _ hi => by omega⟩
  · simp only [if_neg h]
    by_cases ht : testValue n<t
    · rw [if_pos ht]
      refine ⟨h₁.mpr ht,?_⟩
      intro i hi hP
      have e : i=0 := by omega
      subst i
      exact h (h₀.mp hP)
    · rw [if_neg ht]
      refine ⟨hy (le_of_not_gt ht),?_⟩
      intro i hi
      rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl
      · exact fun H => h (h₀.mp H)
      · exact fun H => ht (h₁.mp H)
      · exact hn

theorem first_adjacent (n : ℕ) : firstAt (fun j => adjacent (firstPair n j))
    (if n=0 then 0 else if testValue n<φ then 1 else 3) := by
  apply first_generic _ _ _ (first_pair_zero n).1 (first_pair_one n).1
  · intro h
    linarith [(second_gaps n).2.1,((adjacent_iff (second_shape n 1).1).mp h).1]
  · intro h
    have ht : 1<testValue n := by linarith [phi_bounds.1]
    simpa [ht] using (second_adjacent n).1

theorem first_game (n : ℕ) : firstAt (fun j => gamePair (firstPair n j))
    (if n=0 then 0 else if testValue n<1 then 1 else 3) := by
  apply first_generic _ _ _ (first_pair_zero n).2 (first_pair_one n).2
  · intro h
    linarith [(second_gaps n).2.1,((game_iff (second_shape n 1).2).mp h).1,phi_bounds.2]
  · intro h
    have hne : testValue n ≠ 1 := by
      intro he
      have h' : gap (firstPair n 1)=0 := by
        have ht := gap_threshold n
        change gap (seed n)-φ=(φ-1)*(1-testValue n) at ht
        rw [he] at ht
        have id : gap (firstPair n 1)=gap (seed n)-φ := by simp [firstPair,gap]; ring
        linarith
      have hi := Real.goldenRatio_irrational.mul_intCast (m:=(firstPair n 1).2) (by
        have := (first_shape n 1).1; omega)
      exact hi.ne_int ((firstPair n 1).1) (by unfold gap at h'; linarith)
    have ht : 1<testValue n := lt_of_le_of_ne h hne.symm
    simpa [ht] using (second_game n).1

/-- Every pair from column j onward occurs in one fixed Wythoff row. -/
def permanent (P : ℕ → ℤ × ℤ) (j : ℕ) := ∃ r d : ℕ, ∀ h : ℕ,
  P (j+h)=(step^[h]) ((step^[d+2]) (basePair r))

theorem permanent_adjacent {P : ℕ → ℤ × ℤ} {j : ℕ} (h : permanent P j) (k : ℕ) :
    adjacent (P (j+k)) := by
  obtain ⟨r,d,h⟩ := h
  refine ⟨r,k+d,?_⟩
  rw [show k+d+2=k+(d+2) by omega,Function.iterate_add_apply,← h]

theorem second_permanent_iff (n j : ℕ) : permanent (secondPair n) j ↔ adjacent (secondPair n j) := by
  constructor
  · intro h; simpa using permanent_adjacent h 0
  · rintro ⟨r,d,h⟩
    refine ⟨r,d,fun k => ?_⟩
    rw [h]
    change (step^[j+k]) _ = _
    rw [Nat.add_comm,Function.iterate_add_apply]
    rfl

theorem first_permanent_iff (n j : ℕ) : permanent (firstPair n) (j+2) ↔ adjacent (secondPair n (j+1)) := by
  constructor
  · intro h; exact permanent_adjacent h 0
  · intro h
    obtain ⟨r,d,hr⟩ := (second_permanent_iff n (j+1)).mpr h
    exact ⟨r,d,fun k => by
      rw [show (j+2)+k=(j+k)+2 by omega]
      change secondPair n (j+k+1)=_
      rw [show j+k+1=(j+1)+k by omega]; exact hr k⟩

theorem first_permanent (n : ℕ) : firstAt (permanent (firstPair n))
    (if 1<testValue n then 3 else 5) := by
  let d := if 1<testValue n then 2 else 4
  have H := second_adjacent n
  change firstAt _ d at H
  have hd : 2≤d := by dsimp [d]; split <;> omega
  have hc : (if 1<testValue n then 3 else 5)=d+1 := by dsimp [d]; split <;> rfl
  rw [hc]
  have h₂ : ¬ adjacent (firstPair n 2) := by
    change ¬adjacent (secondPair n 1)
    exact H.2 1 (by omega)
  constructor
  · have he : d+1=(d-1)+2 := by omega
    rw [he,first_permanent_iff,show d-1+1=d by omega]
    exact H.1
  · intro i hi h
    by_cases hs : i<2
    · have hh := permanent_adjacent h (2-i)
      rw [show i+(2-i)=2 by omega] at hh
      exact h₂ hh
    · let j:=i-2
      have he : i=j+2 := by dsimp [j]; omega
      rw [he,first_permanent_iff] at h
      exact H.2 (j+1) (by omega) h

end

end Conjectures.KimberlingWythoffTails
