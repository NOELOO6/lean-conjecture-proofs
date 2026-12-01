import Lmo5Fields0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm11x16 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 16
theorem cm11x16 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 16=vm11x16 := by decide +kernel
def vm11x32 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 32 16
theorem cm11x32 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 32 16=vm11x32 := by decide +kernel
def vm11x48 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 48 16
theorem cm11x48 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 48 16=vm11x48 := by decide +kernel
def vm11x64 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 64 16
theorem cm11x64 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 64 16=vm11x64 := by decide +kernel
def vm11x16_32 : ℤ := vm11x16+vm11x32
theorem cm11x16_32 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 32=vm11x16_32 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 16 16 vm11x16 vm11x32 cm11x16 cm11x32
def vm11x48_32 : ℤ := vm11x48+vm11x64
theorem cm11x48_32 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 48 32=vm11x48_32 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 48 16 16 vm11x48 vm11x64 cm11x48 cm11x64
def vm11x16_64 : ℤ := vm11x16_32+vm11x48_32
theorem cm11x16_64 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 64=vm11x16_64 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 32 32 vm11x16_32 vm11x48_32 cm11x16_32 cm11x48_32
end FiroozCount.Lmo5
