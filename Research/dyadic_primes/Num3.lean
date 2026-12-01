import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Rat.BigOperators
import Mathlib.Data.Rat.Cast.Order
open Finset
namespace ProgressionEstimate
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
def scale (j : Fin 75) : ℕ := (#[(1 : ℕ),1,2,2,4,4,5,5,7,7,10,10,11,11,13,13,14,14,16,17,19,19,20,20,22,22,23,24,26,26,27,28,28,29,29,31,34,35,35,37,37,39,40,41,41,42,43,44,44,45,46,47,50,50,52,52,53,55,56,58,58,61,61,64,65,65,67,68,68,70,73,73,76,77,80])[j.val]!
def shift (j : Fin 75) : ℕ := (#[(1 : ℕ),2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,2,2,1,2,1,2,1,2,1,1,1,2,1,1,2,1,2,2,2,1,2,1,2,1,1,1,2,2,1,1,2,1,2,1,1,2,1,2,2,1,2,1,2,1,2,2,1,2,1,1,2,2,1,2,1,2,1])[j.val]!
def idx (j : Fin 75) : ℤ := (#[(1000000 : ℤ),(-550000 : ℤ),(-224999 : ℤ),(-225000 : ℤ),(-137500 : ℤ),250000,110000,(-200000 : ℤ),(-142857 : ℤ),78571,45000,7369,10172,(-56699 : ℤ),(-43222 : ℤ),38703,32143,35490,(-8760 : ℤ),(-50579 : ℤ),(-23684 : ℤ),28947,(-31185 : ℤ),26681,3350,(-4341 : ℤ),22811,1056,19110,457,(-4144 : ℤ),7633,(-35714 : ℤ),(-1679 : ℤ),(-34483 : ℤ),17742,13330,(-2857 : ℤ),24451,(-27027 : ℤ),3629,8705,3172,3082,(-13251 : ℤ),13095,(-13404 : ℤ),(-1437 : ℤ),2873,(-11181 : ℤ),(-3225 : ℤ),11702,7526,5167,9141,(-15352 : ℤ),(-16757 : ℤ),6470,5168,17241,557,(-1544 : ℤ),486,2190,(-13379 : ℤ),3490,(-2739 : ℤ),(-7670 : ℤ),3748,3581,(-6164 : ℤ),6164,12942,5936,1752])[j.val]!
def loexp (j : Fin 75) : ℕ := (#[(0 : ℕ),0,512,512,1024,1024,1188,1188,1437,1437,1700,1700,1771,1771,1894,1894,1949,1949,2048,2092,2174,2174,2212,2212,2283,2283,2316,2347,2406,2406,2434,2461,2461,2487,2487,2536,2604,2626,2626,2667,2667,2706,2724,2743,2743,2760,2778,2795,2795,2811,2828,2843,2889,2889,2918,2918,2932,2960,2973,2999,2999,3036,3036,3072,3083,3083,3105,3116,3116,3138,3169,3169,3198,3208,3236])[j.val]!
def gate (j : Fin 16) : ℕ := (#[(2 : ℕ),61,70,78,79,82,127,137,214,226,229,1009,1109,2249,4946,5001])[j.val]!
def gweight (j : Fin 16) : ℕ := (#[(1000 : ℕ),13000,284000,173000,607000,7000,29000,633000,10000,279000,450000,372000,87000,384000,349000,29725299])[j.val]!

def weight (j : Fin 75) : ℤ := (scale j:ℤ)*idx j
def logScore (j : Fin 75) : ℤ := -(idx j) * ((loexp j : ℤ) + if 0 < idx j then 1 else 0)

theorem scale_spec : ∀ j : Fin 75, 0 < scale j ∧ scale j ≤ 65536 ∧ (shift j).Coprime 3 ∧ shift j < 3 ∧
    2 ^ loexp j ≤ scale j ^ 512 ∧ scale j ^ 512 ≤ 2 ^ (loexp j+1) := by decide +kernel
theorem gate_spec : ∀ j : Fin 16, 0 < gate j ∧ gate j ≤ 5001 := by decide +kernel
theorem density_zero : ∑ j : Fin 75, idx j = 0 := by decide +kernel
theorem weight_sum : ∑ j : Fin 75, |weight j| ≤ 34000000 := by decide +kernel
theorem logScore_sum : 213082894 ≤ ∑ j : Fin 75, logScore j := by decide +kernel
theorem far_budget : (∑ j : Fin 75, |weight j|) ≤ ∑ j : Fin 16, (gweight j:ℤ) := by decide +kernel
theorem gate_cost : (7/5:ℚ)*(∑ j : Fin 16, (gweight j:ℚ)/(gate j:ℚ)) ≤ 41300 := by decide +kernel

def countRaw (R u : ℕ) := (R+3-u)/3
def kernelZ (R u : ℕ) : ℤ := ∑ j : Fin 75, weight j * (countRaw (R/scale j) (u*shift j%3) : ℕ)
def budgetZ (R : ℕ) : ℤ := ∑ j : Fin 16, if gate j ≤ R then (gweight j : ℤ) else 0
def wantedZ (R u : ℕ) : ℤ := if R=1 then (if u=1 then 1000000 else -550000) else 0
def raw (R u : ℕ) : Prop := kernelZ R u ≤ wantedZ R u + budgetZ R
instance (R u : ℕ) : Decidable (raw R u) := inferInstanceAs (Decidable (kernelZ R u ≤ wantedZ R u + budgetZ R))
end ProgressionEstimate
