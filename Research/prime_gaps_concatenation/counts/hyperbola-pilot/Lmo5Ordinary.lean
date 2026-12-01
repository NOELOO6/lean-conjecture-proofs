import Lmo5Table
import Lmo5BandoAt0
import Lmo5BandoAt64
import Lmo5BandoAt128
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vo64_120 : ℤ := vo64_64+vo128_56
theorem co64_120 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 120=vo64_120 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 64 56 vo64_64 vo128_56 co64_64 co128_56
def vo0_184 : ℤ := vo0_64+vo64_120
theorem co0_184 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 184=vo0_184 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 64 120 vo0_64 vo64_120 co0_64 co64_120
def ordV := vo0_184
theorem ordC : ordinary 99999 184=ordV := computed_ordinary factors factor_ok co0_184
end FiroozCount.Lmo5
