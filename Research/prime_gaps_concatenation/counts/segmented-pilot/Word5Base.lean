import Word5Panel0
import Word5Panel1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
open Wheel30
def panel : PrimePanel 1024 7 31 := (joinPanel panel0 panel1 (by decide) (by decide))
end FiroozCount.WordCert5
