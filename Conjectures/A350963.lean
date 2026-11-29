/-
The three XXOXX coordination sequences

How many tiles occur at each graph distance from each of the three tile orbits in the
XXOXX tiling?

In 2022, N. J. A. Sloane conjectured a rational generating function for each of the red,
green and blue tile orbits in the XXOXX tiling. Each tile consists of two dominoes
separated by a missing square. The coefficient of degree n counts the tiles at shortest-
path distance n from the base tile. All three generating functions have denominator
(1−x²)(1−x⁴).

The proof starts with the six tiles and two period vectors in Rémy Sigrist’s program. It
proves that every unit square lies in exactly one tile, then derives every graph edge
from contact between squares. Eight sectors give twelve lattice representatives. Beyond
the exceptional layers, translation along a bounding ray increases every distance in an
edge neighbourhood by the same amount. Lean checks every edge on the bounded
representatives and proves that every positive label has a descending edge. This
identifies the labels with shortest-path distance throughout the infinite graph. Summing
the resulting geometric series gives the three numerators. A half-turn and translations
carry the results to every tile of each colour.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A350963.md
-/

module

public import Conjectures.XXOXXCoordination

/-! # Sloane's red XXOXX coordination generating function

Every translate of either red tile kind has the claimed generating
function. The coefficients count vertices at the actual shortest-path
distance in the edge-contact graph.
-/

@[expose] public section
namespace Conjectures.XXOXX
open PowerSeries
open scoped PowerSeries
noncomputable section

theorem red_formula (v : Vertex) (hv : v.1=3 ∨ v.1=0) :
    (1-X^2)*(1-X^4)*gf v=1+9*X+28*X^2+33*X^3+33*X^4+24*X^5+6*X^6-2*X^7 := by
  apply (color_formula 0 (metric 0) v hv).trans
  change interpret [1, 9, 28, 33, 33, 24, 6, -2]=_
  simp [interpret]
  ring

#print axioms red_formula
end
end Conjectures.XXOXX
