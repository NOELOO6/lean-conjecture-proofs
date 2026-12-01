import DirectLoss
import HintedTrace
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
def quick := knownQuick cache pc Lmo5.primeBit 316 184
theorem leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial := fun _ _ _ h=>known_quick_ok valid ranks Lmo5.primeBit_ok h
def gate := tableGap Lmo5.smallRank Lmo5.primeBit 184
theorem admissible : GapSound gate := table_gap_ok Lmo5.small_rank_ok Lmo5.primeBit_ok
end FiroozCount.Loss5
