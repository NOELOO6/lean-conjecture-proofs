import CensusAnchorFrom131072To135168Data0
import Word14Table
import DirectAtlasGrid50Table
import DirectIn15Rank14Grid50Input
import PrimeLoss
import HintedTrace
import CubicJump
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom131072To135168
open DirectIn15Rank14Grid50
def pages (j : ℕ) : ℕ := pages0 j
def rows := pagedNode pages 64
def test := compressedNode DirectIn15Rank14Grid50.quick DirectIn15Rank14Grid50.gate DirectIn15Rank14Grid50.pc Lmo15.atPrime 1077203149 400000 rows
end FiroozCount.CensusAnchorFrom131072To135168
