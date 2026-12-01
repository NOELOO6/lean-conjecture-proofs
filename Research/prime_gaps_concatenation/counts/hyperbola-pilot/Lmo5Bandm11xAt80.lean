import Lmo5Fields0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm11x80 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 16
theorem cm11x80 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 16=vm11x80 := by decide +kernel
def vm11x96 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 96 16
theorem cm11x96 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 96 16=vm11x96 := by decide +kernel
def vm11x112 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 112 16
theorem cm11x112 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 112 16=vm11x112 := by decide +kernel
def vm11x128 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 128 16
theorem cm11x128 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 128 16=vm11x128 := by decide +kernel
def vm11x80_32 : ℤ := vm11x80+vm11x96
theorem cm11x80_32 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 32=vm11x80_32 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 16 16 vm11x80 vm11x96 cm11x80 cm11x96
def vm11x112_32 : ℤ := vm11x112+vm11x128
theorem cm11x112_32 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 112 32=vm11x112_32 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 112 16 16 vm11x112 vm11x128 cm11x112 cm11x128
def vm11x80_64 : ℤ := vm11x80_32+vm11x112_32
theorem cm11x80_64 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 64=vm11x80_64 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 32 32 vm11x80_32 vm11x112_32 cm11x80_32 cm11x112_32
end FiroozCount.Lmo5
