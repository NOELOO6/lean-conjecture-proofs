import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp184 : List ℕ := eval% desc sel 193059 1024
theorem ql184 : desc sel 193059 1024=qp184 := by decide +kernel
def qv184 : ℕ := eval% sumValues valAt qp184
theorem qc184 : querySum sel valAt 193059 1024=qv184 := by
  unfold querySum;rw [ql184];decide +kernel
def qp185 : List ℕ := eval% desc sel 194083 1024
theorem ql185 : desc sel 194083 1024=qp185 := by decide +kernel
def qv185 : ℕ := eval% sumValues valAt qp185
theorem qc185 : querySum sel valAt 194083 1024=qv185 := by
  unfold querySum;rw [ql185];decide +kernel
def qp186 : List ℕ := eval% desc sel 195107 1024
theorem ql186 : desc sel 195107 1024=qp186 := by decide +kernel
def qv186 : ℕ := eval% sumValues valAt qp186
theorem qc186 : querySum sel valAt 195107 1024=qv186 := by
  unfold querySum;rw [ql186];decide +kernel
def qp187 : List ℕ := eval% desc sel 196131 1024
theorem ql187 : desc sel 196131 1024=qp187 := by decide +kernel
def qv187 : ℕ := eval% sumValues valAt qp187
theorem qc187 : querySum sel valAt 196131 1024=qv187 := by
  unfold querySum;rw [ql187];decide +kernel
def qp188 : List ℕ := eval% desc sel 197155 1024
theorem ql188 : desc sel 197155 1024=qp188 := by decide +kernel
def qv188 : ℕ := eval% sumValues valAt qp188
theorem qc188 : querySum sel valAt 197155 1024=qv188 := by
  unfold querySum;rw [ql188];decide +kernel
def qp189 : List ℕ := eval% desc sel 198179 1024
theorem ql189 : desc sel 198179 1024=qp189 := by decide +kernel
def qv189 : ℕ := eval% sumValues valAt qp189
theorem qc189 : querySum sel valAt 198179 1024=qv189 := by
  unfold querySum;rw [ql189];decide +kernel
def qp190 : List ℕ := eval% desc sel 199203 1024
theorem ql190 : desc sel 199203 1024=qp190 := by decide +kernel
def qv190 : ℕ := eval% sumValues valAt qp190
theorem qc190 : querySum sel valAt 199203 1024=qv190 := by
  unfold querySum;rw [ql190];decide +kernel
def qp191 : List ℕ := eval% desc sel 200227 1024
theorem ql191 : desc sel 200227 1024=qp191 := by decide +kernel
def qv191 : ℕ := eval% sumValues valAt qp191
theorem qc191 : querySum sel valAt 200227 1024=qv191 := by
  unfold querySum;rw [ql191];decide +kernel
end FiroozCount.R11
