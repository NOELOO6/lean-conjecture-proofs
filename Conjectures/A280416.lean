/-
Reading the right half-axis of rule 262

Does the half-axis readout of Wu’s cellular automaton eventually repeat with period two?

Chai Wah Wu conjectured that the binary readout of the half-axis from the origin to the
right edge repeats every two generations after step 29. The theorem proves that it reads
1 at every even step from 30 and 7 at every odd step from 31, and derives the stated
rational generating function including its degree-31 numerator.

The kernel checks the first 38 steps of the cellular automaton from its single-cell seed.
A strip four cells behind the front repeats every eight steps after translating eight
cells. Reflection keeps the interior of the half-axis dark. Pavel Pleskov previously
proved the common axis pattern for the reverse readout A280415. This proof independently
establishes the pattern and verifies the exact A280416 readout and generating function.
Clément Trécourt supplied its upstream statement.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A280416.md
-/

module

public import Conjectures.Rule262Axis
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.Algebra.BigOperators.Intervals

/-! # The decimal readout of the right half-axis of rule 262

The first thirty readouts come from the verified initial table. Every
later row encodes one at even times and seven at odd times. The
explicit numerator is obtained by multiplying the series by x²−1.
Chai Wah Wu proposed both formulas. A prior LeftToSolve proof for
A280415 established the axial pattern for the opposite reading order.
-/

@[expose] public section
namespace Conjectures.Rule262
open OuterTotalistic Finset PowerSeries
open scoped PowerSeries
def value (n : ℕ) : ℤ := ∑ k∈range (n+1),if cell 262 n (k:ℤ) 0 then (2:ℤ)^(n-k) else 0

def initialValues : List ℤ := [1, 3, 1, 7, 17, 39, 65, 199, 65, 455, 1025, 2055, 4097, 8199, 16385, 32775, 65537, 131079, 262145, 524295, 1048577, 2097159, 4194305, 8388615, 16777217, 33554439, 67108865, 134217735, 268435457, 805306375]
def closed (t : ℕ) : ℤ := if t<30 then initialValues.getD t 0 else if t%2=0 then 1 else 7

private theorem initial_check : ∀ t : Fin 30,
    (∑ k∈range (t.val+1),if read t.val k 0 then (2:ℤ)^(t.val-k) else 0)=closed t.val := by decide +kernel

theorem value_eq (t : ℕ) : value t=closed t := by
  unfold value
  by_cases h : t<30
  · convert initial_check ⟨t,h⟩ using 1
    apply sum_congr rfl
    intro k _
    rw [finite_correct (by omega)]
    rfl
  · rw [sum_congr rfl (g:=fun k => if pattern t (t-k) then (2:ℤ)^(t-k) else 0) (by
      intro k hk;rw [half_axis (by omega) (by have :=mem_range.mp hk;omega)])]
    rw [show (∑ k∈range (t+1),if pattern t (t-k) then (2:ℤ)^(t-k) else 0)=
      ∑ d∈range (t+1),if pattern t d then (2:ℤ)^d else 0 by
        simpa using sum_range_reflect (fun d => if pattern t d then (2:ℤ)^d else 0) (t+1)]
    rw [← sum_subset (s₁:=range 3) (range_mono (by omega : 3≤t+1)) (by
      intro d _ hd;have : 3≤d := by simpa using hd
      simp [pattern,show d≠0 by omega,show ¬d≤2 by omega])]
    rcases (show t%2=0 ∨ t%2=1 by omega) with e|e <;> simp [sum_range_succ,pattern,closed,h,e]

theorem periodic {n : ℕ} (hn : 32≤n) : value n=value (n-2) := by
  rw [value_eq,value_eq];simp [closed,show ¬n<30 by omega,show ¬n-2<30 by omega,show (n-2)%2=n%2 by omega]

noncomputable def numerator : ℚ⟦X⟧ := ∑ j∈range 32,
  C (((if 2≤j then closed (j-2) else 0)-closed j : ℤ):ℚ)*X^j

theorem coeff_numerator (n : ℕ) : coeff n numerator=
    if n<32 then (((if 2≤n then closed (n-2) else 0)-closed n : ℤ):ℚ) else 0 := by
  rw [numerator,map_sum]
  simp only [coeff_C_mul,coeff_X_pow,mul_ite,mul_one,mul_zero]
  simp [mem_range,eq_comm]

theorem gf_numerator : mk (fun n => (value n:ℚ))*(X^2-1:ℚ⟦X⟧)=numerator := by
  ext n
  rw [mul_sub,mul_one,map_sub,coeff_mul_X_pow',coeff_numerator,coeff_mk,coeff_mk,value_eq,value_eq]
  by_cases h : n<32
  · split_ifs <;> push_cast <;> ring
  · have e:=periodic (n:=n) (by omega);simp only [value_eq] at e
    simp [h,show 2≤n by omega,e]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 1600000 in
theorem numerator_explicit : numerator=805306368 * X ^ 31 + 268435456 * X ^ 30 - 671088640 * X ^ 29 - 201326592 * X ^ 28 - 100663296 * X ^ 27 - 50331648 * X ^ 26 - 25165824 * X ^ 25 - 12582912 * X ^ 24 - 6291456 * X ^ 23 - 3145728 * X ^ 22 - 1572864 * X ^ 21 - 786432 * X ^ 20 - 393216 * X ^ 19 - 196608 * X ^ 18 - 98304 * X ^ 17 - 49152 * X ^ 16 - 24576 * X ^ 15 - 12288 * X ^ 14 - 6144 * X ^ 13 - 3072 * X ^ 12 - 1600 * X ^ 11 - 960 * X ^ 10 - 256 * X ^ 9 - 160 * X ^ 7 - 48 * X ^ 6 - 32 * X ^ 5 - 16 * X ^ 4 - 4 * X ^ 3 - 3 * X - 1 := by
  norm_num [numerator,Finset.sum_range_succ,closed,initialValues]
  <;> push_cast <;> simp only [map_ofNat,map_natCast,map_intCast,map_one,map_zero] <;> ring

theorem wu : (∀ n : ℕ,32≤n → (value n:ℚ)=value (n-2)) ∧
    (mk (fun n => (value n:ℚ))*(X^2-1:ℚ⟦X⟧)=805306368 * X ^ 31 + 268435456 * X ^ 30 - 671088640 * X ^ 29 - 201326592 * X ^ 28 - 100663296 * X ^ 27 - 50331648 * X ^ 26 - 25165824 * X ^ 25 - 12582912 * X ^ 24 - 6291456 * X ^ 23 - 3145728 * X ^ 22 - 1572864 * X ^ 21 - 786432 * X ^ 20 - 393216 * X ^ 19 - 196608 * X ^ 18 - 98304 * X ^ 17 - 49152 * X ^ 16 - 24576 * X ^ 15 - 12288 * X ^ 14 - 6144 * X ^ 13 - 3072 * X ^ 12 - 1600 * X ^ 11 - 960 * X ^ 10 - 256 * X ^ 9 - 160 * X ^ 7 - 48 * X ^ 6 - 32 * X ^ 5 - 16 * X ^ 4 - 4 * X ^ 3 - 3 * X - 1) :=
  ⟨fun n hn => congrArg (fun z : ℤ => (z:ℚ)) (periodic hn),gf_numerator.trans numerator_explicit⟩

end Conjectures.Rule262
