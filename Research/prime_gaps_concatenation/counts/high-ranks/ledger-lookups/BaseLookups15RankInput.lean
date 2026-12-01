import LedgerLookups
import BaseLookups15rankRowsData0
import Word14Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
def rankRowsPages (j : ℕ) := rankRowsWords0 j
def rankEntry (i : ℕ) := decodeReceipt ((packedItem rankRowsPages 176 64 i) >>> 32)
def goodRank (i : ℕ) := rankLeaf WordCert14.pc 1077203149 (rankEntry i)
end FiroozCount.BaseLookups15
