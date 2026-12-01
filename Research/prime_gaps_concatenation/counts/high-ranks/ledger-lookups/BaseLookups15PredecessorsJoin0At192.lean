import BaseLookups15PredecessorsPart393216
import BaseLookups15PredecessorsPart395264
import BaseLookups15PredecessorsPart397312
import BaseLookups15PredecessorsPart399360
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt393216To397312 : ∀ i, 393216 ≤ i → i < 397312 → goodGap i=true := check_join PredecessorsAt393216To395264 PredecessorsAt395264To397312
theorem PredecessorsAt397312To400001 : ∀ i, 397312 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt397312To399360 PredecessorsAt399360To400001
theorem PredecessorsAt393216To400001 : ∀ i, 393216 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt393216To397312 PredecessorsAt397312To400001
end FiroozCount.BaseLookups15
