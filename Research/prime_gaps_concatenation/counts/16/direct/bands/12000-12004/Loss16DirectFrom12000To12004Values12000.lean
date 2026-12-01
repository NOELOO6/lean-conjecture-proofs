import Loss16DirectFrom12000To12004Hints
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss16DirectFrom12000To12004
theorem l12000 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 12000 4=13767553592 := optional_sum_ok good (by decide +kernel : optionalSum check 12000 4=some 13767553592)
end FiroozCount.Loss16DirectFrom12000To12004
