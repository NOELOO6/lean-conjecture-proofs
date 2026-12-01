import LinkedLossReceipts
import SharedLower5termData0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
def termPages (j : ℕ) := termWords0 j
def terms (i : ℕ) := decodeReceipt (packedItem termPages 144 64 i)
end FiroozCount.SharedLower5
