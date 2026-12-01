import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Rat.BigOperators
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.NumberTheory.Chebyshev


open Finset Real
namespace ProgressionEstimate
noncomputable section

def H (x : ℝ) : ℝ := x * Real.log x - x

theorem H_increment {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) :
    (y - x) * Real.log x ≤ H y - H x ∧ H y - H x ≤ (y - x) * Real.log y := by
  have hy : 0 < y := hx.trans_le hxy
  have h₁ := Real.log_le_sub_one_of_pos (div_pos hx hy)
  have h₂ := Real.log_le_sub_one_of_pos (div_pos hy hx)
  rw [Real.log_div hx.ne' hy.ne'] at h₁
  rw [Real.log_div hy.ne' hx.ne'] at h₂
  have h₃ := mul_le_mul_of_nonneg_right h₁ hy.le
  have h₄ := mul_le_mul_of_nonneg_right h₂ hx.le
  field_simp [hx.ne', hy.ne'] at h₃ h₄
  dsimp [H]
  constructor <;> nlinarith

def logAP (q r k : ℕ) : ℝ := ∑ j ∈ range k, Real.log (r + q*j : ℕ)

theorem logAP_bracket (q r k : ℕ) (hq : 0 < q) (hr : 0 < r) :
    let E : ℝ := (r:ℝ) + q*k
    H E - H r - (q:ℝ) * (Real.log E - Real.log r) ≤ q * logAP q r k ∧
    q * logAP q r k ≤ H E - H r := by
  induction k with
  | zero => simp [logAP]
  | succ k ih =>
    let x : ℝ := (r:ℝ) + q*k
    have hx : 0 < x := by dsimp [x]; positivity
    have hq' : 0 ≤ (q:ℝ) := by positivity
    have hi := H_increment hx (show x ≤ x + q by linarith)
    change H x - H r - (q:ℝ)*(Real.log x - Real.log r) ≤ _ ∧ _ ≤ H x - H r at ih
    have hs : logAP q r (k+1) = logAP q r k + Real.log x := by
      simp [logAP, sum_range_succ, x]
    dsimp only
    rw [hs, Nat.cast_succ, mul_add, mul_one, ← add_assoc]
    change _ ≤ (q:ℝ)*(_ + Real.log x) ∧ (q:ℝ)*(_ + Real.log x) ≤ _
    change (x+q-x)*Real.log x ≤ _ ∧ _ ≤ (x+q-x)*Real.log (x+q) at hi
    have hxe : (r:ℝ)+q*k+q = x+q := rfl
    rw [hxe]
    constructor <;> nlinarith [hi.1, hi.2, ih.1, ih.2]
end
end ProgressionEstimate

open Finset Real
namespace ProgressionEstimate
noncomputable section

/-- Number of terms in the class represented by s in 1,...,60 at most N. -/
def count (N s : ℕ) : ℕ := (N + 60 - s) / 60

theorem count_endpoint {N s : ℕ} (hs : 1 ≤ s) (hu : s ≤ 60) :
    N < s + 60 * count N s ∧ s + 60 * count N s ≤ N + 60 := by
  dsimp [count]
  omega

theorem log_le_two_sqrt {y : ℝ} (hy : 0 ≤ y) : Real.log y ≤ 2 * √y := by
  have hh := Real.log_sqrt hy
  by_cases hz : y = 0
  · simp [hz]
  have h := Real.log_le_sub_one_of_pos (Real.sqrt_pos.2 (lt_of_le_of_ne hy (Ne.symm hz)))
  linarith

