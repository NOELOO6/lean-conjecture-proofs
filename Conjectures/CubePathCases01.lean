import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree009 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart009 : Certified chart009 :=
  inspect_sound chart009 tree009 .x initial (by decide +kernel)

private def tree029 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart029 : Certified chart029 :=
  inspect_sound chart029 tree029 .x initial (by decide +kernel)

private def tree040 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart040 : Certified chart040 :=
  inspect_sound chart040 tree040 .x initial (by decide +kernel)

private def tree066 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) (B L L)) L) (B L (B (B L L) L))) (B (B L L)
   L)) L) L) (B L L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart066 : Certified chart066 :=
  inspect_sound chart066 tree066 .x initial (by decide +kernel)

private def tree068 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart068 : Certified chart068 :=
  inspect_sound chart068 tree068 .x initial (by decide +kernel)

private def tree071 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart071 : Certified chart071 :=
  inspect_sound chart071 tree071 .x initial (by decide +kernel)

private def tree082 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart082 : Certified chart082 :=
  inspect_sound chart082 tree082 .x initial (by decide +kernel)

private def tree098 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) (B L L)) (B L
   L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B
   L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart098 : Certified chart098 :=
  inspect_sound chart098 tree098 .x initial (by decide +kernel)

private def tree101 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart101 : Certified chart101 :=
  inspect_sound chart101 tree101 .x initial (by decide +kernel)

private def tree113 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) (B L L)) L) L) (B L L)) L) L) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart113 : Certified chart113 :=
  inspect_sound chart113 tree113 .x initial (by decide +kernel)

private def tree120 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart120 : Certified chart120 :=
  inspect_sound chart120 tree120 .x initial (by decide +kernel)

private def tree141 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart141 : Certified chart141 :=
  inspect_sound chart141 tree141 .x initial (by decide +kernel)

private def tree153 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B (B (B L L) L) L)
   L) (B L L)) (B (B L L) L)) L)) (B L (B L L))) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart153 : Certified chart153 :=
  inspect_sound chart153 tree153 .x initial (by decide +kernel)

private def tree155 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B L L) L) L) L)) (B L L)) L) L)
   L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart155 : Certified chart155 :=
  inspect_sound chart155 tree155 .x initial (by decide +kernel)

private def tree170 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart170 : Certified chart170 :=
  inspect_sound chart170 tree170 .x initial (by decide +kernel)

private def tree187 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart187 : Certified chart187 :=
  inspect_sound chart187 tree187 .x initial (by decide +kernel)

private def tree197 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart197 : Certified chart197 :=
  inspect_sound chart197 tree197 .x initial (by decide +kernel)

private def tree208 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart208 : Certified chart208 :=
  inspect_sound chart208 tree208 .x initial (by decide +kernel)

private def tree226 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart226 : Certified chart226 :=
  inspect_sound chart226 tree226 .x initial (by decide +kernel)

private def tree245 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart245 : Certified chart245 :=
  inspect_sound chart245 tree245 .x initial (by decide +kernel)

private def tree264 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart264 : Certified chart264 :=
  inspect_sound chart264 tree264 .x initial (by decide +kernel)

private def tree275 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart275 : Certified chart275 :=
  inspect_sound chart275 tree275 .x initial (by decide +kernel)

private def tree285 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart285 : Certified chart285 :=
  inspect_sound chart285 tree285 .x initial (by decide +kernel)

private def tree292 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart292 : Certified chart292 :=
  inspect_sound chart292 tree292 .x initial (by decide +kernel)

private def tree306 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart306 : Certified chart306 :=
  inspect_sound chart306 tree306 .x initial (by decide +kernel)

private def tree317 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart317 : Certified chart317 :=
  inspect_sound chart317 tree317 .x initial (by decide +kernel)

