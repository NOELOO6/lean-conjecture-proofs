module

public import Conjectures.PrimeLCMSecular
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Normed.Lp.lpHolder
public import Mathlib.Analysis.Normed.Operator.Banach

/-! # The infinite prime LCM operator on real ℓ²

The kernel is a bounded diagonal operator plus a rank-one operator.
A coordinatewise resolvent identifies its largest spectral value.
-/
@[expose] public section
namespace Conjectures.PrimeLCM
open scoped RealInnerProductSpace ENNReal
noncomputable section

abbrev H := lp (fun _ : ℕ => ℝ) 2

def vVec : H := ⟨v, memℓp_gen (by
  simpa [Real.norm_eq_abs, abs_of_pos (v_pos _)] using v_sq_summable)⟩

@[simp] theorem vVec_apply (i : ℕ) : vVec i = v i := rfl

def diagOp (a : ℕ → ℝ) {K : ℝ} (hK : 0 ≤ K) (bound : ∀ i, |a i| ≤ K) : H →L[ℝ] H :=
  lp.mapCLM 2 (fun i => a i • ContinuousLinearMap.id ℝ ℝ) hK (fun i => by
    simpa [norm_smul, Real.norm_eq_abs] using bound i)

@[simp] theorem diagOp_apply (a : ℕ → ℝ) {K : ℝ} (hK : 0 ≤ K) (bound : ∀ i, |a i| ≤ K)
    (z : H) (i : ℕ) : diagOp a hK bound z i = a i * z i := rfl

def primeOperator : H →L[ℝ] H :=
  diagOp d (by norm_num : (0:ℝ) ≤ 1/4) (fun i => by rw [abs_of_nonneg (d_nonneg i)]; exact d_le i) +
    InnerProductSpace.rankOne ℝ vVec vVec

theorem operator_apply (z : H) (i : ℕ) :
    primeOperator z i = d i * z i + ⟪vVec,z⟫ * v i := rfl

theorem matrix_entry (i j : ℕ) : primeOperator (lp.single 2 j (1:ℝ)) i = kernel i j := by
  rw [operator_apply,lp.inner_single_right, kernel_decomp]
  by_cases h : i=j
  · subst j; simp [lp.coeFn_single, real_inner_comm, mul_comm, add_comm]
  · simp [lp.coeFn_single, Pi.single_eq_of_ne h, h, mul_comm]

def shifted (y : ℝ) : H →L[ℝ] H := algebraMap ℝ (H →L[ℝ] H) y - primeOperator

theorem shifted_apply (y : ℝ) (z : H) (i : ℕ) :
    shifted y z i = (y-d i)*z i - ⟪vVec,z⟫ * v i := by
  change y * z i - primeOperator z i = _
  rw [operator_apply];ring

def inverseDiag {y c : ℝ} (hc : 0<c) (gap : ∀ i, c ≤ |y-d i|) : H →L[ℝ] H :=
  diagOp (fun i => 1/(y-d i)) (one_div_pos.mpr hc).le fun i => by
    rw [abs_div,abs_one];exact one_div_le_one_div_of_le hc (gap i)

theorem inverseDiag_apply {y c : ℝ} (hc : 0<c) (gap : ∀ i, c ≤ |y-d i|)
    (z : H) (i : ℕ) : inverseDiag hc gap z i = z i / (y-d i) := by
  change 1/(y-d i)*z i=_;ring

theorem resolvent_inner {y c : ℝ} (hc : 0<c) (gap : ∀ i, c ≤ |y-d i|) :
    HasSum (mass y) ⟪vVec, inverseDiag hc gap vVec⟫ := by
  have eqf : (fun i => inner ℝ (vVec i) (inverseDiag hc gap vVec i)) = mass y := by
    funext i
    rw [inverseDiag_apply,vVec_apply]
    change v i/(y-d i)*v i = v i*(v i/(y-d i))
    ring
  rw [← eqf]
  exact lp.hasSum_inner (𝕜:=ℝ) vVec (inverseDiag hc gap vVec)

