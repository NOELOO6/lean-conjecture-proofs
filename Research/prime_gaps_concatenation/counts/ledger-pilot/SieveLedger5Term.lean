import SieveLedger5termData0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
def termPages (j : ℕ) := termWords0 j
def terms (i : ℕ) := decodeReceipt (packedItem termPages 144 64 i)
end FiroozCount.SieveLedger5
