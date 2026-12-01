import Both
import PrimeMass
import SharpPsi
import Transfer
import Mathlib.Analysis.Complex.ExponentialBounds

open Finset Nat Real ArithmeticFunction OMA.S_oeis_a192820
open scoped Chebyshev
namespace NoeDyadic
noncomputable section

theorem gate_estimate (x i : ℕ) (_hi : 0 < i) :
    (∑ d ∈ Ioc 0 (x/i), vonMangoldt d) ≤ (7/5)*((x:ℝ)/i) := by
  have he : (∑ d ∈ Ioc 0 (x/i), vonMangoldt d) = ψ ((x:ℝ)/i) := by
    rw [Chebyshev.psi,Nat.floor_div_natCast,Nat.floor_natCast]
  rw [he]; exact DyadicAP.psi_sharp (by positivity)

abbrev LowerCertificate := ∀ r, kernel Lower.ws r ≤ wanted 100000000 r + budget Lower.gs r
abbrev UpperCertificate := ∀ r, kernel Upper.ws r ≤ wanted (-100000000) r + budget Upper.gs r

theorem count_estimates (lc : LowerCertificate) (uc : UpperCertificate) : LowCount ∧ HighCount ∧ HighHalf := by
  have ll : (6931471803/10000000000:ℝ) ≤ Real.log 2 := by linarith only [Real.log_two_gt_d9]
  have uu : Real.log 2 ≤ (6931471808/10000000000:ℝ) := by linarith only [Real.log_two_lt_d9]
  constructor
  · intro y hy
    have low := Lower.mass_lower ll uu lc hy (gate_estimate y)
    have h := mass_logs (x:=y) (by omega)
    have eq : nonprimeMass y = ψ (y:ℝ)-θ (y:ℝ) := by
      rw [Chebyshev.psi_sub_theta_eq_sum_not_prime,Nat.floor_natCast]; rfl
    rw [eq] at h
    have np := DyadicAP.psi_powers (x:=(y:ℝ)) (by exact_mod_cast (show 1≤y by omega))
    linarith only [low,h,np]
  constructor
  · intro y hy
    apply le_trans (logs_mass y (u:=(y:ℝ)/2) (by positivity) (fun _ hp => log_on_window hp))
    exact Upper.mass_upper ll uu uc hy (gate_estimate y)
  · intro x hx
    have hpos : (0:ℝ)<x := by exact_mod_cast (show 0<x by omega)
    have h := logs_mass (x/2) (u:=(x:ℝ)/4) (by positivity) (fun _ hp => log_on_half hp)
    have upper := Upper.mass_upper ll uu uc (X:=x/2) (by omega) (gate_estimate (x/2))
    have hh : (2:ℝ)*(↑(x/2:ℕ):ℝ) ≤ x := by exact_mod_cast (show 2*(x/2) ≤ x by omega)
    linarith

theorem from_certificates (lc : LowerCertificate) (uc : UpperCertificate) (base : PiBase)
    (small : (∀ y : ℕ, 4194304 ≤ y → 127466 ≤ halfCount y) → ∀ x : ℕ, x < 4194304 →
      ∃ z, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y → halfCount z + x.primeCounting/7 ≤ halfCount y) :
    ∀ n : ℕ, 1 ≤ n → ∃ m : ℕ, IsLeast (Thresholds n) m ∧ Nat.primeCounting m ≤ 7*n := by
  obtain ⟨low,high,half⟩ := count_estimates lc uc
  have ll : (69/100:ℝ) ≤ Real.log 2 := by linarith only [Real.log_two_gt_d9]
  have uu : Real.log 2 ≤ (694/1000:ℝ) := by linarith only [Real.log_two_lt_d9]
  have all : WindowCondition := by
    intro x; by_cases h : x < 4194304
    · exact small (fun _ hx => tail_supply low ll uu hx) x h
    · exact large_windows low half (pi_upper base high ll uu) ll (by omega)
  exact fun n _ => from_windows all n
end
end NoeDyadic
