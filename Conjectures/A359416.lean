module

public import Conjectures.ReversedPrimeDoubling

/-! # Sycamore's right-to-left variant of the Doudna sequence -/
@[expose] public section
namespace Conjectures.ReverseDoudna

theorem permutation_order_bisection :
    (Function.Injective sequence ∧ ∀ m, 0<m → ∃ n, 0<n ∧ sequence n=m) ∧
    (∀ i j, i<j → (sequence i).Prime → (sequence j).Prime → sequence i<sequence j) ∧
    ∀ n, sequence (2*n)=2*sequence n :=
  ⟨⟨sequence_injective,coverage⟩,fun _ _ => printed_prime_order,even_bisection⟩

#print axioms permutation_order_bisection
end Conjectures.ReverseDoudna
