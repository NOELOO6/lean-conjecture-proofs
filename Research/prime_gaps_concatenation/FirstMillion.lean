import LowCounts
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem exact_boundary : Firoozbakht.below 6 = Firoozbakht.tabulated 6 :=
  FiroozCount.boundary_via_legendre _ _ (by decide +kernel)
#print axioms exact_boundary
