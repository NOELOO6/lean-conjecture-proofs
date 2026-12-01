import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp256 : List ℕ := eval% desc sel 266787 1024
theorem ql256 : desc sel 266787 1024=qp256 := by decide +kernel
def qv256 : ℕ := eval% sumValues valAt qp256
theorem qc256 : querySum sel valAt 266787 1024=qv256 := by
  unfold querySum;rw [ql256];decide +kernel
def qp257 : List ℕ := eval% desc sel 267811 1024
theorem ql257 : desc sel 267811 1024=qp257 := by decide +kernel
def qv257 : ℕ := eval% sumValues valAt qp257
theorem qc257 : querySum sel valAt 267811 1024=qv257 := by
  unfold querySum;rw [ql257];decide +kernel
def qp258 : List ℕ := eval% desc sel 268835 1024
theorem ql258 : desc sel 268835 1024=qp258 := by decide +kernel
def qv258 : ℕ := eval% sumValues valAt qp258
theorem qc258 : querySum sel valAt 268835 1024=qv258 := by
  unfold querySum;rw [ql258];decide +kernel
def qp259 : List ℕ := eval% desc sel 269859 1024
theorem ql259 : desc sel 269859 1024=qp259 := by decide +kernel
def qv259 : ℕ := eval% sumValues valAt qp259
theorem qc259 : querySum sel valAt 269859 1024=qv259 := by
  unfold querySum;rw [ql259];decide +kernel
def qp260 : List ℕ := eval% desc sel 270883 1024
theorem ql260 : desc sel 270883 1024=qp260 := by decide +kernel
def qv260 : ℕ := eval% sumValues valAt qp260
theorem qc260 : querySum sel valAt 270883 1024=qv260 := by
  unfold querySum;rw [ql260];decide +kernel
def qp261 : List ℕ := eval% desc sel 271907 1024
theorem ql261 : desc sel 271907 1024=qp261 := by decide +kernel
def qv261 : ℕ := eval% sumValues valAt qp261
theorem qc261 : querySum sel valAt 271907 1024=qv261 := by
  unfold querySum;rw [ql261];decide +kernel
def qp262 : List ℕ := eval% desc sel 272931 1024
theorem ql262 : desc sel 272931 1024=qp262 := by decide +kernel
def qv262 : ℕ := eval% sumValues valAt qp262
theorem qc262 : querySum sel valAt 272931 1024=qv262 := by
  unfold querySum;rw [ql262];decide +kernel
def qp263 : List ℕ := eval% desc sel 273955 1024
theorem ql263 : desc sel 273955 1024=qp263 := by decide +kernel
def qv263 : ℕ := eval% sumValues valAt qp263
theorem qc263 : querySum sel valAt 273955 1024=qv263 := by
  unfold querySum;rw [ql263];decide +kernel
end FiroozCount.R11
