import Conjectures.NeighborBoard
import Conjectures.NeighborObstruction
import Conjectures.NeighborRoots

/-! # The necessary divisibility condition for cubical neighbour sums

For an integer filling of the (3n−1)-cubical board, any nonzero solution
would produce a product of three closed-path factors equal to two.
Reduction above two and a bound on algebraic conjugates rule this out
whenever n is odd and is not divisible by five.
-/

namespace Conjectures.NeighborSum

theorem cubic_neighbor_necessity (n : ℕ) (hn : 1≤n) (h : a n ≠ 0) :
    2∣n ∨ 5∣n := by
  by_contra! hno
  obtain ⟨h2,h5⟩ := hno
  obtain ⟨i,j,k,he⟩ := spectrum_of_cube h
  have hodd : Odd (3*n) := (by decide : Odd 3).mul (Nat.not_even_iff_odd.mp (by
    simpa only [even_iff_two_dvd] using h2))
  have hfive : ¬5∣3*n := fun hd => (Nat.prime_five.dvd_mul.mp hd).elim (by decide) h5
  apply path_obstruction (d:=3*n-1) _ i j k he
  intro K fK nf
  have hm : 3*n-1+1=3*n := by omega
  rw [hm]
  exact three_factors_ne_two hodd hfive

end Conjectures.NeighborSum
