import PrimePanels
import TriangleCounter
import DecadeTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.InnerCert5
open Wheel30
def seedMask : ℕ := eval% primeBits 31 0 ((fastList 7).map (rowOf 31)) (flags (fastList 7))
theorem seedMask_ok : primeBits 31 0 ((fastList 7).map (rowOf 31)) (flags (fastList 7))=seedMask := by decide +kernel
def seedBit (n : ℕ) := seedMask.testBit n
theorem seed_ok (n : ℕ) (bound : n≤30) : seedBit n=decide n.Prime := by
  have h:=buffer_bits (base:=0) (j:=n) (w:=31) (y:=7) rfl seedMask_ok (by decide) (by omega) (by omega)
  exact Bool.eq_iff_iff.mpr (by simpa only [seedBit,Nat.zero_add,decide_eq_true_eq] using h)
end FiroozCount.InnerCert5
