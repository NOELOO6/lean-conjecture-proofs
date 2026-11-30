import Conjectures.SelfSchurDeterminant
import Conjectures.SelfSchurFillings

/-! The self-conjugate Hurwitz sum over an arbitrary finite alphabet. -/
namespace Conjectures.SelfSchur
open Finset Matrix
noncomputable section

theorem self_conjugate_schur {K : Type*} [CommRing K] [Algebra ℚ K] {n : ℕ} (x : Fin n → K) :
    (∑ s : Diagram n, if transpose s = s then
      algebraMap ℚ K ((Fintype.card (Filling (boxes (positions s)) (positions s)) : ℚ) /
        (boxes (positions s)).factorial) * schur (List.ofFn x) s else 0) =
    MvPolynomial.coeff (ones n) (kernel x).det := by
  simpa only [card_filling,fixed_iff,weight] using closed_formula x

end
end Conjectures.SelfSchur
