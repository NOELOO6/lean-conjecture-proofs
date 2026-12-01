import Loss16DirectFrom32To40Values32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss16DirectFrom32To40
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 32 8=57548313825906 := l32
end FiroozCount.Loss16DirectFrom32To40
#print axioms FiroozCount.Loss16DirectFrom32To40.total
