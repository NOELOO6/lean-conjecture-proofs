import FibWordTarget
namespace Conjectures.FibonacciSections
open OMA.S_oeis_a339950
open scoped goldenRatio
noncomputable section

def cut : ℝ := 2-φ
def t (k : ℕ) : ℝ := Int.fract ((k:ℝ)*φ)
def phase (n : ℕ) := t (n+1)
def flag (z : ℝ) : ℤ := if z<cut then 1 else 2
def word (z : ℝ) := flag (Int.fract z)
def bands (u : ℝ) : Prop :=
  ((φ-1)/2 ≤ u ∧ u≤cut) ∨ (φ-1≤u ∧ u≤1-(φ-1)/2)

theorem phi_sq : φ*φ=φ+1 := by nlinarith [Real.goldenRatio_sq]
theorem phi_bds : 1.6<φ ∧ φ<1.7 := by
  constructor
  · by_contra! h; nlinarith [mul_nonneg (show 0≤1.6-φ by linarith) (show 0≤φ+0.6 by linarith [Real.one_lt_goldenRatio]),phi_sq]
  · by_contra! h; nlinarith [mul_nonneg (show 0≤φ-1.7 by linarith) (show 0≤φ+0.7 by linarith [Real.one_lt_goldenRatio]),phi_sq]

theorem t_bounds (k : ℕ) : 0≤t k ∧ t k<1 := ⟨Int.fract_nonneg _,Int.fract_lt_one _⟩

theorem W_flag (n : ℕ) : W n = flag (phase n) := by
  let h := ⌊((n:ℝ)+1)*φ⌋
  have he : phase n=((n:ℝ)+1)*φ-h := by simp only [phase,t,Int.fract,h,Nat.cast_add,Nat.cast_one]
  have hb := t_bounds (n+1)
  change 0≤phase n ∧ phase n<1 at hb
  unfold W flag
  change ⌊((n:ℝ)+2)*φ⌋-h=_
  split
  · next hu =>
    have H : ⌊((n:ℝ)+2)*φ⌋=h+1 := by
      apply Int.floor_eq_iff.mpr; push_cast
      unfold cut at hu
      constructor <;> linarith [hb.1,phi_bds.1]
    omega
  · next hu =>
    have H : ⌊((n:ℝ)+2)*φ⌋=h+2 := by
      apply Int.floor_eq_iff.mpr; push_cast
      unfold cut at hu
      constructor <;> linarith [hb.2,phi_bds.2]
    omega

theorem word_shift (n k j : ℕ) : W (n+j*k)=word (phase n+(j:ℝ)*t k) := by
  rw [W_flag]
  unfold word phase t
  congr 1
  let a := ⌊((n:ℝ)+1)*φ⌋
  let b := ⌊(k:ℝ)*φ⌋
  conv_rhs => rw [← Int.fract_add_intCast _ (a+(j:ℤ)*b)]
  congr 1
  simp only [Int.fract,a,b,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Int.cast_add,Int.cast_mul,Int.cast_natCast]
  ring

theorem word_at (z : ℝ) (m : ℤ) (hl : (m:ℝ)≤z) (hu : z<m+1) : word z=flag (z-m) := by
  unfold word Int.fract
  rw [Int.floor_eq_iff.mpr ⟨hl,hu⟩]

theorem word_triple (n k : ℕ) :
    (W n=W (n+k) ∧ W (n+k)=W (n+2*k)) ↔
    (word (phase n)=word (phase n+t k) ∧ word (phase n+t k)=word (phase n+2*t k)) := by
  have h₀ := word_shift n k 0
  have h₁ := word_shift n k 1
  have h₂ := word_shift n k 2
  simp only [Nat.cast_zero,zero_mul,add_zero,Nat.cast_one,one_mul,Nat.cast_ofNat] at h₀ h₁ h₂
  rw [h₀,h₁,h₂]

/-- Odd Fibonacci denominators give positive steps modulo one as small as desired. -/
private theorem small_step (ε : ℝ) (hε : 0<ε) :
    ∃ q : ℕ, 0<q ∧ ∃ p : ℤ, 0<(q:ℝ)*φ-p ∧ (q:ℝ)*φ-p<ε := by
  have hc : -1<ψ ∧ ψ<0 := ⟨by linarith [Real.goldenRatio_add_goldenConj,phi_bds.2],Real.goldenConj_neg⟩
  have hs : ψ^2<1 := by nlinarith [mul_pos (show 0<ψ+1 by linarith [hc.1]) (show 0<1-ψ by linarith [hc.2])]
  obtain ⟨j,hj⟩ := exists_pow_lt_of_lt_one hε hs
  let m:=2*j+1
  have he := Real.fib_succ_sub_goldenRatio_mul_fib m
  have hp : ψ^m=(ψ^2)^j*ψ := by rw [←pow_mul,←pow_succ]
  rw [hp] at he
  have hz : 0<(ψ^2)^j := pow_pos (sq_pos_of_neg hc.2) _
  have hb := mul_lt_mul_of_pos_left (show -ψ<1 by linarith [hc.1]) hz
  refine ⟨Nat.fib m,Nat.fib_pos.mpr (by dsimp [m]; omega),(Nat.fib (m+1):ℤ),?_,?_⟩ <;>
    push_cast <;> nlinarith [mul_neg_of_pos_of_neg hz hc.2]

/-- Every open phase interval is visited. -/
theorem phase_hits (l u : ℝ) (hl : 0≤l) (hu : u≤1) (h : l<u) :
    ∃ n : ℕ, l<phase n ∧ phase n<u := by
  obtain ⟨q,hq,p,hp,hs⟩ := small_step (u-l) (by linarith)
  let e := (q:ℝ)*φ-p
  let a := ⌊l/e⌋₊+1
  have he : 0<e := hp
  have h₁ := Nat.floor_le (show 0≤l/e from div_nonneg hl he.le)
  have h₂ := Nat.lt_floor_add_one (l/e)
  have h₃ := (le_div_iff₀ he).mp h₁
  have h₄ := (div_lt_iff₀ he).mp h₂
  have hb : l < (a:ℝ)*e ∧ (a:ℝ)*e<u := by
    dsimp [a]; push_cast; constructor <;> linarith
  have hpos : 0<a*q := Nat.mul_pos (by dsimp [a]; omega) hq
  refine ⟨a*q-1,?_⟩
  have hid : phase (a*q-1) = (a:ℝ)*e := by
    unfold phase t
    rw [show a*q-1+1=a*q by omega,Nat.cast_mul]
    have ht : (a:ℝ)*q*φ = (a:ℝ)*e + ((a:ℤ)*p:ℤ) := by dsimp [e]; push_cast; ring
    rw [ht,Int.fract_add_intCast,Int.fract_eq_self.mpr ⟨by linarith [hb.1],by linarith [hb.2]⟩]
  simpa [hid] using hb
end
end Conjectures.FibonacciSections
