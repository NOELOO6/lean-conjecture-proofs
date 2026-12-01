import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vo0 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 184
theorem co0 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 184=vo0 := by decide +kernel
def ordV := vo0
theorem ordC : ordinary 99999 184=ordV := computed_ordinary factors factor_ok co0
end FiroozCount.Lmo5
