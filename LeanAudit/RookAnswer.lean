import Spectra
import RookTranslate
import RookCount
import RookConvolution
namespace Conjectures.KurkovRooks
open Finset

theorem maximal_count (n : ℕ) :
    Set.ncard {S : Finset (Fin n × Fin n) | maximalRooks n S}=openCount (n+1) 0 := by
  have he := Nat.card_congr (boardEquiv n)
  have hc := count_formula (∅ : Finset (Fin (n+1))) false (id : Fin (n+1)→Fin (n+1)) (by simp) Function.injective_id
  change Nat.card {S : Finset (Fin n × Fin n) // maximalRooks n S}=_
  exact he.trans (by simpa [count] using hc)

theorem kurkov_both (b : ℕ→ℕ) (R : Rules b) :
    (∀ n : ℕ, 0 < n → Set.ncard {S : Finset (Fin n × Fin n) | maximalRooks n S}
       = ∑ k ∈ range (2^(n-1)), b k) ∧
      (∀ n : ℕ, b ((4^n-1)/3)=((n+1)/2).factorial^3) := by
  refine ⟨?_,factorial_cube b R⟩
  rintro (_|n) hn
  · omega
  · rw [maximal_count,openConv,Nat.add_sub_cancel,prefix_stirling b R]
end Conjectures.KurkovRooks
