import Flat10JoinCount
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
theorem verified : Firoozbakht.below 10=Firoozbakht.tabulated 10 :=
  count_boundary 10 9999999999 (Firoozbakht.tabulated 10) (by decide) natural_count
end FiroozCount.Flat10
#print axioms FiroozCount.Flat10.verified
