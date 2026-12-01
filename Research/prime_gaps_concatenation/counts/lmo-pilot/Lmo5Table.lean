import NumericLayers
import Lmo5Factors
import Word5Table
import TinyRoughTable
import DagCount
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def atPage (j : ℕ) := 0x2b00002900002500001f00001d00001700001300001100000d00000b000007000005000003000002
def atPrime (i : ℕ) := readField (atPage (i/64)) (24*(i%64)) 24
def pc := WordCert5.pc
def sel := WordCert5.sel
theorem ranks : ∀ t≤2127,pc t=t.primeCounting := WordCert5.oracle
theorem bit_ok (n : ℕ) (h : n≤46) : sel n=decide n.Prime := WordCert5.table.bit_ok n (Nat.zero_le _) (by omega)
def indexTest (n : ℕ) := !(sel n) || decide (atPrime (pc n-1)=n)
theorem ic0 : batchCheck indexTest 0 47=true := by decide +kernel
theorem ib0 : (i : ℕ) → (0 ≤ i) → (i < 47) → indexTest i=true := batchCheck_ok _ _ _ ic0
theorem index_ok (n : ℕ) (fit : n≤46) (hp : n.Prime) : atPrime (pc n-1)=n := by
  have h:=ib0 n (Nat.zero_le _) (by omega)
  simpa only [indexTest,bit_ok n fit,hp,decide_true,Bool.not_true,Bool.false_or,decide_eq_true_eq] using h
end FiroozCount.Lmo5
