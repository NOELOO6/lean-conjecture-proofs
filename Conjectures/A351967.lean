module

public import Conjectures.XXOXXCoordination

/-! # Sloane's blue XXOXX coordination generating function

Every translate of either blue tile kind has the claimed generating
function. The coefficients count vertices at the actual shortest-path
distance in the edge-contact graph.
-/

@[expose] public section
namespace Conjectures.XXOXX
open PowerSeries
open scoped PowerSeries
noncomputable section

theorem blue_formula (v : Vertex) (hv : v.1=1 ∨ v.1=2) :
    (1-X^2)*(1-X^4)*gf v=1+8*X+19*X^2+30*X^3+37*X^4+27*X^5+13*X^6+5*X^7-6*X^8-2*X^9 := by
  apply (color_formula 2 (metric 2) v hv).trans
  change interpret [1, 8, 19, 30, 37, 27, 13, 5, -6, -2]=_
  simp [interpret]
  ring

#print axioms blue_formula
end
end Conjectures.XXOXX
