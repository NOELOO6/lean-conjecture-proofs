import PrimeLoss
import CubicSurvivors
import Atlas5Table
import Lmo5Density
import Inner5Table
import Lmo5Index
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5
def pc := preferDense Lmo5.smallRank InnerCert5.pc 184
theorem ranks : ∀ t≤316,pc t=t.primeCounting := preferDense_ok Lmo5.small_rank_ok InnerCert5.oracle
def more := cubicCache pc Lmo5.atPrime 316 184 16
theorem more_ok : CacheSound more := fun p n v _ h=>cubic_cache_ok ranks Lmo5.index_actual 16 p n v h
def cache := cascadeCache Atlas5.cache more
theorem valid : CacheSound cache := cascade_sound Atlas5.valid more_ok
def quick := instantPhi cache pc 316
theorem leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial := fun _ _ _ h=>instantPhi_sound valid ranks h
def prevWords (j : ℕ) : ℕ := (if j<1 then 0x3b0000003500000000000000000000002f00000000000000000000002b000000000000002900000025000000000000001f00000000000000000000001d0000001700000000000000000000001300000000000000110000000d000000000000000b0000000700000000000000050000000300000002000000000000 else 0x4700000043000000000000003d000000000000)
def previous (q : ℕ) := readField (prevWords (q/64)) (16*(q%64)) 16
def gate := prevGate previous 73
def gapTest (q : ℕ) := decide (previous q=0) || checkedGap Lmo5.smallRank 184 q (previous q)
theorem gap0 : ∀ i, 0 ≤ i → i < 74 → gapTest i=true := batchCheck_ok _ 0 74 (by decide +kernel)
theorem admissible : GapSound gate := by
  apply prevGate_sound Lmo5.small_rank_ok
  intro q h active
  have t:=gap0 q (Nat.zero_le _) (by omega)
  simpa only [gapTest,active,decide_false,Bool.false_or] using t
end FiroozCount.Loss5
