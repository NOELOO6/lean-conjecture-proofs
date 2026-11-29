module

public import Conjectures.QueenSequence

/-! # A395348. Black queens in the two-color square-spiral game

The black recurrence begins at round two. Each coordinate is derived
from the joint greedy evolution of the two colors.
-/

@[expose] public section
namespace Conjectures.A395348
open QueenSpiral

theorem zaman (n : ℕ) (hn : 2≤n) : blackTerm (n+4)=blackTerm n+8*n+34 := black_recurrence n hn

end Conjectures.A395348
