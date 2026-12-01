import Lmo5Ordinary
import Hyper5Result
import Lmo5Row0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem high_tail : layerSum 99999 184 47 138=(-378:ℤ) := counted_trivial_tail (n:=42) (m:=14) ranks (by decide) (by decide) (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
def vl12_6 : ℤ := rv13+rv17
theorem cl12_6 : layerSum 99999 184 12 6=vl12_6 := layer_join 99999 184 12 2 4 rv13 rv17 sl13 sl17
def vl8_10 : ℤ := rv11+vl12_6
theorem cl8_10 : layerSum 99999 184 8 10=vl8_10 := layer_join 99999 184 8 4 6 rv11 vl12_6 sl11 cl12_6
def vl18_6 : ℤ := rv19+rv23
theorem cl18_6 : layerSum 99999 184 18 6=vl18_6 := layer_join 99999 184 18 2 4 rv19 rv23 sl19 sl23
def vl24_161 : ℤ := (-416:ℤ)+(-378:ℤ)
theorem cl24_161 : layerSum 99999 184 24 161=vl24_161 := layer_join 99999 184 24 23 138 (-416:ℤ) (-378:ℤ) hyper_exact high_tail
def vl18_167 : ℤ := vl18_6+vl24_161
theorem cl18_167 : layerSum 99999 184 18 167=vl18_167 := layer_join 99999 184 18 6 161 vl18_6 vl24_161 cl18_6 cl24_161
def vl8_177 : ℤ := vl8_10+vl18_167
theorem cl8_177 : layerSum 99999 184 8 177=vl8_177 := layer_join 99999 184 8 10 167 vl8_10 vl18_167 cl8_10 cl18_167
theorem phi_result : phi 99999 (184:ℕ).factorial=10163 := count_layers (first:=ordV) (sums:=vl8_177) (by decide) ordC cl8_177 (by decide +kernel)
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.phi_result
