import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree012 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart012 : Certified chart012 :=
  inspect_sound chart012 tree012 .x initial (by decide +kernel)

private def tree017 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart017 : Certified chart017 :=
  inspect_sound chart017 tree017 .x initial (by decide +kernel)

private def tree033 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart033 : Certified chart033 :=
  inspect_sound chart033 tree033 .x initial (by decide +kernel)

private def tree044 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart044 : Certified chart044 :=
  inspect_sound chart044 tree044 .x initial (by decide +kernel)

private def tree074 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart074 : Certified chart074 :=
  inspect_sound chart074 tree074 .x initial (by decide +kernel)

private def tree086 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart086 : Certified chart086 :=
  inspect_sound chart086 tree086 .x initial (by decide +kernel)

private def tree096 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L L)) (B (B L L) (B L L))) (B (B (B
   L L) (B L L)) (B (B L L) (B L L)))) (B (B (B (B L L) (B L L)) (B L L)) (B (B (B L L) L) (B (B L L) L)))) (B (B (B (B
   L L) L) (B L L)) (B L (B L L)))) (B (B (B (B L L) L) (B (B L L) L)) (B L L))) (B (B (B (B (B (B L L) L) (B L L)) (B
   L (B L L))) (B (B L L) L)) (B (B (B (B L L) L) (B L L)) (B L L)))) (B L L)) (B (B (B (B L L) L) (B (B L L) L)) L))
   (B (B (B (B (B (B (B L L) L) L) (B L L)) (B L L)) L) (B (B (B L L) L) L))) L) L) (B (B (B (B (B (B (B L L) L) L) (B
   L L)) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B
   (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart096 : Certified chart096 :=
  inspect_sound chart096 tree096 .x initial (by decide +kernel)

private def tree107 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart107 : Certified chart107 :=
  inspect_sound chart107 tree107 .x initial (by decide +kernel)

private def tree124 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart124 : Certified chart124 :=
  inspect_sound chart124 tree124 .x initial (by decide +kernel)

private def tree132 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B (B (B L L) L) (B (B L L)
   L)) L)) (B (B (B (B (B (B L L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L) L) (B (B L L) L)) L))) L)
   (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B (B (B L L) L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B
   (B (B L L) L) (B L L)) L))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B (B
   (B L L) L) L))) L) L) (B (B (B (B (B L L) (B L L)) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B
   (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart132 : Certified chart132 :=
  inspect_sound chart132 tree132 .x initial (by decide +kernel)

private def tree147 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) (B L (B L L))) L)) (B L (B (B (B L (B L L)) (B
   L L)) L))) L) (B (B (B (B L (B (B L L) (B L L))) L) (B (B L (B (B L L) (B L L))) L)) (B (B L L) (B L L)))) (B (B (B
   (B L (B L L)) (B L L)) L) (B (B (B (B L (B (B L L) L)) L) (B L L)) (B (B L L) (B L L))))) L) L) (B (B (B (B (B L L)
   (B L (B (B L L) L))) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))
   L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart147 : Certified chart147 :=
  inspect_sound chart147 tree147 .x initial (by decide +kernel)

private def tree162 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart162 : Certified chart162 :=
  inspect_sound chart162 tree162 .x initial (by decide +kernel)

private def tree174 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart174 : Certified chart174 :=
  inspect_sound chart174 tree174 .x initial (by decide +kernel)

private def tree191 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart191 : Certified chart191 :=
  inspect_sound chart191 tree191 .x initial (by decide +kernel)

private def tree202 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart202 : Certified chart202 :=
  inspect_sound chart202 tree202 .x initial (by decide +kernel)

private def tree212 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart212 : Certified chart212 :=
  inspect_sound chart212 tree212 .x initial (by decide +kernel)

private def tree217 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) (B L
   L))) L) L) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B (B L L) L))) L) L) (B (B (B (B (B L (B L L)) (B L L)) L) L)
   (B L L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart217 : Certified chart217 :=
  inspect_sound chart217 tree217 .x initial (by decide +kernel)

private def tree219 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L)
   L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart219 : Certified chart219 :=
  inspect_sound chart219 tree219 .x initial (by decide +kernel)

private def tree220 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L)
   (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart220 : Certified chart220 :=
  inspect_sound chart220 tree220 .x initial (by decide +kernel)

private def tree230 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B L (B L L))) (B L L)) (B L (B L L))) (B (B
   L L) (B L L))) L) (B L L)) (B L (B L L))) L) L) (B L L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart230 : Certified chart230 :=
  inspect_sound chart230 tree230 .x initial (by decide +kernel)

private def tree231 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart231 : Certified chart231 :=
  inspect_sound chart231 tree231 .x initial (by decide +kernel)

private def tree241 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart241 : Certified chart241 :=
  inspect_sound chart241 tree241 .x initial (by decide +kernel)

private def tree253 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart253 : Certified chart253 :=
  inspect_sound chart253 tree253 .x initial (by decide +kernel)

private def tree258 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart258 : Certified chart258 :=
  inspect_sound chart258 tree258 .x initial (by decide +kernel)

private def tree266 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) (B (B (B L L) L) L)) (B L
   L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart266 : Certified chart266 :=
  inspect_sound chart266 tree266 .x initial (by decide +kernel)

private def tree270 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart270 : Certified chart270 :=
  inspect_sound chart270 tree270 .x initial (by decide +kernel)

private def tree280 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart280 : Certified chart280 :=
  inspect_sound chart280 tree280 .x initial (by decide +kernel)

private def tree289 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart289 : Certified chart289 :=
  inspect_sound chart289 tree289 .x initial (by decide +kernel)

private def tree308 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart308 : Certified chart308 :=
  inspect_sound chart308 tree308 .x initial (by decide +kernel)

private def tree312 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart312 : Certified chart312 :=
  inspect_sound chart312 tree312 .x initial (by decide +kernel)

private def tree321 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart321 : Certified chart321 :=
  inspect_sound chart321 tree321 .x initial (by decide +kernel)

private def tree328 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L L) L)) (B (B (B (B L L) L) (B L L)) (B L (B (B L L) L))))
   (B L (B L (B (B L L) L)))) (B (B (B (B L (B L L)) L) L) (B (B L L) L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B
   L (B (B L L) L)) (B (B (B (B L L) L) (B L L)) L))) L) L) (B (B (B (B L (B L L)) L) L) L)) L) L) (B (B (B (B L L) L)
   L) L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart328 : Certified chart328 :=
  inspect_sound chart328 tree328 .x initial (by decide +kernel)

private def tree341 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart341 : Certified chart341 :=
  inspect_sound chart341 tree341 .x initial (by decide +kernel)

private def tree350 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart350 : Certified chart350 :=
  inspect_sound chart350 tree350 .x initial (by decide +kernel)

private def tree355 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L (B L L))) L) (B (B L L) L))) L) (B (B L (B (B L L) L)) L))
   (B (B (B (B L (B L (B (B L L) L))) L) L) (B L (B (B (B (B L L) L) (B L L)) L)))) (B L L)) (B (B (B (B L L) L) L) (B
   L (B L L)))) L) L) (B (B (B (B L L) L) L) L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart355 : Certified chart355 :=
  inspect_sound chart355 tree355 .x initial (by decide +kernel)

private def tree365 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart365 : Certified chart365 :=
  inspect_sound chart365 tree365 .x initial (by decide +kernel)

end Conjectures.CubePath
