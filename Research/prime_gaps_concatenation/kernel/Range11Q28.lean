import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp224 : List ℕ := eval% desc sel 234019 1024
theorem ql224 : desc sel 234019 1024=qp224 := by decide +kernel
def qv224 : ℕ := eval% sumValues valAt qp224
theorem qc224 : querySum sel valAt 234019 1024=qv224 := by
  unfold querySum;rw [ql224];decide +kernel
def qp225 : List ℕ := eval% desc sel 235043 1024
theorem ql225 : desc sel 235043 1024=qp225 := by decide +kernel
def qv225 : ℕ := eval% sumValues valAt qp225
theorem qc225 : querySum sel valAt 235043 1024=qv225 := by
  unfold querySum;rw [ql225];decide +kernel
def qp226 : List ℕ := eval% desc sel 236067 1024
theorem ql226 : desc sel 236067 1024=qp226 := by decide +kernel
def qv226 : ℕ := eval% sumValues valAt qp226
theorem qc226 : querySum sel valAt 236067 1024=qv226 := by
  unfold querySum;rw [ql226];decide +kernel
def qp227 : List ℕ := eval% desc sel 237091 1024
theorem ql227 : desc sel 237091 1024=qp227 := by decide +kernel
def qv227 : ℕ := eval% sumValues valAt qp227
theorem qc227 : querySum sel valAt 237091 1024=qv227 := by
  unfold querySum;rw [ql227];decide +kernel
def qp228 : List ℕ := eval% desc sel 238115 1024
theorem ql228 : desc sel 238115 1024=qp228 := by decide +kernel
def qv228 : ℕ := eval% sumValues valAt qp228
theorem qc228 : querySum sel valAt 238115 1024=qv228 := by
  unfold querySum;rw [ql228];decide +kernel
def qp229 : List ℕ := eval% desc sel 239139 1024
theorem ql229 : desc sel 239139 1024=qp229 := by decide +kernel
def qv229 : ℕ := eval% sumValues valAt qp229
theorem qc229 : querySum sel valAt 239139 1024=qv229 := by
  unfold querySum;rw [ql229];decide +kernel
def qp230 : List ℕ := eval% desc sel 240163 1024
theorem ql230 : desc sel 240163 1024=qp230 := by decide +kernel
def qv230 : ℕ := eval% sumValues valAt qp230
theorem qc230 : querySum sel valAt 240163 1024=qv230 := by
  unfold querySum;rw [ql230];decide +kernel
def qp231 : List ℕ := eval% desc sel 241187 1024
theorem ql231 : desc sel 241187 1024=qp231 := by decide +kernel
def qv231 : ℕ := eval% sumValues valAt qp231
theorem qc231 : querySum sel valAt 241187 1024=qv231 := by
  unfold querySum;rw [ql231];decide +kernel
end FiroozCount.R11
