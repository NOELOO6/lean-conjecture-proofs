import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree014 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart014 : Certified chart014 :=
  inspect_sound chart014 tree014 .x initial (by decide +kernel)

private def tree020 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart020 : Certified chart020 :=
  inspect_sound chart020 tree020 .x initial (by decide +kernel)

private def tree021 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) (B L L)) L) (B (B (B (B L L) L) L) L)) L) L) L)
   L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart021 : Certified chart021 :=
  inspect_sound chart021 tree021 .x initial (by decide +kernel)

private def tree034 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart034 : Certified chart034 :=
  inspect_sound chart034 tree034 .x initial (by decide +kernel)

private def tree045 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart045 : Certified chart045 :=
  inspect_sound chart045 tree045 .x initial (by decide +kernel)

private def tree048 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) (B (B (B L L) L) (B L L))) L) (B L L)) (B (B
   (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart048 : Certified chart048 :=
  inspect_sound chart048 tree048 .x initial (by decide +kernel)

private def tree075 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart075 : Certified chart075 :=
  inspect_sound chart075 tree075 .x initial (by decide +kernel)

private def tree088 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart088 : Certified chart088 :=
  inspect_sound chart088 tree088 .x initial (by decide +kernel)

private def tree108 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart108 : Certified chart108 :=
  inspect_sound chart108 tree108 .x initial (by decide +kernel)

private def tree125 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart125 : Certified chart125 :=
  inspect_sound chart125 tree125 .x initial (by decide +kernel)

private def tree130 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) (B (B L L) L)) (B (B (B L L) L) (B L L)))
   (B L L)) (B (B (B (B (B L L) (B L L)) (B (B L L) (B L L))) (B (B L L) (B L L))) (B (B L (B (B L L) L)) L))) (B (B (B
   L L) L) (B L L))) (B (B L (B (B L L) L)) L)) (B (B (B (B (B (B (B L (B L L)) L) (B L L)) (B (B (B (B L L) L) (B L
   L)) (B L L))) (B L (B L L))) (B (B L L) L)) (B (B (B (B L (B L L)) L) (B (B L L) L)) (B L L)))) L) (B (B (B (B L L)
   L) (B (B L L) L)) L)) (B (B (B (B (B (B (B L L) L) L) (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L) L) (B
   (B L L) L)) L))) L) (B (B (B (B L L) L) L) L)) (B (B (B (B (B L L) (B L L)) L) L) (B L L))) L) L) (B (B (B (B (B L
   L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart130 : Certified chart130 :=
  inspect_sound chart130 tree130 .x initial (by decide +kernel)

private def tree144 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) (B L L)) (B (B (B (B L L) (B L L)) L)
   (B L L))) (B L (B L L))) (B L L)) (B (B (B (B (B (B (B L L) L) L) L) (B L L)) (B (B L L) (B L L))) L)) (B (B L L) (B
   L L))) L) (B (B (B (B (B (B (B L L) L) (B (B L L) L)) L) (B L L)) (B (B L L) (B L L))) L)) (B (B L L) (B L L))) L)
   (B (B (B (B (B (B (B L L) L) (B (B L L) L)) L) (B L L)) (B (B L L) (B L L))) L)) (B L L)) L) (B (B (B (B (B L L) L)
   (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart144 : Certified chart144 :=
  inspect_sound chart144 tree144 .x initial (by decide +kernel)

private def tree148 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B (B (B L L) (B L L)) (B (B L L)
   L)) L)) (B (B (B (B L (B L L)) (B L L)) L) (B (B (B (B L L) L) L) L))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B
   (B (B (B (B L L) (B L (B L L))) (B L L)) L) (B L L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L
   L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart148 : Certified chart148 :=
  inspect_sound chart148 tree148 .x initial (by decide +kernel)

private def tree154 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) (B L L)) (B L L)) (B (B (B (B L
   L) L) (B L L)) (B L L))) (B L (B L L))) (B (B L L) (B L L))) L) (B (B (B (B L (B L L)) L) L) L)) (B (B L L) (B L
   L))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B L L) (B L L))) L) (B L L)) (B L L)) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart154 : Certified chart154 :=
  inspect_sound chart154 tree154 .x initial (by decide +kernel)

