import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.Data.Nat.Factorization.Root
namespace FiroozCount.PrimeParity
open Finset Nat ArithmeticFunction
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- The divisors of the square part encode the squarefree indicator by Möbius inversion. -/
theorem squarefree_sum (n : ℕ) :
    (∑ d ∈ (floorRoot 2 n).divisors, moebius d) = if Squarefree n then 1 else 0 := by
  have inv := DFunLike.congr_fun moebius_mul_coe_zeta (floorRoot 2 n)
  rw [coe_mul_zeta_apply,one_apply] at inv
  rw [inv]
  congr 1
  apply propext
  constructor
  · intro h d hd
    rw [←pow_two] at hd
    have := Nat.pow_dvd_iff_dvd_floorRoot.mp hd
    rw [h] at this
    exact isUnit_iff_dvd_one.mpr this
  · intro sf
    have hd := Nat.pow_dvd_iff_dvd_floorRoot.mpr (dvd_refl (floorRoot 2 n))
    have unit := sf (floorRoot 2 n) (by simpa [pow_two] using hd)
    exact Nat.isUnit_iff.mp unit

/-- Squarefree divisors correspond to subsets of the distinct prime factors. -/
theorem sf_count {n : ℕ} (hn : n ≠ 0) :
    (∑ d ∈ n.divisors with Squarefree d, (1:ℕ)) = 2 ^ n.primeFactors.card := by
  rw [Nat.sum_divisors_filter_squarefree hn]
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one, Finset.card_powerset, Nat.factors_eq]
  rfl

/-- Modulo four this weight distinguishes one, prime powers, and every other positive integer. -/
theorem weight_mod {n : ℕ} (hn : n ≠ 0) :
    2 ^ n.primeFactors.card % 4 = if n=1 then 1 else if IsPrimePow n then 2 else 0 := by
  by_cases one : n=1
  · simp [one]
  simp only [if_neg one, isPrimePow_iff_card_primeFactors_eq_one]
  have pos : 0 < n.primeFactors.card := by
    apply Finset.card_pos.mpr
    exact Nat.nonempty_primeFactors.mpr (by omega)
  by_cases h : n.primeFactors.card=1
  · rw [h];decide
  · rw [if_neg (by omega)]
    obtain ⟨k,hk⟩:=Nat.exists_eq_add_of_le (show 2≤n.primeFactors.card by omega)
    rw [hk,pow_add,show (2:ℕ)^2=4 by decide,Nat.mul_mod_right]

def squareMoebius : ArithmeticFunction ℤ where
  toFun n := if n.sqrt^2=n then moebius n.sqrt else 0
  map_zero' := by simp

def sf : ArithmeticFunction ℤ where
  toFun n := if Squarefree n then 1 else 0
  map_zero' := by simp

theorem square_lift_convolution : squareMoebius * (ζ : ArithmeticFunction ℤ) = sf := by
  ext n
  by_cases zero : n=0
  · simp [zero]
  rw [coe_mul_zeta_apply]
  change (∑ a ∈ n.divisors, if a.sqrt^2=a then moebius a.sqrt else 0) = _
  rw [←sum_filter]
  change _ = if Squarefree n then 1 else 0
  rw [←squarefree_sum n]
  apply sum_nbij' Nat.sqrt (·^2)
  · intro a h
    obtain ⟨hd,ha⟩:=mem_filter.mp h
    exact mem_divisors.mpr ⟨Nat.pow_dvd_iff_dvd_floorRoot.mp (by rw [ha];exact (mem_divisors.mp hd).1),
      floorRoot_ne_zero.mpr ⟨by decide,zero⟩⟩
  · intro d hd
    exact mem_filter.mpr ⟨mem_divisors.mpr ⟨Nat.pow_dvd_iff_dvd_floorRoot.mpr (mem_divisors.mp hd).1,zero⟩,by simp⟩
  · intro a ha; exact (mem_filter.mp ha).2
  · intro d _;simp
  · intro d _;rfl

theorem weight_convolution {n : ℕ} (hn : n≠0) :
    (sf * (ζ : ArithmeticFunction ℤ)) n = (2:ℤ)^n.primeFactors.card := by
  rw [coe_mul_zeta_apply]
  change (∑ d ∈ n.divisors, if Squarefree d then (1:ℤ) else 0) = _
  rw [←Finset.sum_filter, Nat.sum_divisors_filter_squarefree hn]
  simp only [sum_const,nsmul_eq_mul,mul_one,card_powerset,Nat.factors_eq,Nat.cast_pow,Nat.cast_ofNat]
  rfl

def divisorCount (x : ℕ) : ℤ := ∑ d ∈ Ioc 0 x, ((x/d:ℕ):ℤ)

theorem divisor_convolution (x : ℕ) :
    (∑ n ∈ Ioc 0 x, ((ζ:ArithmeticFunction ℤ)*(ζ:ArithmeticFunction ℤ)) n) = divisorCount x := by
  rw [ArithmeticFunction.sum_Ioc_mul_zeta_eq_sum]
  apply sum_congr rfl
  intro d hd
  rw [ArithmeticFunction.natCoe_apply,ArithmeticFunction.zeta_apply_ne (mem_Ioc.mp hd).1.ne'];simp

/-- Count powers of two indexed by distinct prime factors using square divisors and the divisor hyperbola. -/
theorem weighted_hyperbola (x : ℕ) :
    (∑ n ∈ Ioc 0 x, (2:ℤ)^n.primeFactors.card) =
    ∑ d ∈ Ioc 0 x.sqrt, moebius d * divisorCount (x/d^2) := by
  calc
    _ = ∑ n ∈ Ioc 0 x, (sf * (ζ:ArithmeticFunction ℤ)) n :=
      sum_congr rfl fun n h => (weight_convolution (mem_Ioc.mp h).1.ne').symm
    _ = ∑ a ∈ Ioc 0 x, squareMoebius a * divisorCount (x/a) := by
      rw [←square_lift_convolution,mul_assoc,ArithmeticFunction.sum_Ioc_mul_eq_sum_sum]
      exact sum_congr rfl fun a _ => congrArg (squareMoebius a * ·) (divisor_convolution _)
    _ = ∑ d ∈ Ioc 0 x.sqrt, moebius d * divisorCount (x/d^2) := by
      change (∑ a ∈ Ioc 0 x, (if a.sqrt^2=a then moebius a.sqrt else 0) * _) = _
      simp_rw [ite_mul,zero_mul]
      rw [←sum_filter]
      apply sum_nbij' Nat.sqrt (·^2)
      · intro a ha
        obtain ⟨hm,h⟩:=mem_filter.mp ha
        obtain ⟨lo,hi⟩:=mem_Ioc.mp hm
        exact mem_Ioc.mpr ⟨by by_contra! hz; simp [show a.sqrt=0 by omega] at h;omega,
          Nat.le_sqrt.mpr (by simpa only [←pow_two,h] using hi)⟩
      · intro d hd
        obtain ⟨lo,hi⟩:=mem_Ioc.mp hd
        exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨pow_pos lo _, by simpa [pow_two] using Nat.le_sqrt.mp hi⟩,by simp⟩
      · intro a ha;exact (mem_filter.mp ha).2
      · intro d _;simp
      · intro a ha;rw [(mem_filter.mp ha).2]
end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.squarefree_sum
#print axioms FiroozCount.PrimeParity.weight_mod
