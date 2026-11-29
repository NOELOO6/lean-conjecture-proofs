/-
Five identities between carryless multiplication rows

Do the five marked pairs of binary multiplication equations have the same solutions for
every multiplier?

Karttunen marked five proposed identities in rows 5, 15, 19, and 21 of A391925. Each
identifies two equations that hold for exactly the same binary multipliers. All five hold
for every nonnegative multiplier. The proof follows each pair of products one binary
digit at a time. The largest certificate has 69 pairs of states. Lean checks closure
under both possible next digits and agreement at the end of every input.

The identities in rows 5 and 15 had already been verified separately under A115770 and
A115801. The common argument also covers the three marked identities in rows 19 and 21.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A391925.md
-/

module

public import Conjectures.CarrylessAutomata

/-! # The five conjectured carryless row identifications of A391925

Karttunen marks five subsequences with a question mark, in rows 5, 15,
19 and 21. Each equivalence below holds for every multiplier. The first
two also have earlier Lean proofs in the individual entries A115770
and A115801, upstream pull requests 31242 and 31249.
-/

@[expose] public section
namespace Conjectures.Carryless

private def row5Factor13 : List (State × State) :=
  [(some (0,0),some (0,0)), (some (5,3),some (6,2)),
   (some (2,1),some (3,1)), (some (7,5),some (5,3)),
   (none,some (1,0)), (none,some (7,3)),
   (some (3,2),some (2,1)), (some (6,6),some (4,4)),
   (none,none), (none,some (3,1)),
   (none,some (5,4)), (some (3,3),some (2,2)),
   (some (1,1),some (1,1)), (some (4,5),some (7,3)),
   (some (5,4),some (6,3))]

theorem row5Factor13_iff (i : ℕ) : product 11 i=7*i ↔ product 13 i=5*i :=
  equivalent_of_certificate 11 7 13 5 row5Factor13 (by decide) i

private def row15Factor19 : List (State × State) :=
  [(some (0,0),some (0,0)), (some (12,4),some (9,7)),
   (some (6,2),some (4,3)), (some (10,6),some (13,11)),
   (some (3,1),none), (some (15,5),none),
   (some (5,3),some (6,5)), (some (9,7),some (15,13)),
   (some (1,0),none), (some (13,5),none),
   (some (7,2),none), (some (11,7),none),
   (some (2,1),none), (some (14,6),none),
   (some (4,3),some (7,6)), (some (8,8),some (14,14)),
   (none,none), (some (6,2),none),
   (some (10,7),none), (some (5,3),none),
   (some (9,8),none), (some (7,3),none),
   (some (4,4),some (7,7)), (some (15,6),none),
   (some (2,2),some (3,3)), (some (14,6),some (10,11)),
   (some (1,1),some (1,1)), (some (13,5),some (8,9)),
   (some (12,5),some (9,8))]

theorem row15Factor19_iff (i : ℕ) : product 25 i=9*i ↔ product 19 i=15*i :=
  equivalent_of_certificate 25 9 19 15 row15Factor19 (by decide) i

private def row19Factor23 : List (State × State) :=
  [(some (0,0),some (0,0)), (some (14,6),some (11,9)),
   (some (7,3),some (5,4)), (some (9,9),some (14,14)),
   (some (3,1),none), (some (13,8),none),
   (some (4,4),some (7,7)), (some (10,11),some (12,16)),
   (some (1,0),none), (some (15,7),none),
   (none,none), (some (2,2),some (3,3)),
   (some (12,8),some (8,13)), (none,some (6,8)),
   (none,some (13,17)), (some (7,3),none),
   (some (9,10),none), (some (1,1),some (1,1)),
   (some (15,7),some (10,11)), (some (6,4),none),
   (some (8,10),none), (none,some (3,4)),
   (none,some (8,13)), (none,some (13,18)),
   (some (14,7),some (11,10)), (some (3,2),none),
   (some (4,5),none), (some (10,11),none)]

theorem row19Factor23_iff (i : ℕ) : product 29 i=13*i ↔ product 23 i=19*i :=
  equivalent_of_certificate 29 13 23 19 row19Factor23 (by decide) i

