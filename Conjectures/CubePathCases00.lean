import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree135 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B A (B L (B (B A L) L))) L)) (B L (B (B
   (B L (B L L)) (B L L)) (B L L)))) (B L L)) (B (B A (B (B (B (B (B (B (B L (B (B A L) L)) (B L (B L L))) (B (B L L)
   (B L L))) (B (B A (B (B (B (B L L) (B L L)) L) (B (B A (B L L)) (B A L)))) (B A (B L (B L L))))) (B (B (B (B L L) (B
   L L)) (B L L)) (B (B (B (B (B L L) L) (B (B (B L L) (B L L)) (B L L))) (B (B L L) (B (B L L) L))) (B (B L L) (B L
   L))))) (B (B L (B (B A L) L)) (B L (B (B (B L L) (B L L)) L)))) (B (B A (B (B (B (B (B (B (B L L) (B L L)) (B (B L
   L) L)) (B (B A (B L L)) (B A L))) (B (B (B (B L L) L) (B L L)) (B (B (B L L) L) (B L L)))) (B (B (B L L) (B L L)) (B
   L L))) (B (B A (B (B (B L L) L) (B L L))) (B A (B L L))))) (B A (B (B (B (B L L) (B L L)) (B L L)) (B (B A (B L L))
   (B A L))))))) (B A (B (B (B L (B L L)) L) (B (B A (B L L)) (B A L)))))) (B (B (B (B L (B (B (B L L) L) L)) (B L (B
   (B L L) L))) (B L L)) (B (B (B (B (B (B (B (B (B L L) L) (B L L)) (B (B (B L (B L L)) (B L L)) (B (B L L) (B L L))))
   (B (B L L) (B (B (B L L) L) (B L L)))) (B (B L (B (B L L) L)) (B L (B (B L L) L)))) (B (B (B (B (B (B (B (B L L) L)
   (B L L)) (B L L)) (B (B L L) (B L L))) (B (B (B (B L L) L) (B L L)) (B (B L L) (B L L)))) (B (B (B (B L L) (B L L))
   (B (B L L) L)) (B (B (B L L) L) (B L L)))) (B (B (B (B (B L L) L) (B L L)) (B (B L L) L)) (B (B (B L L) L) (B L
   L))))) (B (B (B (B L (B L L)) (B L L)) (B (B L L) (B L L))) (B (B (B (B L L) L) (B L L)) (B (B L L) (B L L))))) (B
   (B (B (B (B L L) (B L L)) (B L L)) (B (B (B L L) (B L L)) (B L (B L L)))) (B (B (B (B L L) L) (B L L)) (B (B (B L L)
   (B L L)) (B L L))))))) (B (B L (B (B A (B L L)) L)) (B L (B (B (B L L) (B L L)) (B L L))))) (B (B (B (B (B (B (B (B
   (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B L L)) (B (B L L) L)) L) (B (B (B L L) (B L L)) L)) (B (B (B
   (B (B L L) L) (B L L)) L) (B (B (B L L) (B L L)) L))) L) (B (B (B (B (B (B L L) (B L L)) L) (B (B L L) L)) (B (B (B
   L L) L) (B L L))) L)) (B (B (B (B (B (B (B L L) (B L L)) L) (B (B (B L L) (B L L)) L)) (B (B (B (B L L) (B L L)) L)
   (B (B L L) L))) L) (B (B (B (B (B L L) L) L) (B (B L L) L)) L))) L) (B (B (B (B (B (B L L) (B L L)) L) (B (B (B L L)
   L) L)) (B (B (B (B L L) (B L L)) L) (B (B L L) L))) L)) (B (B (B (B (B (B (B (B (B (B L L) L) L) (B (B L L) L)) (B
   (B (B L L) L) (B L L))) L) (B (B (B L L) (B L L)) L)) (B (B (B (B (B L L) L) (B (B L L) L)) L) (B (B (B L L) (B L
   L)) L))) L) (B (B (B (B (B (B L L) L) L) (B L L)) (B (B (B L L) L) L)) L))) L) (B (B (B (B (B (B (B L L) L) (B L L))
   L) (B (B L L) L)) (B (B (B (B L L) (B L L)) L) (B L L))) L)) (B (B (B (B (B (B (B (B (B (B L L) (B L L)) L) (B (B (B
   L L) L) L)) (B (B (B (B L L) (B L L)) L) (B (B L L) L))) (B L L)) (B (B (B (B L L) L) (B L L)) L)) (B (B (B (B (B (B
   L L) L) (B L L)) (B (B L L) L)) (B L L)) (B (B (B L L) (B L L)) L))) (B (B L L) (B L L))) (B (B (B (B (B (B L L) L)
   L) L) (B (B L L) L)) (B L L)))) (B L (B L L))) (B (B (B (B (B (B L L) (B L L)) L) L) (B (B (B L L) L) L)) (B L L)))
   (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B L L)) (B (B L L) L)) (B (B (B (B L L) L) L) (B L L))) (B (B L L) (B L
   L))) (B (B (B L L) (B L L)) (B L L))) (B (B (B (B (B L L) L) (B L L)) (B (B L L) (B L L))) (B (B L L) L))) (B (B (B
   (B L L) L) L) (B (B (B L L) L) L))) (B (B (B (B L L) L) (B L L)) (B L L)))) (B (B L L) (B (B (B L (B L L)) L) (B L
   L)))) (B (B (B (B (B L L) L) L) (B L L)) (B L L))) (B (B (B (B (B (B (B (B (B (B L L) L) (B L L)) L) (B (B L L) L))
   (B (B (B L L) L) (B L L))) (B (B L L) L)) (B (B (B (B L L) L) (B L L)) L)) (B (B (B (B (B L L) L) (B L L)) L) (B (B
   (B L L) L) L))) (B (B L L) L))) (B (B (B (B L L) L) L) (B (B (B (B L L) (B L L)) (B L L)) L)))) (B (B (B (B (B (B (B
   L L) L) (B L L)) (B (B (B (B (B (B L L) L) (B L L)) (B (B L L) (B L L))) (B L L)) (B (B (B (B L L) L) (B (B L L) L))
   (B L L)))) (B L L)) (B (B L (B (B (B L L) (B L L)) (B L L))) (B L L))) (B (B (B (B (B (B L L) L) (B (B L L) L)) L)
   L) (B (B (B (B L L) L) L) L)))) (B (B (B (B L (B L L)) L) (B (B L (B L L)) (B L L))) (B (B (B (B L (B (B L L) L)) (B
   L L)) (B L (B L L))) (B (B (B L L) L) (B L L))))) (B (B (B (B (B L L) L) L) L) (B L L))) (B (B (B (B (B (B (B L L)
   L) (B (B L L) L)) L) L) (B (B (B (B (B L L) L) (B (B L L) L)) L) L)) L)) (B (B (B (B (B L L) (B (B (B L (B L L)) L)
   L)) (B L (B L L))) L) (B (B (B (B L L) L) (B (B L L) L)) L))) L) L) (B (B (B (B (B (B (B L L) L) L) (B (B (B L L) L)
   L)) (B L (B L L))) L) L)) L) L) (B (B (B (B (B (B (B L L) L) L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L)
   L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart135 : Certified chart135 :=
  inspect_sound chart135 tree135 .x initial (by decide +kernel)

end Conjectures.CubePath
