import OMAStatements.S_oeis_a083684
namespace OMA.R_oeis_a083684_R1
open OMA.S_oeis_a083684
def H1 : Prop := ∃ n : ℕ, 5 ≤ n ∧ n % 3 ≠ 1 ∧ ∀ k, 11 ∣ fp k n
def H2 : Prop := ∀ n k : ℕ, 5 ≤ n → 11 < fp k n
theorem main : H1 → H2 → ¬ (type_of% @OMA.S_oeis_a083684.main) := by
  rintro ⟨n, hn, hm, hd⟩ hl claim
  have ins : InSeq n := by
    refine ⟨by omega, fun k _ hp => ?_⟩
    have eq := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 11) hp).mp (hd k)
    have gt := hl n k hn
    omega
  rcases claim n ins with he | he
  · omega
  · exact hm he.1
end OMA.R_oeis_a083684_R1
#print axioms OMA.R_oeis_a083684_R1.main
