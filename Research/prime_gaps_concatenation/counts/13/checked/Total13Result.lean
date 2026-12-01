import Total13Group0
import Total13Group16
import Total13Group32
import Total13Group48
import Total13Group64
import Total13Group80
namespace FiroozCount.WordCert13
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def pairTotal567377_1048576 := pairTotal1091665_524288+pairTotal567377_524288
theorem okpairTotal567377_1048576 : querySum sel valAt 567377 1048576=pairTotal567377_1048576 := pair_interval_join sel valAt 567377 524288 524288 pairTotal1091665_524288 pairTotal567377_524288 okpairTotal1091665_524288 okpairTotal567377_524288
def pairTotal43089_1572864 := pairTotal567377_1048576+pairTotal43089_524288
theorem okpairTotal43089_1572864 : querySum sel valAt 43089 1572864=pairTotal43089_1572864 := pair_interval_join sel valAt 43089 524288 1048576 pairTotal567377_1048576 pairTotal43089_524288 okpairTotal567377_1048576 okpairTotal43089_524288
def pairTotal2140241_1022037 := pairTotal2664529_497749+pairTotal2140241_524288
theorem okpairTotal2140241_1022037 : querySum sel valAt 2140241 1022037=pairTotal2140241_1022037 := pair_interval_join sel valAt 2140241 524288 497749 pairTotal2664529_497749 pairTotal2140241_524288 okpairTotal2664529_497749 okpairTotal2140241_524288
def pairTotal1615953_1546325 := pairTotal2140241_1022037+pairTotal1615953_524288
theorem okpairTotal1615953_1546325 : querySum sel valAt 1615953 1546325=pairTotal1615953_1546325 := pair_interval_join sel valAt 1615953 524288 1022037 pairTotal2140241_1022037 pairTotal1615953_524288 okpairTotal2140241_1022037 okpairTotal1615953_524288
def pairTotal43089_3119189 := pairTotal1615953_1546325+pairTotal43089_1572864
theorem okpairTotal43089_3119189 : querySum sel valAt 43089 3119189=pairTotal43089_3119189 := pair_interval_join sel valAt 43089 1572864 1546325 pairTotal1615953_1546325 pairTotal43089_1572864 okpairTotal1615953_1546325 okpairTotal43089_1572864
theorem total_queries : querySum sel valAt 43089 3119189=210154839457 := okpairTotal43089_3119189.trans (by decide +kernel)
theorem semiprime_correction : querySum sel valAt 43089 3119189+triangleFast (pc 43088)-triangleFast (pc 3162277)=184253506727 := by
  rw [total_queries];decide +kernel
end FiroozCount.WordCert13
#print axioms FiroozCount.WordCert13.semiprime_correction
