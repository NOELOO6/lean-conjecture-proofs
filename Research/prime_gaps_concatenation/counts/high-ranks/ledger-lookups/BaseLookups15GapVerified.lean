import BaseLookups15PredecessorsDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem gaps : GapSound SieveLedger15.gate :=
  covered_gaps Lmo15.numeric_rank_ok Lmo15.primeBit_ok (fun q h=>allPredecessors q (by omega))
end FiroozCount.BaseLookups15
#print axioms FiroozCount.BaseLookups15.gaps
