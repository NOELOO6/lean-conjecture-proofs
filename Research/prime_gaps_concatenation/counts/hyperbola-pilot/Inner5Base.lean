import Inner5Panel0
import Inner5Panel1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.InnerCert5
open Wheel30
def sector0 : PrimePanel 1024 7 19 := panel0
def tier0 : PrimePanel 1024 7 19 := sector0
def restore0 : ℕ := eval% tier0.restore
theorem restore_ok0 : tier0.restore=restore0 := by decide +kernel
def sector1 : PrimePanel 1024 19 31 := panel1
def tier1 : PrimePanel 1024 7 31 := (joinPanel sector0 sector1 (by decide) (by decide))
def restore1 : ℕ := eval% tier1.restore
theorem restore_ok1 : tier1.restore=restore1 := by decide +kernel
end FiroozCount.InnerCert5
