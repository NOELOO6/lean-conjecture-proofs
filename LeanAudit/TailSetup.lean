import RowNormalize
namespace Conjectures.KimberlingWythoffTails
open OMA.S_oeis_a357097 Conjectures.WythoffProduct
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
end Conjectures.KimberlingWythoffTails
