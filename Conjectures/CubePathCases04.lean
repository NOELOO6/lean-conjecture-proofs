import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree006 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart006 : Certified chart006 :=
  inspect_sound chart006 tree006 .x initial (by decide +kernel)

private def tree019 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L)
   L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart019 : Certified chart019 :=
  inspect_sound chart019 tree019 .x initial (by decide +kernel)

private def tree025 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart025 : Certified chart025 :=
  inspect_sound chart025 tree025 .x initial (by decide +kernel)

private def tree037 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart037 : Certified chart037 :=
  inspect_sound chart037 tree037 .x initial (by decide +kernel)

private def tree047 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B L L)) (B (B (B L L) (B L L)) (B L (B
   L L)))) (B (B L (B L L)) (B (B (B L L) L) L))) (B (B (B (B L L) (B L L)) (B (B L L) L)) (B (B (B L L) L) L))) L) (B
   (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B L L))) L) (B (B (B (B L L) L) L) L))
   (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart047 : Certified chart047 :=
  inspect_sound chart047 tree047 .x initial (by decide +kernel)

private def tree058 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart058 : Certified chart058 :=
  inspect_sound chart058 tree058 .x initial (by decide +kernel)

private def tree065 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart065 : Certified chart065 :=
  inspect_sound chart065 tree065 .x initial (by decide +kernel)

private def tree079 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart079 : Certified chart079 :=
  inspect_sound chart079 tree079 .x initial (by decide +kernel)

private def tree092 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart092 : Certified chart092 :=
  inspect_sound chart092 tree092 .x initial (by decide +kernel)

private def tree095 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B L
   L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L)
   L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart095 : Certified chart095 :=
  inspect_sound chart095 tree095 .x initial (by decide +kernel)

private def tree111 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L L) L)) L) L) (B (B (B (B L L) L) L) (B L L))) L) L)
   (B (B (B (B (B L L) (B L L)) L) L) (B (B L L) L))) L) L) (B (B (B (B (B L L) (B L L)) L) L) (B L L))) L) L) (B (B (B
   (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart111 : Certified chart111 :=
  inspect_sound chart111 tree111 .x initial (by decide +kernel)

private def tree116 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart116 : Certified chart116 :=
  inspect_sound chart116 tree116 .x initial (by decide +kernel)

private def tree128 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart128 : Certified chart128 :=
  inspect_sound chart128 tree128 .x initial (by decide +kernel)

private def tree166 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart166 : Certified chart166 :=
  inspect_sound chart166 tree166 .x initial (by decide +kernel)

private def tree179 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) L) (B (B (B (B L L) L) (B (B L L)
   L)) L)) (B (B (B (B L L) L) L) L)) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart179 : Certified chart179 :=
  inspect_sound chart179 tree179 .x initial (by decide +kernel)

private def tree182 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart182 : Certified chart182 :=
  inspect_sound chart182 tree182 .x initial (by decide +kernel)

private def tree195 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart195 : Certified chart195 :=
  inspect_sound chart195 tree195 .x initial (by decide +kernel)

private def tree206 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart206 : Certified chart206 :=
  inspect_sound chart206 tree206 .x initial (by decide +kernel)

private def tree224 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart224 : Certified chart224 :=
  inspect_sound chart224 tree224 .x initial (by decide +kernel)

private def tree234 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart234 : Certified chart234 :=
  inspect_sound chart234 tree234 .x initial (by decide +kernel)

private def tree243 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B L (B L L)))) (B L (B L (B (B L L) L)))) (B (B (B (B
   L (B L (B L L))) (B L (B L L))) (B L L)) (B (B (B (B L L) L) L) L))) (B (B L (B L L)) (B L L))) (B (B (B (B L L) L)
   L) L)) (B (B (B (B L L) L) L) L)) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart243 : Certified chart243 :=
  inspect_sound chart243 tree243 .x initial (by decide +kernel)

private def tree244 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L (B L L)) L)) (B (B (B (B L L) L) L) (B L (B L L)))) L) (B
   (B (B (B (B (B L L) L) L) L) L) (B L (B L L)))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B L (B L L))) (B L L)) L) (B
   L L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart244 : Certified chart244 :=
  inspect_sound chart244 tree244 .x initial (by decide +kernel)

private def tree249 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) (B L L)) L) L) (B L L)) L) L) (B L L)) L)
   L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart249 : Certified chart249 :=
  inspect_sound chart249 tree249 .x initial (by decide +kernel)

