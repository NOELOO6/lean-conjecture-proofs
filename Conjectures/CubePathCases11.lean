import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree010 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart010 : Certified chart010 :=
  inspect_sound chart010 tree010 .x initial (by decide +kernel)

private def tree030 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart030 : Certified chart030 :=
  inspect_sound chart030 tree030 .x initial (by decide +kernel)

private def tree041 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart041 : Certified chart041 :=
  inspect_sound chart041 tree041 .x initial (by decide +kernel)

private def tree053 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B L (B L L)))) (B L (B L (B (B L L) L)))) (B (B (B (B
   L (B L L)) L) L) (B (B (B (B L L) L) L) L))) (B (B (B (B L L) L) (B (B L L) L)) (B L L))) (B (B (B (B L L) L) L) L))
   (B L L)) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart053 : Certified chart053 :=
  inspect_sound chart053 tree053 .x initial (by decide +kernel)

private def tree060 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B L L)) L) L) (B (B L L) L)) L) L) (B (B (B (B L
   L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart060 : Certified chart060 :=
  inspect_sound chart060 tree060 .x initial (by decide +kernel)

private def tree069 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart069 : Certified chart069 :=
  inspect_sound chart069 tree069 .x initial (by decide +kernel)

private def tree083 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart083 : Certified chart083 :=
  inspect_sound chart083 tree083 .x initial (by decide +kernel)

private def tree102 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart102 : Certified chart102 :=
  inspect_sound chart102 tree102 .x initial (by decide +kernel)

private def tree121 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart121 : Certified chart121 :=
  inspect_sound chart121 tree121 .x initial (by decide +kernel)

private def tree143 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B (B (B (B L (B L L)) L)
   (B L L)) (B (B L L) (B L L))) L)) (B (B (B (B (B (B L L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L)
   (B L (B L L))) (B (B L (B L L)) L)) L))) L) (B (B (B (B L L) (B L L)) (B (B L (B L (B L L))) L)) L)) (B (B (B (B (B
   L L) (B L (B L (B L L)))) (B L L)) L) (B (B (B (B L (B (B (B L L) L) L)) L) (B L L)) (B L (B L L))))) L) (B (B (B (B
   L L) L) (B (B L L) L)) L)) (B (B (B (B (B L L) (B L (B (B L L) L))) (B L L)) L) (B L L))) L) L) (B (B (B (B (B L L)
   L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart143 : Certified chart143 :=
  inspect_sound chart143 tree143 .x initial (by decide +kernel)

private def tree149 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart149 : Certified chart149 :=
  inspect_sound chart149 tree149 .x initial (by decide +kernel)

private def tree152 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) (B (B (B (B L L) L) (B (B L L) L)) L))
   (B L (B (B (B L L) L) L))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B L (B L L))) L) (B L L)) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart152 : Certified chart152 :=
  inspect_sound chart152 tree152 .x initial (by decide +kernel)