private def tree156 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B (B L L) (B (B L L) (B (B L L) (B L L))))) (B
   L (B L L))) (B (B (B (B L (B L (B L L))) (B L L)) (B (B L (B (B L L) (B L L))) (B L L))) (B (B L L) (B (B L L) L))))
   (B (B (B (B L (B L L)) L) (B (B L L) L)) (B (B (B (B L L) (B L L)) (B L L)) (B (B L L) L)))) (B (B L L) (B L L))) (B
   (B (B (B (B (B (B L L) L) (B (B L L) L)) L) L) (B (B L L) L)) L)) (B (B (B (B L (B L L)) L) L) (B (B (B L L) L) L)))
   L) L) (B L L)) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart156 : Certified chart156 :=
  inspect_sound chart156 tree156 .x initial (by decide +kernel)

private def tree163 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart163 : Certified chart163 :=
  inspect_sound chart163 tree163 .x initial (by decide +kernel)

private def tree175 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart175 : Certified chart175 :=
  inspect_sound chart175 tree175 .x initial (by decide +kernel)

private def tree192 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart192 : Certified chart192 :=
  inspect_sound chart192 tree192 .x initial (by decide +kernel)

private def tree203 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart203 : Certified chart203 :=
  inspect_sound chart203 tree203 .x initial (by decide +kernel)

private def tree214 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart214 : Certified chart214 :=
  inspect_sound chart214 tree214 .x initial (by decide +kernel)

private def tree222 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) (B L L)) L)
   L)) L) L) (B (B (B (B (B L L) L) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L)
   L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart222 : Certified chart222 :=
  inspect_sound chart222 tree222 .x initial (by decide +kernel)

private def tree232 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart232 : Certified chart232 :=
  inspect_sound chart232 tree232 .x initial (by decide +kernel)

private def tree242 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L (B L (B L L))) L)) (B (B (B (B L L) L) (B L L)) (B L L)))
   (B L L)) (B (B (B (B (B (B L L) L) L) L) L) L)) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart242 : Certified chart242 :=
  inspect_sound chart242 tree242 .x initial (by decide +kernel)

private def tree259 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart259 : Certified chart259 :=
  inspect_sound chart259 tree259 .x initial (by decide +kernel)

private def tree271 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart271 : Certified chart271 :=
  inspect_sound chart271 tree271 .x initial (by decide +kernel)

private def tree281 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart281 : Certified chart281 :=
  inspect_sound chart281 tree281 .x initial (by decide +kernel)

private def tree291 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart291 : Certified chart291 :=
  inspect_sound chart291 tree291 .x initial (by decide +kernel)

private def tree295 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) (B L (B L L))) (B L (B (B L L) L))) (B (B L (B L
   L)) L)) (B (B (B (B L (B L L)) (B L L)) (B (B (B L L) L) L)) (B L L))) (B L L)) (B L L)) (B (B (B (B (B (B (B L L)
   L) L) L) (B L L)) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart295 : Certified chart295 :=
  inspect_sound chart295 tree295 .x initial (by decide +kernel)

private def tree301 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B (B L (B L L)) (B L L))) L) (B L L)) (B (B
   (B (B (B L L) L) (B (B L L) L)) L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart301 : Certified chart301 :=
  inspect_sound chart301 tree301 .x initial (by decide +kernel)

private def tree305 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B L L)) (B (B L L) L)) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart305 : Certified chart305 :=
  inspect_sound chart305 tree305 .x initial (by decide +kernel)

private def tree313 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart313 : Certified chart313 :=
  inspect_sound chart313 tree313 .x initial (by decide +kernel)

private def tree322 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart322 : Certified chart322 :=
  inspect_sound chart322 tree322 .x initial (by decide +kernel)

private def tree342 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart342 : Certified chart342 :=
  inspect_sound chart342 tree342 .x initial (by decide +kernel)

private def tree351 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart351 : Certified chart351 :=
  inspect_sound chart351 tree351 .x initial (by decide +kernel)

private def tree359 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L L)) L) (B L L)) L) L) (B (B L L) L)) L) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart359 : Certified chart359 :=
  inspect_sound chart359 tree359 .x initial (by decide +kernel)

private def tree366 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart366 : Certified chart366 :=
  inspect_sound chart366 tree366 .x initial (by decide +kernel)

end Conjectures.CubePath
