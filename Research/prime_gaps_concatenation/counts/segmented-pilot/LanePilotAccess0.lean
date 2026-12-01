import LanePilotT0G0
import LanePilotT1G0
import LanePilotT2G0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def access7 : PhiAccess 7 2880 := roughAccess (joinRough slab0_7 (joinRough slab1_7 slab2_7))
def access11 : PhiAccess 11 2880 := roughAccess (joinRough slab0_11 (joinRough slab1_11 slab2_11))
def access13 : PhiAccess 13 2880 := roughAccess (joinRough slab0_13 (joinRough slab1_13 slab2_13))
def access17 : PhiAccess 17 2880 := roughAccess (joinRough slab0_17 (joinRough slab1_17 slab2_17))
end FiroozCount.LanePilot
