import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp304 : List ℕ := eval% desc sel 315939 289
theorem ql304 : desc sel 315939 289=qp304 := by decide +kernel
def qv304 : ℕ := eval% sumValues valAt qp304
theorem qc304 : querySum sel valAt 315939 289=qv304 := by
  unfold querySum;rw [ql304];decide +kernel
end FiroozCount.R11
