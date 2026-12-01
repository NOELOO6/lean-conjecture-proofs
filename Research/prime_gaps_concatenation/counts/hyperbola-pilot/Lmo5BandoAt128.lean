import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vo128 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 128 16
theorem co128 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 128 16=vo128 := by decide +kernel
def vo144 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 144 16
theorem co144 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 144 16=vo144 := by decide +kernel
def vo160 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 160 16
theorem co160 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 160 16=vo160 := by decide +kernel
def vo176 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 176 8
theorem co176 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 176 8=vo176 := by decide +kernel
def vo128_32 : ℤ := vo128+vo144
theorem co128_32 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 128 32=vo128_32 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 128 16 16 vo128 vo144 co128 co144
def vo160_24 : ℤ := vo160+vo176
theorem co160_24 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 160 24=vo160_24 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 160 16 8 vo160 vo176 co160 co176
def vo128_56 : ℤ := vo128_32+vo160_24
theorem co128_56 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 128 56=vo128_56 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 128 32 24 vo128_32 vo160_24 co128_32 co160_24
end FiroozCount.Lmo5
