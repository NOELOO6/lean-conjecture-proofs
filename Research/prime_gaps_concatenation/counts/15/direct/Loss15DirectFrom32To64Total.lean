import Loss15DirectFrom32To64Values32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss15DirectFrom32To64
theorem total : linearSum (fun i=>primeLoss 999999999999999 400000 (Lmo15.atPrime i)) 32 32=16168372379433 := l32
end FiroozCount.Loss15DirectFrom32To64
#print axioms FiroozCount.Loss15DirectFrom32To64.total