/-- Uniform error in the logarithmic product of a single residue class. -/
theorem progression_error {X t : ℝ} {N s : ℕ} (hX : 10000 ≤ X)
    (ht : 1 ≤ t) (htX : t ≤ X) (hN₁ : (N:ℝ) ≤ t) (hN₂ : t < (N:ℝ)+1)
    (hs : 1 ≤ s) (hu : s ≤ 60) :
    |logAP 60 s (count N s) - H t / 60| ≤ 9 * √X := by
  let k := count N s
  let E : ℝ := s + 60*(k:ℝ)
  have he := count_endpoint (N:=N) hs hu
  have het : t ≤ E := by
    have hh : (N:ℝ)+1 ≤ E := by
      dsimp [E, k]; exact_mod_cast (Nat.succ_le_of_lt he.1)
    linarith
  have he' : E ≤ (N:ℝ) + 60 := by
    dsimp [E, k]; exact_mod_cast he.2
  have heX : E ≤ 4*X := by linarith
  have hX0 : 0 ≤ X := by linarith
  have hE0 : 0 < E := by linarith
  have hspos : 0 < (s:ℝ) := by exact_mod_cast (show 0<s by omega)
  have hs60 : (s:ℝ) ≤ 60 := by exact_mod_cast hu
  have hs1 : (1:ℝ) ≤ s := by exact_mod_cast hs
  have hslog := Real.log_nonneg hs1
  have hel := Real.log_nonneg (ht.trans het)
  have hlog : Real.log E ≤ 4 * √X := by
    have hm := Real.sqrt_le_sqrt heX
    rw [Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 4), Real.sqrt_eq_iff_eq_sq (by norm_num) (by norm_num) |>.mpr (by norm_num : (4:ℝ)=2^2)] at hm
    linarith [log_le_two_sqrt hE0.le]
  have hrX : 100 ≤ √X := (Real.le_sqrt (by norm_num) hX0).2 (by linarith)
  have hsr : H s ≤ 60 * √X := by
    have hh := Real.log_le_sub_one_of_pos hspos
    dsimp [H]
    nlinarith [mul_le_mul_of_nonneg_left hh hspos.le,
      mul_nonneg (sub_nonneg.mpr hs60) (sub_nonneg.mpr hs60), mul_nonneg hspos.le (sub_nonneg.mpr hs60)]
  have hsrl : -(60:ℝ) ≤ H s := by
    dsimp [H]; nlinarith [mul_nonneg hspos.le hslog]
  have hi := H_increment (show 0<t by linarith) het
  have hb := logAP_bracket 60 s k (by decide) (by omega)
  change H E - H s - 60 * (Real.log E - Real.log s) ≤ 60 * logAP 60 s k ∧
    60 * logAP 60 s k ≤ H E - H s at hb
  have hdiff : H E - H t ≤ 60 * Real.log E := by
    apply hi.2.trans; apply mul_le_mul_of_nonneg_right _ hel; linarith
  have hinc : 0 ≤ H E - H t := (mul_nonneg (sub_nonneg.mpr het) (Real.log_nonneg ht)).trans hi.1
  change |logAP 60 s k - H t / 60| ≤ _
  rw [abs_le]
  constructor <;> linarith [hb.1, hb.2]
end
end ProgressionEstimate

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def unitsTo (X : ℕ) := (Ioc 0 X).filter (fun d => d.Coprime 60)
def terms (N s : ℕ) := (Ioc 0 N).filter (fun m => m % 60 = s)
def inv60 (d : ℕ) := (d % 60)^3 % 60

theorem cop_mod (n : ℕ) : (n%60).Coprime 60 ↔ n.Coprime 60 := by
  change Nat.gcd (n % 60) 60 = 1 ↔ Nat.gcd n 60 = 1
  rw [← Nat.gcd_rec, Nat.gcd_comm]

theorem unit_pos {s : ℕ} (h : s.Coprime 60) : 0 < s := by
  by_contra! h0
  have : s = 0 := by omega
  simp [this] at h

theorem inv60_mul (d : ℕ) (hd : d.Coprime 60) : inv60 d * d ≡ 1 [MOD 60] := by
  have hh : ∀ a : Fin 60, a.val.Coprime 60 → a.val^3%60*a.val%60=1 := by decide +kernel
  have h := hh ⟨d%60, Nat.mod_lt _ (by decide)⟩ ((cop_mod d).2 hd)
  simpa only [Nat.ModEq, inv60, Nat.mul_mod, Nat.mod_mod] using h

theorem unit_shift {d m s : ℕ} (hd : d.Coprime 60) :
    d*m ≡ s [MOD 60] ↔ m ≡ inv60 d*s [MOD 60] := by
  have h₁ := inv60_mul d hd
  constructor
  · intro hm
    have H := hm.mul_left (inv60 d)
    rw [← Nat.mul_assoc] at H
    exact (by simpa using (h₁.mul_right m).symm : m ≡ inv60 d * d * m [MOD 60]).trans H
  · intro hm
    have H := hm.mul_left d
    rw [← Nat.mul_assoc, Nat.mul_comm d (inv60 d)] at H
    exact H.trans (by simpa using h₁.mul_right s)

theorem inv60_unit {d : ℕ} (hd : d.Coprime 60) : (inv60 d).Coprime 60 :=
  Nat.coprime_of_mul_modEq_one d (inv60_mul d hd)