private def tree255 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) (B (B (B L L) L) L))) (B L L)) (B (B L (B (B (B L L) L)
   L)) (B L L))) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart255 : Certified chart255 :=
  inspect_sound chart255 tree255 .x initial (by decide +kernel)

private def tree262 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart262 : Certified chart262 :=
  inspect_sound chart262 tree262 .x initial (by decide +kernel)

private def tree267 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart267 : Certified chart267 :=
  inspect_sound chart267 tree267 .x initial (by decide +kernel)

private def tree273 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart273 : Certified chart273 :=
  inspect_sound chart273 tree273 .x initial (by decide +kernel)

private def tree283 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart283 : Certified chart283 :=
  inspect_sound chart283 tree283 .x initial (by decide +kernel)

private def tree294 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart294 : Certified chart294 :=
  inspect_sound chart294 tree294 .x initial (by decide +kernel)

private def tree315 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart315 : Certified chart315 :=
  inspect_sound chart315 tree315 .x initial (by decide +kernel)

private def tree325 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart325 : Certified chart325 :=
  inspect_sound chart325 tree325 .x initial (by decide +kernel)

private def tree331 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L (B L L))) (B (B L (B L L)) L)) (B L (B (B (B L (B
   L (B L L))) L) (B (B L L) L))))) (B (B (B L L) (B L (B L L))) (B L (B (B (B (B (B L L) L) (B L L)) L) L)))) (B L (B
   (B (B L (B L L)) L) (B (B L L) L)))) (B (B (B (B L (B L L)) L) L) (B L L))) (B (B (B (B L L) L) (B (B L L) L)) L))
   (B L (B (B (B L L) L) L))) L) (B L L)) (B L L)) L) L) (B L L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart331 : Certified chart331 :=
  inspect_sound chart331 tree331 .x initial (by decide +kernel)

private def tree334 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) (B (B L (B (B L L) L)) (B (B (B L L) L) L)))) (B
   (B (B L L) (B L L)) L)) (B (B L (B (B L (B L (B (B L L) L))) L)) (B (B (B L L) L) (B (B (B L L) L) (B (B L L) L)))))
   (B L (B (B (B (B (B (B (B L L) L) L) L) (B (B L L) L)) L) L))) (B (B L (B (B L L) L)) L)) (B (B (B (B L (B L (B (B L
   L) L))) L) (B (B (B (B (B L L) L) L) L) (B L L))) (B (B (B (B L L) L) L) L))) L) (B L L)) (B (B (B (B (B L L) (B L
   L)) L) L) (B L L))) L) L) (B L L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart334 : Certified chart334 :=
  inspect_sound chart334 tree334 .x initial (by decide +kernel)

private def tree344 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart344 : Certified chart344 :=
  inspect_sound chart344 tree344 .x initial (by decide +kernel)

private def tree353 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart353 : Certified chart353 :=
  inspect_sound chart353 tree353 .x initial (by decide +kernel)

private def tree354 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L (B (B L L) L))) L))) L) (B (B (B (B (B (B L (B
   (B (B L L) L) L)) (B L (B (B L L) L))) L) (B (B (B (B (B L L) L) (B L L)) (B (B L L) L)) (B L (B L L)))) (B (B (B (B
   (B L L) (B L L)) (B L L)) L) (B L (B (B L L) (B L L))))) L)) (B (B (B (B L (B (B (B L L) L) L)) (B L (B L L))) L) (B
   (B (B (B L (B (B L (B L L)) L)) L) L) (B (B L (B (B L L) L)) (B L (B L L)))))) L) (B (B (B (B (B (B (B L (B (B L L)
   L)) L) L) (B (B L (B L L)) (B (B (B L L) L) (B L L)))) (B L (B L L))) (B (B L (B (B (B L L) L) L)) L)) (B (B L (B (B
   L L) L)) (B (B (B L (B L (B L L))) L) (B (B (B (B L L) L) L) L))))) (B (B (B (B L (B L (B (B L L) L))) L) L) (B L (B
   (B (B (B L L) L) (B L L)) L)))) L) (B (B (B (B L (B L (B (B L L) L))) L) L) (B (B (B L L) L) (B L L)))) L) L) (B (B
   (B (B L L) L) L) L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart354 : Certified chart354 :=
  inspect_sound chart354 tree354 .x initial (by decide +kernel)

end Conjectures.CubePath