theorem inv_iff {y c : ℝ} (hc : 0<c) (gap : ∀ i, c ≤ |y-d i|) :
    IsUnit (shifted y) ↔ ⟪vVec, inverseDiag hc gap vVec⟫ ≠ 1 := by
  let B := inverseDiag hc gap
  let w := B vVec
  have den (i : ℕ) : y-d i ≠ 0 := abs_pos.mp (hc.trans_le (gap i))
  have bv (z : H) (i : ℕ) : B z i = z i/(y-d i) := inverseDiag_apply hc gap z i
  have wv (i : ℕ) : w i = v i/(y-d i) := bv vVec i
  have reconstruct (z : H) : z = B (shifted y z) + ⟪vVec,z⟫ • w := by
    ext i
    change z i = B (shifted y z) i + ⟪vVec,z⟫ * w i
    rw [bv,wv,shifted_apply];field_simp [den i];ring
  rw [ContinuousLinearMap.isUnit_iff_bijective]
  constructor
  · intro hij he
    change ⟪vVec,w⟫ = 1 at he
    have kill : shifted y w = 0 := by
      ext i;rw [shifted_apply,he,wv];change _=0;field_simp [den i];ring
    have wz : w=0 := hij.1 (kill.trans (map_zero _).symm)
    simp [wz] at he
  · intro hn
    change ⟪vVec,w⟫ ≠ 1 at hn
    have h1 : 1-⟪vVec,w⟫ ≠ 0 := by simpa [sub_eq_zero] using Ne.symm hn
    constructor
    · apply (injective_iff_map_eq_zero _).2
      intro z hz
      have eqn := reconstruct z
      rw [hz,map_zero,zero_add] at eqn
      have inn := congrArg (fun a : H => ⟪vVec,a⟫) eqn
      simp only [real_inner_smul_right] at inn
      have t : ⟪vVec,z⟫ = 0 := by
        apply (mul_eq_zero.mp (show ⟪vVec,z⟫*(1-⟪vVec,w⟫)=0 by linarith)).resolve_right h1
      simpa [t] using eqn
    · intro b
      let a := ⟪vVec,B b⟫/(1-⟪vVec,w⟫)
      have coef : ⟪vVec,B b+a • w⟫ = a := by
        rw [inner_add_right,real_inner_smul_right];dsimp [a];field_simp [h1];ring
      refine ⟨B b+a • w,?_⟩
      ext i
      rw [shifted_apply,coef]
      change (y-d i)*(B b i+a*w i)-a*v i=b i
      rw [bv,wv];field_simp [den i];ring

theorem spectrum_above {y : ℝ} (hy : 1/4 < y) :
    y ∈ spectrum ℝ primeOperator ↔ HasSum (mass y) 1 := by
  have hc : 0 < y-1/4 := sub_pos.mpr hy
  have gap (i : ℕ) : y-1/4 ≤ |y-d i| := by
    rw [abs_of_nonneg (by linarith [d_le i])];linarith [d_le i]
  have hi := resolvent_inner hc gap
  have criterion := inv_iff hc gap
  change IsUnit (shifted y) ↔ _ at criterion
  have inv : y ∉ spectrum ℝ primeOperator ↔ IsUnit (shifted y) := spectrum.notMem_iff
  constructor
  · intro hm
    have eqn : ⟪vVec,inverseDiag hc gap vVec⟫=1 := by
      by_contra ne;exact (inv.mpr (criterion.mpr ne)) hm
    simpa only [eqn] using hi
  · intro hs
    by_contra h
    exact (criterion.mp (inv.mp h)) (hi.unique hs)

theorem spectrum_nonneg {y : ℝ} (hm : y ∈ spectrum ℝ primeOperator) : 0 ≤ y := by
  by_contra! hy
  have hc : 0 < -y := by linarith
  have gap (i : ℕ) : -y ≤ |y-d i| := by
    rw [abs_of_nonpos (by linarith [d_nonneg i])];linarith [d_nonneg i]
  have hi := resolvent_inner hc gap
  have small : ⟪vVec,inverseDiag hc gap vVec⟫ ≤ 0 := by
    rw [← hi.tsum_eq];apply tsum_nonpos
    intro i;rw [term_eq];exact div_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (by linarith [d_nonneg i])
  exact (spectrum.notMem_iff.mpr ((inv_iff hc gap).mpr (by linarith))) hm

theorem spectral_radius {x : ℝ} (hx : 1/4<x) (hs : HasSum (mass x) 1) :
    spectralRadius ℝ primeOperator = ENNReal.ofReal x := by
  have hm := (spectrum_above hx).mpr hs
  apply le_antisymm
  · apply iSup₂_le;intro y hy
    change ‖y‖ₑ ≤ _
    rw [Real.enorm_of_nonneg (spectrum_nonneg hy)]
    apply ENNReal.ofReal_le_ofReal
    by_contra! h
    exact h.ne (root_unique hx (hx.trans h) hs ((spectrum_above (hx.trans h)).mp hy))
  · rw [← Real.enorm_of_nonneg (show 0≤x by linarith)]
    exact le_iSup₂ (α:=ℝ≥0∞) x hm

end
end Conjectures.PrimeLCM
