import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp64 : List ℕ := eval% desc sel 70179 1024
theorem ql64 : desc sel 70179 1024=qp64 := by decide +kernel
def qv64 : ℕ := eval% sumValues valAt qp64
theorem qc64 : querySum sel valAt 70179 1024=qv64 := by
  unfold querySum;rw [ql64];decide +kernel
def qp65 : List ℕ := eval% desc sel 71203 1024
theorem ql65 : desc sel 71203 1024=qp65 := by decide +kernel
def qv65 : ℕ := eval% sumValues valAt qp65
theorem qc65 : querySum sel valAt 71203 1024=qv65 := by
  unfold querySum;rw [ql65];decide +kernel
def qp66 : List ℕ := eval% desc sel 72227 1024
theorem ql66 : desc sel 72227 1024=qp66 := by decide +kernel
def qv66 : ℕ := eval% sumValues valAt qp66
theorem qc66 : querySum sel valAt 72227 1024=qv66 := by
  unfold querySum;rw [ql66];decide +kernel
def qp67 : List ℕ := eval% desc sel 73251 1024
theorem ql67 : desc sel 73251 1024=qp67 := by decide +kernel
def qv67 : ℕ := eval% sumValues valAt qp67
theorem qc67 : querySum sel valAt 73251 1024=qv67 := by
  unfold querySum;rw [ql67];decide +kernel
def qp68 : List ℕ := eval% desc sel 74275 1024
theorem ql68 : desc sel 74275 1024=qp68 := by decide +kernel
def qv68 : ℕ := eval% sumValues valAt qp68
theorem qc68 : querySum sel valAt 74275 1024=qv68 := by
  unfold querySum;rw [ql68];decide +kernel
def qp69 : List ℕ := eval% desc sel 75299 1024
theorem ql69 : desc sel 75299 1024=qp69 := by decide +kernel
def qv69 : ℕ := eval% sumValues valAt qp69
theorem qc69 : querySum sel valAt 75299 1024=qv69 := by
  unfold querySum;rw [ql69];decide +kernel
def qp70 : List ℕ := eval% desc sel 76323 1024
theorem ql70 : desc sel 76323 1024=qp70 := by decide +kernel
def qv70 : ℕ := eval% sumValues valAt qp70
theorem qc70 : querySum sel valAt 76323 1024=qv70 := by
  unfold querySum;rw [ql70];decide +kernel
def qp71 : List ℕ := eval% desc sel 77347 1024
theorem ql71 : desc sel 77347 1024=qp71 := by decide +kernel
def qv71 : ℕ := eval% sumValues valAt qp71
theorem qc71 : querySum sel valAt 77347 1024=qv71 := by
  unfold querySum;rw [ql71];decide +kernel
end FiroozCount.R11
