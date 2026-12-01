import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp152 : List ℕ := eval% desc sel 160291 1024
theorem ql152 : desc sel 160291 1024=qp152 := by decide +kernel
def qv152 : ℕ := eval% sumValues valAt qp152
theorem qc152 : querySum sel valAt 160291 1024=qv152 := by
  unfold querySum;rw [ql152];decide +kernel
def qp153 : List ℕ := eval% desc sel 161315 1024
theorem ql153 : desc sel 161315 1024=qp153 := by decide +kernel
def qv153 : ℕ := eval% sumValues valAt qp153
theorem qc153 : querySum sel valAt 161315 1024=qv153 := by
  unfold querySum;rw [ql153];decide +kernel
def qp154 : List ℕ := eval% desc sel 162339 1024
theorem ql154 : desc sel 162339 1024=qp154 := by decide +kernel
def qv154 : ℕ := eval% sumValues valAt qp154
theorem qc154 : querySum sel valAt 162339 1024=qv154 := by
  unfold querySum;rw [ql154];decide +kernel
def qp155 : List ℕ := eval% desc sel 163363 1024
theorem ql155 : desc sel 163363 1024=qp155 := by decide +kernel
def qv155 : ℕ := eval% sumValues valAt qp155
theorem qc155 : querySum sel valAt 163363 1024=qv155 := by
  unfold querySum;rw [ql155];decide +kernel
def qp156 : List ℕ := eval% desc sel 164387 1024
theorem ql156 : desc sel 164387 1024=qp156 := by decide +kernel
def qv156 : ℕ := eval% sumValues valAt qp156
theorem qc156 : querySum sel valAt 164387 1024=qv156 := by
  unfold querySum;rw [ql156];decide +kernel
def qp157 : List ℕ := eval% desc sel 165411 1024
theorem ql157 : desc sel 165411 1024=qp157 := by decide +kernel
def qv157 : ℕ := eval% sumValues valAt qp157
theorem qc157 : querySum sel valAt 165411 1024=qv157 := by
  unfold querySum;rw [ql157];decide +kernel
def qp158 : List ℕ := eval% desc sel 166435 1024
theorem ql158 : desc sel 166435 1024=qp158 := by decide +kernel
def qv158 : ℕ := eval% sumValues valAt qp158
theorem qc158 : querySum sel valAt 166435 1024=qv158 := by
  unfold querySum;rw [ql158];decide +kernel
def qp159 : List ℕ := eval% desc sel 167459 1024
theorem ql159 : desc sel 167459 1024=qp159 := by decide +kernel
def qv159 : ℕ := eval% sumValues valAt qp159
theorem qc159 : querySum sel valAt 167459 1024=qv159 := by
  unfold querySum;rw [ql159];decide +kernel
end FiroozCount.R11
