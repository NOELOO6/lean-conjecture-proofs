module

public import Conjectures.QueenSequence

/-! # A395349. Red queens in the two-color square-spiral game

Rahid Zaman conjectured the four-round shift on 18 November 2026.
The enumeration uses the smallest unoccupied square safe from the
other color at every move, beginning with Black at the origin.
-/

@[expose] public section
namespace Conjectures.A395349
open QueenSpiral

theorem zaman (n : ℕ) : redTerm (n+4)=redTerm n+8*n+38 := red_recurrence n

end Conjectures.A395349
