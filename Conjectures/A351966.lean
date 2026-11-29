module

public import Conjectures.XXOXXCoordination

/-! # Sloane's green XXOXX coordination generating function

Every translate of either green tile kind has the claimed generating
function. The coefficients count vertices at the actual shortest-path
distance in the edge-contact graph.
-/

@[expose] public section
namespace Conjectures.XXOXX
open PowerSeries
open scoped PowerSeries
noncomputable section

theorem green_formula (v : Vertex) (hv : v.1=5 ∨ v.1=4) :
    (1-X^2)*(1-X^4)*gf v=1+8*X+22*X^2+38*X^3+32*X^4+25*X^5+11*X^6-4*X^7-2*X^8+X^9 := by
  apply (color_formula 1 (metric 1) v hv).trans
  change interpret [1, 8, 22, 38, 32, 25, 11, -4, -2, 1]=_
  simp [interpret]
  ring

#print axioms green_formula
end
end Conjectures.XXOXX
