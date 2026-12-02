import DagCount
import ModularPrimeEndpoint

namespace FiroozCount.ModularEndpoint

/-- The independently checked semiprime correction uses two triangular offsets. -/
theorem count_from_sieve {pc : ℕ → ℕ} {sel : ℕ → Bool}
    (oracle : ∀ t ≤ 11603983879, pc t = t.primeCounting)
    (primes : desc sel 861773 99138227 = (fastList 99999999).filter (fun p => 861772 < p))
    (pairs : querySum sel (fun p => pc (X/p)) 861773 99138227 +
      triangleFast (pc 861772) - triangleFast (pc 99999999) = 134415413869943)
    (lower : lowerPhi = 460465621186423)
    (upper : upperLoss = 46811866351027) :
    Firoozbakht.below 16 = Firoozbakht.tabulated 16 := by
  have edge : pc 861772 = 68473 := (oracle _ (by decide)).trans upper_cutoff_rank
  have numeric : 413653754835396 + pc 861772 - 1 -
      (querySum sel (fun p => pc (X/p)) 861773 99138227 +
        triangleFast (pc 861772) - triangleFast (pc 99999999)) =
      Firoozbakht.tabulated 16 := by
    rw [pairs, edge]
    decide
  have count := count_frozen_root (x := X) (y := 861772) (r := 99999999)
    (val := Firoozbakht.tabulated 16) (ph := 413653754835396)
    (sums := querySum sel (fun p => pc (X/p)) 861773 99138227)
    oracle (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    primes (rough_of_lower_upper lower upper) rfl numeric
  exact count_boundary 16 X _ (by decide) count

/-- The three exact finite sums determine the sixteenth prime count. -/
theorem count_from_sums (pairs : correction X 861772 = 134415413869943)
    (lower : lowerPhi = 460465621186423)
    (upper : upperLoss = 46811866351027) :
    Firoozbakht.below 16 = Firoozbakht.tabulated 16 := by
  unfold correction at pairs
  have count := meissel (x := X) (y := 861772) (by decide) (by decide) (by decide)
  have rough : phi X (861772 : ℕ).factorial = 413653754835396 :=
    rough_of_lower_upper lower upper
  rw [rough, upper_cutoff_rank, pairs] at count
  have result : X.primeCounting = 279238341033925 := by omega
  exact count_boundary 16 X _ (by decide) result

theorem balance_from_counts (a : Firoozbakht.below 14 = Firoozbakht.tabulated 14)
    (b : Firoozbakht.below 15 = Firoozbakht.tabulated 15)
    (c : Firoozbakht.below 16 = Firoozbakht.tabulated 16) :
    Firoozbakht.offsetResidue (Firoozbakht.below 16 +
      10 * (Firoozbakht.below 14 + Firoozbakht.below 15)) := by
  rw [a, b, c]
  left
  decide

end FiroozCount.ModularEndpoint
#print axioms FiroozCount.ModularEndpoint.count_from_sieve
#print axioms FiroozCount.ModularEndpoint.balance_from_counts
#print axioms FiroozCount.ModularEndpoint.count_from_sums
