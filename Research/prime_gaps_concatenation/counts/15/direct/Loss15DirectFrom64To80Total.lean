import Loss15DirectFrom64To80Values64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss15DirectFrom64To80
theorem total : linearSum (fun i=>primeLoss 999999999999999 400000 (Lmo15.atPrime i)) 64 16=4209761244019 := l64
end FiroozCount.Loss15DirectFrom64To80
#print axioms FiroozCount.Loss15DirectFrom64To80.total
