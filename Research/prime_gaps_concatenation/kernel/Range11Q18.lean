import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp144 : List ℕ := eval% desc sel 152099 1024
theorem ql144 : desc sel 152099 1024=qp144 := by decide +kernel
def qv144 : ℕ := eval% sumValues valAt qp144
theorem qc144 : querySum sel valAt 152099 1024=qv144 := by
  unfold querySum;rw [ql144];decide +kernel
def qp145 : List ℕ := eval% desc sel 153123 1024
theorem ql145 : desc sel 153123 1024=qp145 := by decide +kernel
def qv145 : ℕ := eval% sumValues valAt qp145
theorem qc145 : querySum sel valAt 153123 1024=qv145 := by
  unfold querySum;rw [ql145];decide +kernel
def qp146 : List ℕ := eval% desc sel 154147 1024
theorem ql146 : desc sel 154147 1024=qp146 := by decide +kernel
def qv146 : ℕ := eval% sumValues valAt qp146
theorem qc146 : querySum sel valAt 154147 1024=qv146 := by
  unfold querySum;rw [ql146];decide +kernel
def qp147 : List ℕ := eval% desc sel 155171 1024
theorem ql147 : desc sel 155171 1024=qp147 := by decide +kernel
def qv147 : ℕ := eval% sumValues valAt qp147
theorem qc147 : querySum sel valAt 155171 1024=qv147 := by
  unfold querySum;rw [ql147];decide +kernel
def qp148 : List ℕ := eval% desc sel 156195 1024
theorem ql148 : desc sel 156195 1024=qp148 := by decide +kernel
def qv148 : ℕ := eval% sumValues valAt qp148
theorem qc148 : querySum sel valAt 156195 1024=qv148 := by
  unfold querySum;rw [ql148];decide +kernel
def qp149 : List ℕ := eval% desc sel 157219 1024
theorem ql149 : desc sel 157219 1024=qp149 := by decide +kernel
def qv149 : ℕ := eval% sumValues valAt qp149
theorem qc149 : querySum sel valAt 157219 1024=qv149 := by
  unfold querySum;rw [ql149];decide +kernel
def qp150 : List ℕ := eval% desc sel 158243 1024
theorem ql150 : desc sel 158243 1024=qp150 := by decide +kernel
def qv150 : ℕ := eval% sumValues valAt qp150
theorem qc150 : querySum sel valAt 158243 1024=qv150 := by
  unfold querySum;rw [ql150];decide +kernel
def qp151 : List ℕ := eval% desc sel 159267 1024
theorem ql151 : desc sel 159267 1024=qp151 := by decide +kernel
def qv151 : ℕ := eval% sumValues valAt qp151
theorem qc151 : querySum sel valAt 159267 1024=qv151 := by
  unfold querySum;rw [ql151];decide +kernel
end FiroozCount.R11
