import OMAStatements.S_mo_477204
import Mathlib

namespace Conjectures.EtaRatio
open Finset PowerSeries
open scoped PowerSeries.WithPiTopology
noncomputable section

def euler : PowerSeries ℤ := ∏' k : ℕ, (1 - X ^ (k+1))
def numerator (n : ℕ) : ℤ :=
  coeff n (X * (euler^2 * expand 11 (by decide) (euler^2)))

def curve (x y : ℕ) : ℤ := (x:ℤ)^3 - (x:ℤ)^2 - (y:ℤ)^2 - y

def weight (n : ℕ) (z : ℤ) : ℤ :=
  ∏ p ∈ n.primeFactors, if (p:ℤ) ∣ z then 1-(p:ℤ) else 1

def denominator (n : ℕ) : ℚ :=
  ((∑ x ∈ range n, ∑ y ∈ range n, weight n (curve x y) : ℤ) : ℚ) / n

def repair (n : ℕ) : ℕ :=
  if denominator n = 0 then 1 else ((numerator n : ℚ) / denominator n).den

def lookup (n : ℕ) : ℤ :=
  match n with
  | 0 => 1
  | 1 => -1
  | 2 => -1
  | 5 => 1
  | 7 => 1
  | 12 => -1
  | 15 => -1
  | 22 => 1
  | 26 => 1
  | 35 => -1
  | 40 => -1
  | 51 => 1
  | 57 => 1
  | 70 => -1
  | 77 => -1
  | 92 => 1
  | 100 => 1
  | 117 => -1
  | 126 => -1
  | 145 => 1
  | 155 => 1
  | 176 => -1
  | 187 => -1
  | 210 => 1
  | 222 => 1
  | 247 => -1
  | 260 => -1
  | 287 => 1
  | 301 => 1
  | 330 => -1
  | 345 => -1
  | _ => 0

theorem euler_coeff {j : ℕ} (hj : j ≤ 360) : coeff j euler = lookup j := by
  rw [euler, WithPiTopology.tprod_one_sub_X_pow]
  by_cases h : j ∈ Set.range pentagonal
  · obtain ⟨k,rfl⟩ := h
    rw [coeff_pentagonalSeries_pentagonal]
    have hh := two_mul_natCast_pentagonal k
    have hj' : (pentagonal k : ℤ) ≤ 360 := by exact_mod_cast hj
    have lo : -15 ≤ k := by
      by_contra! h
      nlinarith [mul_nonneg (show 0 ≤ -16-k by omega) (show 0 ≤ -k by omega)]
    have hi : k ≤ 15 := by
      by_contra! h
      nlinarith [mul_nonneg (show 0 ≤ k-16 by omega) (show 0 ≤ k by omega)]
    interval_cases k <;> decide +kernel
  · rw [coeff_pentagonalSeries_eq_zero ℤ h]
    have hz : ∀ k : ℤ, pentagonal k ≠ j := fun k hk => h ⟨k,hk⟩
    have h345 : j ≠ 345 := fun hjv => hz (-15:ℤ) (hjv ▸ (by decide))
    have h301 : j ≠ 301 := fun hjv => hz (-14:ℤ) (hjv ▸ (by decide))
    have h260 : j ≠ 260 := fun hjv => hz (-13:ℤ) (hjv ▸ (by decide))
    have h222 : j ≠ 222 := fun hjv => hz (-12:ℤ) (hjv ▸ (by decide))
    have h187 : j ≠ 187 := fun hjv => hz (-11:ℤ) (hjv ▸ (by decide))
    have h155 : j ≠ 155 := fun hjv => hz (-10:ℤ) (hjv ▸ (by decide))
    have h126 : j ≠ 126 := fun hjv => hz (-9:ℤ) (hjv ▸ (by decide))
    have h100 : j ≠ 100 := fun hjv => hz (-8:ℤ) (hjv ▸ (by decide))
    have h77 : j ≠ 77 := fun hjv => hz (-7:ℤ) (hjv ▸ (by decide))
    have h57 : j ≠ 57 := fun hjv => hz (-6:ℤ) (hjv ▸ (by decide))
    have h40 : j ≠ 40 := fun hjv => hz (-5:ℤ) (hjv ▸ (by decide))
    have h26 : j ≠ 26 := fun hjv => hz (-4:ℤ) (hjv ▸ (by decide))
    have h15 : j ≠ 15 := fun hjv => hz (-3:ℤ) (hjv ▸ (by decide))
    have h7 : j ≠ 7 := fun hjv => hz (-2:ℤ) (hjv ▸ (by decide))
    have h2 : j ≠ 2 := fun hjv => hz (-1:ℤ) (hjv ▸ (by decide))
    have h0 : j ≠ 0 := fun hjv => hz (0:ℤ) (hjv ▸ (by decide))
    have h1 : j ≠ 1 := fun hjv => hz (1:ℤ) (hjv ▸ (by decide))
    have h5 : j ≠ 5 := fun hjv => hz (2:ℤ) (hjv ▸ (by decide))
    have h12 : j ≠ 12 := fun hjv => hz (3:ℤ) (hjv ▸ (by decide))
    have h22 : j ≠ 22 := fun hjv => hz (4:ℤ) (hjv ▸ (by decide))
    have h35 : j ≠ 35 := fun hjv => hz (5:ℤ) (hjv ▸ (by decide))
    have h51 : j ≠ 51 := fun hjv => hz (6:ℤ) (hjv ▸ (by decide))
    have h70 : j ≠ 70 := fun hjv => hz (7:ℤ) (hjv ▸ (by decide))
    have h92 : j ≠ 92 := fun hjv => hz (8:ℤ) (hjv ▸ (by decide))
    have h117 : j ≠ 117 := fun hjv => hz (9:ℤ) (hjv ▸ (by decide))
    have h145 : j ≠ 145 := fun hjv => hz (10:ℤ) (hjv ▸ (by decide))
    have h176 : j ≠ 176 := fun hjv => hz (11:ℤ) (hjv ▸ (by decide))
    have h210 : j ≠ 210 := fun hjv => hz (12:ℤ) (hjv ▸ (by decide))
    have h247 : j ≠ 247 := fun hjv => hz (13:ℤ) (hjv ▸ (by decide))
    have h287 : j ≠ 287 := fun hjv => hz (14:ℤ) (hjv ▸ (by decide))
    have h330 : j ≠ 330 := fun hjv => hz (15:ℤ) (hjv ▸ (by decide))
    simp [lookup, *]

