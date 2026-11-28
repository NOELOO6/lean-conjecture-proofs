module
public import Conjectures.A331404Strip
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Topology.Connected.Clopen

public section

/-! # Analytic inverse of twice the hyperbolic sine minus the identity

On the horizontal sides of a rectangle of half-height π/3, the imaginary
part of G has magnitude at least R. Its vertical sides lie beyond the same
disk. Compactness and the local inverse theorem therefore put the entire
disk of radius R inside the image of the open strip.
-/

namespace A331404
open Set Filter Complex Metric
open scoped Topology
noncomputable section

private def rectangle : Set ℂ := {w | |w.re|≤3 ∧ |w.im|≤theta}
private def inside : Set ℂ := {w | |w.re|<3 ∧ |w.im|<theta}

private theorem compact_rectangle : IsCompact rectangle := by
  apply (isCompact_closedBall 0 (3+theta : ℝ)).of_isClosed_subset
  · exact (isClosed_le Complex.continuous_re.abs continuous_const).inter
      (isClosed_le Complex.continuous_im.abs continuous_const)
  · intro w hw
    rw [mem_closedBall_zero_iff]
    exact (Complex.norm_le_abs_re_add_abs_im w).trans (add_le_add hw.1 hw.2)

private theorem horizontal {w : ℂ} (hw : w.im=theta) : R≤‖G w‖ := by
  apply le_trans _ (Complex.im_le_norm (G w))
  rw [G_im,hw]
  have hs : Real.sin theta=Real.sqrt 3/2 := Real.sin_pi_div_three
  rw [hs,R]
  nlinarith only [mul_nonneg (sub_nonneg.mpr (Real.one_le_cosh w.re)) (Real.sqrt_nonneg 3)]

private theorem vertical {w : ℂ} (hw : w.re=3) (hy : |w.im|≤theta) : R≤‖G w‖ := by
  apply le_trans _ (Complex.re_le_norm (G w))
  rw [G_re,hw]
  have hs : 7≤Real.sinh 3 := by
    have h := Real.sinh_three_mul 1
    rw [mul_one] at h
    have h1 := Real.self_le_sinh_iff.mpr (show (0:ℝ)≤1 by norm_num)
    have hp : (1:ℝ)≤(Real.sinh 1)^3 := one_le_pow₀ h1
    linarith
  have h := mul_le_mul_of_nonneg_left (cos_bound hy) (show 0≤Real.sinh 3 by linarith)
  nlinarith only [R_lt_two,hs,h]

private theorem nonboundary {w : ℂ} (hw : w∈rectangle) (hg : ‖G w‖<R) : w∈inside := by
  have hneg : ‖G (-w)‖<R := by simpa only [G_neg,norm_neg] using hg
  constructor
  · apply lt_of_le_of_ne hw.1
    intro he
    rcases abs_cases w.re with ⟨hp,_⟩ | ⟨hp,_⟩
    · exact (vertical (hp ▸ he) hw.2).not_gt hg
    · have hr : (-w).re=3 := hp.symm.trans he
      exact (vertical hr (by simpa using hw.2)).not_gt hneg
  · apply lt_of_le_of_ne hw.2
    intro he
    rcases abs_cases w.im with ⟨hp,_⟩ | ⟨hp,_⟩
    · exact (horizontal (hp ▸ he)).not_gt hg
    · have hi : (-w).im=theta := hp.symm.trans he
      exact (horizontal hi).not_gt hneg

private theorem rectangle_mem {w : ℂ} (hw : w∈inside) : rectangle ∈ 𝓝 w := by
  have ho : IsOpen inside := (isOpen_lt Complex.continuous_re.abs continuous_const).inter
    (isOpen_lt Complex.continuous_im.abs continuous_const)
  exact mem_of_superset (ho.mem_nhds hw) (fun _ h => ⟨h.1.le,h.2.le⟩)

theorem H_ne {w : ℂ} (hw : w∈strip) : H w ≠ 0 := by
  intro he
  have hp := positive_real_derivative hw
  simp [he] at hp

theorem disk_covered {z : ℂ} (hz : ‖z‖<R) : z∈G '' strip := by
  let D := ball (0:ℂ) R
  let S : Set D := Subtype.val ⁻¹' (G '' rectangle)
  let : PreconnectedSpace D := Subtype.preconnectedSpace isPreconnected_ball
  have hclosed : IsClosed S := (compact_rectangle.image G_continuous).isClosed.preimage continuous_subtype_val
  have hopen : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z ⟨w,hw,he⟩
    have hnorm : ‖G w‖<R := by rw [he]; exact mem_ball_zero_iff.mp z.property
    have hin := nonboundary hw hnorm
    have himage : G '' rectangle ∈ 𝓝 (G w) := by
      rw [← (G_strict w).map_nhds_eq (H_ne hin.2)]
      exact image_mem_map (rectangle_mem hin)
    rw [he] at himage
    exact continuous_subtype_val.continuousAt.preimage_mem_nhds himage
  have hzero : (0:ℂ)∈D := by simpa [D,mem_ball_zero_iff] using R_pos
  have nonempty : S.Nonempty := ⟨⟨0,hzero⟩,0,by
    change |(0:ℂ).re|≤3 ∧ |(0:ℂ).im|≤theta
    simp [theta_pos.le], by simp [G]⟩
  have hs := (show IsClopen S from ⟨hclosed,hopen⟩).eq_univ nonempty
  let x : D := ⟨z,by simpa [D,mem_ball_zero_iff] using hz⟩
  have hx : x∈S := hs ▸ Set.mem_univ _
  obtain ⟨w,hw,he⟩ := hx
  exact ⟨w,(nonboundary hw (by simpa only [he] using hz)).2,he⟩

@[expose] def W : ℂ → ℂ := Function.invFunOn G strip

theorem W_left {w : ℂ} (hw : w ∈ strip) : W (G w)=w :=
  G_injective.leftInvOn_invFunOn hw

theorem W_mem {z : ℂ} (hz : ‖z‖<R) : W z∈strip := Function.invFunOn_mem (disk_covered hz)
theorem W_right {z : ℂ} (hz : ‖z‖<R) : G (W z)=z := Function.invFunOn_eq (disk_covered hz)

theorem W_strict {z : ℂ} (hz : ‖z‖<R) : HasStrictDerivAt W (H (W z))⁻¹ z := by
  have h := (G_strict (W z)).to_local_left_inverse (H_ne (W_mem hz))
    (Filter.mem_of_superset (strip_open.mem_nhds (W_mem hz)) fun _ hw => W_left hw)
  rwa [W_right hz] at h

theorem W_neg {z : ℂ} (hz : ‖z‖<R) : W (-z)= -W z := by
  have h : -W z∈strip := by simpa [strip] using W_mem hz
  have ht := W_left h
  rwa [G_neg,W_right hz] at ht

theorem W_zero : W 0=0 := by
  have h : (0:ℂ)∈strip := by simpa [strip] using theta_pos
  simpa [G] using W_left h

end
end A331404
