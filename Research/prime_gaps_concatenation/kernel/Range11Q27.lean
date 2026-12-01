import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp216 : List ℕ := eval% desc sel 225827 1024
theorem ql216 : desc sel 225827 1024=qp216 := by decide +kernel
def qv216 : ℕ := eval% sumValues valAt qp216
theorem qc216 : querySum sel valAt 225827 1024=qv216 := by
  unfold querySum;rw [ql216];decide +kernel
def qp217 : List ℕ := eval% desc sel 226851 1024
theorem ql217 : desc sel 226851 1024=qp217 := by decide +kernel
def qv217 : ℕ := eval% sumValues valAt qp217
theorem qc217 : querySum sel valAt 226851 1024=qv217 := by
  unfold querySum;rw [ql217];decide +kernel
def qp218 : List ℕ := eval% desc sel 227875 1024
theorem ql218 : desc sel 227875 1024=qp218 := by decide +kernel
def qv218 : ℕ := eval% sumValues valAt qp218
theorem qc218 : querySum sel valAt 227875 1024=qv218 := by
  unfold querySum;rw [ql218];decide +kernel
def qp219 : List ℕ := eval% desc sel 228899 1024
theorem ql219 : desc sel 228899 1024=qp219 := by decide +kernel
def qv219 : ℕ := eval% sumValues valAt qp219
theorem qc219 : querySum sel valAt 228899 1024=qv219 := by
  unfold querySum;rw [ql219];decide +kernel
def qp220 : List ℕ := eval% desc sel 229923 1024
theorem ql220 : desc sel 229923 1024=qp220 := by decide +kernel
def qv220 : ℕ := eval% sumValues valAt qp220
theorem qc220 : querySum sel valAt 229923 1024=qv220 := by
  unfold querySum;rw [ql220];decide +kernel
def qp221 : List ℕ := eval% desc sel 230947 1024
theorem ql221 : desc sel 230947 1024=qp221 := by decide +kernel
def qv221 : ℕ := eval% sumValues valAt qp221
theorem qc221 : querySum sel valAt 230947 1024=qv221 := by
  unfold querySum;rw [ql221];decide +kernel
def qp222 : List ℕ := eval% desc sel 231971 1024
theorem ql222 : desc sel 231971 1024=qp222 := by decide +kernel
def qv222 : ℕ := eval% sumValues valAt qp222
theorem qc222 : querySum sel valAt 231971 1024=qv222 := by
  unfold querySum;rw [ql222];decide +kernel
def qp223 : List ℕ := eval% desc sel 232995 1024
theorem ql223 : desc sel 232995 1024=qp223 := by decide +kernel
def qv223 : ℕ := eval% sumValues valAt qp223
theorem qc223 : querySum sel valAt 232995 1024=qv223 := by
  unfold querySum;rw [ql223];decide +kernel
end FiroozCount.R11
