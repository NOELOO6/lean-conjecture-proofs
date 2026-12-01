import Loss5From7To42Hints
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5From7To42
theorem l7 : linearSum (fun i=>primeLoss 99999 73 (Lmo5.atPrime i)) 7 32=7851 := optional_sum_ok good (by decide +kernel : optionalSum check 7 32=some 7851)
theorem l39 : linearSum (fun i=>primeLoss 99999 73 (Lmo5.atPrime i)) 39 3=249 := optional_sum_ok good (by decide +kernel : optionalSum check 39 3=some 249)
theorem s7_42 : linearSum (fun i=>primeLoss 99999 73 (Lmo5.atPrime i)) 7 35=8100 := by rw [show 35=32+3 by decide,linear_add,l7];change 7851+linearSum (fun i=>primeLoss 99999 73 (Lmo5.atPrime i)) 39 3=8100;rw [l39]
end FiroozCount.Loss5From7To42
