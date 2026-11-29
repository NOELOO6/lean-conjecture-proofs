module

public import Conjectures.WythoffPrimitiveRows

/-! The inverse Fibonacci matrix shrinks the long side of the Beatty strip.
Its determinant is −1, so it preserves simultaneous divisibility. -/

@[expose] public section
namespace Conjectures.Wythoff
open scoped goldenRatio
noncomputable section

def forward : ℤ × ℤ → ℤ × ℤ := fun (x,y) => (y-x,x)
def backward : ℤ × ℤ → ℤ × ℤ := fun (x,y) => (y,x+y)

theorem backward_forward (k : ℕ) (p : ℤ × ℤ) : backward^[k] (forward^[k] p)=p :=
  Function.LeftInverse.iterate (show Function.LeftInverse backward forward by rintro ⟨x,y⟩;simp [backward,forward]) k p

theorem forward_backward (k : ℕ) (p : ℤ × ℤ) : forward^[k] (backward^[k] p)=p :=
  Function.LeftInverse.iterate (show Function.LeftInverse forward backward by rintro ⟨x,y⟩;simp [backward,forward]) k p

def common (d : ℤ) (p : ℤ × ℤ) : Prop := d ∣ p.1 ∧ d ∣ p.2

theorem common_forward (d : ℤ) (k : ℕ) (p : ℤ × ℤ) : common d (forward^[k] p) ↔ common d p := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply',← ih]
    generalize forward^[k] p=q
    rcases q with ⟨x,y⟩
    change (d ∣ y-x ∧ d ∣ x) ↔ d ∣ x ∧ d ∣ y
    exact ⟨fun h => ⟨h.2,by simpa using dvd_add h.1 h.2⟩,fun h => ⟨dvd_sub h.2 h.1,h.1⟩⟩

def point (x : ℕ) : ℤ × ℤ := (x,beat (x+1))
def width (N : ℕ) := 40*(N.sqrt+1)
def linearForm (a : ℝ) (p : ℤ × ℤ) : ℝ := (p.2:ℝ)-a*p.1

theorem scale_form (a : ℝ) (h : a^2=a+1) (k : ℕ) (p : ℤ × ℤ) :
    linearForm a (forward^[k] p)=(-a)^k*linearForm a p := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply',pow_succ']
    have step (q : ℤ × ℤ) : linearForm a (forward q)=(-a)*linearForm a q := by
      rcases q with ⟨x,y⟩
      simp only [linearForm,forward,Int.cast_sub]
      linear_combination -(x:ℝ)*h
    rw [step,ih];ring

private theorem beat_lower_aux (n : ℕ) : (beat n:ℝ) ≤ (n:ℝ)*φ := Nat.floor_le (by positivity [Real.goldenRatio_pos])
private theorem beat_upper_aux (n : ℕ) : (n:ℝ)*φ < (beat n:ℝ)+1 := Nat.lt_floor_add_one _

theorem initial_bounds (N x : ℕ) (hx : x<N) :
    |linearForm φ (point x)| ≤ 2 ∧ |linearForm ψ (point x)| ≤ 5*(N:ℝ) := by
  have l:=beat_lower_aux (x+1)
  have u:=beat_upper_aux (x+1)
  push_cast at l u
  rw [add_mul,one_mul] at l u
  have hφ := Real.goldenRatio_lt_two
  have pφ := Real.one_lt_goldenRatio
  have hψ := Real.neg_one_lt_goldenConj
  have pψ := Real.goldenConj_neg
  have xp : (0:ℝ) ≤ x := by positivity
  have xn : (x:ℝ)+1 ≤ N := by exact_mod_cast hx
  simp only [linearForm,point,Int.cast_natCast,abs_le]
  constructor
  · constructor <;> linarith
  · constructor <;> nlinarith [mul_nonneg xp (sub_nonneg.mpr hφ.le),mul_nonneg xp (sub_nonneg.mpr hψ.le),
      mul_nonneg xp (sub_nonneg.mpr pφ.le),mul_nonneg xp (neg_nonneg.mpr pψ.le)]

theorem exists_box (N : ℕ) : ∃ k : ℕ, ∀ x<N,
    |(forward^[k] (point x)).1| ≤ (width N:ℤ) ∧ |(forward^[k] (point x)).2| ≤ (width N:ℤ) := by
  let R : ℝ := (N.sqrt:ℝ)+1
  have hR : 1 ≤ R := by dsimp [R];have := Nat.cast_nonneg (α:=ℝ) N.sqrt;linarith
  obtain ⟨k,lo,hi⟩ := exists_nat_pow_near hR Real.one_lt_goldenRatio
  refine ⟨k,fun x hx => ?_⟩
  let p := forward^[k] (point x)
  have ip := initial_bounds N x hx
  have powpos : 0<φ^k := pow_pos Real.goldenRatio_pos _
  have en : (N:ℝ)<R^2 := by dsimp [R]; exact_mod_cast Nat.lt_succ_sqrt' N
  have small : R<2*φ^k := by rw [pow_succ] at hi;nlinarith [mul_pos powpos (sub_pos.mpr Real.goldenRatio_lt_two)]
  have a : |linearForm φ p| ≤ 2*R := by
    change |linearForm φ (forward^[k] (point x))| ≤ _
    rw [scale_form _ Real.goldenRatio_sq,abs_mul,abs_pow,abs_neg,abs_of_pos Real.goldenRatio_pos]
    nlinarith [mul_nonneg powpos.le (sub_nonneg.mpr ip.1)]
  have b : |linearForm ψ p| ≤ 10*R := by
    change |linearForm ψ (forward^[k] (point x))| ≤ _
    rw [scale_form _ Real.goldenConj_sq,abs_mul,abs_pow,abs_of_pos (neg_pos.mpr Real.goldenConj_neg),
      ← Real.inv_goldenRatio,inv_pow,inv_mul_le_iff₀ powpos]
    nlinarith [ip.2,mul_nonneg (show 0≤R by linarith) (sub_nonneg.mpr small.le)]
  rw [abs_le] at a b
  unfold linearForm at a b
  have sep : 1 < φ-ψ := by linarith [Real.one_lt_goldenRatio,Real.goldenConj_neg]
  have xx : |(p.1:ℝ)| ≤ 12*R := by
    rw [abs_le]
    constructor
    · by_contra! fail;nlinarith [mul_pos (by linarith : 0 < φ-ψ-1) (show 0 < -(p.1:ℝ) by linarith)]
    · by_contra! fail;nlinarith [mul_pos (by linarith : 0 < φ-ψ-1) (show 0 < (p.1:ℝ) by linarith)]
  have yy : |(p.2:ℝ)| ≤ 26*R := by
    calc
      _ = |((p.2:ℝ)-φ*p.1)+φ*p.1| := by ring_nf
      _ ≤ |(p.2:ℝ)-φ*p.1|+|φ*(p.1:ℝ)| := abs_add_le .. 
      _ ≤ _ := by rw [abs_mul,abs_of_pos Real.goldenRatio_pos];nlinarith [(abs_le.mpr a),mul_nonneg (abs_nonneg (p.1:ℝ)) (sub_nonneg.mpr Real.goldenRatio_lt_two.le)]
  have w : (width N:ℝ)=40*R := by simp [width,R]
  have xx' : |(p.1:ℝ)| ≤ (width N:ℝ) := by rw [w];linarith
  have yy' : |(p.2:ℝ)| ≤ (width N:ℝ) := by rw [w];linarith
  exact ⟨by exact_mod_cast xx',by exact_mod_cast yy'⟩

end
end Conjectures.Wythoff
