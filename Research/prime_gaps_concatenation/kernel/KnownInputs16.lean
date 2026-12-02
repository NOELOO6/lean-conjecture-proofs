import BoundedCounterexample
import FullCover
import BatchHoles
import FirstMillion
import Decimal7
import Quotient8
import Flat9Result
import Flat10JoinResult
import Dag11End
import Transfer12End
import CertifiedDecimal13
import EndpointResidue14
import EndpointResidue15
import FinalPrimeCount16
import AllUpper16
import CheckedPairs16
import RegisteredWindow

/-!
Conditional disproofs of Farideh Firoozbakht's two conjectures using a common
bounded obstruction. RegisteredWindow imports the unchanged registry statements.
Credit: @NOELOO6. Statement authors: @Dugongue and Sudharsan Rajendiran.
The earlier affine reduction was contributed by @jgx0 (LeftToSolve PR 119725).
-/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace FiroozCert.Registered
open Firoozbakht FiroozCount

private theorem early_counts (e : ℕ) (lo : 8 ≤ e) (hi : e ≤ 13) :
    below e = tabulated e := by
  rcases (show e = 8 ∨ e = 9 ∨ e = 10 ∨ e = 11 ∨ e = 12 ∨ e = 13 by omega) with
      h | h | h | h | h | h
  · subst e; exact exact_count_8
  · subst e; exact Flat9.certified
  · subst e; exact Flat10.verified
  · subst e; exact D11.verified
  · subst e; exact Transfer12.verified
  · subst e; exact Transfer13.verified

theorem count16 (lower : ModularEndpoint.lowerPhi = 460465621186423) : Firoozbakht.below 16 = Firoozbakht.tabulated 16 :=
  ModularEndpoint.count_from_sums correction16 lower AllUpper16.total

theorem counts (lower : ModularEndpoint.lowerPhi = 460465621186423) : CountInputs := by
  intro e hlo hhi
  rcases (show e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 ∨ e = 7 ∨
      (8 ≤ e ∧ e ≤ 13) ∨ e = 14 ∨ e = 15 ∨ e = 16 by omega) with
      h | h | h | h | h | h | h | h | h | h
  · subst e; exact count2
  · subst e; exact count3
  · subst e; exact count4
  · subst e; exact count5
  · subst e; exact exact_boundary
  · subst e; exact Decimal7.certified
  · exact early_counts e h.1 h.2
  · subst e; exact Transfer14.verified
  · subst e; exact OriginalEnd15.verified
  · subst e; exact count16 lower

theorem bounded (lower : ModularEndpoint.lowerPhi = 460465621186423) :
    ∃ n : ℕ, 279238341033927 ≤ n ∧ n ≤ 279238341052781 ∧ n%3 ≠ 1 ∧
      ∀ k, 11 ∣ primeConcat n k ∧ 11 < primeConcat n k :=
  bounded_of_table (counts lower) (Full.at196 Full.complete) (Full.all_pairs Full.complete)

theorem a083677 (lower : ModularEndpoint.lowerPhi = 460465621186423) : ¬ (type_of% @OMA.S_oeis_a083677.main) :=
  OMA.S_oeis_a083677.refuted_in_window (bounded lower)

theorem a083684 (lower : ModularEndpoint.lowerPhi = 460465621186423) : ¬ (type_of% @OMA.S_oeis_a083684.main) :=
  OMA.S_oeis_a083684.refuted_in_window (bounded lower)

end FiroozCert.Registered
#print axioms FiroozCert.Registered.count16
#print axioms FiroozCert.Registered.bounded
#print axioms FiroozCert.Registered.a083677
#print axioms FiroozCert.Registered.a083684
