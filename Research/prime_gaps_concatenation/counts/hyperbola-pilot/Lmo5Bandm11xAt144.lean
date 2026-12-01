import Lmo5Fields0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm11x144 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 144 16
theorem cm11x144 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 144 16=vm11x144 := by decide +kernel
def vm11x160 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 160 16
theorem cm11x160 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 160 16=vm11x160 := by decide +kernel
def vm11x176 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 176 8
theorem cm11x176 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 176 8=vm11x176 := by decide +kernel
def vm11x160_24 : ℤ := vm11x160+vm11x176
theorem cm11x160_24 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 160 24=vm11x160_24 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 160 16 8 vm11x160 vm11x176 cm11x160 cm11x176
def vm11x144_40 : ℤ := vm11x144+vm11x160_24
theorem cm11x144_40 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 144 40=vm11x144_40 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 144 16 24 vm11x144 vm11x160_24 cm11x144 cm11x160_24
end FiroozCount.Lmo5
