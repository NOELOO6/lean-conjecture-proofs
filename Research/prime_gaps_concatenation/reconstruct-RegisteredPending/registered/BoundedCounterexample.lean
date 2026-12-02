import End

open private Firoozbakht.initial_eval Firoozbakht.scan_even_width
  Firoozbakht.scan_odd_width Firoozbakht.sign_cases from Obstruction

namespace FiroozCert
open Firoozbakht

theorem bounded_obstruction (s : ℕ) (point : s = 279238341033925)
    (ho : (initial s 1).gap = 2) (hv : (initial s 2).gap = 0)
    (window : ∀ t ≤ 18856, ∀ p ∈ block s t, sign (width p) = -1)
    (pairs : ∀ x y : R, ∃ t : ℕ,
      (Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t ≤ 18856) ∧ Prefix s t x y) :
    ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n%3 ≠ 1 ∧
      ∀ k, 11 ∣ primeConcat n k ∧ 11 < primeConcat n k := by
  obtain ⟨t, ⟨he, hz, h3, ht⟩, ha, hb⟩ :=
    pairs (-(initial s 1).constant) (-(initial s 2).constant)
  have rem := (ZMod.natCast_eq_natCast_iff' t 2 11).mp hz
  refine ⟨s+t, by omega, by omega, by omega, fun k => ⟨?_, prefix_large _ _ (by omega)⟩⟩
  apply (ZMod.natCast_eq_zero_iff _ _).mp
  rw [← extend_prefix s t k (by omega)]
  rcases Firoozbakht.sign_cases (width k) with hk | hk
  · have h := Firoozbakht.initial_eval s k 2 (by omega) (by simpa [sign] using hk)
    rw [extend_eval _ _ _ _ h, Firoozbakht.scan_even_width _ (window t ht) _ hk, block_length]
    simp [Aff.eval, he, he.neg_one_pow, hv, hb]
  · have h := Firoozbakht.initial_eval s k 1 (by omega) (by simpa [sign] using hk)
    rw [extend_eval _ _ _ _ h, Firoozbakht.scan_odd_width _ (window t ht) _ hk, block_length]
    simp [Aff.eval, ha, ho, hz]

theorem bounded_of_table (inputs : CountInputs) (last : At 692419 18856)
    (pairs : ∀ x y : R, ∃ t : ℕ, (Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t≤18856) ∧
      Prefix From t x y) :
    ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n%3 ≠ 1 ∧
      ∀ k, 11 ∣ primeConcat n k ∧ 11 < primeConcat n k := by
  have hs := start_value inputs
  have gaps := decade_slopes inputs
  exact bounded_obstruction From hs (hs ▸ gaps.1) (hs ▸ gaps.2)
    (fun t ht => in_window last (by decide) ht) pairs

end FiroozCert
#print axioms FiroozCert.bounded_of_table
