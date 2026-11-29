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
