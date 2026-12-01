import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp264 : List ℕ := eval% desc sel 274979 1024
theorem ql264 : desc sel 274979 1024=qp264 := by decide +kernel
def qv264 : ℕ := eval% sumValues valAt qp264
theorem qc264 : querySum sel valAt 274979 1024=qv264 := by
  unfold querySum;rw [ql264];decide +kernel
def qp265 : List ℕ := eval% desc sel 276003 1024
theorem ql265 : desc sel 276003 1024=qp265 := by decide +kernel
def qv265 : ℕ := eval% sumValues valAt qp265
theorem qc265 : querySum sel valAt 276003 1024=qv265 := by
  unfold querySum;rw [ql265];decide +kernel
def qp266 : List ℕ := eval% desc sel 277027 1024
theorem ql266 : desc sel 277027 1024=qp266 := by decide +kernel
def qv266 : ℕ := eval% sumValues valAt qp266
theorem qc266 : querySum sel valAt 277027 1024=qv266 := by
  unfold querySum;rw [ql266];decide +kernel
def qp267 : List ℕ := eval% desc sel 278051 1024
theorem ql267 : desc sel 278051 1024=qp267 := by decide +kernel
def qv267 : ℕ := eval% sumValues valAt qp267
theorem qc267 : querySum sel valAt 278051 1024=qv267 := by
  unfold querySum;rw [ql267];decide +kernel
def qp268 : List ℕ := eval% desc sel 279075 1024
theorem ql268 : desc sel 279075 1024=qp268 := by decide +kernel
def qv268 : ℕ := eval% sumValues valAt qp268
theorem qc268 : querySum sel valAt 279075 1024=qv268 := by
  unfold querySum;rw [ql268];decide +kernel
def qp269 : List ℕ := eval% desc sel 280099 1024
theorem ql269 : desc sel 280099 1024=qp269 := by decide +kernel
def qv269 : ℕ := eval% sumValues valAt qp269
theorem qc269 : querySum sel valAt 280099 1024=qv269 := by
  unfold querySum;rw [ql269];decide +kernel
def qp270 : List ℕ := eval% desc sel 281123 1024
theorem ql270 : desc sel 281123 1024=qp270 := by decide +kernel
def qv270 : ℕ := eval% sumValues valAt qp270
theorem qc270 : querySum sel valAt 281123 1024=qv270 := by
  unfold querySum;rw [ql270];decide +kernel
def qp271 : List ℕ := eval% desc sel 282147 1024
theorem ql271 : desc sel 282147 1024=qp271 := by decide +kernel
def qv271 : ℕ := eval% sumValues valAt qp271
theorem qc271 : querySum sel valAt 282147 1024=qv271 := by
  unfold querySum;rw [ql271];decide +kernel
end FiroozCount.R11