def convolution (a b : ℕ → ℤ) (n : ℕ) : ℤ :=
  ∑ k ∈ range (n+1), a k * b (n-k)

def squared := convolution lookup lookup

theorem coeff_square {j : ℕ} (hj : j ≤ 360) : coeff j (euler^2) = squared j := by
  rw [pow_two, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  unfold squared convolution
  apply sum_congr rfl
  intro k hk
  have hk' := mem_range.mp hk
  rw [euler_coeff (by omega), euler_coeff (by omega)]

def evaluate (n : ℕ) : ℤ :=
  ∑ k ∈ range (n+1), if 11 ∣ k then squared (k/11) * squared (n-k) else 0

theorem coeff_eta {n : ℕ} (hn : n ≤ 360) : numerator (n+1) = evaluate n := by
  rw [numerator, coeff_succ_X_mul, mul_comm, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  unfold evaluate
  apply sum_congr rfl
  intro k hk
  have hk' := mem_range.mp hk
  rw [coeff_expand]
  split_ifs with h
  · rw [coeff_square (by omega), coeff_square (by omega)]
  · simp

def residueWeight (x y : ℕ) : ℤ := if (19:ℤ) ∣ curve x y then -18 else 1

theorem periodic_sum (f : ℕ → ℤ) (p : ℕ) (h : ∀ k, f (k+p) = f k) (a : ℕ) :
    ∑ i ∈ range (a*p), f i = a * ∑ i ∈ range p, f i := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Nat.succ_mul, Nat.add_comm, sum_range_add, add_comm]
    simp_rw [show ∀ i, f (p+i) = f i by intro i; rw [Nat.add_comm, h]]
    rw [ih]
    push_cast
    ring

theorem modulus_x (x y : ℕ) : residueWeight (x+19) y = residueWeight x y := by
  have he : curve (x+19) y = curve x y + 19 * (3*(x:ℤ)^2+55*x+342) := by
    unfold curve
    push_cast
    ring
  simp [residueWeight, he, dvd_add_left]

theorem modulus_y (x y : ℕ) : residueWeight x (y+19) = residueWeight x y := by
  have he : curve x (y+19) = curve x y + 19 * (-2*(y:ℤ)-20) := by
    unfold curve
    push_cast
    ring
  simp [residueWeight, he, dvd_add_left]

theorem denominator_power (a : ℕ) : denominator (19^(a+1)) = 0 := by
  have hweight (x y : ℕ) : weight (19^(a+1)) (curve x y) = residueWeight x y := by
    rw [weight, Nat.primeFactors_pow_succ, (show Nat.Prime 19 by decide).primeFactors]
    simp [residueWeight]
  have small : ∑ x ∈ range 19, ∑ y ∈ range 19, residueWeight x y = 0 := by decide +kernel
  have hsum : ∑ x ∈ range (19^a*19), ∑ y ∈ range (19^a*19), residueWeight x y = 0 := by
    simp_rw [show ∀ x, ∑ y ∈ range (19^a*19), residueWeight x y =
        ((19^a:ℕ):ℤ) * ∑ y ∈ range 19, residueWeight x y from
      fun x => periodic_sum (residueWeight x) 19 (modulus_y x) (19^a)]
    rw [← mul_sum]
    have hx : ∀ x, (∑ y ∈ range 19, residueWeight (x+19) y) = ∑ y ∈ range 19, residueWeight x y := by
      intro x
      simp_rw [modulus_x]
    rw [periodic_sum (fun x => ∑ y ∈ range 19, residueWeight x y) 19 hx (19^a), small]
    simp
  unfold denominator
  simp_rw [hweight]
  rw [pow_succ, hsum]
  simp

theorem denominator361 : denominator 361 = 0 := by
  have pf : (361:ℕ).primeFactors = {19} := by decide +kernel
  have hweight : ∀ x y, weight 361 (curve x y) = residueWeight x y := by
    intro x y
    simp [weight, pf, residueWeight]
  have small : ∑ x ∈ range 19, ∑ y ∈ range 19, residueWeight x y = 0 := by decide +kernel
  have hsum : ∑ x ∈ range 361, ∑ y ∈ range 361, residueWeight x y = 0 := by
    simp_rw [show ∀ x, ∑ y ∈ range 361, residueWeight x y =
        (19:ℤ) * ∑ y ∈ range 19, residueWeight x y from
      fun x => periodic_sum (residueWeight x) 19 (modulus_y x) 19]
    rw [← mul_sum]
    have hx : ∀ x, (∑ y ∈ range 19, residueWeight (x+19) y) = ∑ y ∈ range 19, residueWeight x y := by
      intro x
      simp_rw [modulus_x]
    rw [periodic_sum (fun x => ∑ y ∈ range 19, residueWeight x y) 19 hx 19, small]
    norm_num
  simp [denominator, hweight, hsum]

def accum (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => accum f n + f n

theorem sum_accum (f : ℕ → ℤ) (n : ℕ) : ∑ k ∈ range n, f k = accum f n := by
  induction n with
  | zero => simp [accum]
  | succ n ih => rw [sum_range_succ, ih, accum]

def fastSquare (n : ℕ) : ℤ := accum (fun k => lookup k * lookup (n-k)) (n+1)

def fast (n : ℕ) : ℤ :=
  accum (fun k => if 11 ∣ k then fastSquare (k/11) * fastSquare (n-k) else 0) (n+1)

theorem fast_eq (n : ℕ) : evaluate n = fast n := by
  simp only [evaluate, fast, squared, convolution, sum_accum, fastSquare]

set_option maxRecDepth 12000
set_option maxHeartbeats 1000000

private theorem square_0 : fastSquare 0 = 1 := by decide +kernel
private theorem square_1 : fastSquare 1 = -2 := by decide +kernel
private theorem square_2 : fastSquare 2 = -1 := by decide +kernel
private theorem square_3 : fastSquare 3 = 2 := by decide +kernel
private theorem square_4 : fastSquare 4 = 1 := by decide +kernel
private theorem square_5 : fastSquare 5 = 2 := by decide +kernel
private theorem square_6 : fastSquare 6 = -2 := by decide +kernel
private theorem square_7 : fastSquare 7 = 0 := by decide +kernel
private theorem square_8 : fastSquare 8 = -2 := by decide +kernel
private theorem square_9 : fastSquare 9 = -2 := by decide +kernel
private theorem square_10 : fastSquare 10 = 1 := by decide +kernel
private theorem square_11 : fastSquare 11 = 0 := by decide +kernel
private theorem square_12 : fastSquare 12 = 0 := by decide +kernel
private theorem square_13 : fastSquare 13 = 2 := by decide +kernel
private theorem square_14 : fastSquare 14 = 3 := by decide +kernel
private theorem square_15 : fastSquare 15 = -2 := by decide +kernel
private theorem square_16 : fastSquare 16 = 2 := by decide +kernel
private theorem square_17 : fastSquare 17 = 0 := by decide +kernel
private theorem square_18 : fastSquare 18 = 0 := by decide +kernel
private theorem square_19 : fastSquare 19 = -2 := by decide +kernel
private theorem square_20 : fastSquare 20 = -2 := by decide +kernel
private theorem square_21 : fastSquare 21 = 0 := by decide +kernel
private theorem square_22 : fastSquare 22 = 0 := by decide +kernel
private theorem square_23 : fastSquare 23 = -2 := by decide +kernel
private theorem square_24 : fastSquare 24 = -1 := by decide +kernel
private theorem square_25 : fastSquare 25 = 0 := by decide +kernel
private theorem square_26 : fastSquare 26 = 2 := by decide +kernel
private theorem square_27 : fastSquare 27 = 2 := by decide +kernel
private theorem square_28 : fastSquare 28 = -2 := by decide +kernel
private theorem square_29 : fastSquare 29 = 2 := by decide +kernel
private theorem square_30 : fastSquare 30 = 1 := by decide +kernel
private theorem square_31 : fastSquare 31 = 2 := by decide +kernel
private theorem square_32 : fastSquare 32 = 0 := by decide +kernel
private theorem square_35 : fastSquare 35 = -2 := by decide +kernel
private theorem square_41 : fastSquare 41 = 0 := by decide +kernel
private theorem square_52 : fastSquare 52 = 1 := by decide +kernel
private theorem square_63 : fastSquare 63 = -2 := by decide +kernel
private theorem square_74 : fastSquare 74 = 0 := by decide +kernel
private theorem square_85 : fastSquare 85 = 2 := by decide +kernel
private theorem square_96 : fastSquare 96 = -2 := by decide +kernel
private theorem square_107 : fastSquare 107 = 0 := by decide +kernel
private theorem square_118 : fastSquare 118 = 4 := by decide +kernel
private theorem square_129 : fastSquare 129 = 2 := by decide +kernel
private theorem square_140 : fastSquare 140 = -1 := by decide +kernel
private theorem square_151 : fastSquare 151 = 2 := by decide +kernel
private theorem square_162 : fastSquare 162 = 0 := by decide +kernel
private theorem square_173 : fastSquare 173 = 0 := by decide +kernel
private theorem square_184 : fastSquare 184 = 1 := by decide +kernel
private theorem square_195 : fastSquare 195 = -2 := by decide +kernel
private theorem square_206 : fastSquare 206 = 2 := by decide +kernel
private theorem square_217 : fastSquare 217 = 0 := by decide +kernel
private theorem square_228 : fastSquare 228 = 0 := by decide +kernel
private theorem square_239 : fastSquare 239 = 0 := by decide +kernel
private theorem square_250 : fastSquare 250 = -2 := by decide +kernel
private theorem square_261 : fastSquare 261 = 4 := by decide +kernel
private theorem square_272 : fastSquare 272 = 0 := by decide +kernel
private theorem square_283 : fastSquare 283 = 0 := by decide +kernel
private theorem square_294 : fastSquare 294 = 2 := by decide +kernel
private theorem square_305 : fastSquare 305 = 0 := by decide +kernel
private theorem square_316 : fastSquare 316 = -2 := by decide +kernel
private theorem square_327 : fastSquare 327 = -2 := by decide +kernel
private theorem square_338 : fastSquare 338 = 2 := by decide +kernel
private theorem square_349 : fastSquare 349 = 0 := by decide +kernel
private theorem square_360 : fastSquare 360 = 0 := by decide +kernel

private def known : ℕ → ℤ
  | 0 => 1
  | 1 => -2
  | 2 => -1
  | 3 => 2
  | 4 => 1
  | 5 => 2
  | 6 => -2
  | 7 => 0
  | 8 => -2
  | 9 => -2
  | 10 => 1
  | 11 => 0
  | 12 => 0
  | 13 => 2
  | 14 => 3
  | 15 => -2
  | 16 => 2
  | 17 => 0
  | 18 => 0
  | 19 => -2
  | 20 => -2
  | 21 => 0
  | 22 => 0
  | 23 => -2
  | 24 => -1
  | 25 => 0
  | 26 => 2
  | 27 => 2
  | 28 => -2
  | 29 => 2
  | 30 => 1
  | 31 => 2
  | 32 => 0
  | 35 => -2
  | 41 => 0
  | 52 => 1
  | 63 => -2
  | 74 => 0
  | 85 => 2
  | 96 => -2
  | 107 => 0
  | 118 => 4
  | 129 => 2
  | 140 => -1
  | 151 => 2
  | 162 => 0
  | 173 => 0
  | 184 => 1
  | 195 => -2
  | 206 => 2
  | 217 => 0
  | 228 => 0
  | 239 => 0
  | 250 => -2
  | 261 => 4
  | 272 => 0
  | 283 => 0
  | 294 => 2
  | 305 => 0
  | 316 => -2
  | 327 => -2
  | 338 => 2
  | 349 => 0
  | 360 => 0
  | n => fastSquare n

private theorem known_eq (n : ℕ) : known n = fastSquare n := by
  unfold known
  split
  · exact square_0.symm
  · exact square_1.symm
  · exact square_2.symm
  · exact square_3.symm
  · exact square_4.symm
  · exact square_5.symm
  · exact square_6.symm
  · exact square_7.symm
  · exact square_8.symm
  · exact square_9.symm
  · exact square_10.symm
  · exact square_11.symm
  · exact square_12.symm
  · exact square_13.symm
  · exact square_14.symm
  · exact square_15.symm
  · exact square_16.symm
  · exact square_17.symm
  · exact square_18.symm
  · exact square_19.symm
  · exact square_20.symm
  · exact square_21.symm
  · exact square_22.symm
  · exact square_23.symm
  · exact square_24.symm
  · exact square_25.symm
  · exact square_26.symm
  · exact square_27.symm
  · exact square_28.symm
  · exact square_29.symm
  · exact square_30.symm
  · exact square_31.symm
  · exact square_32.symm
  · exact square_35.symm
  · exact square_41.symm
  · exact square_52.symm
  · exact square_63.symm
  · exact square_74.symm
  · exact square_85.symm
  · exact square_96.symm
  · exact square_107.symm
  · exact square_118.symm
  · exact square_129.symm
  · exact square_140.symm
  · exact square_151.symm
  · exact square_162.symm
  · exact square_173.symm
  · exact square_184.symm
  · exact square_195.symm
  · exact square_206.symm
  · exact square_217.symm
  · exact square_228.symm
  · exact square_239.symm
  · exact square_250.symm
  · exact square_261.symm
  · exact square_272.symm
  · exact square_283.symm
  · exact square_294.symm
  · exact square_305.symm
  · exact square_316.symm
  · exact square_327.symm
  · exact square_338.symm
  · exact square_349.symm
  · exact square_360.symm
  · rfl

private def certifiedSum (n : ℕ) : ℤ :=
  accum (fun k => if 11 ∣ k then known (k/11) * known (n-k) else 0) (n+1)

private theorem certified_eq (n : ℕ) : certifiedSum n = fast n := by
  simp only [certifiedSum, fast, known_eq]

theorem values : numerator 361 = -19 ∧ numerator 4 = 2 ∧ numerator 9 = -2 ∧ numerator 36 = -4 := by
  change numerator (360+1) = _ ∧ numerator (3+1) = _ ∧ numerator (8+1) = _ ∧ numerator (35+1) = _
  simp only [coeff_eta (by decide : 360 ≤ 360), coeff_eta (by decide : 3 ≤ 360),
    coeff_eta (by decide : 8 ≤ 360), coeff_eta (by decide : 35 ≤ 360), fast_eq, ← certified_eq]
  decide +kernel

theorem main : numerator 361 = -19 ∧ denominator 361 = 0 ∧
    (¬ ∃ r : ℚ, r * denominator 361 = numerator 361) ∧
    Nat.Coprime 4 9 ∧ repair 4 = 2 ∧ repair 9 = 3 ∧ repair 36 = 3 ∧
    repair (4*9) ≠ repair 4 * repair 9 := by
  obtain ⟨ha,h4,h9,h36⟩ := values
  have d4 : denominator 4 = -4 := by decide +kernel
  have d9 : denominator 9 = -3 := by decide +kernel
  have d36 : denominator 36 = 12 := by decide +kernel
  have r4 : repair 4 = 2 := by rw [repair, d4, h4]; decide +kernel
  have r9 : repair 9 = 3 := by rw [repair, d9, h9]; decide +kernel
  have r36 : repair 36 = 3 := by rw [repair, d36, h36]; decide +kernel
  refine ⟨ha, denominator361, ?_, by decide, r4, r9, r36, ?_⟩
  · rw [denominator361, ha]
    norm_num
  · change repair 36 ≠ _
    rw [r36, r4, r9]
    decide

end
end Conjectures.EtaRatio

theorem OMA.solution : type_of% @OMA.S_mo_477204.main :=
  ⟨Conjectures.EtaRatio.main, Conjectures.EtaRatio.denominator_power⟩
