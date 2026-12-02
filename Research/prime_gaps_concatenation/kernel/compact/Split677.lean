import OMAStatements.S_oeis_a083677
namespace OMA.R_oeis_a083677_R2
open OMA.S_oeis_a083677
def H1 : Prop := ∃ n : ℕ, 5 ≤ n ∧ n % 3 ≠ 1 ∧ ∀ k, 11 ∣ f n k
def H2 : Prop := ∀ n k : ℕ, 5 ≤ n → 11 < f n k
theorem main : H1 → H2 → ¬ (type_of% @OMA.S_oeis_a083677.main) := by
  rintro ⟨n, hn, hm, hd⟩ hl claim
  obtain ⟨k, _, hp⟩ := claim n (by omega) (by omega) (fun h => hm h.1)
  have eq := (Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 11) hp).mp (hd k)
  have gt := hl n k hn
  omega
end OMA.R_oeis_a083677_R2
#print axioms OMA.R_oeis_a083677_R2.main
