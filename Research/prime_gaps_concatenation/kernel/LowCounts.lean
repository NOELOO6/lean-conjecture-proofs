import Legendre
import DecadeTable
namespace FiroozCount
open Firoozbakht

theorem boundary_via_legendre (e v : ℕ) (h : legendre (10^e-1) = v) : below e = v := by
  rw [legendre_spec,Nat.primeCounting_sub_one] at h
  exact h

theorem count2 : below 2 = 25 := boundary_via_legendre _ _ (by decide +kernel)
theorem count3 : below 3 = 168 := boundary_via_legendre _ _ (by decide +kernel)
theorem count4 : below 4 = 1229 := boundary_via_legendre _ _ (by decide +kernel)
theorem count5 : below 5 = 9592 := boundary_via_legendre _ _ (by decide +kernel)

end FiroozCount
#print axioms FiroozCount.count5
