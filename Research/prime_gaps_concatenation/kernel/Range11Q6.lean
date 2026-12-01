import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp48 : List ℕ := eval% desc sel 53795 1024
theorem ql48 : desc sel 53795 1024=qp48 := by decide +kernel
def qv48 : ℕ := eval% sumValues valAt qp48
theorem qc48 : querySum sel valAt 53795 1024=qv48 := by
  unfold querySum;rw [ql48];decide +kernel
def qp49 : List ℕ := eval% desc sel 54819 1024
theorem ql49 : desc sel 54819 1024=qp49 := by decide +kernel
def qv49 : ℕ := eval% sumValues valAt qp49
theorem qc49 : querySum sel valAt 54819 1024=qv49 := by
  unfold querySum;rw [ql49];decide +kernel
def qp50 : List ℕ := eval% desc sel 55843 1024
theorem ql50 : desc sel 55843 1024=qp50 := by decide +kernel
def qv50 : ℕ := eval% sumValues valAt qp50
theorem qc50 : querySum sel valAt 55843 1024=qv50 := by
  unfold querySum;rw [ql50];decide +kernel
def qp51 : List ℕ := eval% desc sel 56867 1024
theorem ql51 : desc sel 56867 1024=qp51 := by decide +kernel
def qv51 : ℕ := eval% sumValues valAt qp51
theorem qc51 : querySum sel valAt 56867 1024=qv51 := by
  unfold querySum;rw [ql51];decide +kernel
def qp52 : List ℕ := eval% desc sel 57891 1024
theorem ql52 : desc sel 57891 1024=qp52 := by decide +kernel
def qv52 : ℕ := eval% sumValues valAt qp52
theorem qc52 : querySum sel valAt 57891 1024=qv52 := by
  unfold querySum;rw [ql52];decide +kernel
def qp53 : List ℕ := eval% desc sel 58915 1024
theorem ql53 : desc sel 58915 1024=qp53 := by decide +kernel
def qv53 : ℕ := eval% sumValues valAt qp53
theorem qc53 : querySum sel valAt 58915 1024=qv53 := by
  unfold querySum;rw [ql53];decide +kernel
def qp54 : List ℕ := eval% desc sel 59939 1024
theorem ql54 : desc sel 59939 1024=qp54 := by decide +kernel
def qv54 : ℕ := eval% sumValues valAt qp54
theorem qc54 : querySum sel valAt 59939 1024=qv54 := by
  unfold querySum;rw [ql54];decide +kernel
def qp55 : List ℕ := eval% desc sel 60963 1024
theorem ql55 : desc sel 60963 1024=qp55 := by decide +kernel
def qv55 : ℕ := eval% sumValues valAt qp55
theorem qc55 : querySum sel valAt 60963 1024=qv55 := by
  unfold querySum;rw [ql55];decide +kernel
end FiroozCount.R11
