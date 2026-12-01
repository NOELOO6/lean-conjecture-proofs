import SieveLedger5Gap
import SieveLedger5Term
import SieveLedger5Links
import CompleteDirect5Data0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
open CompleteDirect5
def rawPages (j : ℕ) : ℕ := pages0 j
def old := pagedNode rawPages 64
def rows := replaceLinks old linkPages
def step := revealedStep gate terms rows 316 184 31
end FiroozCount.SieveLedger5