theorem terms_image {N s : ℕ} (hs : 0<s) (hu : s<60) :
    (range (count N s)).image (fun j => s+60*j) = terms N s := by
  ext m
  simp only [terms, mem_image, mem_range, mem_filter, mem_Ioc, count]
  constructor
  · rintro ⟨j,hj,rfl⟩
    constructor
    · constructor <;> omega
    · omega
  · rintro ⟨⟨hm,hmN⟩,hmod⟩
    exact ⟨m/60, by omega, by omega⟩

theorem card_terms {N s : ℕ} (hs : 0<s) (hu : s<60) : (terms N s).card = count N s := by
  rw [← terms_image hs hu, card_image_of_injective]
  · simp
  · intro a b h; dsimp at h; omega

theorem logAP_terms {N s : ℕ} (hs : 0<s) (hu : s<60) :
    logAP 60 s (count N s) = ∑ n ∈ terms N s, Real.log n := by
  rw [← terms_image hs hu, sum_image]
  · rfl
  · intro x hx y hy he; dsimp at he; omega

theorem terms_multiples {N s d : ℕ} (hd0 : 0<d) (hd : d.Coprime 60) (hu : s<60) :
    (terms N s).filter (fun m => d ∣ m) =
    (terms (N/d) ((inv60 d*s)%60)).image (fun j => d*j) := by
  ext m
  simp only [terms, mem_filter, mem_Ioc, mem_image]
  constructor
  · rintro ⟨⟨⟨hm,hmN⟩,hms⟩,j,rfl⟩
    have hj0 : 0 < j := by
      by_contra! h
      have hz : j = 0 := by omega
      simp [hz] at hm
    refine ⟨j, ⟨⟨hj0, (Nat.le_div_iff_mul_le hd0).2 (by simpa [Nat.mul_comm] using hmN)⟩, ?_⟩, rfl⟩
    exact (unit_shift hd).1 (show d*j ≡ s [MOD 60] by simpa [Nat.ModEq,Nat.mod_eq_of_lt hu] using hms)
  · rintro ⟨j,⟨⟨hj,hjN⟩,hjs⟩,rfl⟩
    refine ⟨⟨⟨Nat.mul_pos hd0 hj, ?_⟩,?_⟩, dvd_mul_right d j⟩
    · simpa [Nat.mul_comm] using (Nat.le_div_iff_mul_le hd0).1 hjN
    · have h := (unit_shift hd).2 (show j ≡ inv60 d*s [MOD 60] from hjs)
      simpa [Nat.ModEq, Nat.mod_eq_of_lt hu] using h

/-- Decompose every log in the progression into its von Mangoldt divisor sum. -/
theorem convolution {N X s : ℕ} (hNX : N ≤ X) (hs : s.Coprime 60) (hu : s<60) :
    logAP 60 s (count N s) =
      ∑ d ∈ unitsTo X, vonMangoldt d * (count (N/d) ((inv60 d*s)%60) : ℕ) := by
  classical
  rw [logAP_terms (unit_pos hs) hu]
  have hdiv (n : ℕ) (hn : n ∈ terms N s) :
      n.divisors = (unitsTo X).filter (fun d => d ∣ n) := by
    obtain ⟨⟨hn0,hnN⟩,hns⟩ := (show (0<n ∧ n≤N) ∧ n%60=s from by simpa [terms] using hn)
    have hnc : n.Coprime 60 := (cop_mod n).1 (hns.symm ▸ hs)
    ext d
    simp only [Nat.mem_divisors, unitsTo, mem_filter, mem_Ioc]
    constructor
    · rintro ⟨hd,_⟩
      exact ⟨⟨⟨Nat.pos_of_dvd_of_pos hd hn0,(Nat.le_of_dvd hn0 hd).trans (hnN.trans hNX)⟩,
        hnc.coprime_dvd_left hd⟩, hd⟩
    · exact fun h => ⟨h.2, hn0.ne'⟩
  calc
    _ = ∑ n ∈ terms N s, ∑ d ∈ unitsTo X, if d ∣ n then vonMangoldt d else 0 := by
      apply sum_congr rfl; intro n hn
      rw [← vonMangoldt_sum, hdiv n hn, sum_filter]
    _ = ∑ d ∈ unitsTo X, ∑ n ∈ terms N s, if d ∣ n then vonMangoldt d else 0 := sum_comm
    _ = _ := by
      apply sum_congr rfl; intro d hd
      obtain ⟨⟨hd0,_⟩,hdc⟩ := (show (0<d ∧ d≤X) ∧ d.Coprime 60 from by simpa [unitsTo] using hd)
      have hc := (cop_mod _).2 (Nat.Coprime.mul_left (inv60_unit hdc) hs)
      rw [← sum_filter, sum_const, terms_multiples hd0 hdc hu, card_image_of_injective, card_terms (unit_pos hc) (Nat.mod_lt _ (by decide)), nsmul_eq_mul, mul_comm]
      intro x y he; exact Nat.eq_of_mul_eq_mul_left hd0 he
