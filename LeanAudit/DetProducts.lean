import DetRows
import DetSigns
namespace Ramsey
open OMA.S_oeis_a022344
open scoped goldenRatio
noncomputable section

theorem char_pair {F : ℤ → ℤ} (hF : IsFibSeq F) : fibChar F = (normQ (pair F 0)).natAbs := by
  change (F 1 ^ 2 - F 0 * F 2).natAbs = (F 1 ^ 2 - F 1 * F 0 - F 0 ^ 2).natAbs
  rw [show F 2 = F 1 + F 0 from hF 0]
  congr 1; ring

theorem char_row {F : ℤ → ℤ} (hF : IsFibSeq F) {r : ℕ} (h : AppearsInRow F r) :
    fibChar F = a022344 r := by rw [char_pair hF,norm_same (same_of_row hF h),base_norm]

def detSeq (F G : ℤ → ℤ) (j i : ℤ) : ℤ := F i*G (j+1)-F (i+1)*G j

theorem det_rec {F : ℤ → ℤ} (hF : IsFibSeq F) (G : ℤ → ℤ) (j : ℤ) : IsFibSeq (detSeq F G j) := by
  intro i
  have h₂ := hF i
  have h₃ := hF (i+1)
  unfold detSeq
  rw [show i+2+1=i+1+2 by omega,h₃,h₂]; ring

theorem det_step {F G : ℤ → ℤ} (hF : IsFibSeq F) (hG : IsFibSeq G) (j i : ℤ) :
    detSeq F G (j+1) (i+1) = -detSeq F G j i := by
  unfold detSeq
  change F (i+1) * G (j+2) - F (i+2)*G (j+1) = _
  rw [hF i,hG j]; ring

theorem det_char {F G : ℤ → ℤ} (hF : IsFibSeq F) (hG : IsFibSeq G) (j : ℤ) :
    fibChar (detSeq F G j) = fibChar F * fibChar G := by
  rw [char_pair (det_rec hF G j),char_pair hF,char_pair hG,
    norm_same (pair_same hG 0 j),← Int.natAbs_mul]
  congr 1
  simp only [normQ,pair,detSeq,zero_add]
  rw [show F (1+1) = F 1 + F 0 from hF 0]; ring

theorem row_positive (n : ℕ) : EventuallyPos (wythoffRow n) := by
  have hn : 0 < (basePair n).1 := by
    have hb := (gap_base n).1
    have hc : 0 ≤ (φ:ℝ)*(basePair n).2 := by
      unfold basePair; dsimp; positivity
    unfold gap at hb
    have hh : (0:ℝ) < (basePair n).1 := by linarith [phi_bounds.1]
    exact_mod_cast hh
  have h₁ : 0 < wythoffRow n 1 := by
    change 0 < (pair (wythoffRow n) 0).1; rwa [row_pair]
  have h₀ : 0 ≤ wythoffRow n 0 := by change 0 ≤ (n:ℤ); positivity
  exact pos_from_pair (row_rec n) 1 h₁ (by
    change 0 < wythoffRow n 2; rw [show wythoffRow n 2 = _ from row_rec n 0]; omega)

theorem positive_of_row {F : ℤ → ℤ} {n : ℕ} (h : AppearsInRow F n) : EventuallyPos F := by
  obtain ⟨a,ha⟩ := h
  obtain ⟨b,hb⟩ := row_positive n
  refine ⟨b+a,fun t ht => ?_⟩
  have hh := ha (t-a)
  rw [show t-a+a=t by omega] at hh
  rw [hh]; apply hb; omega

theorem signed_transport {F G : ℤ → ℤ} {r : ℕ} {d : ℤ} (e : ∀ i, G (i+d) = -F i)
    (h : AppearsInRow F r ∨ AppearsInRow (fun i => -F i) r) :
    AppearsInRow G r ∨ AppearsInRow (fun i => -G i) r := by
  rcases h with ⟨s,hs⟩|⟨s,hs⟩
  · right; refine ⟨s+d,fun i => ?_⟩
    rw [← add_assoc,e,neg_neg,hs]
  · left; refine ⟨s+d,fun i => ?_⟩
    rw [← add_assoc,e]; exact hs i

theorem all_signed {F G : ℤ → ℤ} (hF : IsFibSeq F) (hG : IsFibSeq G) (j₀ : ℤ) (r : ℕ)
    (h : AppearsInRow (detSeq F G j₀) r) (j : ℤ) :
    AppearsInRow (detSeq F G j) r ∨ AppearsInRow (fun i => -detSeq F G j i) r := by
  induction j using Int.inductionOn' (b := j₀) with
  | H0 => exact Or.inl h
  | Hs j _ ih => exact signed_transport (det_step hF hG j) ih
  | Hp j _ ih =>
    apply signed_transport (d := -1) _ ih
    intro i
    have hh := det_step hF hG (j-1) (i-1)
    rw [show j-1+1=j by omega,show i-1+1=i by omega] at hh
    change detSeq F G (j-1) (i-1) = -detSeq F G j i
    omega

end
end Ramsey
