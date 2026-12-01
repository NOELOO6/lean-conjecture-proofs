import Lmo5FactorData0
import FactorBits
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def fpage (j : ℕ) := fa0 j
def fcode (n : ℕ) := readField (fpage (n/128)) (32*(n%128)) 32
def factors : FactorLookup := ⟨fun n=>fcode n/4,fun n=>if fcode n%4=0 then 0 else if fcode n%4=1 then 1 else -1⟩
def primeMask : ℕ := eval% primeBits 185 0 ((fastList 13).map (rowOf 185)) (flags (fastList 13))
theorem primeMask_ok : primeBits 185 0 ((fastList 13).map (rowOf 185)) (flags (fastList 13))=primeMask := by decide +kernel
def primeBit (n : ℕ) := primeMask.testBit n
theorem primeBit_ok (n : ℕ) (fits : n≤184) : primeBit n=decide n.Prime := by
  have h:=buffer_bits (base:=0) (j:=n) (w:=185) (y:=13) rfl primeMask_ok (by decide) (by omega) (by omega)
  exact Bool.eq_iff_iff.mpr (by simpa only [primeBit,Nat.zero_add,decide_eq_true_eq] using h)
def ftest (n : ℕ) := factors.check primeBit n
end FiroozCount.Lmo5
