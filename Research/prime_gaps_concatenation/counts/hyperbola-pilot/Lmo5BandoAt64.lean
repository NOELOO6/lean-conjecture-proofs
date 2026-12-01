import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vo64 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 16
theorem co64 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 16=vo64 := by decide +kernel
def vo80 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 80 16
theorem co80 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 80 16=vo80 := by decide +kernel
def vo96 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 96 16
theorem co96 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 96 16=vo96 := by decide +kernel
def vo112 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 112 16
theorem co112 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 112 16=vo112 := by decide +kernel
def vo64_32 : ℤ := vo64+vo80
theorem co64_32 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 32=vo64_32 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 16 16 vo64 vo80 co64 co80
def vo96_32 : ℤ := vo96+vo112
theorem co96_32 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 96 32=vo96_32 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 96 16 16 vo96 vo112 co96 co112
def vo64_64 : ℤ := vo64_32+vo96_32
theorem co64_64 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 64=vo64_64 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 64 32 32 vo64_32 vo96_32 co64_32 co96_32
end FiroozCount.Lmo5
