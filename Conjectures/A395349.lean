/-
Two colors of queens on a square spiral

By how much do the square indices of the black and red queens increase over four rounds
of greedy placement?

Black and Red alternate placing queens. Each player chooses the lowest-numbered
unoccupied cell on the square spiral that no opposing queen attacks. Rahid Zaman
conjectured four-round recurrences for the indices of both colors on 18 November 2026.

Use the counterclockwise spiral starting east. From radius three on, Black takes the
right and left edges in row 0 on even shells and row 1 on odd shells. Red takes the top
and bottom edges in column −1 on even shells and column 2 on odd shells. For each
proposed move, the proof identifies an earlier occupant or an opposing queen attacking
every smaller index. It also proves the candidate square is safe, and checks the first
three rounds directly. The four-round increments then follow by comparing spiral indices
two shells apart.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A395348.md
-/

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
