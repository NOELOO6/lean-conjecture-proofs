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

/-! # A395348. Black queens in the two-color square-spiral game

The black recurrence begins at round two. Each coordinate is derived
from the joint greedy evolution of the two colors.
-/

@[expose] public section
namespace Conjectures.A395348
open QueenSpiral

theorem zaman (n : ℕ) (hn : 2≤n) : blackTerm (n+4)=blackTerm n+8*n+34 := black_recurrence n hn

end Conjectures.A395348
