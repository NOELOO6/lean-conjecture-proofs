import Lmo5Fields0
import Lmo5Bandm11xAt16
import Lmo5Bandm11xAt80
import Lmo5Bandm11xAt144
import Lmo5Bandm13xAt14
import Lmo5Bandm13xAt78
import Lmo5Bandm13xAt142
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
def vm11x80_104 : ℤ := vm11x80_64+vm11x144_40
theorem cm11x80_104 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 104=vm11x80_104 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 80 64 40 vm11x80_64 vm11x144_40 cm11x80_64 cm11x144_40
def vm11x16_168 : ℤ := vm11x16_64+vm11x80_104
theorem cm11x16_168 : weightedBand factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 168=vm11x16_168 :=
  band_join factors.least factors.sign (fun q=>(rf11 (99999/(11*q)):ℤ)) 11 16 64 104 vm11x16_64 vm11x80_104 cm11x16_64 cm11x80_104
def rv11 : ℤ := vm11x16_168
theorem cr11 : crossed 99999 184 11=rv11 := numerical_mu_row factors factor_ok rf11 rs11 cm11x16_168
theorem sl11 : layerSum 99999 184 8 4=rv11 := single_layer (by decide +kernel) cr11
def vm13x78_106 : ℤ := vm13x78_64+vm13x142_42
theorem cm13x78_106 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 106=vm13x78_106 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 78 64 42 vm13x78_64 vm13x142_42 cm13x78_64 cm13x142_42
def vm13x14_170 : ℤ := vm13x14_64+vm13x78_106
theorem cm13x14_170 : weightedBand factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 170=vm13x14_170 :=
  band_join factors.least factors.sign (fun q=>(rf13 (99999/(13*q)):ℤ)) 13 14 64 106 vm13x14_64 vm13x78_106 cm13x14_64 cm13x78_106
def rv13 : ℤ := vm13x14_170
theorem cr13 : crossed 99999 184 13=rv13 := numerical_mu_row factors factor_ok rf13 rs13 cm13x14_170
theorem sl13 : layerSum 99999 184 12 2=rv13 := single_layer (by decide +kernel) cr13
def vp17x7 : ℤ := eval% (clusterValue smallRank atPrime rf17 99999 184 17 7 16:ℤ)
theorem ecp17x7 : (clusterValue smallRank atPrime rf17 99999 184 17 7 16:ℤ)=vp17x7 := by decide +kernel
theorem cp17x7 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 16=vp17x7 := computed_cluster index_actual rs17 (by decide) actual_top 7 16 (by decide) ecp17x7
def vp17x23 : ℤ := eval% (clusterValue smallRank atPrime rf17 99999 184 17 23 16:ℤ)
theorem ecp17x23 : (clusterValue smallRank atPrime rf17 99999 184 17 23 16:ℤ)=vp17x23 := by decide +kernel
theorem cp17x23 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 23 16=vp17x23 := computed_cluster index_actual rs17 (by decide) actual_top 23 16 (by decide) ecp17x23
def vp17x39 : ℤ := eval% (clusterValue smallRank atPrime rf17 99999 184 17 39 3:ℤ)
theorem ecp17x39 : (clusterValue smallRank atPrime rf17 99999 184 17 39 3:ℤ)=vp17x39 := by decide +kernel
theorem cp17x39 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 39 3=vp17x39 := computed_cluster index_actual rs17 (by decide) actual_top 39 3 (by decide) ecp17x39
def vp17x23_19 : ℤ := vp17x23+vp17x39
theorem cp17x23_19 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 23 19=vp17x23_19 :=
  sliceValues_join atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 23 16 3 vp17x23 vp17x39 cp17x23 cp17x39
def vp17x7_35 : ℤ := vp17x7+vp17x23_19
theorem cp17x7_35 : sliceValues atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 35=vp17x7_35 :=
  sliceValues_join atPrime (fun q=>(rf17 (99999/(17*q)):ℤ)) 7 16 19 vp17x7 vp17x23_19 cp17x7 cp17x23_19
