import LanePilotTable
open FiroozCount
namespace FiroozCount.LanePilot

theorem at_2879 : phi 2879 (43:ℕ).factorial=409 := by
  rw [←access43.sound 2879 (by decide)]
  decide +kernel

theorem at_960 : phi 960 (7:ℕ).factorial=219 := by
  rw [←access7.sound 960 (by decide)]
  decide +kernel

end FiroozCount.LanePilot
#print axioms LanePilot.at_2879
#print axioms LanePilot.at_960
