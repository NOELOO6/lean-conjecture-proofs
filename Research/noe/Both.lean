import UpperForm
import Mathlib.Data.Rat.Cast.Order
import LowerData
import UpperData
open Finset Real ArithmeticFunction
namespace NoeDyadic
noncomputable section
namespace Lower

theorem mass_lower (loglo : (6931471803/10000000000:ℝ) ≤ Real.log 2)
    (loghi : Real.log 2 ≤ (6931471808/10000000000:ℝ))
    (cert : ∀ r, kernel ws r ≤ wanted (100000000) r + budget gs r)
    {X : ℕ} (hX : 1048576 ≤ X)
    (gates : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i)) :
    (464/1000:ℝ)*X+(21/5)*√(X:ℝ) ≤ mass X := by
  have hw (v : Term) (hv : v∈ws) : WellScaled v := by
    unfold WellScaled
    exact of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)
  have hg (g : Gate) (hv : g∈gs) : 0<g.1 := (of_decide_eq_true (List.all_eq_true.mp gate_spec g hv)).1
  have lo := form_lower ws hw hX
  rw [density_zero,score_eq,Int.cast_zero,zero_mul,zero_add] at lo
  have hi := form_upper gates ws gs (100000000) hg cert
  have hnn : (0:ℝ) ≤ X := Nat.cast_nonneg _
  have logval : (48355129:ℝ) ≤ ((142871973380:ℝ)/2048)*Real.log 2 := by linarith only [loglo]
  have mant := mul_le_mul_of_nonneg_left logval hnn
  have absw : (((ws.map fun v => |v.weight|).sum:ℤ):ℝ) ≤ 15003323517 := by exact_mod_cast weight_sum
  have err := mul_le_mul_of_nonneg_right absw (show 0≤16*((X:ℝ)/1048576) by positivity)
  have gasto : (7/5:ℝ)*(cost gs:ℝ) ≤ 1255710 := by
    simpa only [Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat] using ((Rat.cast_le (K:=ℝ)).2 (show (7/5:ℚ)*cost gs ≤ 1255710 from cost_bound))
  have spent := mul_le_mul_of_nonneg_left gasto hnn
  have hs : (1024:ℝ) ≤ √(X:ℝ) := (Real.le_sqrt (by norm_num) hnn).2 (by norm_num; exact_mod_cast hX)
  have sq := Real.sq_sqrt hnn
  have root := mul_le_mul_of_nonneg_right hs (Real.sqrt_nonneg (X:ℝ))
  norm_num only [Int.cast_ofNat,Int.cast_neg] at lo hi
  nlinarith only [lo,hi,mant,err,spent,root,sq,hnn]
end Lower
namespace Upper

theorem mass_upper (loglo : (6931471803/10000000000:ℝ) ≤ Real.log 2)
    (loghi : Real.log 2 ≤ (6931471808/10000000000:ℝ))
    (cert : ∀ r, kernel ws r ≤ wanted (-100000000) r + budget gs r)
    {X : ℕ} (hX : 1048576 ≤ X)
    (gates : ∀ i : ℕ, 0 < i → (∑ d ∈ Ioc 0 (X/i), vonMangoldt d) ≤ (7/5)*((X:ℝ)/i)) :
    mass X ≤ (533/1000:ℝ)*X := by
  have hw (v : Term) (hv : v∈ws) : WellScaled v := by
    unfold WellScaled
    exact of_decide_eq_true (List.all_eq_true.mp weight_spec v hv)
  have hg (g : Gate) (hv : g∈gs) : 0<g.1 := (of_decide_eq_true (List.all_eq_true.mp gate_spec g hv)).1
  have lo := form_lower ws hw hX
  rw [density_zero,score_eq,Int.cast_zero,zero_mul,zero_add] at lo
  have hi := form_upper gates ws gs (-100000000) hg cert
  have hnn : (0:ℝ) ≤ X := Nat.cast_nonneg _
  have logval : (-51732353:ℝ) ≤ ((-152850448731:ℝ)/2048)*Real.log 2 := by linarith only [loghi]
  have mant := mul_le_mul_of_nonneg_left logval hnn
  have absw : (((ws.map fun v => |v.weight|).sum:ℤ):ℝ) ≤ 15787277038 := by exact_mod_cast weight_sum
  have err := mul_le_mul_of_nonneg_right absw (show 0≤16*((X:ℝ)/1048576) by positivity)
  have gasto : (7/5:ℝ)*(cost gs:ℝ) ≤ 1229428 := by
    simpa only [Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat] using ((Rat.cast_le (K:=ℝ)).2 (show (7/5:ℚ)*cost gs ≤ 1229428 from cost_bound))
  have spent := mul_le_mul_of_nonneg_left gasto hnn
  norm_num only [Int.cast_ofNat,Int.cast_neg,Int.cast_negSucc] at lo hi
  linarith only [lo,hi,mant,err,spent,hnn]
end Upper
end
end NoeDyadic
