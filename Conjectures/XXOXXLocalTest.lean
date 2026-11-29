module

public import Conjectures.XXOXXExtension

/-! # Shortest paths in the XXOXX tile graph

Every edge changes the proposed distance by at most one. Every tile
other than the source has an edge decreasing the label by one. Finite
checks supply both facts on bounded representatives. Translation of
the entire neighbourhood extends them to the infinite graph.
-/

@[expose] public section
namespace Conjectures.XXOXX

def testMetric (o : Base) (t : Kind) (w : Coord) : Bool :=
  let k := potential o t w
  let ns := (moves t).map fun e => potential o e.1 (decode (shifted (point w) e.2.1 e.2.2))
  ns.all (fun m => decide (k ≤ m+1)) &&
    (decide (t=baseKind o ∧ w=.center) || ns.any (fun m => decide (m+1=k)))

theorem centers : ∀ (o : Base) (t : Kind), testMetric o t .center=true := by decide +kernel

end Conjectures.XXOXX