end
end ProgressionEstimate

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def scale (j : Fin 25) : ℕ := match j.val with
  | 0 => 5
  | 1 => 7
  | 2 => 11
  | 3 => 13
  | 4 => 17
  | 5 => 19
  | 6 => 23
  | 7 => 29
  | 8 => 31
  | 9 => 37
  | 10 => 41
  | 11 => 43
  | 12 => 47
  | 13 => 53
  | 14 => 53
  | 15 => 59
  | 16 => 61
  | 17 => 67
  | 18 => 71
  | 19 => 73
  | 20 => 79
  | 21 => 83
  | 22 => 89
  | 23 => 97
  | _ => 101

def shift (j : Fin 25) : ℕ := match j.val with
  | 0 => 1
  | 1 => 43
  | 2 => 11
  | 3 => 37
  | 4 => 53
  | 5 => 19
  | 6 => 47
  | 7 => 29
  | 8 => 31
  | 9 => 13
  | 10 => 41
  | 11 => 7
  | 12 => 23
  | 13 => 17
  | 14 => 17
  | 15 => 59
  | 16 => 1
  | 17 => 43
  | 18 => 11
  | 19 => 37
  | 20 => 19
  | 21 => 47
  | 22 => 29
  | 23 => 13
  | _ => 41

def expLower (j : Fin 25) : ℕ := match j.val with
  | 0 => 148
  | 1 => 179
  | 2 => 221
  | 3 => 236
  | 4 => 261
  | 5 => 271
  | 6 => 289
  | 7 => 310
  | 8 => 317
  | 9 => 333
  | 10 => 342
  | 11 => 347
  | 12 => 355
  | 13 => 366
  | 14 => 366
  | 15 => 376
  | 16 => 379
  | 17 => 388
  | 18 => 393
  | 19 => 396
  | 20 => 403
  | 21 => 408
  | 22 => 414
  | 23 => 422
  | _ => 426

def gate (j : Fin 26) : ℕ := match j.val with
  | 0 => 103
  | 1 => 163
  | 2 => 227
  | 3 => 1297
  | 4 => 2267
  | 5 => 2753
  | _ => 4001

theorem scale_spec : ∀ j : Fin 25, 1 ≤ scale j ∧ scale j ≤ 101 ∧
    (shift j).Coprime 60 ∧ shift j < 60 ∧ 2^(expLower j) ≤ (scale j)^64 := by decide +kernel

theorem gate_spec : ∀ j : Fin 26, 100 ≤ gate j ∧ gate j ≤ 4001 := by decide +kernel

def negCount (R w : ℕ) : ℕ := ∑ j : Fin 25, count (R/scale j) (w*shift j%60)
def budget (R : ℕ) : ℕ := ∑ j : Fin 26, if gate j ≤ R then 1 else 0
def wanted (R w : ℕ) : ℕ := if w=1 ∧ R<5 then 1 else 0

def rawBound (R w : ℕ) := count R w ≤ negCount R w + wanted R w + budget R
instance (R w : ℕ) : Decidable (rawBound R w) := inferInstanceAs (Decidable (count R w ≤ negCount R w + wanted R w + budget R))
end
end ProgressionEstimate

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section
def alpha : ℝ := ∑ j : Fin 25, 1/(scale j : ℝ)
def mainCoeff : ℝ := ∑ j : Fin 25, Real.log (scale j) / (60*(scale j:ℝ))
def gateMass : ℝ := ∑ j : Fin 26, 1/(gate j : ℝ)

theorem alpha_nonneg : 0 ≤ alpha := sum_nonneg (fun _ _ => by positivity)

theorem alpha_le_one : alpha ≤ 1 := by
  have h : (∑ j : Fin 25, 1/(scale j : ℚ)) ≤ 1 := by decide +kernel
  unfold alpha
  simpa only [Rat.cast_sum, Rat.cast_div, Rat.cast_one, Rat.cast_natCast] using
    ((Rat.cast_le (K:=ℝ)).2 h)

theorem gateMass_bound : gateMass ≤ 27/1000 := by
  have h : (∑ j : Fin 26, 1/(gate j : ℚ)) ≤ 27/1000 := by decide +kernel
  unfold gateMass
  simpa only [Rat.cast_sum, Rat.cast_div, Rat.cast_one, Rat.cast_natCast, Rat.cast_ofNat] using
    ((Rat.cast_le (K:=ℝ)).2 h)