private def row21Factor29 : List (State × State) :=
  [(some (0,0),some (0,0)), (some (11,7),some (14,10)),
   (some (5,3),some (7,5)), (some (14,11),some (9,15)),
   (some (2,1),some (3,2)), (some (9,9),some (13,13)),
   (none,some (4,7)), (none,some (10,18)),
   (none,none), (some (4,4),some (6,6)),
   (some (15,12),some (8,17)), (none,some (5,9)),
   (none,some (11,19)), (some (2,2),some (3,3)),
   (none,some (2,4)), (none,some (12,15)),
   (none,some (11,20)), (some (1,1),some (1,1)),
   (some (10,8),some (15,12)), (none,some (1,2)),
   (none,some (15,12)), (some (11,8),some (14,11)),
   (some (5,4),none), (some (14,11),none)]

theorem row21Factor29_iff (i : ℕ) : product 23 i=15*i ↔ product 29 i=21*i :=
  equivalent_of_certificate 23 15 29 21 row21Factor29 (by decide) i

private def row21Factor61 : List (State × State) :=
  [(some (0,0),some (0,0)), (some (24,8),some (30,10)),
   (some (12,4),some (15,5)), (some (20,12),some (17,15)),
   (some (6,2),some (7,2)), (some (30,10),some (25,13)),
   (some (10,6),some (8,7)), (some (18,14),some (22,18)),
   (some (3,1),none), (some (27,9),none),
   (some (15,5),some (12,6)), (some (23,13),some (18,17)),
   (some (5,3),none), (some (29,11),none),
   (some (9,7),some (11,9)), (some (17,15),some (21,19)),
   (some (1,0),none), (some (25,9),none),
   (some (13,4),none), (some (21,13),none),
   (some (7,2),some (6,3)), (some (31,11),some (24,13)),
   (some (11,6),none), (some (19,15),none),
   (some (2,1),none), (some (26,10),none),
   (some (14,5),none), (some (22,14),none),
   (some (4,3),some (5,4)), (some (28,12),some (27,15)),
   (some (8,7),some (10,9)), (some (16,16),some (20,20)),
   (none,none), (some (12,4),none),
   (some (20,13),none), (some (10,6),none),
   (some (18,15),none), (some (15,5),none),
   (some (23,14),none), (some (9,7),none),
   (some (17,16),none), (some (13,5),none),
   (some (11,7),none), (some (14,6),some (13,7)),
   (some (22,14),some (19,18)), (some (8,8),some (10,10)),
   (some (6,2),none), (some (30,10),none),
   (some (7,2),none), (some (31,11),none),
   (some (4,3),none), (some (28,12),none),
   (some (30,11),none), (some (29,12),none),
   (some (7,3),some (6,3)), (some (31,11),some (24,14)),
   (some (4,4),some (5,5)), (some (23,13),none),
   (some (14,6),none), (some (27,10),none),
   (some (15,5),some (12,7)), (some (23,14),some (18,17)),
   (some (2,2),some (2,2)), (some (26,10),some (28,13)),
   (some (7,3),none), (some (1,1),some (1,1)),
   (some (25,9),some (31,11)), (some (24,9),some (30,11)),
   (some (20,13),some (17,16))]

theorem row21Factor61_iff (i : ℕ) : product 49 i=17*i ↔ product 61 i=21*i :=
  equivalent_of_certificate 49 17 61 21 row21Factor61 (by decide) i

theorem all_five : ∀ i : ℕ,
    (product 11 i=7*i ↔ product 13 i=5*i) ∧
    (product 25 i=9*i ↔ product 19 i=15*i) ∧
    (product 29 i=13*i ↔ product 23 i=19*i) ∧
    (product 23 i=15*i ↔ product 29 i=21*i) ∧
    (product 49 i=17*i ↔ product 61 i=21*i) :=
  fun i => ⟨row5Factor13_iff i, row15Factor19_iff i, row19Factor23_iff i, row21Factor29_iff i, row21Factor61_iff i⟩

end Conjectures.Carryless
