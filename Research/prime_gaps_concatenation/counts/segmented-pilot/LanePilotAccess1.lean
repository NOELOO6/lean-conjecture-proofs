import LanePilotT0G1
import LanePilotT1G1
import LanePilotT2G1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.LanePilot
open Wheel30
def access19 : PhiAccess 19 2880 := roughAccess (joinRough slab0_19 (joinRough slab1_19 slab2_19))
def access23 : PhiAccess 23 2880 := roughAccess (joinRough slab0_23 (joinRough slab1_23 slab2_23))
def access29 : PhiAccess 29 2880 := roughAccess (joinRough slab0_29 (joinRough slab1_29 slab2_29))
def access31 : PhiAccess 31 2880 := roughAccess (joinRough slab0_31 (joinRough slab1_31 slab2_31))
end FiroozCount.LanePilot