theorem log_two_lower : (69/100:ℝ) ≤ Real.log 2 := by
  have hn : (1/2:ℝ) ≤ (9931/10000:ℝ)^100 := by norm_num
  have hh := Real.log_le_log (by norm_num : (0:ℝ)<1/2) hn
  rw [Real.log_div (by norm_num) (by norm_num), Real.log_one, Real.log_pow] at hh
  linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<9931/10000)]

theorem log_four_upper : Real.log 4 ≤ (7/5:ℝ) := by
  have hn : (4:ℝ) ≤ (1007/1000:ℝ)^200 := by norm_num
  have hh := Real.log_le_log (by norm_num : (0:ℝ)<4) hn
  rw [Real.log_pow] at hh
  linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<1007/1000)]

theorem mainCoeff_bound : (459/10000:ℝ) ≤ mainCoeff := by
  have hh (j : Fin 25) : (expLower j : ℝ) * (69/100) / 64 ≤ Real.log (scale j) := by
    have hc : (2:ℝ)^expLower j ≤ ((scale j:ℕ):ℝ)^64 := by exact_mod_cast (scale_spec j).2.2.2.2
    have hl := Real.log_le_log (show (0:ℝ) < 2 ^ expLower j by positivity) hc
    rw [Real.log_pow, Real.log_pow] at hl
    have h2 : (69/100:ℝ) ≤ Real.log 2 := log_two_lower
    apply (div_le_iff₀ (by norm_num : (0:ℝ)<64)).2
    calc
      _ ≤ (expLower j:ℝ) * Real.log 2 := mul_le_mul_of_nonneg_left h2 (by positivity)
      _ ≤ _ := by simpa [mul_comm] using hl
  have he : (459/10000:ℝ) ≤ ∑ j : Fin 25, ((expLower j:ℝ)*(69/100)/64)/(60*(scale j:ℝ)) := by
    have h : (459/10000:ℚ) ≤ ∑ j : Fin 25, ((expLower j:ℚ)*(69/100)/64)/(60*(scale j:ℚ)) := by decide +kernel
    simpa only [Rat.cast_sum, Rat.cast_div, Rat.cast_mul, Rat.cast_natCast, Rat.cast_ofNat] using
      ((Rat.cast_le (K:=ℝ)).2 h)
  exact he.trans (sum_le_sum (fun j _ => div_le_div_of_nonneg_right (hh j) (by positivity)))

end
end ProgressionEstimate

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def prodLog (N s : ℕ) : ℝ := logAP 60 s (count N s)
def form (X a : ℕ) : ℝ := alpha * prodLog X a -
  ∑ j : Fin 25, prodLog (X / scale j) (a * shift j % 60)

theorem shifted_unit {a : ℕ} (ha : a.Coprime 60) (j : Fin 25) :
    (a*shift j%60).Coprime 60 := (cop_mod _).2 (ha.mul_left (scale_spec j).2.2.1)

theorem scaled_error {X i s : ℕ} (hX : 10000000000 ≤ X) (hi : 1 ≤ i) (hiX : i ≤ X)
    (hs : 0 < s) (hu : s<60) :
    |prodLog (X/i) s - H ((X:ℝ)/i)/60| ≤ 9 * √(X:ℝ) := by
  have hi1 : (1:ℝ) ≤ i := by exact_mod_cast hi
  have hi0 : (0:ℝ) < i := by linarith
  have hix : (i:ℝ) ≤ X := by exact_mod_cast hiX
  have hnon : 0 ≤ (X:ℝ)/i := by positivity
  have he : ⌊(X:ℝ)/i⌋₊ = X/i := by rw [Nat.floor_div_natCast, Nat.floor_natCast]
  apply progression_error (s:=s)
  · exact_mod_cast (show 10000 ≤ X by omega)
  · exact (one_le_div hi0).2 hix
  · exact div_le_self (by positivity) hi1
  · simpa only [he] using Nat.floor_le hnon
  · simpa only [he] using Nat.lt_floor_add_one ((X:ℝ)/i)
  · omega
  · omega

theorem H_scaled {x i : ℝ} (hx : 0 < x) (hi : 0 < i) :
    H (x/i)/60 = (1/i)*(H x/60) - x*(Real.log i/(60*i)) := by
  unfold H
  rw [Real.log_div hx.ne' hi.ne']
  field_simp
  <;> ring

