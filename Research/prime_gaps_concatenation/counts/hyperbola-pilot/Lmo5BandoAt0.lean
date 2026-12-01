import Lmo5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vo0 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 16
theorem co0 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 16=vo0 := by decide +kernel
def vo16 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 16 16
theorem co16 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 16 16=vo16 := by decide +kernel
def vo32 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 32 16
theorem co32 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 32 16=vo32 := by decide +kernel
def vo48 : ℤ := eval% weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 48 16
theorem co48 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 48 16=vo48 := by decide +kernel
def vo0_32 : ℤ := vo0+vo16
theorem co0_32 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 32=vo0_32 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 16 16 vo0 vo16 co0 co16
def vo32_32 : ℤ := vo32+vo48
theorem co32_32 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 32 32=vo32_32 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 32 16 16 vo32 vo48 co32 co48
def vo0_64 : ℤ := vo0_32+vo32_32
theorem co0_64 : weightedBand factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 64=vo0_64 :=
  band_join factors.least factors.sign (fun m=>(phi210 (99999/m):ℤ)) 7 0 32 32 vo0_32 vo32_32 co0_32 co32_32
end FiroozCount.Lmo5
