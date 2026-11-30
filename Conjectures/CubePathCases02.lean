import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree008 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart008 : Certified chart008 :=
  inspect_sound chart008 tree008 .x initial (by decide +kernel)

private def tree027 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart027 : Certified chart027 :=
  inspect_sound chart027 tree027 .x initial (by decide +kernel)

private def tree039 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart039 : Certified chart039 :=
  inspect_sound chart039 tree039 .x initial (by decide +kernel)

private def tree051 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) (B L L)) (B L L))) (B L (B L L))) (B L L)) (B (B (B
   (B L L) L) L) L)) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart051 : Certified chart051 :=
  inspect_sound chart051 tree051 .x initial (by decide +kernel)

private def tree052 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B (B L L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart052 : Certified chart052 :=
  inspect_sound chart052 tree052 .x initial (by decide +kernel)

private def tree067 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart067 : Certified chart067 :=
  inspect_sound chart067 tree067 .x initial (by decide +kernel)

private def tree081 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart081 : Certified chart081 :=
  inspect_sound chart081 tree081 .x initial (by decide +kernel)

private def tree093 : Trace :=
  (B (B (B (B (B (B (B (B (B (B L (B L L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B
   (B (B L L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart093 : Certified chart093 :=
  inspect_sound chart093 tree093 .x initial (by decide +kernel)

private def tree100 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart100 : Certified chart100 :=
  inspect_sound chart100 tree100 .x initial (by decide +kernel)

private def tree105 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B L
   L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L)
   L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart105 : Certified chart105 :=
  inspect_sound chart105 tree105 .x initial (by decide +kernel)

private def tree109 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B L (B L L)) (B L L)) L)
   (B L L))) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L)
   (B (B (B (B L L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart109 : Certified chart109 :=
  inspect_sound chart109 tree109 .x initial (by decide +kernel)

private def tree119 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart119 : Certified chart119 :=
  inspect_sound chart119 tree119 .x initial (by decide +kernel)

private def tree136 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L (B L L))) L) (B (B L (B (B L L) L)) L))) L) (B (B L
   (B (B L L) L)) L)) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B (B (B (B L L) L) (B L L)) L))) L) (B (B (B (B L L) L)
   (B (B L L) L)) L)) (B (B (B (B (B L L) (B L (B L L))) (B L L)) L) (B L L))) L) L) (B (B (B (B (B L L) L) L) L) L))
   L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart136 : Certified chart136 :=
  inspect_sound chart136 tree136 .x initial (by decide +kernel)

private def tree139 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart139 : Certified chart139 :=
  inspect_sound chart139 tree139 .x initial (by decide +kernel)

private def tree140 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B L (B (B L L) L)) L)) (B (B (B (B
   (B L L) (B L L)) (B L L)) L) (B (B (B (B L L) L) L) L))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B L
   L) (B L (B L L))) (B L L)) L) (B L L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L)
   L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart140 : Certified chart140 :=
  inspect_sound chart140 tree140 .x initial (by decide +kernel)

private def tree145 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B L L))) L) (B (B L (B (B L L) (B L L))) L))
   (B (B (B (B L (B L L)) L) L) (B (B (B (B L L) (B L L)) L) (B L L)))) L) (B (B (B (B (B L (B (B L L) L)) L) (B L L))
   (B (B (B (B (B L L) L) L) (B L (B L (B L L)))) (B L (B L (B (B L L) (B L L)))))) L)) (B (B (B (B (B L L) (B L (B (B
   L (B L L)) L))) L) (B L (B L (B L L)))) (B (B (B (B L (B (B (B L L) (B L L)) (B L L))) (B L (B (B (B L L) (B L L))
   L))) L) (B (B L (B (B L L) L)) (B (B (B L L) L) (B (B (B L (B L L)) (B L L)) L)))))) L) (B (B (B (B (B (B (B L L) L)
   (B (B L (B (B (B L L) L) L)) L)) (B L (B L (B L L)))) (B L L)) (B (B L (B (B (B (B L (B L (B L L))) L) (B (B L L)
   L)) (B (B (B (B (B L L) (B L L)) L) L) (B L (B L L))))) (B L (B (B (B L L) L) (B (B L L) L))))) (B L (B L L)))) (B
   (B (B (B (B L (B (B L L) L)) (B L (B (B (B L L) (B L (B L L))) L))) L) (B (B L L) (B L (B (B L L) L)))) (B (B (B (B
   L (B (B (B L (B L L)) (B L (B L L))) L)) (B L (B (B L L) L))) L) (B (B (B (B L (B L (B L L))) L) (B (B L L) L)) (B
   (B (B (B (B L L) L) L) L) (B (B L L) L)))))) L) (B (B (B (B L L) L) (B (B L (B (B L L) (B (B L L) L))) L)) L)) (B (B
   (B (B (B L (B (B L L) L)) (B L (B (B (B L L) (B L L)) L))) L) (B (B L L) (B L L))) (B (B (B (B L L) L) L) (B L (B L
   L))))) L) (B L L)) (B (B (B (B (B L L) (B L L)) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B
   (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart145 : Certified chart145 :=
  inspect_sound chart145 tree145 .x initial (by decide +kernel)

private def tree159 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B (B (B L (B (B L L)
   L)) L) L) (B (B L (B (B L L) L)) L)) (B L (B L L))) (B (B L L) L)) (B (B L (B (B L L) L)) L))) (B L (B L L))) L) (B
   (B (B (B L (B L L)) L) L) (B (B (B (B L L) L) L) L))) L) L) (B L L)) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart159 : Certified chart159 :=
  inspect_sound chart159 tree159 .x initial (by decide +kernel)

private def tree236 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) (B L L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart236 : Certified chart236 :=
  inspect_sound chart236 tree236 .x initial (by decide +kernel)

private def tree250 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) (B (B (B L (B L L)) (B L
   L)) (B L L))) (B (B (B L L) L) (B L L))) L) (B (B (B (B (B (B (B L L) L) L) L) (B L L)) (B (B L L) L)) L)) (B (B L
   L) (B L L))) L) (B (B (B (B (B (B (B L L) L) L) L) L) L) L)) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart250 : Certified chart250 :=
  inspect_sound chart250 tree250 .x initial (by decide +kernel)

private def tree298 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L L)) (B (B L L) L)) L) L) (B (B (B (B (B L L) L) L)
   L) L)) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart298 : Certified chart298 :=
  inspect_sound chart298 tree298 .x initial (by decide +kernel)

private def tree303 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart303 : Certified chart303 :=
  inspect_sound chart303 tree303 .x initial (by decide +kernel)

private def tree307 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart307 : Certified chart307 :=
  inspect_sound chart307 tree307 .x initial (by decide +kernel)

end Conjectures.CubePath
