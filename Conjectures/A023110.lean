/-
Squares with square decimal truncations

Do the squares that stay square when their last decimal digit is removed satisfy Barker’s
recurrence?

Colin Barker conjectured that the increasing list of squares which remain squares after
deleting the final digit satisfies an order-21 recurrence. With zero-based indexing it
reads a(n) = 1443 a(n−7) − 1443 a(n−14) + a(n−21) for every n ≥ 22. The proof starts with
the increasing enumeration of all qualifying squares.

Robert Israel identified the seven ordered Pell orbits for their square roots in 2016.
The proof checks the finite base cases and proves by descent that every positive solution
belongs to an orbit. Advancing three steps in one orbit gives the claimed identity for
the squares. Lean also verifies Barker’s full generating function with the original
indexing and Henry Bottomley’s square-root recurrence from 2001. Jianing Song noted in
2026 that Israel’s classification already establishes Barker’s conjectures.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A023110.md
-/

import Conjectures.DecimalSquareOrbits
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination

namespace A023110
open PowerSeries

/-- Barker’s generating function uses the one-based indices of the OEIS entry. -/
theorem generating_function :
    ((1-X)*(1+X+X^2+X^3+X^4+X^5+X^6)*(1-1442*X^7+X^14)) *
        PowerSeries.mk (fun n => if n=0 then (0:ℤ) else a (n-1)) =
      X^2 * (1 + 4*X + 9*X^2 + 16*X^3 + 49*X^4 + 169*X^5 + 256*X^6
        - 1082*X^7 - 4328*X^8 - 9738*X^9 - 4592*X^10 - 6698*X^11 - 6698*X^12
        - 4592*X^13 + 361*X^14 + 1444*X^15 + 3249*X^16 + 256*X^17 + 169*X^18
        + 49*X^19 + 16*X^20 : PowerSeries ℤ) := by
  let F : PowerSeries ℤ := PowerSeries.mk (fun n => if n=0 then (0:ℤ) else a (n-1))
  let P : PowerSeries ℤ :=
    C 1*X^2 + C 4*X^3 + C 9*X^4 + C 16*X^5 + C 49*X^6 + C 169*X^7 + C 256*X^8
    + C (-1082)*X^9 + C (-4328)*X^10 + C (-9738)*X^11 + C (-4592)*X^12
    + C (-6698)*X^13 + C (-6698)*X^14 + C (-4592)*X^15 + C 361*X^16
    + C 1444*X^17 + C 3249*X^18 + C 256*X^19 + C 169*X^20 + C 49*X^21 + C 16*X^22
  have h : F-C 1443*(X^7*F)+C 1443*(X^14*F)-X^21*F=P := by
    ext n
    by_cases hn : n ≤ 22
    · interval_cases n <;> simp only [map_sub,map_add,coeff_C_mul,coeff_X_pow_mul',
        P,coeff_X_pow,F,coeff_mk] <;> simp (disch := decide) [initial_values]
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show 23 ≤ n by omega)
    rw [Nat.add_comm] at hk; subst n
    have shift (i j : ℕ) (he : k+23=j+i) : coeff (k+23) (X^i*F) = coeff j F :=
      he ▸ coeff_X_pow_mul F i j
    simp only [map_sub,map_add,coeff_C_mul,shift 7 (k+16) rfl,shift 14 (k+9) rfl,
      shift 21 (k+2) rfl,F,coeff_mk,P,coeff_X_pow]
    simp (disch := omega) only [if_neg,add_zero,mul_zero]
    have hr := recurrence (k+22) (by omega)
    rw [show k+22-7=k+15 by omega,show k+22-14=k+8 by omega,show k+22-21=k+1 by omega] at hr
    rw [show k+23-1=k+22 by omega, show k+16-1=k+15 by omega,
      show k+9-1=k+8 by omega, show k+2-1=k+1 by omega]
    linear_combination hr
  change _ * F = _
  simp only [P,map_ofNat,map_neg,map_one] at h
  linear_combination h

#print axioms generating_function

end A023110
