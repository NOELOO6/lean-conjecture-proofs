import RowGeometry
namespace Conjectures.WythoffProduct
open OMA.S_oeis_a357097
open scoped goldenRatio
noncomputable section

/-- Move backwards until the pair is in columns one and zero of its row. -/
theorem normalize (j k : ℕ) (hn : 0 < j+k) (hl : -1 ≤ (j:ℝ)-φ*k) (hu : (j:ℝ)-φ*k ≤ φ) :
    ∃ r d : ℕ, (step^[d]) (basePair r) = ((j:ℤ),(k:ℤ)) := by
  by_cases hb : φ-1 < (j:ℝ)-φ*k
  · refine ⟨k,0,Prod.ext ?_ rfl⟩
    change ⌊((k:ℝ)+1)*φ⌋=(j:ℤ)
    apply Int.floor_eq_iff.mpr
    push_cast
    constructor <;> linarith
  · have hk : 0<k := by
      by_contra! ht
      have he : k=0 := by omega
      subst k
      simp only [Nat.cast_zero,mul_zero,sub_zero] at hb
      have hj : (1:ℝ) ≤ j := by exact_mod_cast (by omega : 1≤j)
      linarith [phi_bounds.2]
    have hkj : k ≤ j := by
      by_contra! h
      have hj : (j:ℝ)+1 ≤ k := by exact_mod_cast (by omega : j+1 ≤ k)
      have ht := mul_pos (show 0<φ-1 by linarith [phi_bounds.1]) (show 0<(k:ℝ) by exact_mod_cast hk)
      nlinarith
    have he : ((j-k : ℕ):ℝ) = (j:ℝ)-k := Nat.cast_sub hkj
    have hg : (k:ℝ)-φ*(j-k) = -φ*((j:ℝ)-φ*k) := by
      nlinarith only [congrArg (· * (k:ℝ)) phi_eq]
    have h₁ := mul_le_mul_of_nonpos_left (le_of_not_gt hb) (show -φ ≤ 0 by linarith [phi_bounds.1])
    have h₂ := mul_le_mul_of_nonpos_left hl (show -φ ≤ 0 by linarith [phi_bounds.1])
    obtain ⟨r,d,h⟩ := normalize k (j-k) (by omega) (by rw [he,hg]; nlinarith [phi_eq])
      (by rw [he,hg]; linarith)
    refine ⟨r,d+1,?_⟩
    rw [Function.iterate_succ_apply',h]
    simp only [step,Nat.cast_sub hkj]
    congr 1
    omega
termination_by j+k
decreasing_by omega

theorem row_exists_of_gap (j k : ℕ) (hk : 0<k)
    (hl : φ-2 < (j:ℝ)-φ*k) (hu : (j:ℝ)-φ*k < φ-1) :
    ∃ r d : ℕ, (step^[d+2]) (basePair r) = ((j:ℤ),(k:ℤ)) := by
  obtain ⟨r,d,h⟩ := normalize j k (by omega) (by linarith [phi_bounds.1]) (by linarith)
  have hg : gap ((j:ℤ),(k:ℤ)) = (j:ℝ)-φ*k := by simp [gap]
  have h₀ := (gap_base r).1
  match d with
  | 0 =>
    change basePair r = _ at h
    rw [h,hg] at h₀
    linarith
  | 1 =>
    change step (basePair r) = _ at h
    have he := gap_step (basePair r)
    rw [h,hg] at he
    have hlt := mul_lt_mul_of_neg_left h₀ (show 1-φ<0 by linarith [phi_bounds.1])
    nlinarith [phi_eq]
  | d+2 => exact ⟨r,d,h⟩

/-- Strip width one selects at most one integer first coordinate above a
fixed second coordinate whenever one pair is strictly inside the strip. -/
theorem pair_unique {p q : ℤ × ℤ} (hs : p.2=q.2)
    (hp : φ-2 < gap p ∧ gap p < φ-1)
    (hq : φ-2 ≤ gap q ∧ gap q ≤ φ-1) : p=q := by
  apply Prod.ext _ hs
  rcases lt_trichotomy p.1 q.1 with h|h|h
  · have h' : (p.1:ℝ)+1 ≤ q.1 := by exact_mod_cast (by omega : p.1+1≤q.1)
    simp only [gap,hs] at hp hq; linarith
  · exact h
  · have h' : (q.1:ℝ)+1 ≤ p.1 := by exact_mod_cast (by omega : q.1+1≤p.1)
    simp only [gap,hs] at hp hq; linarith
end
end Conjectures.WythoffProduct
