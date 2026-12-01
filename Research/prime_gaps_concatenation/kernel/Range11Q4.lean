import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp32 : List ℕ := eval% desc sel 37411 1024
theorem ql32 : desc sel 37411 1024=qp32 := by decide +kernel
def qv32 : ℕ := eval% sumValues valAt qp32
theorem qc32 : querySum sel valAt 37411 1024=qv32 := by
  unfold querySum;rw [ql32];decide +kernel
def qp33 : List ℕ := eval% desc sel 38435 1024
theorem ql33 : desc sel 38435 1024=qp33 := by decide +kernel
def qv33 : ℕ := eval% sumValues valAt qp33
theorem qc33 : querySum sel valAt 38435 1024=qv33 := by
  unfold querySum;rw [ql33];decide +kernel
def qp34 : List ℕ := eval% desc sel 39459 1024
theorem ql34 : desc sel 39459 1024=qp34 := by decide +kernel
def qv34 : ℕ := eval% sumValues valAt qp34
theorem qc34 : querySum sel valAt 39459 1024=qv34 := by
  unfold querySum;rw [ql34];decide +kernel
def qp35 : List ℕ := eval% desc sel 40483 1024
theorem ql35 : desc sel 40483 1024=qp35 := by decide +kernel
def qv35 : ℕ := eval% sumValues valAt qp35
theorem qc35 : querySum sel valAt 40483 1024=qv35 := by
  unfold querySum;rw [ql35];decide +kernel
def qp36 : List ℕ := eval% desc sel 41507 1024
theorem ql36 : desc sel 41507 1024=qp36 := by decide +kernel
def qv36 : ℕ := eval% sumValues valAt qp36
theorem qc36 : querySum sel valAt 41507 1024=qv36 := by
  unfold querySum;rw [ql36];decide +kernel
def qp37 : List ℕ := eval% desc sel 42531 1024
theorem ql37 : desc sel 42531 1024=qp37 := by decide +kernel
def qv37 : ℕ := eval% sumValues valAt qp37
theorem qc37 : querySum sel valAt 42531 1024=qv37 := by
  unfold querySum;rw [ql37];decide +kernel
def qp38 : List ℕ := eval% desc sel 43555 1024
theorem ql38 : desc sel 43555 1024=qp38 := by decide +kernel
def qv38 : ℕ := eval% sumValues valAt qp38
theorem qc38 : querySum sel valAt 43555 1024=qv38 := by
  unfold querySum;rw [ql38];decide +kernel
def qp39 : List ℕ := eval% desc sel 44579 1024
theorem ql39 : desc sel 44579 1024=qp39 := by decide +kernel
def qv39 : ℕ := eval% sumValues valAt qp39
theorem qc39 : querySum sel valAt 44579 1024=qv39 := by
  unfold querySum;rw [ql39];decide +kernel
end FiroozCount.R11
