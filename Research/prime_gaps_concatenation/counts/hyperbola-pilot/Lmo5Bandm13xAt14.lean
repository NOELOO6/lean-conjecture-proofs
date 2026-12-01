import Lmo5Fields0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm13x14 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 16
theorem cm13x14 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 16=vm13x14 := by decide +kernel
def vm13x30 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 30 16
theorem cm13x30 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 30 16=vm13x30 := by decide +kernel
def vm13x46 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 46 16
theorem cm13x46 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 46 16=vm13x46 := by decide +kernel
def vm13x62 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 62 16
theorem cm13x62 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 62 16=vm13x62 := by decide +kernel
def vm13x14_32 : ℤ := vm13x14+vm13x30
theorem cm13x14_32 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 32=vm13x14_32 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 16 16 vm13x14 vm13x30 cm13x14 cm13x30
def vm13x46_32 : ℤ := vm13x46+vm13x62
theorem cm13x46_32 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 46 32=vm13x46_32 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 46 16 16 vm13x46 vm13x62 cm13x46 cm13x62
def vm13x14_64 : ℤ := vm13x14_32+vm13x46_32
theorem cm13x14_64 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 64=vm13x14_64 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 32 32 vm13x14_32 vm13x46_32 cm13x14_32 cm13x46_32
end FiroozCount.Lmo5
