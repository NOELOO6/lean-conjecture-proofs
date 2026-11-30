import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree003 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) (B (B L L) (B L L)))
   (B (B (B (B L L) L) (B (B L L) L)) (B L L))) (B (B (B (B L L) L) L) (B (B (B L L) L) L))) (B (B (B (B L L) (B L L))
   L) (B L L))) L) (B (B (B (B L L) L) L) L)) (B (B (B (B L L) L) L) L)) L) (B L L)) (B (B (B (B L L) L) L) L)) L) L)
   L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart003 : Certified chart003 :=
  inspect_sound chart003 tree003 .x initial (by decide +kernel)

private def tree004 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart004 : Certified chart004 :=
  inspect_sound chart004 tree004 .x initial (by decide +kernel)

private def tree015 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart015 : Certified chart015 :=
  inspect_sound chart015 tree015 .x initial (by decide +kernel)

private def tree032 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart032 : Certified chart032 :=
  inspect_sound chart032 tree032 .x initial (by decide +kernel)

private def tree043 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart043 : Certified chart043 :=
  inspect_sound chart043 tree043 .x initial (by decide +kernel)

private def tree055 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L (B (B L L) (B L L))))) L) (B (B (B (B L
   L) L) (B (B L L) (B L L))) L)) (B (B (B (B L (B L (B (B L L) (B L L)))) (B L (B L L))) (B (B (B (B L L) L) L) (B (B
   (B L L) L) L))) (B (B (B (B L L) L) L) L))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B (B (B L L) L)
   L) (B L L)) L) L) (B L L))) L) L) (B (B L L) L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart055 : Certified chart055 :=
  inspect_sound chart055 tree055 .x initial (by decide +kernel)

private def tree061 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) L) (B (B (B (B
   L L) (B L L)) (B (B L L) (B L L))) L)) (B (B (B (B (B L L) (B L L)) (B L L)) (B (B (B L L) (B L L)) (B (B (B L (B L
   L)) L) (B (B L (B L L)) L)))) (B (B (B (B L L) (B L L)) (B L L)) (B L L)))) L) (B (B (B (B L L) L) (B (B L L) (B L
   L))) L)) (B (B (B (B (B (B (B L L) L) (B (B (B (B (B L L) (B L L)) L) (B (B (B L L) L) L)) (B (B L L) (B L L)))) (B
   (B (B L L) L) (B L L))) (B (B L (B (B (B L L) L) (B (B L L) L))) (B L L))) (B L L)) (B (B (B (B L L) L) L) L))) L)
   (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) (B L L))) L) L) L) L) L) L) L)
   L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart061 : Certified chart061 :=
  inspect_sound chart061 tree061 .x initial (by decide +kernel)

private def tree072 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart072 : Certified chart072 :=
  inspect_sound chart072 tree072 .x initial (by decide +kernel)

private def tree085 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart085 : Certified chart085 :=
  inspect_sound chart085 tree085 .x initial (by decide +kernel)

private def tree104 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart104 : Certified chart104 :=
  inspect_sound chart104 tree104 .x initial (by decide +kernel)

private def tree106 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B
   L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart106 : Certified chart106 :=
  inspect_sound chart106 tree106 .x initial (by decide +kernel)

private def tree112 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B (B (B L L) L) L) L)
   (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B
   (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart112 : Certified chart112 :=
  inspect_sound chart112 tree112 .x initial (by decide +kernel)

private def tree123 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart123 : Certified chart123 :=
  inspect_sound chart123 tree123 .x initial (by decide +kernel)

private def tree137 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L (B L L))) L))) L) (B (B L (B (B (B L (B L L)) L) (B
   L L))) L)) (B (B (B (B (B (B L L) L) (B (B (B (B L L) L) L) L)) (B L (B L (B L (B L L))))) L) (B (B (B (B L L) (B L
   L)) (B (B L (B L (B L L))) L)) L))) L) (B (B (B (B (B L L) L) L) (B (B L L) L)) L)) (B (B (B (B (B (B (B L L) L) (B
   L L)) (B (B (B L L) L) (B L (B (B L L) (B L L))))) (B L (B L (B (B L L) L)))) L) (B (B (B (B L (B L (B L L))) L) (B
   L L)) L))) L) (B L L)) (B (B (B (B (B L (B (B L L) L)) (B L (B (B L L) L))) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart137 : Certified chart137 :=
  inspect_sound chart137 tree137 .x initial (by decide +kernel)

private def tree161 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart161 : Certified chart161 :=
  inspect_sound chart161 tree161 .x initial (by decide +kernel)

private def tree167 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) (B (B L L) L))) L) L) L) (B L L)) L) L) L) L) L) L) L) L)
   L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart167 : Certified chart167 :=
  inspect_sound chart167 tree167 .x initial (by decide +kernel)