private def tree332 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) (B (B (B L L)
   L) (B (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) (B L (B (B L L) L))) (B (B (B L L) (B (B L L) (B L L))) L))))
   (B (B (B (B L L) L) (B (B L L) (B L L))) L)) (B (B (B (B L (B L L)) (B L (B L L))) (B (B (B (B (B (B L L) (B L L))
   (B (B L L) (B L (B L L)))) (B (B (B (B (B L L) (B L L)) L) (B (B L (B L L)) L)) (B (B (B (B L L) (B L L)) (B L (B L
   L))) (B (B (B L L) (B L L)) L)))) (B (B (B (B L L) (B L L)) (B (B L (B L L)) (B L L))) (B L (B (B L L) L)))) (B (B
   (B (B (B L L) (B L (B L L))) (B (B L L) (B L L))) (B (B (B (B (B L (B L L)) (B L (B L L))) (B (B L L) (B (B L L)
   L))) (B (B (B (B L L) L) (B (B L L) (B L L))) L)) (B (B (B (B L (B L L)) (B L (B L L))) (B (B (B L L) L) (B (B L L)
   L))) (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) L)))) (B (B (B (B L (B L L)) (B L (B L L))) (B (B L (B L L)) (B
   L (B L L)))) (B (B (B L L) L) (B (B (B L L) L) L)))))) (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) (B (B (B (B (B
   L L) (B (B L L) L)) L) L) (B (B (B (B (B L L) L) (B (B L L) L)) L) (B L L)))))) (B L (B (B (B L (B (B (B L L) L) L))
   L) L))) (B (B (B (B L L) L) (B (B L L) (B L L))) L)) (B (B (B (B (B (B (B L L) (B L L)) (B (B (B (B (B (B L L) (B L
   L)) (B (B L L) (B L L))) (B (B (B (B (B L L) (B L L)) (B (B (B L L) L) (B (B L L) L))) (B (B (B L L) (B L L)) L)) (B
   (B (B (B L L) (B L L)) (B (B L L) (B L L))) (B (B (B L L) (B L L)) L)))) (B (B (B (B L L) (B L L)) (B (B L L) (B L
   L))) (B (B (B L L) L) (B (B L L) L)))) (B (B (B (B L (B L L)) (B L L)) (B (B (B (B L L) (B L L)) (B (B (B L L) (B L
   L)) L)) (B (B L L) (B L L)))) (B (B (B (B L L) (B L L)) (B L L)) (B (B (B L L) L) (B L L)))))) (B (B (B (B L L) (B L
   L)) (B L L)) (B (B (B (B (B (B L L) L) (B L L)) L) (B L L)) (B (B (B (B L L) L) L) (B L L))))) (B (B (B (B L L) L)
   (B (B (B (B (B L L) L) (B (B (B L L) L) (B L L))) (B (B (B L L) (B L L)) L)) (B (B L (B (B L L) L)) (B L L)))) (B (B
   (B L L) (B L L)) (B (B (B L L) L) (B L L))))) (B (B (B (B (B (B (B L L) L) L) (B (B (B L L) L) L)) L) L) (B (B (B (B
   L L) (B L L)) L) L))) (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) L))) L) (B (B (B (B L L) L) (B (B L L) L)) L))
   (B (B (B (B (B (B (B (B L (B (B (B L L) L) (B L L))) (B L L)) (B (B L L) (B L L))) (B (B (B L L) L) (B L L))) (B (B
   (B (B L L) L) (B L L)) L)) (B (B (B (B L L) L) L) (B L L))) L) (B (B (B (B L L) L) (B (B L L) L)) L))) L) L) (B (B
   (B (B (B (B (B L L) L) L) (B (B (B L L) L) L)) (B L L)) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart332 : Certified chart332 :=
  inspect_sound chart332 tree332 .x initial (by decide +kernel)

private def tree333 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L L) L)) (B (B (B (B L L) L) (B L L)) L)) (B L (B L (B (B L
   L) L)))) (B L (B (B L L) (B L L)))) (B (B L (B (B L L) L)) L)) (B (B L (B (B L (B L L)) L)) (B (B (B (B L L) L) L)
   L))) L) (B L L)) (B (B (B (B L (B L L)) L) L) (B L L))) L) L) (B L L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart333 : Certified chart333 :=
  inspect_sound chart333 tree333 .x initial (by decide +kernel)

private def tree337 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart337 : Certified chart337 :=
  inspect_sound chart337 tree337 .x initial (by decide +kernel)

private def tree346 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart346 : Certified chart346 :=
  inspect_sound chart346 tree346 .x initial (by decide +kernel)

private def tree360 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B L (B L L))) L) (B (B (B L L) (B L L)) L)) (B
   (B (B L L) L) (B L L))) (B L L)) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L)
   L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart360 : Certified chart360 :=
  inspect_sound chart360 tree360 .x initial (by decide +kernel)

end Conjectures.CubePath
