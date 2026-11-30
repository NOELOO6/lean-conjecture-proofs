import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree016 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) L) (B (B (B (B L L) L) (B (B L L)
   L)) L)) (B (B (B (B L (B L L)) L) L) (B L L))) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart016 : Certified chart016 :=
  inspect_sound chart016 tree016 .x initial (by decide +kernel)

private def tree018 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart018 : Certified chart018 :=
  inspect_sound chart018 tree018 .x initial (by decide +kernel)

private def tree022 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart022 : Certified chart022 :=
  inspect_sound chart022 tree022 .x initial (by decide +kernel)

private def tree035 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart035 : Certified chart035 :=
  inspect_sound chart035 tree035 .x initial (by decide +kernel)

private def tree046 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart046 : Certified chart046 :=
  inspect_sound chart046 tree046 .x initial (by decide +kernel)

private def tree054 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L (B (B L L) L))) (B (B L (B L L)) L)) (B (B L L)
   L))) (B (B (B L (B L L)) (B L L)) (B L L))) (B (B L L) L)) (B (B (B (B L L) L) L) L)) (B (B (B (B L L) L) L) L)) L)
   L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart054 : Certified chart054 :=
  inspect_sound chart054 tree054 .x initial (by decide +kernel)

private def tree059 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) (B L (B L (B L L))))) (B (B (B L L) L)
   (B L (B (B L L) L)))) (B L (B L (B (B L L) L)))) (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L)
   L) (B L L)) L) L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B L (B (B (B L L) L) (B L L))) (B L L))) L) (B (B L
   L) L)) (B (B L L) L)) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart059 : Certified chart059 :=
  inspect_sound chart059 tree059 .x initial (by decide +kernel)

private def tree076 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart076 : Certified chart076 :=
  inspect_sound chart076 tree076 .x initial (by decide +kernel)

private def tree077 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart077 : Certified chart077 :=
  inspect_sound chart077 tree077 .x initial (by decide +kernel)

private def tree090 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart090 : Certified chart090 :=
  inspect_sound chart090 tree090 .x initial (by decide +kernel)

private def tree097 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B (B (B L L) L) L) (B L
   L)) (B L L)) L) (B (B L (B L L)) L))) L) L) (B (B (B (B (B L L) (B L L)) (B L L)) L) (B L L))) L) L) (B (B (B (B (B
   L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart097 : Certified chart097 :=
  inspect_sound chart097 tree097 .x initial (by decide +kernel)

private def tree114 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart114 : Certified chart114 :=
  inspect_sound chart114 tree114 .x initial (by decide +kernel)

private def tree126 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart126 : Certified chart126 :=
  inspect_sound chart126 tree126 .x initial (by decide +kernel)

private def tree164 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart164 : Certified chart164 :=
  inspect_sound chart164 tree164 .x initial (by decide +kernel)

private def tree168 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) (B (B (B (B L L) L) L) (B (B L L) L))) (B L L))
   L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart168 : Certified chart168 :=
  inspect_sound chart168 tree168 .x initial (by decide +kernel)

private def tree177 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart177 : Certified chart177 :=
  inspect_sound chart177 tree177 .x initial (by decide +kernel)

private def tree193 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart193 : Certified chart193 :=
  inspect_sound chart193 tree193 .x initial (by decide +kernel)

private def tree204 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart204 : Certified chart204 :=
  inspect_sound chart204 tree204 .x initial (by decide +kernel)

private def tree215 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) (B L L)) (B L L)) L) L))
   L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart215 : Certified chart215 :=
  inspect_sound chart215 tree215 .x initial (by decide +kernel)

private def tree216 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart216 : Certified chart216 :=
  inspect_sound chart216 tree216 .x initial (by decide +kernel)

private def tree233 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart233 : Certified chart233 :=
  inspect_sound chart233 tree233 .x initial (by decide +kernel)

private def tree260 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart260 : Certified chart260 :=
  inspect_sound chart260 tree260 .x initial (by decide +kernel)