private def tree173 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart173 : Certified chart173 :=
  inspect_sound chart173 tree173 .x initial (by decide +kernel)

private def tree190 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart190 : Certified chart190 :=
  inspect_sound chart190 tree190 .x initial (by decide +kernel)

private def tree200 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart200 : Certified chart200 :=
  inspect_sound chart200 tree200 .x initial (by decide +kernel)

private def tree211 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart211 : Certified chart211 :=
  inspect_sound chart211 tree211 .x initial (by decide +kernel)

private def tree213 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L)
   (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart213 : Certified chart213 :=
  inspect_sound chart213 tree213 .x initial (by decide +kernel)

private def tree218 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L)
   L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart218 : Certified chart218 :=
  inspect_sound chart218 tree218 .x initial (by decide +kernel)

private def tree229 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart229 : Certified chart229 :=
  inspect_sound chart229 tree229 .x initial (by decide +kernel)

private def tree237 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L L) L)) (B L L)) (B L L)) (B (B (B (B
   (B L L) (B L L)) (B (B L L) L)) (B L L)) (B (B L L) L))) (B L L)) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B
   (B (B (B L L) L) L) (B L L)) L) L) (B (B (B (B L L) L) L) L))) L) (B (B (B (B L L) (B L L)) (B (B L L) L)) L)) L) L)
   (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart237 : Certified chart237 :=
  inspect_sound chart237 tree237 .x initial (by decide +kernel)

private def tree238 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L (B L L)) L)) (B (B L L) (B L L))) L) (B (B (B (B L L) L)
   L) L)) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart238 : Certified chart238 :=
  inspect_sound chart238 tree238 .x initial (by decide +kernel)

private def tree246 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) (B (B L L) L)) (B L L)) L) (B L L)) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart246 : Certified chart246 :=
  inspect_sound chart246 tree246 .x initial (by decide +kernel)

private def tree251 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) L) (B (B (B (B L L) L) L) L)) (B L L)) L)
   L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart251 : Certified chart251 :=
  inspect_sound chart251 tree251 .x initial (by decide +kernel)

private def tree257 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart257 : Certified chart257 :=
  inspect_sound chart257 tree257 .x initial (by decide +kernel)

private def tree269 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart269 : Certified chart269 :=
  inspect_sound chart269 tree269 .x initial (by decide +kernel)

private def tree278 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart278 : Certified chart278 :=
  inspect_sound chart278 tree278 .x initial (by decide +kernel)

private def tree288 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart288 : Certified chart288 :=
  inspect_sound chart288 tree288 .x initial (by decide +kernel)

private def tree311 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart311 : Certified chart311 :=
  inspect_sound chart311 tree311 .x initial (by decide +kernel)

private def tree320 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart320 : Certified chart320 :=
  inspect_sound chart320 tree320 .x initial (by decide +kernel)

private def tree340 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart340 : Certified chart340 :=
  inspect_sound chart340 tree340 .x initial (by decide +kernel)

private def tree349 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart349 : Certified chart349 :=
  inspect_sound chart349 tree349 .x initial (by decide +kernel)

private def tree363 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart363 : Certified chart363 :=
  inspect_sound chart363 tree363 .x initial (by decide +kernel)

end Conjectures.CubePath
