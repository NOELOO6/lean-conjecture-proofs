import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree002 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart002 : Certified chart002 :=
  inspect_sound chart002 tree002 .x initial (by decide +kernel)

private def tree005 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B L L))
   L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart005 : Certified chart005 :=
  inspect_sound chart005 tree005 .x initial (by decide +kernel)

private def tree011 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart011 : Certified chart011 :=
  inspect_sound chart011 tree011 .x initial (by decide +kernel)

private def tree023 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) (B (B L L) L)) L) (B L L)) L) L) (B
   (B L L) L)) L) L) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart023 : Certified chart023 :=
  inspect_sound chart023 tree023 .x initial (by decide +kernel)

private def tree031 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart031 : Certified chart031 :=
  inspect_sound chart031 tree031 .x initial (by decide +kernel)

private def tree042 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart042 : Certified chart042 :=
  inspect_sound chart042 tree042 .x initial (by decide +kernel)

private def tree050 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart050 : Certified chart050 :=
  inspect_sound chart050 tree050 .x initial (by decide +kernel)

private def tree057 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) (B (B L L) L)) (B (B L L) (B L (B L L))))) (B (B (B
   L L) L) (B L (B (B L L) L)))) (B (B L (B L L)) (B L (B (B (B L L) L) L)))) (B (B (B (B L (B (B (B L (B (B L L) L))
   L) L)) L) L) (B (B (B (B (B (B L L) L) L) (B (B L L) (B L L))) L) L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B
   L (B (B (B (B L L) L) L) (B L L))) (B (B (B L L) L) L))) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart057 : Certified chart057 :=
  inspect_sound chart057 tree057 .x initial (by decide +kernel)

private def tree070 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart070 : Certified chart070 :=
  inspect_sound chart070 tree070 .x initial (by decide +kernel)

private def tree084 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart084 : Certified chart084 :=
  inspect_sound chart084 tree084 .x initial (by decide +kernel)

private def tree103 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart103 : Certified chart103 :=
  inspect_sound chart103 tree103 .x initial (by decide +kernel)

private def tree110 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B (B (B L L) L) L) (B L
   L)) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B
   (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart110 : Certified chart110 :=
  inspect_sound chart110 tree110 .x initial (by decide +kernel)

private def tree118 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) L) (B (B (B L L) (B L L)) (B L
   L))) (B L (B (B (B L L) L) L))) (B (B L L) (B L L))) (B (B (B (B L L) L) (B L L)) (B L L))) (B (B (B (B L L) L) (B L
   L)) L)) (B (B L L) (B L L))) L) (B (B (B (B L L) L) L) L)) (B (B L L) (B L L))) L) L) (B (B L L) L)) L) L) L) L) L)
   L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart118 : Certified chart118 :=
  inspect_sound chart118 tree118 .x initial (by decide +kernel)

private def tree122 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart122 : Certified chart122 :=
  inspect_sound chart122 tree122 .x initial (by decide +kernel)

