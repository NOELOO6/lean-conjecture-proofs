import Threshold
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

open Finset Nat Real OMA.S_oeis_a192820
namespace NoeDyadic
noncomputable section

def LowCount := ∀ y : ℕ, 1048576 ≤ y → (464/1000:ℝ)*y ≤ (halfCount y:ℝ)*Real.log y
def HighCount := ∀ y : ℕ, 1048576 ≤ y → (halfCount y:ℝ)*Real.log ((y:ℝ)/2) ≤ (533/1000:ℝ)*y
def HighHalf := ∀ x : ℕ, 2097152 ≤ x →
  (halfCount (x/2):ℝ)*Real.log ((x:ℝ)/4) ≤ (533/1000:ℝ)*((x:ℝ)/2)
def PiBase := ∀ x : ℕ, 1048576 ≤ x → x < 2097152 → x.primeCounting*(21*694) ≤ 1180*x

theorem log_ratio {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) (logx : 1 ≤ Real.log x) :
    x*Real.log y ≤ y*Real.log x := by
  have hy : 0<y := hx.trans_le hxy
  have h := Real.log_le_sub_one_of_pos (div_pos hy hx)
  rw [Real.log_div hy.ne' hx.ne'] at h
  have z := mul_le_mul_of_nonneg_right h hx.le
  simp only [sub_mul,div_mul_cancel₀ _ hx.ne',one_mul] at z
  nlinarith only [z,mul_nonneg (sub_nonneg.mpr hxy) (sub_nonneg.mpr logx)]

theorem move_upper {a C x y : ℝ} (hx : 0<x) (hxy : x≤y) (hl : 1≤Real.log x)
    (ha : 0≤a) (h : a*Real.log x ≤ C*x) : a*Real.log y ≤ C*y := by
  have hy := hx.trans_le hxy
  have h1 := mul_le_mul_of_nonneg_left (log_ratio hx hxy hl) ha
  have h2 := mul_le_mul_of_nonneg_left h hy.le
  apply (le_of_mul_le_mul_left (a:=x) _ hx)
  nlinarith only [h1,h2]

theorem move_lower {a C x y : ℝ} (hx : 0<x) (hxy : x≤y) (hl : 1≤Real.log x)
    (ha : 0≤a) (h : C*y ≤ a*Real.log y) : C*x ≤ a*Real.log x := by
  have hy := hx.trans_le hxy
  have h1 := mul_le_mul_of_nonneg_left (log_ratio hx hxy hl) ha
  have h2 := mul_le_mul_of_nonneg_left h hx.le
  apply (le_of_mul_le_mul_left (a:=y) _ hy)
  nlinarith only [h1,h2]

theorem big_log {x : ℝ} (hx : 1048576≤x) (l2 : (69/100:ℝ)≤Real.log 2) : 1≤Real.log x := by
  have h := Real.log_le_log (show (0:ℝ)<(2:ℝ)^20 by positivity)
    (show (2:ℝ)^20≤x by norm_num; exact hx)
  rw [Real.log_pow] at h; norm_num at h; linarith

theorem pi_upper (hb : PiBase) (high : HighCount)
    (l2 : (69/100:ℝ)≤Real.log 2) (u2 : Real.log 2 ≤ 694/1000) :
    ∀ x : ℕ, 1048576 ≤ x → (x.primeCounting:ℝ)*Real.log x ≤ (118/100:ℝ)*x := by
  intro x; induction x using Nat.strong_induction_on with
  | h x ih =>
    intro hx
    by_cases small : x < 2097152
    · have h := hb x hx small
      have h' : (x.primeCounting:ℝ)*(21*694) ≤ 1180*x := by exact_mod_cast h
      have upper := Real.log_le_log (show (0:ℝ)<x by exact_mod_cast (show 0<x by omega))
        (show (x:ℝ)≤(2:ℝ)^21 by norm_num; exact_mod_cast (show x≤2097152 by omega))
      rw [Real.log_pow] at upper; norm_num at upper
      have mul := mul_le_mul_of_nonneg_left (by linarith only [upper,u2] :
        Real.log (x:ℝ) ≤ 21*(694/1000:ℝ)) (Nat.cast_nonneg (α:=ℝ) x.primeCounting)
      linarith
    · let k := x/2
      have hk : 1048576 ≤ k := by dsimp [k]; omega
      have hpos : (0:ℝ)<k := by exact_mod_cast (show 0<k by omega)
      have half : (k:ℝ)≤(x:ℝ)/2 := by
        have h : 2*k ≤ x := by dsimp [k]; omega
        have h' : (2:ℝ)*k ≤ x := by exact_mod_cast h
        linarith
      have ihk := ih k (by dsimp [k]; omega) hk
      have p := move_upper (a:=(k.primeCounting:ℝ)) hpos half
        (big_log (by exact_mod_cast hk) l2) (Nat.cast_nonneg _) ihk
      have d := high x hx
      have e : (x.primeCounting:ℝ) = (halfCount x:ℝ)+(k.primeCounting:ℝ) := by
        exact_mod_cast (Nat.sub_add_cancel (Nat.monotone_primeCounting (Nat.div_le_self x 2))).symm
      have lg := Real.log_le_log (show (0:ℝ)<(2:ℝ)^21 by positivity)
        (show (2:ℝ)^21≤x by norm_num; exact_mod_cast (show 2097152≤x by omega))
      rw [Real.log_pow] at lg; norm_num at lg
      have hd : (20/21:ℝ)*Real.log x ≤ Real.log ((x:ℝ)/2) := by
        rw [Real.log_div (by positivity) (by norm_num)]; linarith
      have multip := mul_le_mul_of_nonneg_left hd (Nat.cast_nonneg (α:=ℝ) x.primeCounting)
      have add : (x.primeCounting:ℝ)*Real.log ((x:ℝ)/2) ≤ (533/1000:ℝ)*x+(118/100:ℝ)*((x:ℝ)/2) := by
        rw [e,add_mul]; exact add_le_add d p
      linarith only [multip,add,Nat.cast_nonneg (α:=ℝ) x]

theorem large_windows (low : LowCount) (high : HighHalf)
    (pc : ∀ x : ℕ, 1048576 ≤ x → (x.primeCounting:ℝ)*Real.log x ≤ (118/100:ℝ)*x)
    (l2 : (69/100:ℝ)≤Real.log 2) {x : ℕ} (hx : 4194304≤x) :
    ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x≤y → halfCount z+x.primeCounting/7≤halfCount y := by
  refine ⟨x/2,le_rfl,?_⟩; intro y hy
  have h1 := low y (by omega)
  have h2 := high x (by omega)
  have hpc := pc x (by omega)
  have hxR : (0:ℝ)<x := by exact_mod_cast (show 0<x by omega)
  have hlog := big_log (x:=(x:ℝ)) (by exact_mod_cast (show 1048576≤x by omega)) l2
  have supply := move_lower hxR (show (x:ℝ)≤y by exact_mod_cast hy) hlog
    (Nat.cast_nonneg (α:=ℝ) (halfCount y)) h1
  have lg := Real.log_le_log (show (0:ℝ)<(2:ℝ)^22 by positivity)
    (show (2:ℝ)^22≤x by norm_num; exact_mod_cast hx)
  rw [Real.log_pow] at lg; norm_num at lg
  have hl : (20/22:ℝ)*Real.log x ≤ Real.log ((x:ℝ)/4) := by
    rw [Real.log_div hxR.ne' (by norm_num),show (4:ℝ)=2^2 by norm_num,Real.log_pow]
    norm_num; linarith
  have m := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg (α:=ℝ) (halfCount (x/2)))
  have r : ((7:ℝ)*(halfCount (x/2)) + x.primeCounting)*Real.log x ≤
      (7:ℝ)*halfCount y*Real.log x := by
    linarith only [hpc,h2,m,supply,Nat.cast_nonneg (α:=ℝ) x]
  have rr := le_of_mul_le_mul_right r (by linarith : 0 < Real.log x)
  have n : 7*halfCount (x/2)+x.primeCounting ≤ 7*halfCount y := by exact_mod_cast rr
  omega

theorem tail_supply (low : LowCount) (l2 : (69/100:ℝ) ≤ Real.log 2)
    (u2 : Real.log 2 ≤ 694/1000) {y : ℕ} (hy : 4194304 ≤ y) : 127466 ≤ halfCount y := by
  have A := low y (by omega)
  have B := move_lower (x:=(4194304:ℝ)) (by norm_num) (by exact_mod_cast hy)
    (big_log (by norm_num) l2) (Nat.cast_nonneg (α:=ℝ) (halfCount y)) A
  rw [show (4194304:ℝ)=2^22 by norm_num,Real.log_pow] at B; norm_num at B
  by_contra! h
  have hn : (halfCount y:ℝ) ≤ 127465 := by exact_mod_cast (show halfCount y≤127465 by omega)
  have ub := mul_le_mul_of_nonneg_left u2 (Nat.cast_nonneg (α:=ℝ) (halfCount y))
  linarith
end
end NoeDyadic
