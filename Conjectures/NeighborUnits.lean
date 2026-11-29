import Conjectures.NeighborReduction
import Mathlib.NumberTheory.NumberField.House
import Mathlib.Analysis.Complex.Circle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Reciprocal eigenvalues of a path

If two path factors have product one, all their conjugates are positive.
Their sum less two belongs to [0,4/3]. The product of this number and
its predecessor has absolute value strictly less than one in every
embedding. It is an algebraic integer, so it vanishes.
-/

namespace Conjectures.NeighborSum
open NumberField Complex
open scoped ComplexConjugate

theorem real_factor {R : Type*} [CommRing R] [IsDomain R]
    (f : R →+* ℂ) (hf : Function.Injective f) {m : ℕ} (hm : 0 < m)
    (z : Rˣ) (hz : (z:R)^m=1) (hn : (z:R)^2≠1) :
    ∃ a : ℝ, f (factor z) = (a:ℂ) ∧ -1 < a ∧ a ≤ 3 := by
  let x := f (z:R)
  have hx : x^m=1 := by dsimp [x]; rw [←map_pow,hz,map_one]
  have hnorm : ‖x‖=1 := (pow_eq_one_iff_of_nonneg (norm_nonneg _) hm.ne').mp (by
    rw [←norm_pow,hx,norm_one])
  have hi : f (↑z⁻¹:R)=x⁻¹ := by
    have h := congrArg f (Units.mul_inv z)
    have hx0 : x≠0 := fun e => z.ne_zero (hf (e.trans f.map_zero.symm))
    apply (mul_left_cancel₀ hx0)
    simpa [x,hx0] using h
  have hval : f (factor z) = ((1+2*x.re : ℝ):ℂ) := by
    simp only [factor,map_add,map_one,hi,Complex.inv_eq_conj hnorm]
    change 1 + x + conj x = _
    apply Complex.ext <;> simp <;> ring
  have hb := Complex.abs_re_le_norm x
  rw [hnorm,abs_le] at hb
  refine ⟨_, hval, ?_, by linarith [hb.2]⟩
  by_contra! h
  have ha : 1+2*x.re = -1 := by linarith [hb.1]
  have hfac : f (factor z) = -1 := by rw [hval,ha]; norm_num
  have hmz : factor z * (z:R) = (z:R)^2+(z:R)+1 := by
    simp only [factor,add_mul,one_mul,Units.inv_mul]; ring
  have hfz : factor z = -1 := hf (by simpa using hfac)
  rw [hfz] at hmz
  have ht : ((z:R)+1)^2=0 := by linear_combination -hmz
  have he : (z:R)+1=0 := eq_zero_of_pow_eq_zero ht
  apply hn
  rw [eq_neg_of_add_eq_zero_left he]
  norm_num

theorem small_house {K : Type*} [Field K] [NumberField K]
    (a b : 𝓞 K) (hab : a*b=1)
    (ha : ∀ σ : K →+* ℂ, ∃ x : ℝ, σ (a:K) = (x:ℂ) ∧ -1 < x ∧ x ≤ 3)
    (hb : ∀ σ : K →+* ℂ, ∃ x : ℝ, σ (b:K) = (x:ℂ) ∧ -1 < x ∧ x ≤ 3) :
    a=1 ∨ a^2-3*a+1=0 := by
  let w := a+b-2
  have hz : w*(w-1)=0 := by
    by_contra hn
    obtain ⟨σ,hσ⟩ := NumberField.exists_conjugate_one_le_norm (K:=K) hn
    obtain ⟨x,hx,hxl,hxu⟩ := ha σ
    obtain ⟨y,hy,hyl,hyu⟩ := hb σ
    have he : (x:ℂ)*(y:ℂ)=1 := by
      have hk : (a:K)*(b:K)=1 := by exact_mod_cast hab
      rw [←hx,←hy,←map_mul,hk,map_one]
    have hxy : x*y=1 := by exact_mod_cast he
    have xpos : 0<x := by
      by_contra! h
      have hyneg : y < 0 := by by_contra! h'; nlinarith [mul_nonpos_of_nonpos_of_nonneg h h']
      nlinarith [mul_pos (by linarith : 0<x+1) (by linarith : 0< -y),hyl]
    have ypos : 0<y := by by_contra! h; nlinarith [mul_nonpos_of_nonneg_of_nonpos xpos.le h]
    let t := x+y-2
    have hlow : 0 ≤ t := by
      dsimp [t]; by_contra! h
      nlinarith [sq_nonneg (x-y), mul_pos (by linarith : 0<2-x-y) (by linarith : 0<2+x+y)]
    have hhigh : t ≤ 4/3 := by
      dsimp [t]; nlinarith [mul_nonneg (sub_nonneg.mpr hxu) (sub_nonneg.mpr hyu)]
    have hsmall : |t*(t-1)| < 1 := by
      rw [abs_lt]; constructor
      · nlinarith [sq_nonneg (t-1/2)]
      · nlinarith [mul_nonneg hlow (sub_nonneg.mpr hhigh)]
    have hval : σ ((w*(w-1):𝓞 K):K) = ((t*(t-1):ℝ):ℂ) := by
      have ht : σ ((algebraMap (𝓞 K) K) (2:𝓞 K)) = 2 := by change σ (2:K)=2; exact map_ofNat _ _
      simp [w,t,hx,hy,ht] <;> push_cast <;> ring
    rw [hval,Complex.norm_real,Real.norm_eq_abs] at hσ
    exact hsmall.not_ge hσ
  rcases mul_eq_zero.mp hz with h|h
  · left
    have h2 : (a-1)^2=0 := by
      dsimp [w] at h
      linear_combination a*h - hab
    exact sub_eq_zero.mp (eq_zero_of_pow_eq_zero h2)
  · right
    dsimp [w] at h
    linear_combination a*h - hab

end Conjectures.NeighborSum
