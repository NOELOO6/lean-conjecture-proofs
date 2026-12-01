import LinkedLossReceipts
import SharedLower5lossData0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
def lossPages (j : ℕ) := lossWords0 j
def lossWord := packedItem lossPages 168 64
def deletions (i : ℕ) := unpackDeletion (lossWord i)
end FiroozCount.SharedLower5
