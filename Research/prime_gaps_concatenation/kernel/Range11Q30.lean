import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp240 : List ℕ := eval% desc sel 250403 1024
theorem ql240 : desc sel 250403 1024=qp240 := by decide +kernel
def qv240 : ℕ := eval% sumValues valAt qp240
theorem qc240 : querySum sel valAt 250403 1024=qv240 := by
  unfold querySum;rw [ql240];decide +kernel
def qp241 : List ℕ := eval% desc sel 251427 1024
theorem ql241 : desc sel 251427 1024=qp241 := by decide +kernel
def qv241 : ℕ := eval% sumValues valAt qp241
theorem qc241 : querySum sel valAt 251427 1024=qv241 := by
  unfold querySum;rw [ql241];decide +kernel
def qp242 : List ℕ := eval% desc sel 252451 1024
theorem ql242 : desc sel 252451 1024=qp242 := by decide +kernel
def qv242 : ℕ := eval% sumValues valAt qp242
theorem qc242 : querySum sel valAt 252451 1024=qv242 := by
  unfold querySum;rw [ql242];decide +kernel
def qp243 : List ℕ := eval% desc sel 253475 1024
theorem ql243 : desc sel 253475 1024=qp243 := by decide +kernel
def qv243 : ℕ := eval% sumValues valAt qp243
theorem qc243 : querySum sel valAt 253475 1024=qv243 := by
  unfold querySum;rw [ql243];decide +kernel
def qp244 : List ℕ := eval% desc sel 254499 1024
theorem ql244 : desc sel 254499 1024=qp244 := by decide +kernel
def qv244 : ℕ := eval% sumValues valAt qp244
theorem qc244 : querySum sel valAt 254499 1024=qv244 := by
  unfold querySum;rw [ql244];decide +kernel
def qp245 : List ℕ := eval% desc sel 255523 1024
theorem ql245 : desc sel 255523 1024=qp245 := by decide +kernel
def qv245 : ℕ := eval% sumValues valAt qp245
theorem qc245 : querySum sel valAt 255523 1024=qv245 := by
  unfold querySum;rw [ql245];decide +kernel
def qp246 : List ℕ := eval% desc sel 256547 1024
theorem ql246 : desc sel 256547 1024=qp246 := by decide +kernel
def qv246 : ℕ := eval% sumValues valAt qp246
theorem qc246 : querySum sel valAt 256547 1024=qv246 := by
  unfold querySum;rw [ql246];decide +kernel
def qp247 : List ℕ := eval% desc sel 257571 1024
theorem ql247 : desc sel 257571 1024=qp247 := by decide +kernel
def qv247 : ℕ := eval% sumValues valAt qp247
theorem qc247 : querySum sel valAt 257571 1024=qv247 := by
  unfold querySum;rw [ql247];decide +kernel
end FiroozCount.R11
