import Loss5From7To42Data0
import Inner5Table
import Atlas5Table
import Loss5Input
import PrimeLoss
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5From7To42
open Loss5
def pages (j : ℕ) : ℕ := pages0 j
def rows := pagedNode pages 64
def test := mixedNode Loss5.quick Loss5.gate Loss5.pc 316 rows
end FiroozCount.Loss5From7To42
