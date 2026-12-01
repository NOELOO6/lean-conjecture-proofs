import BoundaryMeissel
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem exact_count_8 : Firoozbakht.below 8 = Firoozbakht.tabulated 8 := by
  apply FiroozCount.boundaryMeissel (w:=2048) (d:=7) (tableY:=463) (limit:=215053) (y:=464) <;> decide +kernel
#print axioms exact_count_8
