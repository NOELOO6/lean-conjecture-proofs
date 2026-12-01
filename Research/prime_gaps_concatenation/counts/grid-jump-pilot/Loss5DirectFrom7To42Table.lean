import Loss5DirectFrom7To42Data0
import Inner5Table
import Atlas5Table
import Loss5Input
import PrimeLoss
import HintedTrace
import GridPrimeJump
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5DirectFrom7To42
open Loss5
def pages (j : ℕ) : ℕ := pages0 j
def rows := pagedNode pages 64
def test := gridNode Loss5.quick Atlas5.cache Loss5.gate Loss5.pc Lmo5.atPrime 316 184 rows
end FiroozCount.Loss5DirectFrom7To42