theorem lower_estimate {X a : ℕ} (hX : 10000000000 ≤ X) (ha : a.Coprime 60) (hu : a<60) :
    (459/10000 : ℝ)*X - 234*√(X:ℝ) ≤ form X a := by
  have hx : (0:ℝ) < X := by exact_mod_cast (show 0<X by omega)
  have he (j : Fin 25) := scaled_error (X:=X) (i:=scale j) hX (scale_spec j).1
    (by have := (scale_spec j).2.1; omega) (unit_pos (shifted_unit ha j)) (Nat.mod_lt _ (by decide))
  have h0 := scaled_error (i:=1) hX (by decide) (by omega) (unit_pos ha) hu
  simp only [Nat.div_one, Nat.cast_one, div_one, abs_le] at h0
  have hs : ∑ j : Fin 25, prodLog (X/scale j) (a*shift j%60) ≤
      ∑ j : Fin 25, (H ((X:ℝ)/scale j)/60 + 9*√(X:ℝ)) := by
    apply sum_le_sum; intro j _
    linarith [(abs_le.mp (he j)).2]
  have hid : (∑ j : Fin 25, H ((X:ℝ)/scale j)/60) = alpha*(H X/60) - X*mainCoeff := by
    have hh j : (0:ℝ)<scale j := by exact_mod_cast (scale_spec j).1
    simp_rw [fun j => H_scaled hx (hh j)]
    rw [sum_sub_distrib, ← sum_mul, ← mul_sum]; rfl
  rw [sum_add_distrib,hid,sum_const] at hs
  simp only [card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat] at hs
  have ha0 := mul_le_mul_of_nonneg_left h0.1 alpha_nonneg
  have ha1 := mul_le_mul_of_nonneg_right alpha_le_one (show 0≤9*√(X:ℝ) by positivity)
  have hm := mul_le_mul_of_nonneg_right mainCoeff_bound hx.le
  unfold form
  linarith only [hs, ha0, ha1, hm]

end
end ProgressionEstimate

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

def kernel (R w : ℕ) : ℝ := alpha * (count R w : ℝ) - (negCount R w : ℝ)
def unitIndex (d a : ℕ) := inv60 d * a % 60

theorem unitIndex_unit {d a : ℕ} (hd : d.Coprime 60) (ha : a.Coprime 60) :
    (unitIndex d a).Coprime 60 := (cop_mod _).2 ((inv60_unit hd).mul_left ha)

theorem shift_twice (d a r : ℕ) : inv60 d*(a*r%60)%60 = (unitIndex d a*r)%60 := by
  dsimp [unitIndex]
  rw [Nat.mul_mod_mod, Nat.mod_mul_mod, Nat.mul_assoc]

theorem expansion {X a : ℕ} (ha : a.Coprime 60) (hu : a<60) :
    form X a = ∑ d ∈ unitsTo X, vonMangoldt d * kernel (X/d) (unitIndex d a) := by
  have h0 := convolution (N:=X) (le_refl X) ha hu
  have hj (j : Fin 25) := convolution (N:=X/scale j) (X:=X) (Nat.div_le_self _ _)
    (shifted_unit ha j) (Nat.mod_lt _ (by decide))
  unfold form prodLog
  rw [h0]
  simp_rw [hj]
  rw [mul_sum, sum_comm (s:=univ) (t:=unitsTo X), ← sum_sub_distrib]
  apply sum_congr rfl; intro d _
  have eqd j : X/scale j/d = X/d/scale j := by simp [Nat.div_div_eq_div_mul, Nat.mul_comm]
  simp only [eqd, shift_twice, kernel, negCount, Nat.cast_sum, mul_sub, mul_sum, unitIndex]
  ring

theorem count_scaled {R i s : ℕ} (hi : 0 < i) (hs : 0<s) (hu : s<60) :
    (R:ℝ)/(60*i) - 1 ≤ (count (R/i) s : ℝ) ∧ (count (R/i) s : ℝ) ≤ (R:ℝ)/(60*i)+1 := by
  have hi' : (0:ℝ) < i := by exact_mod_cast hi
  have hfloor : ⌊(R:ℝ)/i⌋₊ = R/i := by rw [Nat.floor_div_natCast, Nat.floor_natCast]
  have low := Nat.floor_le (show (0:ℝ) ≤ (R:ℝ)/i by positivity)
  have high := Nat.lt_floor_add_one ((R:ℝ)/i)
  rw [hfloor] at low high
  have ends := count_endpoint (N:=R/i) (s:=s) hs (by omega)
  have h1 : (R/i:ℕ)+1 ≤ s + 60 * count (R/i) s := ends.1
  have he1 : (R/i:ℕ)+(1:ℝ) ≤ s + 60*(count (R/i) s:ℝ) := by exact_mod_cast h1
  have he2 : (s:ℝ)+60*(count (R/i) s:ℝ) ≤ (R/i:ℕ)+(60:ℝ) := by exact_mod_cast ends.2
  have hs60 : (s:ℝ) ≤ 60 := by exact_mod_cast hu.le
  have hs0 : 0 ≤ (s:ℝ) := by positivity
  rw [mul_comm (60:ℝ), ← div_div]
  constructor <;> linarith