private def tree261 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B (B L L) L)) (B L (B L L))) (B L L))
   (B (B (B (B (B L L) L) (B L L)) (B (B L L) L)) (B L L))) (B (B (B (B L L) L) L) (B (B (B L L) L) L))) (B (B L L) (B
   L L))) (B (B (B (B (B (B L L) L) L) L) (B (B L L) L)) (B L L))) (B (B (B (B L L) L) L) (B L L))) (B (B (B (B L L) L)
   L) (B L L))) (B (B (B L L) L) L)) (B (B (B (B L L) L) L) L)) (B (B (B (B L L) L) L) L)) L) (B (B (B (B L L) L) L)
   L)) (B L L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart261 : Certified chart261 :=
  inspect_sound chart261 tree261 .x initial (by decide +kernel)

private def tree272 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart272 : Certified chart272 :=
  inspect_sound chart272 tree272 .x initial (by decide +kernel)

private def tree282 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart282 : Certified chart282 :=
  inspect_sound chart282 tree282 .x initial (by decide +kernel)

private def tree293 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart293 : Certified chart293 :=
  inspect_sound chart293 tree293 .x initial (by decide +kernel)

private def tree302 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart302 : Certified chart302 :=
  inspect_sound chart302 tree302 .x initial (by decide +kernel)

private def tree314 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart314 : Certified chart314 :=
  inspect_sound chart314 tree314 .x initial (by decide +kernel)

private def tree323 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart323 : Certified chart323 :=
  inspect_sound chart323 tree323 .x initial (by decide +kernel)

private def tree324 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) (B (B (B L L) L) L)) L) L) (B (B L L) L)) L) L) (B
   L L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart324 : Certified chart324 :=
  inspect_sound chart324 tree324 .x initial (by decide +kernel)

private def tree326 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B (B (B (B L L) L) (B L (B L L))) (B L L))) (B L (B L L))) (B
   L (B L L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B L L) (B (B (B (B L L) L) (B L L)) L))) L) (B L L)) (B (B (B
   (B L (B L L)) L) L) (B L L))) L) L) (B (B (B (B L L) L) L) L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart326 : Certified chart326 :=
  inspect_sound chart326 tree326 .x initial (by decide +kernel)

private def tree327 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L (B (B L L) (B L L))))) (B L (B (B (B L L)
   L) L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B L (B L (B (B L L) (B L L)))) (B L (B L (B L L)))) (B (B
   (B (B (B L L) (B L L)) L) L) (B (B (B L L) L) L))) (B (B (B (B L L) L) (B (B L L) L)) L))) L) (B (B L (B (B L L) L))
   L)) (B (B (B (B (B (B (B L (B L L)) (B L L)) (B (B L L) L)) (B (B (B L L) L) L)) (B (B L L) (B L L))) L) (B (B (B (B
   L L) L) (B L L)) L))) L) L) (B (B (B (B (B L L) (B L L)) L) L) L)) L) L) (B L L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart327 : Certified chart327 :=
  inspect_sound chart327 tree327 .x initial (by decide +kernel)

private def tree335 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) (B (B L (B L L)) L)) (B (B (B (B L L)
   L) (B L (B L L))) (B L (B (B L (B L L)) (B L L))))) (B L (B L (B (B L (B L (B (B L L) L))) L)))) (B (B (B (B L (B L
   (B L (B L L)))) (B L (B L L))) (B (B L (B (B (B L (B L L)) L) L)) L)) (B L (B (B (B L (B (B L L) L)) L) (B L L)))))
   (B (B (B (B L L) L) (B (B L (B (B (B L L) L) (B L L))) (B L L))) (B L (B (B (B L (B L L)) L) L)))) (B L (B (B (B L
   (B L L)) L) (B (B L (B L L)) L)))) (B (B (B (B L (B L L)) L) L) (B L (B (B L L) L)))) (B (B (B (B L L) L) (B (B L (B
   L (B L L))) L)) L)) (B L (B (B (B L L) L) (B (B L L) L)))) (B L (B L L))) (B (B L (B (B L L) L)) L)) (B L (B (B (B L
   L) L) L))) L) L) (B L (B L L))) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart335 : Certified chart335 :=
  inspect_sound chart335 tree335 .x initial (by decide +kernel)

private def tree343 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart343 : Certified chart343 :=
  inspect_sound chart343 tree343 .x initial (by decide +kernel)

private def tree352 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart352 : Certified chart352 :=
  inspect_sound chart352 tree352 .x initial (by decide +kernel)

private def tree367 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart367 : Certified chart367 :=
  inspect_sound chart367 tree367 .x initial (by decide +kernel)

end Conjectures.CubePath
