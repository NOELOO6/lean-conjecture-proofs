import Word5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
def qp0 : List ℕ := eval% desc sel 47 270
theorem ql0 : desc sel 47 270=qp0 := by decide +kernel
def qv0 : ℕ := eval% sumValues valAt qp0
theorem qc0 : querySum sel valAt 47 270=qv0 := by
  unfold querySum;rw [ql0];decide +kernel
end FiroozCount.WordCert5
