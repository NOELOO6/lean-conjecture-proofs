import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp72 : List ℕ := eval% desc sel 78371 1024
theorem ql72 : desc sel 78371 1024=qp72 := by decide +kernel
def qv72 : ℕ := eval% sumValues valAt qp72
theorem qc72 : querySum sel valAt 78371 1024=qv72 := by
  unfold querySum;rw [ql72];decide +kernel
def qp73 : List ℕ := eval% desc sel 79395 1024
theorem ql73 : desc sel 79395 1024=qp73 := by decide +kernel
def qv73 : ℕ := eval% sumValues valAt qp73
theorem qc73 : querySum sel valAt 79395 1024=qv73 := by
  unfold querySum;rw [ql73];decide +kernel
def qp74 : List ℕ := eval% desc sel 80419 1024
theorem ql74 : desc sel 80419 1024=qp74 := by decide +kernel
def qv74 : ℕ := eval% sumValues valAt qp74
theorem qc74 : querySum sel valAt 80419 1024=qv74 := by
  unfold querySum;rw [ql74];decide +kernel
def qp75 : List ℕ := eval% desc sel 81443 1024
theorem ql75 : desc sel 81443 1024=qp75 := by decide +kernel
def qv75 : ℕ := eval% sumValues valAt qp75
theorem qc75 : querySum sel valAt 81443 1024=qv75 := by
  unfold querySum;rw [ql75];decide +kernel
def qp76 : List ℕ := eval% desc sel 82467 1024
theorem ql76 : desc sel 82467 1024=qp76 := by decide +kernel
def qv76 : ℕ := eval% sumValues valAt qp76
theorem qc76 : querySum sel valAt 82467 1024=qv76 := by
  unfold querySum;rw [ql76];decide +kernel
def qp77 : List ℕ := eval% desc sel 83491 1024
theorem ql77 : desc sel 83491 1024=qp77 := by decide +kernel
def qv77 : ℕ := eval% sumValues valAt qp77
theorem qc77 : querySum sel valAt 83491 1024=qv77 := by
  unfold querySum;rw [ql77];decide +kernel
def qp78 : List ℕ := eval% desc sel 84515 1024
theorem ql78 : desc sel 84515 1024=qp78 := by decide +kernel
def qv78 : ℕ := eval% sumValues valAt qp78
theorem qc78 : querySum sel valAt 84515 1024=qv78 := by
  unfold querySum;rw [ql78];decide +kernel
def qp79 : List ℕ := eval% desc sel 85539 1024
theorem ql79 : desc sel 85539 1024=qp79 := by decide +kernel
def qv79 : ℕ := eval% sumValues valAt qp79
theorem qc79 : querySum sel valAt 85539 1024=qv79 := by
  unfold querySum;rw [ql79];decide +kernel
end FiroozCount.R11