def rv17 : ℤ := (-(vp17x7_35+(0:ℤ)))
theorem cr17 : crossed 99999 184 17=rv17 := split_pair_row (pc:=pc) (sel:=sel) (cut:=184) (base:=7) (mid:=42) (top:=42) rf17 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs17 cp17x7_35
theorem sl17 : layerSum 99999 184 14 4=rv17 := single_layer (by decide +kernel) cr17
def vp19x8 : ℤ := eval% (clusterValue smallRank atPrime rf19 99999 184 19 8 16:ℤ)
theorem ecp19x8 : (clusterValue smallRank atPrime rf19 99999 184 19 8 16:ℤ)=vp19x8 := by decide +kernel
theorem cp19x8 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 16=vp19x8 := computed_cluster index_actual rs19 (by decide) actual_top 8 16 (by decide) ecp19x8
def vp19x24 : ℤ := eval% (clusterValue smallRank atPrime rf19 99999 184 19 24 16:ℤ)
theorem ecp19x24 : (clusterValue smallRank atPrime rf19 99999 184 19 24 16:ℤ)=vp19x24 := by decide +kernel
theorem cp19x24 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 24 16=vp19x24 := computed_cluster index_actual rs19 (by decide) actual_top 24 16 (by decide) ecp19x24
def vp19x40 : ℤ := eval% (clusterValue smallRank atPrime rf19 99999 184 19 40 2:ℤ)
theorem ecp19x40 : (clusterValue smallRank atPrime rf19 99999 184 19 40 2:ℤ)=vp19x40 := by decide +kernel
theorem cp19x40 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 40 2=vp19x40 := computed_cluster index_actual rs19 (by decide) actual_top 40 2 (by decide) ecp19x40
def vp19x24_18 : ℤ := vp19x24+vp19x40
theorem cp19x24_18 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 24 18=vp19x24_18 :=
  sliceValues_join atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 24 16 2 vp19x24 vp19x40 cp19x24 cp19x40
def vp19x8_34 : ℤ := vp19x8+vp19x24_18
theorem cp19x8_34 : sliceValues atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 34=vp19x8_34 :=
  sliceValues_join atPrime (fun q=>(rf19 (99999/(19*q)):ℤ)) 8 16 18 vp19x8 vp19x24_18 cp19x8 cp19x24_18
def rv19 : ℤ := (-(vp19x8_34+(0:ℤ)))
theorem cr19 : crossed 99999 184 19=rv19 := split_pair_row (pc:=pc) (sel:=sel) (cut:=184) (base:=8) (mid:=42) (top:=42) rf19 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs19 cp19x8_34
theorem sl19 : layerSum 99999 184 18 2=rv19 := single_layer (by decide +kernel) cr19
def vp23x9 : ℤ := eval% (clusterValue smallRank atPrime rf23 99999 184 23 9 16:ℤ)
theorem ecp23x9 : (clusterValue smallRank atPrime rf23 99999 184 23 9 16:ℤ)=vp23x9 := by decide +kernel
theorem cp23x9 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 16=vp23x9 := computed_cluster index_actual rs23 (by decide) actual_top 9 16 (by decide) ecp23x9
def vp23x25 : ℤ := eval% (clusterValue smallRank atPrime rf23 99999 184 23 25 16:ℤ)
theorem ecp23x25 : (clusterValue smallRank atPrime rf23 99999 184 23 25 16:ℤ)=vp23x25 := by decide +kernel
theorem cp23x25 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 25 16=vp23x25 := computed_cluster index_actual rs23 (by decide) actual_top 25 16 (by decide) ecp23x25
def vp23x41 : ℤ := eval% (clusterValue smallRank atPrime rf23 99999 184 23 41 1:ℤ)
theorem ecp23x41 : (clusterValue smallRank atPrime rf23 99999 184 23 41 1:ℤ)=vp23x41 := by decide +kernel
theorem cp23x41 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 41 1=vp23x41 := computed_cluster index_actual rs23 (by decide) actual_top 41 1 (by decide) ecp23x41
def vp23x25_17 : ℤ := vp23x25+vp23x41
theorem cp23x25_17 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 25 17=vp23x25_17 :=
  sliceValues_join atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 25 16 1 vp23x25 vp23x41 cp23x25 cp23x41
def vp23x9_33 : ℤ := vp23x9+vp23x25_17
theorem cp23x9_33 : sliceValues atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 33=vp23x9_33 :=
  sliceValues_join atPrime (fun q=>(rf23 (99999/(23*q)):ℤ)) 9 16 17 vp23x9 vp23x25_17 cp23x9 cp23x25_17
def rv23 : ℤ := (-(vp23x9_33+(0:ℤ)))
theorem cr23 : crossed 99999 184 23=rv23 := split_pair_row (pc:=pc) (sel:=sel) (cut:=184) (base:=9) (mid:=42) (top:=42) rf23 ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) topRank bit_ok index_ok rs23 cp23x9_33
theorem sl23 : layerSum 99999 184 20 4=rv23 := single_layer (by decide +kernel) cr23
end FiroozCount.Lmo5
