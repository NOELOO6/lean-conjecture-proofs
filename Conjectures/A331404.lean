/-
The inverse function and its convergence radius

Does the proposed local inverse generate Song’s sequence, and what is the radius of
convergence of the actual series?

In 2024 Jianing Song proposed that the exponential generating function V for A331404 is
the local inverse of h(x) = x − 1/x − log x at x = 1, and that its convergence radius is
√3 − π/3. The first claim fails at the quadratic term. The recurrence gives V″(0) = −1,
while the inverse has second derivative +1. The claimed radius is exact.

The actual local inverse U satisfies U(0) = 1 and U′ = V. Write G(w) = 2 sinh(w) − w. On
the strip |Im w| < π/3 it is injective, and its image contains the open disk of the
claimed radius. With W denoting this inverse branch, U = exp(W). Differentiating the
identity V(z) = 1 + (U(z)−1)V(−z) recovers every coefficient of the original recurrence.
At w = iπ/3, G′ vanishes while exp(w) is nonzero, so V cannot extend as a power series to
any larger disk.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A331404.md
-/

module
public import Mathlib.Analysis.Calculus.IteratedDeriv.FaaDiBruno
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
public import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Data.Nat.Choose.Basic

public section

/-! # A second-derivative obstruction for the proposed inverse in OEIS A331404

The recurrence gives a(0)=a(1)=1 and a(2)=−1. The second derivative of
the proposed inverse would be +1. The argument uses analytic germs on the
complex plane with the principal logarithm near 1.
-/

namespace A331404
open Finset Filter
open scoped Topology
noncomputable section

@[expose] def a : ℕ → ℤ
  | 0 => 1
  | n+1 => ∑ k : Fin (n+1), (-1:ℤ)^(n-k.val)*(n+1).choose (k.val+1)*
      a k.val*a (n-k.val)
termination_by n => n

@[expose] def series : FormalMultilinearSeries ℂ ℂ ℂ :=
  .ofScalars ℂ (fun n => (a n : ℂ)/n.factorial)
@[expose] def h (z : ℂ) := z-z⁻¹-Complex.log z

theorem first_values : a 0=1 ∧ a 1=1 ∧ a 2= -1 := by
  decide +kernel

private theorem derivative_h {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    HasDerivAt h (1 - (-(z^2)⁻¹) - z⁻¹) z :=
  ((hasDerivAt_id z).sub (hasDerivAt_inv (Complex.slitPlane_ne_zero hz))).sub
    (Complex.hasDerivAt_log hz)

private theorem second_h : iteratedDeriv 2 h 1 = -1 := by
  have he : deriv h =ᶠ[𝓝 (1:ℂ)] (fun z : ℂ => 1- (-(z^2)⁻¹) - z⁻¹) := by
    filter_upwards [Complex.isOpen_slitPlane.mem_nhds Complex.one_mem_slitPlane] with z hz
    exact (derivative_h hz).deriv
  have hd := ((hasDerivAt_const (1:ℂ) (1:ℂ)).sub
    (((hasDerivAt_id (1:ℂ)).pow 2).inv (by norm_num)).neg).sub (hasDerivAt_inv (by norm_num : (1:ℂ)≠0))
  rw [iteratedDeriv_succ,iteratedDeriv_one,he.deriv_eq]
  change deriv (fun z : ℂ => 1 - (-(z^2)⁻¹) - z⁻¹) 1 = -1
  exact hd.deriv.trans (by norm_num)

theorem egf_derivatives {F : ℂ → ℂ} (hF : HasFPowerSeriesAt F series 0) (n : ℕ) :
    iteratedDeriv n F 0 = (a n : ℂ) := by
  have h := hF.analyticAt.hasFPowerSeriesAt.eq_formalMultilinearSeries hF
  have ht := congrArg (fun p : FormalMultilinearSeries ℂ ℂ ℂ => p.coeff n) h
  simp only [series,FormalMultilinearSeries.coeff_ofScalars] at ht
  exact (div_left_inj' (by exact_mod_cast n.factorial_ne_zero)).mp ht

/-- The right-inverse identity already fails as an equality of complex germs at zero. -/
theorem no_right_inverse {F : ℂ → ℂ} (hF : HasFPowerSeriesAt F series 0) :
    ¬ h ∘ F =ᶠ[𝓝 0] id := by
  intro hinv
  obtain ⟨ha0,ha1,ha2⟩ := first_values
  have h0 : F 0=1 := by simpa [ha0] using egf_derivatives hF 0
  have h1 : deriv F 0=1 := by simpa [ha1] using egf_derivatives hF 1
  have h2 : iteratedDeriv 2 F 0= -1 := by simpa [ha2] using egf_derivatives hF 2
  have ch : ContDiffAt ℂ 2 h (F 0) := by
    rw [h0]
    exact (contDiffAt_id.sub (contDiffAt_id.inv (by norm_num))).sub
      (Complex.contDiffAt_log Complex.one_mem_slitPlane)
  have eq := (hinv.iteratedDeriv 2).eq_of_nhds
  rw [iteratedDeriv_comp_two ch (hF.analyticAt.contDiffAt),h0,h1,h2,second_h,
      (derivative_h Complex.one_mem_slitPlane).deriv] at eq
  norm_num [iteratedDeriv_id] at eq

/-- The conjectured two-sided inverse and convergence-radius assertion, verbatim
at the level of analytic germs and the radius of the exponential series. -/
@[expose] def conjecture : Prop :=
    (∃ F : ℂ → ℂ, HasFPowerSeriesAt F series 0 ∧
      h ∘ F =ᶠ[𝓝 0] id ∧ F ∘ h =ᶠ[𝓝 1] id) ∧
    series.radius = ENNReal.ofReal (Real.sqrt 3-Real.pi/3)

theorem disproof : ¬ conjecture := by
  rintro ⟨⟨F,hF,hr,_⟩,_⟩
  exact no_right_inverse hF hr

#print axioms disproof
end
end A331404
