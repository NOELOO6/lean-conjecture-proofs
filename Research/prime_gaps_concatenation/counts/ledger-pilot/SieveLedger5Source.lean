import SieveLedger5Graph
import Loss5Input
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
def terminal (i : ℕ) := let r:=terms i; decide (Loss5.quick r.x r.p=some r.val)
def jump := revealedJump Loss5.pc Lmo5.atPrime terms rows 31
def gapsTest (q : ℕ) := decide (previous q=0) || checkedGap Loss5.pc 316 q (previous q)
end FiroozCount.SieveLedger5
