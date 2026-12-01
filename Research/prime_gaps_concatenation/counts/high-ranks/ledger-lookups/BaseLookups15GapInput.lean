import LedgerLookups
import SieveLedger15Gap
import Quick15Rank
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
def goodGap := gapTest SieveLedger15.previous Lmo15.numericRank Lmo15.primeBit 400000
end FiroozCount.BaseLookups15
