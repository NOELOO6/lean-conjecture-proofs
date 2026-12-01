import Lmo5Ordinary
import Lmo5Row0
import Lmo5Row1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem tail_empty : layerSum 99999 184 44 3=0 := none_layers (by decide +kernel)
theorem high_tail : layerSum 99999 184 47 138=(-378:ℤ) := counted_trivial_tail (n:=42) (m:=14) ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
def vl12_6 : ℤ := rv13+rv17
theorem cl12_6 : layerSum 99999 184 12 6=vl12_6 := layer_join 99999 184 12 2 4 rv13 rv17 sl13 sl17
def vl8_10 : ℤ := rv11+vl12_6
theorem cl8_10 : layerSum 99999 184 8 10=vl8_10 := layer_join 99999 184 8 4 6 rv11 vl12_6 sl11 cl12_6
def vl20_10 : ℤ := rv23+rv29
theorem cl20_10 : layerSum 99999 184 20 10=vl20_10 := layer_join 99999 184 20 4 6 rv23 rv29 sl23 sl29
def vl18_12 : ℤ := rv19+vl20_10
theorem cl18_12 : layerSum 99999 184 18 12=vl18_12 := layer_join 99999 184 18 2 10 rv19 vl20_10 sl19 cl20_10
def vl8_22 : ℤ := vl8_10+vl18_12
theorem cl8_22 : layerSum 99999 184 8 22=vl8_22 := layer_join 99999 184 8 10 12 vl8_10 vl18_12 cl8_10 cl18_12
def vl32_10 : ℤ := rv37+rv41
theorem cl32_10 : layerSum 99999 184 32 10=vl32_10 := layer_join 99999 184 32 6 4 rv37 rv41 sl37 sl41
def vl30_12 : ℤ := rv31+vl32_10
theorem cl30_12 : layerSum 99999 184 30 12=vl30_12 := layer_join 99999 184 30 2 10 rv31 vl32_10 sl31 cl32_10
def vl44_141 : ℤ := (0:ℤ)+(-378:ℤ)
theorem cl44_141 : layerSum 99999 184 44 141=vl44_141 := layer_join 99999 184 44 3 138 (0:ℤ) (-378:ℤ) tail_empty high_tail
def vl42_143 : ℤ := rv43+vl44_141
theorem cl42_143 : layerSum 99999 184 42 143=vl42_143 := layer_join 99999 184 42 2 141 rv43 vl44_141 sl43 cl44_141
def vl30_155 : ℤ := vl30_12+vl42_143
theorem cl30_155 : layerSum 99999 184 30 155=vl30_155 := layer_join 99999 184 30 12 143 vl30_12 vl42_143 cl30_12 cl42_143
def vl8_177 : ℤ := vl8_22+vl30_155
theorem cl8_177 : layerSum 99999 184 8 177=vl8_177 := layer_join 99999 184 8 22 155 vl8_22 vl30_155 cl8_22 cl30_155
theorem phi_result : phi 99999 (184:ℕ).factorial=10163 := count_layers (first:=ordV) (sums:=vl8_177) (by decide) ordC cl8_177 (by decide +kernel)
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.phi_result
