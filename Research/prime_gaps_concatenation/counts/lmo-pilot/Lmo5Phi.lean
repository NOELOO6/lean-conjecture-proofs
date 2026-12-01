import Lmo5Ordinary
import Lmo5Row0
import Lmo5Row1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem tail_empty : layerSum 99999 46 44 3=0 := none_layers (by decide +kernel)
def vl8_6 : ℤ := rv11+rv13
theorem cl8_6 : layerSum 99999 46 8 6=vl8_6 := layer_join 99999 46 8 4 2 rv11 rv13 sl11 sl13
def vl18_6 : ℤ := rv19+rv23
theorem cl18_6 : layerSum 99999 46 18 6=vl18_6 := layer_join 99999 46 18 2 4 rv19 rv23 sl19 sl23
def vl14_10 : ℤ := rv17+vl18_6
theorem cl14_10 : layerSum 99999 46 14 10=vl14_10 := layer_join 99999 46 14 4 6 rv17 vl18_6 sl17 cl18_6
def vl8_16 : ℤ := vl8_6+vl14_10
theorem cl8_16 : layerSum 99999 46 8 16=vl8_16 := layer_join 99999 46 8 6 10 vl8_6 vl14_10 cl8_6 cl14_10
def vl30_8 : ℤ := rv31+rv37
theorem cl30_8 : layerSum 99999 46 30 8=vl30_8 := layer_join 99999 46 30 2 6 rv31 rv37 sl31 sl37
def vl24_14 : ℤ := rv29+vl30_8
theorem cl24_14 : layerSum 99999 46 24 14=vl24_14 := layer_join 99999 46 24 6 8 rv29 vl30_8 sl29 cl30_8
def vl42_5 : ℤ := rv43+(0:ℤ)
theorem cl42_5 : layerSum 99999 46 42 5=vl42_5 := layer_join 99999 46 42 2 3 rv43 (0:ℤ) sl43 tail_empty
def vl38_9 : ℤ := rv41+vl42_5
theorem cl38_9 : layerSum 99999 46 38 9=vl38_9 := layer_join 99999 46 38 4 5 rv41 vl42_5 sl41 cl42_5
def vl24_23 : ℤ := vl24_14+vl38_9
theorem cl24_23 : layerSum 99999 46 24 23=vl24_23 := layer_join 99999 46 24 14 9 vl24_14 vl38_9 cl24_14 cl38_9
def vl8_39 : ℤ := vl8_16+vl24_23
theorem cl8_39 : layerSum 99999 46 8 39=vl8_39 := layer_join 99999 46 8 16 23 vl8_16 vl24_23 cl8_16 cl24_23
theorem phi_result : phi 99999 (46:ℕ).factorial=14204 := count_layers (first:=ordV) (sums:=vl8_39) (by decide) ordC cl8_39 (by decide +kernel)
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.phi_result
