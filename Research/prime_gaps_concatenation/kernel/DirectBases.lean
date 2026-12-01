import DirectLoss
import FixedWheel
import Wheel13
namespace FiroozCount.DirectBases
def wheel17 := nextRough W13.value 17
theorem wheel17_ok (t : ℕ) : wheel17 t=phi t (17:ℕ).factorial :=
  nextRough_ok (q:=13) W13.value_spec (by decide) (by decide) (by decide +kernel) t
theorem wheel37_ok (t : ℕ) : through37 wheel17 t=phi t (37:ℕ).factorial :=
  (extended_wheel_ok wheel17_ok 37 t (through37 wheel17 t) (by decide) (by rfl))
theorem base15 : phi 999999999999999 (37:ℕ).factorial=148721012162261 := (wheel37_ok _).symm.trans (by decide +kernel)
theorem base16 : phi 9999999999999999 (37:ℕ).factorial=1487210121622571 := (wheel37_ok _).symm.trans (by decide +kernel)
end FiroozCount.DirectBases
#print axioms FiroozCount.DirectBases.base15
#print axioms FiroozCount.DirectBases.base16
