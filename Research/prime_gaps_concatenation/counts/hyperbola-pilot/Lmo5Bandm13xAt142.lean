import Lmo5Fields0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm13x142 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 142 16
theorem cm13x142 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 142 16=vm13x142 := by decide +kernel
def vm13x158 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 158 16
theorem cm13x158 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 158 16=vm13x158 := by decide +kernel
def vm13x174 : ℤ := eval% weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 174 10
theorem cm13x174 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 174 10=vm13x174 := by decide +kernel
def vm13x158_26 : ℤ := vm13x158+vm13x174
theorem cm13x158_26 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 158 26=vm13x158_26 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 158 16 10 vm13x158 vm13x174 cm13x158 cm13x174
def vm13x142_42 : ℤ := vm13x142+vm13x158_26
theorem cm13x142_42 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 142 42=vm13x142_42 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 142 16 26 vm13x142 vm13x158_26 cm13x142 cm13x158_26
end FiroozCount.Lmo5
