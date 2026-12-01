import Mathlib.Tactic.FinCases
import ExtraRows
import Mathlib.Tactic.Eval
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCert.Extra
open Firoozbakht BatchTest
def actual : ℕ := eval% modulus
theorem actual_eq : modulus=actual := by decide +kernel
theorem wheel_ok : modulus.Coprime 210 := by rw [actual_eq]; decide +kernel
theorem c0 : (big actual 6 0).Coprime actual := by decide +kernel
theorem c1 : (big actual 6 1).Coprime actual := by decide +kernel
theorem c2 : (big actual 6 2).Coprime actual := by decide +kernel
theorem c3 : (big actual 6 3).Coprime actual := by decide +kernel
theorem c4 : (big actual 6 4).Coprime actual := by decide +kernel
theorem c5 : (big actual 6 5).Coprime actual := by decide +kernel
theorem c6 : (big actual 6 6).Coprime actual := by decide +kernel
theorem c7 : (big actual 6 7).Coprime actual := by decide +kernel
theorem checks : Checks := by
  intro j
  rw [actual_eq]
  fin_cases j
  · exact c0
  · exact c1
  · exact c2
  · exact c3
  · exact c4
  · exact c5
  · exact c6
  · exact c7
end FiroozCert.Extra
