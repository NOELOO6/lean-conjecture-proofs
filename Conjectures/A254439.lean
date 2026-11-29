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