theorem far_kernel {R w : ℕ} (hw : w.Coprime 60) (hu : w<60) : kernel R w ≤ 26 := by
  have h0 := (count_scaled (R:=R) (i:=1) (by decide) (unit_pos hw) hu).2
  simp only [Nat.div_one, Nat.cast_one, mul_one] at h0
  have h1 (j : Fin 25) := (count_scaled (R:=R) (i:=scale j) (scale_spec j).1
    (unit_pos (shifted_unit hw j)) (Nat.mod_lt _ (by decide))).1
  have hs := sum_le_sum (s:=univ) (fun j (_ : j∈(univ : Finset (Fin 25))) => h1 j)
  have add (j : Fin 25) : (R:ℝ)/(60*scale j) = (R/60:ℝ)*(1/(scale j:ℝ)) := by ring
  simp_rw [add] at hs
  rw [sum_sub_distrib, ← mul_sum, sum_const] at hs
  unfold kernel negCount
  rw [Nat.cast_sum]
  change (R/60:ℝ)*alpha - _ ≤ _ at hs
  simp only [card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat, mul_one] at hs
  have ha := mul_le_mul_of_nonneg_left h0 alpha_nonneg
  linarith only [hs, ha, alpha_le_one]

end
end ProgressionEstimate

open Finset
namespace ProgressionEstimate
noncomputable section
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000

private theorem row_1 : ∀ j : Fin 67, rawBound (1+60*j.val) 1 := by decide +kernel
private theorem row_7 : ∀ j : Fin 67, rawBound (7+60*j.val) 7 := by decide +kernel
private theorem row_11 : ∀ j : Fin 67, rawBound (11+60*j.val) 11 := by decide +kernel
private theorem row_13 : ∀ j : Fin 67, rawBound (13+60*j.val) 13 := by decide +kernel
private theorem row_17 : ∀ j : Fin 67, rawBound (17+60*j.val) 17 := by decide +kernel
private theorem row_19 : ∀ j : Fin 67, rawBound (19+60*j.val) 19 := by decide +kernel
private theorem row_23 : ∀ j : Fin 67, rawBound (23+60*j.val) 23 := by decide +kernel
private theorem row_29 : ∀ j : Fin 67, rawBound (29+60*j.val) 29 := by decide +kernel
private theorem row_31 : ∀ j : Fin 67, rawBound (31+60*j.val) 31 := by decide +kernel
private theorem row_37 : ∀ j : Fin 67, rawBound (37+60*j.val) 37 := by decide +kernel
private theorem row_41 : ∀ j : Fin 67, rawBound (41+60*j.val) 41 := by decide +kernel
private theorem row_43 : ∀ j : Fin 67, rawBound (43+60*j.val) 43 := by decide +kernel
private theorem row_47 : ∀ j : Fin 67, rawBound (47+60*j.val) 47 := by decide +kernel
private theorem row_49 : ∀ j : Fin 67, rawBound (49+60*j.val) 49 := by decide +kernel
private theorem row_53 : ∀ j : Fin 67, rawBound (53+60*j.val) 53 := by decide +kernel
private theorem row_59 : ∀ j : Fin 67, rawBound (59+60*j.val) 59 := by decide +kernel
private theorem row_five : rawBound 5 1 := by decide +kernel
private theorem endpoint {w : ℕ} (hw : w.Coprime 60) (hu : w < 60) (j : Fin 67) :
    rawBound (w+60*j.val) w := by
  have hc : ∀ u : Fin 60, u.val.Coprime 60 → u.val = 1 ∨ u.val = 7 ∨ u.val = 11 ∨ u.val = 13 ∨ u.val = 17 ∨ u.val = 19 ∨ u.val = 23 ∨ u.val = 29 ∨ u.val = 31 ∨ u.val = 37 ∨ u.val = 41 ∨ u.val = 43 ∨ u.val = 47 ∨ u.val = 49 ∨ u.val = 53 ∨ u.val = 59 := by decide +kernel
  rcases hc ⟨w,hu⟩ hw with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · change w = 1 at h; subst w; exact row_1 j
  · change w = 7 at h; subst w; exact row_7 j
  · change w = 11 at h; subst w; exact row_11 j
  · change w = 13 at h; subst w; exact row_13 j
  · change w = 17 at h; subst w; exact row_17 j
  · change w = 19 at h; subst w; exact row_19 j
  · change w = 23 at h; subst w; exact row_23 j
  · change w = 29 at h; subst w; exact row_29 j
  · change w = 31 at h; subst w; exact row_31 j
  · change w = 37 at h; subst w; exact row_37 j
  · change w = 41 at h; subst w; exact row_41 j
  · change w = 43 at h; subst w; exact row_43 j
  · change w = 47 at h; subst w; exact row_47 j
  · change w = 49 at h; subst w; exact row_49 j
  · change w = 53 at h; subst w; exact row_53 j
  · change w = 59 at h; subst w; exact row_59 j

