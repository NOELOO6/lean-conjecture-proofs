import Mathlib

/-! Rational enclosures used for the remaining cube path inequalities.
The lower square root is rounded down to six decimal places. -/
namespace Conjectures.CubePath

structure Interval where
  lo : ℚ
  hi : ℚ
  deriving DecidableEq, Repr

def Interval.Holds (a : Interval) (x : ℝ) : Prop := (a.lo : ℝ) ≤ x ∧ x ≤ (a.hi : ℝ)
def single (q : ℚ) : Interval := ⟨q,q⟩
def addI (a b : Interval) : Interval := ⟨a.lo+b.lo,a.hi+b.hi⟩
def scaleI (q : ℚ) (a : Interval) : Interval :=
  if 0 ≤ q then ⟨q*a.lo,q*a.hi⟩ else ⟨q*a.hi,q*a.lo⟩
def positiveI (a : Interval) : Interval := ⟨max 0 a.lo,max 0 a.hi⟩
def meetI (a b : Interval) : Interval := ⟨max a.lo b.lo,min a.hi b.hi⟩

lemma holds_single (q : ℚ) : (single q).Holds q := ⟨le_rfl,le_rfl⟩
lemma holds_add {a b : Interval} {x y : ℝ} (h : a.Holds x) (k : b.Holds y) :
    (addI a b).Holds (x+y) := by
  simpa [Interval.Holds,addI] using And.intro (add_le_add h.1 k.1) (add_le_add h.2 k.2)
lemma holds_scale (q : ℚ) {a : Interval} {x : ℝ} (h : a.Holds x) :
    (scaleI q a).Holds ((q:ℝ)*x) := by
  by_cases hq : 0≤ q
  · have h' : (0:ℝ)≤ q := by exact_mod_cast hq
    simpa [Interval.Holds,scaleI,hq] using And.intro (mul_le_mul_of_nonneg_left h.1 h') (mul_le_mul_of_nonneg_left h.2 h')
  · have h' : (q:ℝ)≤0 := by exact_mod_cast (le_of_not_ge hq)
    simpa [Interval.Holds,scaleI,hq] using And.intro (mul_le_mul_of_nonpos_left h.2 h') (mul_le_mul_of_nonpos_left h.1 h')
lemma holds_positive {a : Interval} {x : ℝ} (h : a.Holds x) (hx : 0≤ x) : (positiveI a).Holds x := by
  simpa [Interval.Holds,positiveI] using And.intro (max_le hx h.1) (le_max_of_le_right h.2)
lemma holds_meet {a b : Interval} {x : ℝ} (h : a.Holds x) (k : b.Holds x) :
    (meetI a b).Holds x := by
  simpa [Interval.Holds,meetI] using And.intro (max_le h.1 k.1) (le_min h.2 k.2)

def ratioI (a b : Interval) (cap : ℚ) : Interval :=
  ⟨if 0<b.hi then a.lo/b.hi else 0, if 0<b.lo then min cap (a.hi/b.lo) else cap⟩

lemma holds_ratio {a b : Interval} {x y : ℝ} {cap : ℚ} (ha : a.Holds (x*y)) (hb : b.Holds y)
    (hx : 0≤ x) (hc : x≤ (cap:ℝ)) : (ratioI a b cap).Holds x := by
  change ((if 0<b.hi then a.lo/b.hi else 0 : ℚ):ℝ)≤ x ∧ x≤ ((if 0<b.lo then min cap (a.hi/b.lo) else cap : ℚ):ℝ)
  constructor
  · split_ifs with hh
    · push_cast
      apply (div_le_iff₀ (by exact_mod_cast hh : (0:ℝ)<b.hi)).2
      exact ha.1.trans (mul_le_mul_of_nonneg_left hb.2 hx)
    · simpa using hx
  · split_ifs with hl
    · push_cast
      exact le_min hc ((le_div_iff₀ (by exact_mod_cast hl : (0:ℝ)<b.lo)).2
        ((mul_le_mul_of_nonneg_left hb.1 hx).trans ha.2))
    · exact hc

def mulPosI (a b : Interval) : Interval := ⟨a.lo*b.lo,a.hi*b.hi⟩
lemma holds_mulPos {a b : Interval} {x y : ℝ} (h : a.Holds x) (k : b.Holds y)
    (ha : 0≤ a.lo) (hb : 0≤ b.lo) : (mulPosI a b).Holds (x*y) := by
  have h₁ : (0:ℝ)≤ a.lo := by exact_mod_cast ha
  have h₂ : (0:ℝ)≤ b.lo := by exact_mod_cast hb
  simpa [Interval.Holds,mulPosI] using And.intro
    (mul_le_mul h.1 k.1 h₂ (h₁.trans h.1))
    (mul_le_mul h.2 k.2 (h₂.trans k.1) ((h₁.trans h.1).trans h.2))

def sqMin (a : Interval) : ℚ := (max 0 (max a.lo (-a.hi)))^2
lemma sqMin_le {a : Interval} {x : ℝ} (h : a.Holds x) : (sqMin a:ℝ) ≤ x^2 := by
  have hb : max 0 (max (a.lo:ℝ) (-(a.hi:ℝ))) ≤ |x| :=
    max_le (abs_nonneg _) (max_le (h.1.trans (le_abs_self _)) ((neg_le_neg h.2).trans (neg_le_abs _)))
  simpa [sqMin,sq_abs] using (pow_le_pow_left₀ (le_max_left 0 _) hb 2)

def rootLo (q : ℚ) : ℚ := (Nat.sqrt ⌊q*1000000000000⌋₊ : ℚ)/1000000

lemma rootLo_nonneg (q : ℚ) : 0≤ rootLo q := by unfold rootLo; positivity
lemma rootLo_sq (q : ℚ) (hq : 0≤ q) : rootLo q ^ 2 ≤ q := by
  have hs := Nat.sqrt_le ⌊q*1000000000000⌋₊
  have hQ : (Nat.sqrt ⌊q*1000000000000⌋₊ : ℚ)*(Nat.sqrt ⌊q*1000000000000⌋₊ : ℚ) ≤
      (⌊q*1000000000000⌋₊ : ℚ) := by exact_mod_cast hs
  have hf := Nat.floor_le (show (0:ℚ)≤ q*1000000000000 by positivity)
  unfold rootLo
  nlinarith only [hQ,hf]
lemma rootLo_le {q : ℚ} {r : ℝ} (hq : 0≤ q) (hr : 0≤ r) (h : (q:ℝ)≤ r^2) : (rootLo q:ℝ)≤ r := by
  have hs : (rootLo q:ℝ)^2≤ (q:ℝ) := by exact_mod_cast rootLo_sq q hq
  exact (sq_le_sq₀ (by exact_mod_cast rootLo_nonneg q) hr).1 (hs.trans h)
end Conjectures.CubePath
