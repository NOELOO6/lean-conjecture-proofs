import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp56 : List ℕ := eval% desc sel 61987 1024
theorem ql56 : desc sel 61987 1024=qp56 := by decide +kernel
def qv56 : ℕ := eval% sumValues valAt qp56
theorem qc56 : querySum sel valAt 61987 1024=qv56 := by
  unfold querySum;rw [ql56];decide +kernel
def qp57 : List ℕ := eval% desc sel 63011 1024
theorem ql57 : desc sel 63011 1024=qp57 := by decide +kernel
def qv57 : ℕ := eval% sumValues valAt qp57
theorem qc57 : querySum sel valAt 63011 1024=qv57 := by
  unfold querySum;rw [ql57];decide +kernel
def qp58 : List ℕ := eval% desc sel 64035 1024
theorem ql58 : desc sel 64035 1024=qp58 := by decide +kernel
def qv58 : ℕ := eval% sumValues valAt qp58
theorem qc58 : querySum sel valAt 64035 1024=qv58 := by
  unfold querySum;rw [ql58];decide +kernel
def qp59 : List ℕ := eval% desc sel 65059 1024
theorem ql59 : desc sel 65059 1024=qp59 := by decide +kernel
def qv59 : ℕ := eval% sumValues valAt qp59
theorem qc59 : querySum sel valAt 65059 1024=qv59 := by
  unfold querySum;rw [ql59];decide +kernel
def qp60 : List ℕ := eval% desc sel 66083 1024
theorem ql60 : desc sel 66083 1024=qp60 := by decide +kernel
def qv60 : ℕ := eval% sumValues valAt qp60
theorem qc60 : querySum sel valAt 66083 1024=qv60 := by
  unfold querySum;rw [ql60];decide +kernel
def qp61 : List ℕ := eval% desc sel 67107 1024
theorem ql61 : desc sel 67107 1024=qp61 := by decide +kernel
def qv61 : ℕ := eval% sumValues valAt qp61
theorem qc61 : querySum sel valAt 67107 1024=qv61 := by
  unfold querySum;rw [ql61];decide +kernel
def qp62 : List ℕ := eval% desc sel 68131 1024
theorem ql62 : desc sel 68131 1024=qp62 := by decide +kernel
def qv62 : ℕ := eval% sumValues valAt qp62
theorem qc62 : querySum sel valAt 68131 1024=qv62 := by
  unfold querySum;rw [ql62];decide +kernel
def qp63 : List ℕ := eval% desc sel 69155 1024
theorem ql63 : desc sel 69155 1024=qp63 := by decide +kernel
def qv63 : ℕ := eval% sumValues valAt qp63
theorem qc63 : querySum sel valAt 69155 1024=qv63 := by
  unfold querySum;rw [ql63];decide +kernel
end FiroozCount.R11
