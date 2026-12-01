import Weights
import FactorialLog

open Finset Real ArithmeticFunction ProgressionEstimate
namespace NoeDyadic
noncomputable section

def form (ws : List Term) (X : ℕ) : ℝ :=
  (ws.map fun w => (w.weight:ℝ)*factLog (X/w.scale)).sum

def WellScaled (w : Term) := 0 < w.scale ∧ w.scale ≤ 1048576 ∧
  2^w.exponent ≤ w.scale^2048 ∧ w.scale^2048 ≤ 2^(w.exponent+1)

theorem score_bound (w : Term) (hw : WellScaled w) :
    (w.score:ℝ)*Real.log 2 ≤ 2048*(-(w.index:ℝ)*Real.log w.scale) := by
  obtain ⟨hp,_,hl,hu⟩ := hw
  have pos : (0:ℝ)<w.scale := by exact_mod_cast hp
  have l := Real.log_le_log (show (0:ℝ)<2^w.exponent by positivity)
    (show (2:ℝ)^w.exponent ≤ (w.scale:ℝ)^2048 by exact_mod_cast hl)
  have u := Real.log_le_log (show (0:ℝ)<(w.scale:ℝ)^2048 by positivity)
    (show (w.scale:ℝ)^2048 ≤ (2:ℝ)^(w.exponent+1) by exact_mod_cast hu)
  rw [Real.log_pow,Real.log_pow] at l u
  by_cases h : 0 < w.index
  · have h' : (0:ℝ) ≤ w.index := by exact_mod_cast h.le
    simp only [Term.score,if_pos h,Int.cast_mul,Int.cast_neg,Int.cast_add,Int.cast_natCast,Int.cast_one]
    push_cast at l u; nlinarith only [mul_le_mul_of_nonneg_left u h']
  · have h' : (0:ℝ) ≤ -(w.index:ℝ) := by exact_mod_cast (show 0 ≤ -w.index by omega)
    simp only [Term.score,if_neg h,add_zero,Int.cast_mul,Int.cast_neg,Int.cast_natCast]
    push_cast at l; nlinarith only [mul_le_mul_of_nonneg_left l h']

theorem log_cost {X : ℝ} (hX : 1048576 ≤ X) :
    1+Real.log (X+1) ≤ 16*(X/1048576) := by
  have hx : 0<X := by linarith
  have h := Real.log_le_log (show 0<X+1 by linarith) (show X+1≤2*X by linarith)
  have eq : 2*X=(2:ℝ)^21*(X/1048576) := by ring
  rw [eq,Real.log_mul (by positivity) (by positivity),Real.log_pow] at h
  norm_num at h
  have ht := Real.log_le_sub_one_of_pos (show 0<X/1048576 by positivity)
  have h2 : Real.log 2 ≤ 7/10 := by
    have hn : (2:ℝ) ≤ (1007/1000:ℝ)^100 := by norm_num
    have hh := Real.log_le_log (by norm_num : (0:ℝ)<2) hn
    rw [Real.log_pow] at hh
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<1007/1000)]
  linarith only [h,ht,h2,hX]

theorem term_lower (w : Term) (hw : WellScaled w) {X : ℕ} (hX : 1048576≤X) :
    (w.index:ℝ)*H X + (X:ℝ)/2048*((w.score:ℝ)*Real.log 2) -
      (|w.weight|:ℤ)*(16*((X:ℝ)/1048576)) ≤ (w.weight:ℝ)*factLog (X/w.scale) := by
  have hx : (0:ℝ)<X := by exact_mod_cast (show 0<X by omega)
  have hxr : (1048576:ℝ) ≤ X := by exact_mod_cast hX
  have hi : (0:ℝ)<w.scale := by exact_mod_cast hw.1
  have one : (1:ℝ)≤w.scale := by exact_mod_cast hw.1
  have xmax : (w.scale:ℝ) ≤ X := by exact_mod_cast hw.2.1.trans hX
  have ht : (1:ℝ) ≤ X/w.scale := (one_le_div hi).2 xmax
  have he := factLog_error ht
  rw [Nat.floor_div_natCast,Nat.floor_natCast] at he
  have logr := Real.log_le_log (show 0<(X:ℝ)/w.scale+1 by positivity)
    (show (X:ℝ)/w.scale+1 ≤ X+1 by linarith only [div_le_self hx.le one])
  have e := he.trans ((add_le_add_right logr 1).trans (log_cost hxr))
  have ev := mul_le_mul_of_nonneg_left e (abs_nonneg (w.weight:ℝ))
  rw [← abs_mul,mul_sub] at ev
  have hlo := (abs_le.mp ev).1
  have algebra : (w.weight:ℝ)*H ((X:ℝ)/w.scale) =
      (w.index:ℝ)*H X+(X:ℝ)*(-(w.index:ℝ)*Real.log w.scale) := by
    simp only [Term.weight,Int.cast_mul,Int.cast_natCast,H,Real.log_div hx.ne' hi.ne']
    field_simp; ring
  have hl := mul_le_mul_of_nonneg_left (score_bound w hw) hx.le
  rw [algebra] at hlo; push_cast
  linarith only [hlo,hl]

theorem form_lower (ws : List Term) (hw : ∀ w ∈ ws, WellScaled w) {X : ℕ} (hX : 1048576≤X) :
    (((ws.map Term.index).sum:ℤ):ℝ)*H X + ((X:ℝ)/2048)*(((ws.map Term.score).sum:ℤ)*Real.log 2) -
       (((ws.map fun w => |w.weight|).sum:ℤ):ℝ)*(16*((X:ℝ)/1048576)) ≤ form ws X := by
  induction ws with
  | nil => simp [form]
  | cons w t ih =>
    have h := term_lower w (hw w (by simp)) hX
    have r := ih (fun v hv => hw v (by simp [hv]))
    simp only [form,List.map_cons,List.sum_cons,Int.cast_add] at *
    linarith only [h,r]

theorem expanded (ws : List Term) (X : ℕ) :
    form ws X = ∑ d ∈ Ioc 0 X, vonMangoldt d * (kernel ws (X/d):ℝ) := by
  induction ws with
  | nil => simp [form,kernel]
  | cons w t ih =>
    have c := convolution (N:=X/w.scale) (X:=X) (Nat.div_le_self _ _)
    change (w.weight:ℝ)*factLog (X/w.scale)+form t X = _
    rw [c,ih,mul_sum]
    simp only [kernel,List.map_cons,List.sum_cons,Int.cast_add,mul_add,sum_add_distrib]
    apply congrArg₂ (·+·) _ rfl
    apply sum_congr rfl; intro d _
    have eq : X/w.scale/d = X/d/w.scale := by simp [Nat.div_div_eq_div_mul,Nat.mul_comm]
    simp only [eq,Int.cast_mul,Int.cast_natCast]; ring
end
end NoeDyadic
