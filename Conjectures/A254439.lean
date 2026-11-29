/-
Irwin’s count of two-pan balance partitions

How many ways can a stone of midpoint mass be split into the minimum number of weights
for a two-pan balance?

Given a stone of mass N, split it into as few positive integer weights as possible so
that a two-pan balance can weigh every integer from 1 to N. For midpoint masses N =
3^(m−1), Benedict Irwin conjectured a nested sum for the number of distinct minimum-piece
partitions.

The Lean proof gives a bijection. After j pieces, subtract 3^(j−1) from the mass of the
pieces used so far and call the result u. The next excess can be any integer from 0
through 3u+1. Each chain reconstructs one sorted partition and its actual placements on
the balance. This proves the formula for every m ≥ 2 and gives Irwin’s three predicted
counts for m = 12, 13 and 14.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A254439.md
-/

module

public import Conjectures.BalancePredictions

/-! # Irwin's nested sum for the midpoint balance partitions

The degree r counts r successive bounded choices. The theorem also
evaluates the three further terms predicted in the catalogue.
-/

@[expose] public section
namespace Conjectures.Balance

theorem irwin :
    (∀ r : ℕ, Nat.card (Partition (3^(r+1)))=nested r 1) ∧
    Nat.card (Partition (3^11))=1107102779611719118 ∧
    Nat.card (Partition (3^12))=11090084422457163934046 ∧
    Nat.card (Partition (3^13))=302002529294596303158583642 :=
  ⟨partition_count,predictions⟩

#print axioms irwin
end Conjectures.Balance