theorem count_mono {n m s : ℕ} (h : n ≤ m) : count n s ≤ count m s := by unfold count; omega

theorem negCount_mono {n m w : ℕ} (h : n ≤ m) : negCount n w ≤ negCount m w := by
  exact sum_le_sum (fun j _ => count_mono (Nat.div_le_div_right h))

theorem budget_mono {n m : ℕ} (h : n ≤ m) : budget n ≤ budget m := by
  unfold budget
  apply sum_le_sum; intro j _
  split_ifs <;> omega

/-- It is enough to check where the positive count jumps, together with the end of the desired window. -/
theorem finite_majorant {R w : ℕ} (hR : R ≤ 4000) (hw : w.Coprime 60) (hu : w<60) :
    rawBound R w := by
  have hw0 := unit_pos hw
  by_cases h0 : R < w
  · have hc : count R w = 0 := by unfold count; omega
    unfold rawBound; rw [hc]; omega
  let j := (R-w)/60
  have hj : j < 67 := by dsimp [j]; omega
  let b := w+60*j
  have hb : b ≤ R := by dsimp [b,j]; omega
  have he : count b w = count R w := by dsimp [count,b,j]; omega
  have hr := endpoint hw hu ⟨j,hj⟩
  change rawBound b w at hr
  unfold rawBound at hr ⊢
  by_cases hcross : w=1 ∧ b<5 ∧ 5≤R
  · obtain ⟨rfl,hb5,hR5⟩ := hcross
    have hc : count R 1 = count 5 1 := by dsimp [count,b,j] at *; omega
    have h5 := row_five
    unfold rawBound at h5
    have ht : wanted 5 1 = wanted R 1 := by simp [wanted,show ¬R<5 by omega]
    have hn := negCount_mono (w:=1) hR5
    have hg := budget_mono hR5
    omega
  · have ht : wanted b w = wanted R w := by unfold wanted; split_ifs <;> omega
    have hn := negCount_mono (w:=w) hb
    have hg := budget_mono hb
    omega
end
end ProgressionEstimate

open Finset Real ArithmeticFunction
open scoped Chebyshev
namespace ProgressionEstimate
noncomputable section

/-- Explicit constant in Mathlib's elementary square-root bound. The proof follows
Alastair Irving, Terry Tao and Ruben Van de Velde, Mathlib.NumberTheory.Chebyshev. -/
theorem psi_error {x : ℝ} (hl : Real.log 4 ≤ 7/5) : ψ x - θ x ≤ 17 * √x := by
  rcases le_total x 1 with h | h
  · rw [Chebyshev.theta_eq_zero_of_le_one h, Chebyshev.psi_eq_zero_of_le_one h, sub_self]
    positivity
  have hh (n : ℕ) (hn : 2 ≤ n) : ψ (x ^ (1 / (n : ℝ))) ≤ (Real.log 4 + 4) * x.sqrt := by
    grw [Chebyshev.psi_le_const_mul_self (by positivity), Real.sqrt_eq_rpow x]
    gcongr
    norm_cast
  have he : ψ x - θ x ≤ ((Real.log 4 + 4)*3)*√x := by
    linarith [Chebyshev.psi_sub_theta_le_psi_add_psi_add_psi x, hh 2 (le_refl _), hh 3 (by norm_num),
      hh 5 (by norm_num)]
  exact he.trans (mul_le_mul_of_nonneg_right (by linarith) (Real.sqrt_nonneg _))

end
end ProgressionEstimate
