import Lmo5Fields0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm13x78 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 16
theorem cm13x78 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 16=vm13x78 := by decide +kernel
def vm13x94 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 94 16
theorem cm13x94 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 94 16=vm13x94 := by decide +kernel
def vm13x110 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 110 16
theorem cm13x110 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 110 16=vm13x110 := by decide +kernel
def vm13x126 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 126 16
theorem cm13x126 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 126 16=vm13x126 := by decide +kernel
def vm13x78_32 : ℤ := vm13x78+vm13x94
theorem cm13x78_32 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 32=vm13x78_32 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 16 16 vm13x78 vm13x94 cm13x78 cm13x94
def vm13x110_32 : ℤ := vm13x110+vm13x126
theorem cm13x110_32 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 110 32=vm13x110_32 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 110 16 16 vm13x110 vm13x126 cm13x110 cm13x126
def vm13x78_64 : ℤ := vm13x78_32+vm13x110_32
theorem cm13x78_64 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 64=vm13x78_64 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 32 32 vm13x78_32 vm13x110_32 cm13x78_32 cm13x110_32
end FiroozCount.Lmo5
