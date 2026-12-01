import SieveLedger5prevData0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
def prevPages (j : ℕ) := prevWords0 j
def previous (p : ℕ) := packedItem prevPages 24 64 p
def gate := prevGate previous 184
end FiroozCount.SieveLedger5