private def tree133 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L (B L L))) L))) L) (B (B (B (B (B L (B L
   L)) L) (B L L)) (B (B (B (B (B L L) L) L) L) (B L L))) L)) (B (B (B (B (B (B L L) L) (B (B (B L L) L) L)) (B L (B L
   L))) L) (B (B (B (B L L) (B L L)) (B (B L L) L)) L))) L) (B (B (B (B (B (B (B L L) L) L) L) (B L L)) (B (B L L) (B L
   L))) L)) (B (B (B (B (B (B (B L L) L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L) L) (B L L)) L))) L)
   (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B (B (B L L) L) L))) L) L) (B (B (B
   (B (B L L) (B L L)) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart133 : Certified chart133 :=
  inspect_sound chart133 tree133 .x initial (by decide +kernel)

private def tree138 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L)
   L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart138 : Certified chart138 :=
  inspect_sound chart138 tree138 .x initial (by decide +kernel)

private def tree142 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B (B (B L L) L) (B (B L L)
   L)) L)) (B (B (B (B (B (B L L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L) L) (B (B L (B L L)) L))
   L))) L) (B (B (B (B L L) L) (B (B L (B L (B L L))) L)) L)) (B (B (B (B (B L L) (B L (B L (B L L)))) (B L L)) L) (B
   (B (B (B L (B (B (B L L) L) L)) L) (B L L)) (B L (B L L))))) L) (B (B (B (B L (B L (B L L))) L) (B (B L L) L)) L))
   (B (B (B (B (B L L) (B L (B (B L L) L))) (B L L)) L) (B L L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B
   (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart142 : Certified chart142 :=
  inspect_sound chart142 tree142 .x initial (by decide +kernel)

private def tree151 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart151 : Certified chart151 :=
  inspect_sound chart151 tree151 .x initial (by decide +kernel)

private def tree172 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart172 : Certified chart172 :=
  inspect_sound chart172 tree172 .x initial (by decide +kernel)

private def tree184 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B (B (B L L) L) L)) L) L) (B L L)) L) L) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart184 : Certified chart184 :=
  inspect_sound chart184 tree184 .x initial (by decide +kernel)

private def tree189 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart189 : Certified chart189 :=
  inspect_sound chart189 tree189 .x initial (by decide +kernel)

private def tree199 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart199 : Certified chart199 :=
  inspect_sound chart199 tree199 .x initial (by decide +kernel)

private def tree201 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B L L)) (B (B L L) L)) L) (B L L)) (B
   (B L L) L)) L) (B (B L L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B L L) L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart201 : Certified chart201 :=
  inspect_sound chart201 tree201 .x initial (by decide +kernel)

private def tree210 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart210 : Certified chart210 :=
  inspect_sound chart210 tree210 .x initial (by decide +kernel)

private def tree228 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart228 : Certified chart228 :=
  inspect_sound chart228 tree228 .x initial (by decide +kernel)

private def tree256 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart256 : Certified chart256 :=
  inspect_sound chart256 tree256 .x initial (by decide +kernel)

private def tree268 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart268 : Certified chart268 :=
  inspect_sound chart268 tree268 .x initial (by decide +kernel)

private def tree277 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart277 : Certified chart277 :=
  inspect_sound chart277 tree277 .x initial (by decide +kernel)

private def tree279 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B (B (B L L) (B L L)) L)) (B L (B L
   L))) L) (B (B (B (B (B (B L L) (B L L)) L) (B L L)) (B (B L L) L)) L)) (B (B (B (B L L) L) L) (B (B (B L L) L) L)))
   (B L L)) (B (B (B (B L L) L) (B L L)) L)) (B (B (B (B L L) L) L) L)) (B L L)) L) (B (B (B (B L L) L) L) L)) (B (B L
   L) L)) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart279 : Certified chart279 :=
  inspect_sound chart279 tree279 .x initial (by decide +kernel)

private def tree287 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart287 : Certified chart287 :=
  inspect_sound chart287 tree287 .x initial (by decide +kernel)

private def tree310 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart310 : Certified chart310 :=
  inspect_sound chart310 tree310 .x initial (by decide +kernel)

private def tree319 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart319 : Certified chart319 :=
  inspect_sound chart319 tree319 .x initial (by decide +kernel)

private def tree339 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart339 : Certified chart339 :=
  inspect_sound chart339 tree339 .x initial (by decide +kernel)

private def tree348 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart348 : Certified chart348 :=
  inspect_sound chart348 tree348 .x initial (by decide +kernel)

private def tree356 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) (B L (B (B L L) L))) (B L L)) (B (B
   (B (B L L) (B L L)) L) L)) L) L) (B L L)) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart356 : Certified chart356 :=
  inspect_sound chart356 tree356 .x initial (by decide +kernel)

private def tree362 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart362 : Certified chart362 :=
  inspect_sound chart362 tree362 .x initial (by decide +kernel)

end Conjectures.CubePath
