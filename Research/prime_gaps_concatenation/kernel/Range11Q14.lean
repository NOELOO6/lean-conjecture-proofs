import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp112 : List ℕ := eval% desc sel 119331 1024
theorem ql112 : desc sel 119331 1024=qp112 := by decide +kernel
def qv112 : ℕ := eval% sumValues valAt qp112
theorem qc112 : querySum sel valAt 119331 1024=qv112 := by
  unfold querySum;rw [ql112];decide +kernel
def qp113 : List ℕ := eval% desc sel 120355 1024
theorem ql113 : desc sel 120355 1024=qp113 := by decide +kernel
def qv113 : ℕ := eval% sumValues valAt qp113
theorem qc113 : querySum sel valAt 120355 1024=qv113 := by
  unfold querySum;rw [ql113];decide +kernel
def qp114 : List ℕ := eval% desc sel 121379 1024
theorem ql114 : desc sel 121379 1024=qp114 := by decide +kernel
def qv114 : ℕ := eval% sumValues valAt qp114
theorem qc114 : querySum sel valAt 121379 1024=qv114 := by
  unfold querySum;rw [ql114];decide +kernel
def qp115 : List ℕ := eval% desc sel 122403 1024
theorem ql115 : desc sel 122403 1024=qp115 := by decide +kernel
def qv115 : ℕ := eval% sumValues valAt qp115
theorem qc115 : querySum sel valAt 122403 1024=qv115 := by
  unfold querySum;rw [ql115];decide +kernel
def qp116 : List ℕ := eval% desc sel 123427 1024
theorem ql116 : desc sel 123427 1024=qp116 := by decide +kernel
def qv116 : ℕ := eval% sumValues valAt qp116
theorem qc116 : querySum sel valAt 123427 1024=qv116 := by
  unfold querySum;rw [ql116];decide +kernel
def qp117 : List ℕ := eval% desc sel 124451 1024
theorem ql117 : desc sel 124451 1024=qp117 := by decide +kernel
def qv117 : ℕ := eval% sumValues valAt qp117
theorem qc117 : querySum sel valAt 124451 1024=qv117 := by
  unfold querySum;rw [ql117];decide +kernel
def qp118 : List ℕ := eval% desc sel 125475 1024
theorem ql118 : desc sel 125475 1024=qp118 := by decide +kernel
def qv118 : ℕ := eval% sumValues valAt qp118
theorem qc118 : querySum sel valAt 125475 1024=qv118 := by
  unfold querySum;rw [ql118];decide +kernel
def qp119 : List ℕ := eval% desc sel 126499 1024
theorem ql119 : desc sel 126499 1024=qp119 := by decide +kernel
def qv119 : ℕ := eval% sumValues valAt qp119
theorem qc119 : querySum sel valAt 126499 1024=qv119 := by
  unfold querySum;rw [ql119];decide +kernel
end FiroozCount.R11
