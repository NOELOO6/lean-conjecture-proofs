import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree000 : Trace :=
  (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart000 : Certified chart000 :=
  inspect_sound chart000 tree000 .x initial (by decide +kernel)

private def tree001 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart001 : Certified chart001 :=
  inspect_sound chart001 tree001 .x initial (by decide +kernel)

private def tree024 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart024 : Certified chart024 :=
  inspect_sound chart024 tree024 .x initial (by decide +kernel)

private def tree036 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart036 : Certified chart036 :=
  inspect_sound chart036 tree036 .x initial (by decide +kernel)

private def tree049 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) (B (B L L) L)) L)) (B (B (B L (B L L)) L)
   (B L L))) L) (B (B (B (B L (B L L)) L) (B (B L L) L)) (B (B L L) L))) (B (B (B (B L L) L) L) (B L L))) (B L L)) (B
   (B (B (B L L) L) L) L)) (B (B (B (B L L) L) L) L)) L) (B L L)) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart049 : Certified chart049 :=
  inspect_sound chart049 tree049 .x initial (by decide +kernel)

private def tree056 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart056 : Certified chart056 :=
  inspect_sound chart056 tree056 .x initial (by decide +kernel)

private def tree064 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L (B (B L L)
   L)) L) L) (B (B L L) L))) (B (B (B (B L L) L) L) L)) L) L) (B (B L L) L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart064 : Certified chart064 :=
  inspect_sound chart064 tree064 .x initial (by decide +kernel)

private def tree078 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart078 : Certified chart078 :=
  inspect_sound chart078 tree078 .x initial (by decide +kernel)

private def tree087 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart087 : Certified chart087 :=
  inspect_sound chart087 tree087 .x initial (by decide +kernel)

private def tree091 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart091 : Certified chart091 :=
  inspect_sound chart091 tree091 .x initial (by decide +kernel)

private def tree115 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart115 : Certified chart115 :=
  inspect_sound chart115 tree115 .x initial (by decide +kernel)

private def tree127 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart127 : Certified chart127 :=
  inspect_sound chart127 tree127 .x initial (by decide +kernel)

private def tree131 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B L (B (B L L) (B L L))) L)) (B (B
   (B (B (B (B L L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L) L) (B L L)) L))) L) (B (B (B (B L L) L)
   (B (B L L) L)) L)) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B (B (B L L) L) L))) L) L) (B (B (B (B (B L L) (B L L))
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart131 : Certified chart131 :=
  inspect_sound chart131 tree131 .x initial (by decide +kernel)

private def tree146 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L (B L L))) L))) L) (B (B (B (B (B L (B L L)) L) L)
   (B (B (B (B (B L L) L) (B L L)) L) L)) L)) (B (B (B (B L (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L (B L
   (B L L))) L) (B (B L (B (B L L) (B L L))) L)) (B L (B L L))))) L) L) (B (B (B (B (B (B (B L L) L) L) (B (B (B L L)
   L) (B (B L L) (B L L)))) (B L (B L (B (B L L) L)))) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B
   (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart146 : Certified chart146 :=
  inspect_sound chart146 tree146 .x initial (by decide +kernel)

private def tree165 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart165 : Certified chart165 :=
  inspect_sound chart165 tree165 .x initial (by decide +kernel)

private def tree178 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B (B (B L L) (B L L)) L)) (B (B L L) L)) L) (B (B (B (B L L)
   L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart178 : Certified chart178 :=
  inspect_sound chart178 tree178 .x initial (by decide +kernel)

private def tree180 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart180 : Certified chart180 :=
  inspect_sound chart180 tree180 .x initial (by decide +kernel)

private def tree183 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B L L)) L) L)
   L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart183 : Certified chart183 :=
  inspect_sound chart183 tree183 .x initial (by decide +kernel)

private def tree185 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) (B L
   L)) (B (B (B L L) (B (B L L) L)) L)) (B (B (B (B (B (B L L) L) (B L L)) (B (B (B L L) L) (B L L))) L) (B (B (B (B L
   L) L) L) L))) L) (B (B (B (B L L) (B L L)) (B (B L L) L)) L)) (B (B (B L L) L) L)) L) (B (B (B (B L L) L) L) L)) L)
   L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart185 : Certified chart185 :=
  inspect_sound chart185 tree185 .x initial (by decide +kernel)

private def tree194 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart194 : Certified chart194 :=
  inspect_sound chart194 tree194 .x initial (by decide +kernel)

private def tree205 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart205 : Certified chart205 :=
  inspect_sound chart205 tree205 .x initial (by decide +kernel)

private def tree223 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L)
   L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart223 : Certified chart223 :=
  inspect_sound chart223 tree223 .x initial (by decide +kernel)

private def tree300 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart300 : Certified chart300 :=
  inspect_sound chart300 tree300 .x initial (by decide +kernel)

private def tree329 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) (B (B L (B (B L L) (B L (B L (B L L))))) (B (B (B
   L L) (B L (B L L))) (B L (B (B (B L L) L) L)))))) (B (B (B L L) (B L L)) (B L (B (B L L) L)))) (B (B L (B (B L (B L
   (B (B (B L L) L) (B L L)))) (B L (B L (B (B L L) L))))) (B (B (B L L) (B L L)) (B (B (B (B (B L L) (B L L)) L) L) (B
   (B (B (B L L) L) L) L))))) (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B (B (B (B L L) L) (B L L))
   L) L) (B (B (B (B L L) L) L) L)) L) L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B L (B L (B (B (B L L) L)
   (B L L)))) (B L (B L (B (B L L) L)))) (B (B (B (B (B (B L L) L) (B L L)) L) L) (B (B (B (B L L) L) L) L))) (B (B (B
   (B L L) L) (B L L)) L))) L) L) (B (B (B (B (B L (B (B L L) L)) (B L L)) L) L) L)) L) L) (B (B (B (B L L) L) L) L))
   L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart329 : Certified chart329 :=
  inspect_sound chart329 tree329 .x initial (by decide +kernel)

private def tree357 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L L)) (B L L)) L) L) (B (B L L) L)) L) L) L) L) L) L)
   L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart357 : Certified chart357 :=
  inspect_sound chart357 tree357 .x initial (by decide +kernel)

private def tree358 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B (B L (B L L)) L))) (B L L)) (B (B (B
   (B L L) (B L L)) (B (B (B L (B L L)) L) (B (B L L) L))) (B L L))) (B L L)) L) (B (B (B (B (B (B (B L L) L) (B (B L
   L) L)) L) (B (B L L) L)) L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart358 : Certified chart358 :=
  inspect_sound chart358 tree358 .x initial (by decide +kernel)

private def tree364 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B (B (B (B L L) L) L) (B (B L L) L))) (B L L)) (B (B L (B (B L
   L) L)) (B L L))) L) L) (B (B (B (B L (B L L)) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart364 : Certified chart364 :=
  inspect_sound chart364 tree364 .x initial (by decide +kernel)

end Conjectures.CubePath
