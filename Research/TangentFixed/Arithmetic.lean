module
public import Geometry
@[expose] public section
namespace TangentFixed
open Real
def S : ℤ := 10^20
def A : ℤ := 314159265358979323846
def B : ℤ := 314159265358979323847

def Box (l h p q : ℤ) : Prop :=
  2*l ≤ p ∧ p ≤ 2*h ∧ 0 < q ∧ q ≤ h ∧ p % 2=0 ∧ q % 2=1 ∧
  2*S < (B*q-S*p)*(h+2) ∧ (A*q-S*p)*(l-1) < 2*S
instance (l h p q : ℤ) : Decidable (Box l h p q) := by unfold Box; infer_instance

theorem box_of_pole {n : ℕ} {j l h : ℤ} (hn : 2 ≤ n) (hj : 0 ≤ j)
    (hl : 2 ≤ l) (hln : l ≤ n) (hnh : (n:ℤ) ≤ h)
    (hlo : 1/((n:ℝ)+2) < (2*(j:ℝ)+1)*π/2-n)
    (hhi : (2*(j:ℝ)+1)*π/2-n < 1/((n:ℝ)-1)) : Box l h (2*n) (2*j+1) := by
  let q : ℤ := 2*j+1
  have hq : 0 < q := by dsimp [q]; omega
  have hqR : (0:ℝ) < q := by exact_mod_cast hq
  have hnR : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hlR : (2:ℝ) ≤ l := by exact_mod_cast hl
  have hlnR : (l:ℝ) ≤ n := by exact_mod_cast hln
  have hnhR : (n:ℝ) ≤ h := by exact_mod_cast hnh
  have hn1 : (0:ℝ) < n-1 := by linarith
  have hn2 : (0:ℝ) < n+2 := by linarith
  have eq : (q:ℝ)=2*(j:ℝ)+1 := by simp [q]
  rw [←eq] at hlo hhi
  have hd : (0:ℝ) < (q:ℝ)*π/2-n := (by positivity : (0:ℝ) < 1/((n:ℝ)+2)).trans hlo
  have hsmall : (q:ℝ)*π/2-n < 1 := hhi.trans_le ((div_le_one hn1).mpr (by linarith))
  have hqleR : (q:ℝ) ≤ n := by
    by_contra! h
    have h' : (n:ℤ) < q := by exact_mod_cast h
    have hz : (n:ℤ)+1 ≤ q := by omega
    have hr : (n:ℝ)+1 ≤ q := by exact_mod_cast hz
    nlinarith [mul_pos hqR (sub_pos.mpr pi_gt_three)]
  have hqle : q ≤ (n:ℤ) := by exact_mod_cast hqleR
  have loPi : (A:ℝ) < (S:ℝ)*π := by
    norm_num [A,S]; linarith [pi_gt_d20]
  have hiPi : (S:ℝ)*π < (B:ℝ) := by
    norm_num [B,S]; linarith [pi_lt_d20]
  have hS : (0:ℝ) < (S:ℝ) := by norm_num [S]
  have lo' := (div_lt_iff₀ hn2).mp hlo
  have hi' := (lt_div_iff₀ hn1).mp hhi
  have hloB : 2*(S:ℝ) < ((B:ℝ)*(q:ℝ)-(S:ℝ)*(2*n))*((h:ℝ)+2) := by
    have step := mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right hiPi hqR) hn2
    have step' := mul_nonneg (le_of_lt (show 0 < (B:ℝ)*q-(S:ℝ)*(2*n) by
      nlinarith [mul_pos hS hd,mul_lt_mul_of_pos_right hiPi hqR])) (sub_nonneg.mpr hnhR)
    nlinarith [mul_lt_mul_of_pos_left lo' hS]
  have hhiA : ((A:ℝ)*(q:ℝ)-(S:ℝ)*(2*n))*((l:ℝ)-1) < 2*(S:ℝ) := by
    have hl1 : (0:ℝ) < l-1 := by linarith
    have step := mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right loPi hqR) hl1
    have step' := mul_nonneg (le_of_lt (mul_pos hS hd)) (sub_nonneg.mpr hlnR)
    nlinarith [mul_lt_mul_of_pos_left hi' hS]
  change Box l h (2*n) q
  refine ⟨by omega,by omega,hq,by omega,by omega,by dsimp [q]; omega,?_,?_⟩
  · exact_mod_cast hloB
  · exact_mod_cast hhiA

noncomputable def clears (l h u v w f sign loA hiA loB hiB : ℤ) : Bool :=
  decide (∀ a ∈ Finset.Icc loA hiA, ∀ b ∈ Finset.Icc loB hiB,
    ¬ Box l h (sign*(w*b-u*a)) (sign*(f*b-v*a)))

theorem clear {l h p q u v w f sign loA hiA loB hiB : ℤ}
    (hc : clears l h u v w f sign loA hiA loB hiB = true)
    (hab : loA ≤ w*q-f*p ∧ w*q-f*p ≤ hiA)
    (hbb : loB ≤ u*q-v*p ∧ u*q-v*p ≤ hiB)
    (hp : sign*(w*(u*q-v*p)-u*(w*q-f*p))=p)
    (hq : sign*(f*(u*q-v*p)-v*(w*q-f*p))=q) : ¬ Box l h p q := by
  simp only [clears,decide_eq_true_eq] at hc
  simpa only [hp,hq] using hc _ (Finset.mem_Icc.mpr hab) _ (Finset.mem_Icc.mpr hbb)
end TangentFixed
