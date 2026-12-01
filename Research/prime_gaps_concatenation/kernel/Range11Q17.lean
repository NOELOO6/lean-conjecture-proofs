import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp136 : List ℕ := eval% desc sel 143907 1024
theorem ql136 : desc sel 143907 1024=qp136 := by decide +kernel
def qv136 : ℕ := eval% sumValues valAt qp136
theorem qc136 : querySum sel valAt 143907 1024=qv136 := by
  unfold querySum;rw [ql136];decide +kernel
def qp137 : List ℕ := eval% desc sel 144931 1024
theorem ql137 : desc sel 144931 1024=qp137 := by decide +kernel
def qv137 : ℕ := eval% sumValues valAt qp137
theorem qc137 : querySum sel valAt 144931 1024=qv137 := by
  unfold querySum;rw [ql137];decide +kernel
def qp138 : List ℕ := eval% desc sel 145955 1024
theorem ql138 : desc sel 145955 1024=qp138 := by decide +kernel
def qv138 : ℕ := eval% sumValues valAt qp138
theorem qc138 : querySum sel valAt 145955 1024=qv138 := by
  unfold querySum;rw [ql138];decide +kernel
def qp139 : List ℕ := eval% desc sel 146979 1024
theorem ql139 : desc sel 146979 1024=qp139 := by decide +kernel
def qv139 : ℕ := eval% sumValues valAt qp139
theorem qc139 : querySum sel valAt 146979 1024=qv139 := by
  unfold querySum;rw [ql139];decide +kernel
def qp140 : List ℕ := eval% desc sel 148003 1024
theorem ql140 : desc sel 148003 1024=qp140 := by decide +kernel
def qv140 : ℕ := eval% sumValues valAt qp140
theorem qc140 : querySum sel valAt 148003 1024=qv140 := by
  unfold querySum;rw [ql140];decide +kernel
def qp141 : List ℕ := eval% desc sel 149027 1024
theorem ql141 : desc sel 149027 1024=qp141 := by decide +kernel
def qv141 : ℕ := eval% sumValues valAt qp141
theorem qc141 : querySum sel valAt 149027 1024=qv141 := by
  unfold querySum;rw [ql141];decide +kernel
def qp142 : List ℕ := eval% desc sel 150051 1024
theorem ql142 : desc sel 150051 1024=qp142 := by decide +kernel
def qv142 : ℕ := eval% sumValues valAt qp142
theorem qc142 : querySum sel valAt 150051 1024=qv142 := by
  unfold querySum;rw [ql142];decide +kernel
def qp143 : List ℕ := eval% desc sel 151075 1024
theorem ql143 : desc sel 151075 1024=qp143 := by decide +kernel
def qv143 : ℕ := eval% sumValues valAt qp143
theorem qc143 : querySum sel valAt 151075 1024=qv143 := by
  unfold querySum;rw [ql143];decide +kernel
end FiroozCount.R11