private def tree157 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) L) (B L L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart157 : Certified chart157 :=
  inspect_sound chart157 tree157 .x initial (by decide +kernel)

private def tree160 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B (B L L) L)) L) (B L L)) (B (B (B (B (B L L) L)
   (B (B L L) L)) (B (B (B L L) L) (B (B L L) L))) (B L L))) L) (B L L)) (B (B (B (B (B L L) L) L) L) (B L L))) L) (B L
   L)) (B (B L L) L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart160 : Certified chart160 :=
  inspect_sound chart160 tree160 .x initial (by decide +kernel)

private def tree171 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart171 : Certified chart171 :=
  inspect_sound chart171 tree171 .x initial (by decide +kernel)

private def tree176 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart176 : Certified chart176 :=
  inspect_sound chart176 tree176 .x initial (by decide +kernel)

private def tree181 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart181 : Certified chart181 :=
  inspect_sound chart181 tree181 .x initial (by decide +kernel)

private def tree188 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart188 : Certified chart188 :=
  inspect_sound chart188 tree188 .x initial (by decide +kernel)

private def tree198 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart198 : Certified chart198 :=
  inspect_sound chart198 tree198 .x initial (by decide +kernel)

private def tree209 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart209 : Certified chart209 :=
  inspect_sound chart209 tree209 .x initial (by decide +kernel)

private def tree221 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) (B L L)) (B (B (B L L) L) (B L L))) L)
   (B (B L L) L)) (B (B (B (B L L) L) L) (B L L))) L) (B (B (B (B L L) (B L L)) L) L)) (B (B L L) L)) L) (B (B (B (B (B
   L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B (B (B L L) L) L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L
   L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart221 : Certified chart221 :=
  inspect_sound chart221 tree221 .x initial (by decide +kernel)

private def tree227 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart227 : Certified chart227 :=
  inspect_sound chart227 tree227 .x initial (by decide +kernel)

private def tree239 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) (B L L)) L)) (B L (B (B (B L L)
   (B L L)) L))) (B L (B L L))) (B (B (B (B (B (B L L) (B L L)) L) (B (B L L) L)) (B (B (B (B L L) (B L L)) (B L L)) (B
   L L))) (B L (B L L)))) (B (B (B (B L (B (B (B L L) L) L)) (B L (B L L))) (B (B L L) (B L L))) (B (B (B (B (B (B L L)
   L) L) L) (B (B L L) L)) (B L L)))) (B (B (B (B L L) L) L) (B (B (B L L) L) L))) (B (B (B L L) L) L)) (B (B (B (B (B
   (B (B L L) (B L L)) L) L) (B L L)) (B (B L L) (B L L))) L)) (B (B (B (B L L) L) L) (B L L))) L) (B (B (B (B (B (B (B
   L L) L) L) L) L) L) L)) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart239 : Certified chart239 :=
  inspect_sound chart239 tree239 .x initial (by decide +kernel)

private def tree240 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L (B L (B L L))) L)) (B (B (B (B L L) L) L) (B L
   L))) L) (B (B (B (B (B (B L L) L) L) (B L L)) (B (B L L) L)) L)) (B (B (B (B L L) L) L) (B L L))) L) (B (B (B (B (B
   (B (B L L) L) L) L) (B L L)) (B L L)) L)) (B (B (B (B L L) L) L) L)) L) (B (B (B (B L L) L) L) L)) (B L L)) L) L) L)
   L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart240 : Certified chart240 :=
  inspect_sound chart240 tree240 .x initial (by decide +kernel)

private def tree247 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart247 : Certified chart247 :=
  inspect_sound chart247 tree247 .x initial (by decide +kernel)

private def tree265 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart265 : Certified chart265 :=
  inspect_sound chart265 tree265 .x initial (by decide +kernel)

private def tree276 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart276 : Certified chart276 :=
  inspect_sound chart276 tree276 .x initial (by decide +kernel)

private def tree286 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart286 : Certified chart286 :=
  inspect_sound chart286 tree286 .x initial (by decide +kernel)

private def tree296 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart296 : Certified chart296 :=
  inspect_sound chart296 tree296 .x initial (by decide +kernel)

private def tree297 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) (B L L)) (B L L)) (B (B (B (B L L)
   (B L L)) L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart297 : Certified chart297 :=
  inspect_sound chart297 tree297 .x initial (by decide +kernel)

private def tree304 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B (B L (B L (B L L))) (B L L))) (B L (B
   (B (B (B (B L L) L) L) L) L))) (B L L)) (B (B (B (B (B L (B (B L (B L L)) (B (B L L) L))) (B L L)) (B (B (B L (B L
   L)) (B (B (B L L) L) L)) (B L L))) L) (B L L))) L) (B L L)) (B (B (B (B (B (B (B (B (B (B (B L L) L) (B (B L L) L))
   L) L) L) L) L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart304 : Certified chart304 :=
  inspect_sound chart304 tree304 .x initial (by decide +kernel)

private def tree309 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart309 : Certified chart309 :=
  inspect_sound chart309 tree309 .x initial (by decide +kernel)

private def tree318 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart318 : Certified chart318 :=
  inspect_sound chart318 tree318 .x initial (by decide +kernel)

private def tree338 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart338 : Certified chart338 :=
  inspect_sound chart338 tree338 .x initial (by decide +kernel)

private def tree347 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart347 : Certified chart347 :=
  inspect_sound chart347 tree347 .x initial (by decide +kernel)

end Conjectures.CubePath
