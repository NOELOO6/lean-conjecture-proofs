module

public import Conjectures.KurkovRowNumerators
public import Conjectures.KurkovDiagonalResidues
public import Conjectures.KurkovPartitionCertificate

/-! # Kurkov's conjectures about the binary partition array (OEIS A381810) -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset PowerSeries
open scoped Polynomial PowerSeries
noncomputable section

theorem main :
    (∀ n : ℕ, 0<n → ∃ p : ℚ[X], p.natDegree=n.log2+1 ∧ ∀ k : ℕ,p.eval (k:ℚ)=array n k) ∧
    (∀ n : ℕ, 0<n → array n 0=binary n) ∧
    (∀ n k : ℕ, 0<n → array n k=
      ∑ j∈range (k+1),thue j*binary (2^(n.log2+1)*(k-j)+n)) ∧
    (∀ n k : ℕ, 0<n → evenArray n k=
      ∑ j∈range (k+1),thue j*binary (2^(n.log2+1)*(k-j)+(n-2^n.log2))) ∧
    (Nat.Coprime 11 105 ∧ array 1024 10=520779056150578674558382 ∧
      ¬∃ z : ℤ, array 1024 10=22*(z:ℚ)) ∧
    (∀ n : ℕ, 0<n →
      mk (array n)*(1-X)^(n.log2+2)=sect (2^(n.log2+2)) (2*n) (box (n.log2+1) (n.log2+1)) ∧
      mk (evenArray n)*(1-X)^(n.log2+2)=sect (2^(n.log2+2)) (2*(n-2^n.log2)) (box (n.log2+1) (n.log2+1))) ∧
    (∀ n k : ℕ, 0<n →
      coeff k (mk (array n)*(1-X)^(n.log2+2))=
        if k<n.log2+1 then ∑ j∈range (k+1),((n.log2+2).choose j:ℚ)*array n (k-j)*(-1)^j else 0) ∧
    (∀ n : ℕ, congr4 (diagonal (4*n+1)) 2 ∧
      (morseBit n=1 → congr4 (diagonal (4*n)) 2 ∧ congr4 (diagonal (4*n+2)) 2)) := by
  refine ⟨fun n hn => polynomial_rows n hn.ne',?_,?_,?_,?_,?_,?_,diagonal_claims⟩
  · intro n hn;simpa [binary] using array_ways n 0 hn
  · intro n k hn;rw [array_ways n k hn,convolution _ _ _ Nat.lt_log2_self]
  · intro n k hn;rw [even_ways n k hn,convolution _ _ _ ((Nat.sub_le _ _).trans_lt Nat.lt_log2_self)]
  · refine ⟨by decide,counterexample_value,?_⟩
    rw [counterexample_value];rintro ⟨z,h⟩
    have hi : (520779056150578674558382:ℤ)=22*z := by exact_mod_cast h
    omega
  · intro n hn
    have ea := funext (fun k => array_ways n k hn)
    have eb := funext (fun k => even_ways n k hn)
    rw [ea,eb];exact ⟨section_box _ _ Nat.lt_log2_self,section_box _ _ ((Nat.sub_le _ _).trans_lt Nat.lt_log2_self)⟩
  · intro n k hn;split
    · exact row_coefficient ..
    · exact row_tail n k hn (by omega)

end
end Conjectures.KurkovPartitions
#print axioms Conjectures.KurkovPartitions.main
