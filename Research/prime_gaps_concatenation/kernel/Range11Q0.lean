import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp0 : List ℕ := eval% desc sel 4643 1024
theorem ql0 : desc sel 4643 1024=qp0 := by decide +kernel
def qv0 : ℕ := eval% sumValues valAt qp0
theorem qc0 : querySum sel valAt 4643 1024=qv0 := by
  unfold querySum;rw [ql0];decide +kernel
def qp1 : List ℕ := eval% desc sel 5667 1024
theorem ql1 : desc sel 5667 1024=qp1 := by decide +kernel
def qv1 : ℕ := eval% sumValues valAt qp1
theorem qc1 : querySum sel valAt 5667 1024=qv1 := by
  unfold querySum;rw [ql1];decide +kernel
def qp2 : List ℕ := eval% desc sel 6691 1024
theorem ql2 : desc sel 6691 1024=qp2 := by decide +kernel
def qv2 : ℕ := eval% sumValues valAt qp2
theorem qc2 : querySum sel valAt 6691 1024=qv2 := by
  unfold querySum;rw [ql2];decide +kernel
def qp3 : List ℕ := eval% desc sel 7715 1024
theorem ql3 : desc sel 7715 1024=qp3 := by decide +kernel
def qv3 : ℕ := eval% sumValues valAt qp3
theorem qc3 : querySum sel valAt 7715 1024=qv3 := by
  unfold querySum;rw [ql3];decide +kernel
def qp4 : List ℕ := eval% desc sel 8739 1024
theorem ql4 : desc sel 8739 1024=qp4 := by decide +kernel
def qv4 : ℕ := eval% sumValues valAt qp4
theorem qc4 : querySum sel valAt 8739 1024=qv4 := by
  unfold querySum;rw [ql4];decide +kernel
def qp5 : List ℕ := eval% desc sel 9763 1024
theorem ql5 : desc sel 9763 1024=qp5 := by decide +kernel
def qv5 : ℕ := eval% sumValues valAt qp5
theorem qc5 : querySum sel valAt 9763 1024=qv5 := by
  unfold querySum;rw [ql5];decide +kernel
def qp6 : List ℕ := eval% desc sel 10787 1024
theorem ql6 : desc sel 10787 1024=qp6 := by decide +kernel
def qv6 : ℕ := eval% sumValues valAt qp6
theorem qc6 : querySum sel valAt 10787 1024=qv6 := by
  unfold querySum;rw [ql6];decide +kernel
def qp7 : List ℕ := eval% desc sel 11811 1024
theorem ql7 : desc sel 11811 1024=qp7 := by decide +kernel
def qv7 : ℕ := eval% sumValues valAt qp7
theorem qc7 : querySum sel valAt 11811 1024=qv7 := by
  unfold querySum;rw [ql7];decide +kernel
end FiroozCount.R11
