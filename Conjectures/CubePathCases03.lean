import Conjectures.CubePathTrace

import Conjectures.CubePathCharts

namespace Conjectures.CubePath

private abbrev L := Trace.leaf
private abbrev A := Trace.analytic
private abbrev B := Trace.split

private def tree007 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart007 : Certified chart007 :=
  inspect_sound chart007 tree007 .x initial (by decide +kernel)

private def tree013 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B L (B L L)))) (B L (B L (B (B L L) L)))) (B (B (B (B
   L L) L) L) (B (B (B (B L L) L) L) L))) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B (B (B L L) L) L) L)) (B L L)) (B
   (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart013 : Certified chart013 :=
  inspect_sound chart013 tree013 .x initial (by decide +kernel)

private def tree026 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart026 : Certified chart026 :=
  inspect_sound chart026 tree026 .x initial (by decide +kernel)

private def tree028 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart028 : Certified chart028 :=
  inspect_sound chart028 tree028 .x initial (by decide +kernel)

private def tree038 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart038 : Certified chart038 :=
  inspect_sound chart038 tree038 .x initial (by decide +kernel)

private def tree062 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart062 : Certified chart062 :=
  inspect_sound chart062 tree062 .x initial (by decide +kernel)

private def tree063 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L)
   L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart063 : Certified chart063 :=
  inspect_sound chart063 tree063 .x initial (by decide +kernel)

private def tree073 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) (B (B (B L (B (B L L) L)) (B L (B L
   L))) (B L L))) (B L (B (B (B L L) L) L))) (B L L)) (B (B (B (B (B (B (B (B (B L L) (B L L)) L) (B (B (B L (B L L))
   (B L L)) L)) (B (B (B L L) L) (B (B (B L L) L) L))) (B L L)) (B (B (B (B (B (B (B (B L L) L) (B (B L L) L)) (B L L))
   L) (B (B (B (B L L) L) (B L L)) L)) (B (B (B (B L L) L) L) (B (B L L) L))) L)) (B (B (B (B L (B (B L L) L)) (B L L))
   (B L L)) (B (B (B (B L L) L) (B L L)) L))) (B L (B L L)))) (B (B (B (B L L) L) L) (B (B (B (B L L) L) (B L L)) (B L
   L)))) (B (B (B L L) L) (B L L))) (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) (B L L)) (B L L)) L) (B (B L L) L))
   (B (B (B L L) L) L)) (B L L)) (B (B L L) L)) (B (B (B L L) L) L)) (B L L))) (B (B (B (B L L) L) L) L)) (B (B (B (B L
   L) L) L) (B L L))) (B (B L L) L)) (B L L)) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) L) L)
   L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart073 : Certified chart073 :=
  inspect_sound chart073 tree073 .x initial (by decide +kernel)

private def tree080 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart080 : Certified chart080 :=
  inspect_sound chart080 tree080 .x initial (by decide +kernel)

private def tree089 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart089 : Certified chart089 :=
  inspect_sound chart089 tree089 .x initial (by decide +kernel)

private def tree094 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) (B L L)) (B L L)) (B (B L L) L))
   (B L L)) (B (B L L) L)) L) (B L L)) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B L L) L) L) L)) L) L) (B (B (B (B (B
   L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart094 : Certified chart094 :=
  inspect_sound chart094 tree094 .x initial (by decide +kernel)

private def tree099 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart099 : Certified chart099 :=
  inspect_sound chart099 tree099 .x initial (by decide +kernel)

private def tree117 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart117 : Certified chart117 :=
  inspect_sound chart117 tree117 .x initial (by decide +kernel)

private def tree129 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart129 : Certified chart129 :=
  inspect_sound chart129 tree129 .x initial (by decide +kernel)

private def tree134 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L (B L L)) L))) L) (B (B (B (B (B L L) L) L) (B (B L L)
   L)) L)) (B (B (B (B L (B (B (B L L) L) L)) (B L (B L L))) L) (B (B (B (B L L) L) (B L L)) L))) L) L) (B (B (B (B (B
   L L) (B L L)) (B L L)) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B
   (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart134 : Certified chart134 :=
  inspect_sound chart134 tree134 .x initial (by decide +kernel)

private def tree150 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L (B L L)) (B L (B L L))) L)) (B L (B (B (B L (B L L)) L)
   L))) L) (B (B (B (B L (B L (B L L))) (B L L)) (B (B L (B (B L L) (B L L))) L)) (B L (B L L)))) (B (B (B (B L (B L
   L)) L) L) (B (B (B (B L (B (B L L) L)) L) L) (B (B L L) (B L L))))) L) (B (B (B (B L L) L) (B (B L L) L)) L)) (B (B
   (B (B (B L L) (B L (B (B L L) L))) L) L) (B L L))) L) L) (B (B (B (B (B L L) L) L) L) L)) L) L) (B (B (B (B (B L L)
   L) L) L) L)) L) L) (B (B (B (B (B L L) L) L) L) L))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart150 : Certified chart150 :=
  inspect_sound chart150 tree150 .x initial (by decide +kernel)

private def tree158 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B (B L L) L) L)) L) L) (B (B (B (B L (B (B L L) L)) L) (B (B L
   L) L)) (B (B L (B (B L L) L)) L))) (B L (B L L))) L) (B (B (B (B L L) L) L) (B (B (B L L) L) L))) (B L L)) L) L) L)
   L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart158 : Certified chart158 :=
  inspect_sound chart158 tree158 .x initial (by decide +kernel)

private def tree169 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart169 : Certified chart169 :=
  inspect_sound chart169 tree169 .x initial (by decide +kernel)

private def tree186 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart186 : Certified chart186 :=
  inspect_sound chart186 tree186 .x initial (by decide +kernel)

private def tree196 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart196 : Certified chart196 :=
  inspect_sound chart196 tree196 .x initial (by decide +kernel)

private def tree207 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart207 : Certified chart207 :=
  inspect_sound chart207 tree207 .x initial (by decide +kernel)

private def tree225 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart225 : Certified chart225 :=
  inspect_sound chart225 tree225 .x initial (by decide +kernel)

private def tree235 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart235 : Certified chart235 :=
  inspect_sound chart235 tree235 .x initial (by decide +kernel)

private def tree248 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B (B L (B L L)) L)) (B (B L L) (B L (B L L)))) L) (B (B
   (B (B L L) (B L L)) L) (B L (B L L)))) (B L L)) (B L L)) (B (B (B (B L L) L) L) L)) (B L L)) L) (B L L)) L) L) L) L)
   L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart248 : Certified chart248 :=
  inspect_sound chart248 tree248 .x initial (by decide +kernel)

private def tree252 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L L) L))) L) L) (B (B (B (B L L) (B L L)) L) L)) (B L
   L)) L) (B (B (B (B L L) L) L) L)) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart252 : Certified chart252 :=
  inspect_sound chart252 tree252 .x initial (by decide +kernel)

private def tree254 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B (B L L) L))) (B L (B L L))) (B (B (B (B L L) L) L) L)) (B
   (B (B (B L L) L) L) L)) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart254 : Certified chart254 :=
  inspect_sound chart254 tree254 .x initial (by decide +kernel)

private def tree263 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart263 : Certified chart263 :=
  inspect_sound chart263 tree263 .x initial (by decide +kernel)

private def tree274 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart274 : Certified chart274 :=
  inspect_sound chart274 tree274 .x initial (by decide +kernel)

private def tree284 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart284 : Certified chart284 :=
  inspect_sound chart284 tree284 .x initial (by decide +kernel)

private def tree290 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L L) L) L) L) L) (B L L)) L) L) L) L) L) L) L) L) L) L) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart290 : Certified chart290 :=
  inspect_sound chart290 tree290 .x initial (by decide +kernel)

private def tree299 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart299 : Certified chart299 :=
  inspect_sound chart299 tree299 .x initial (by decide +kernel)

private def tree316 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart316 : Certified chart316 :=
  inspect_sound chart316 tree316 .x initial (by decide +kernel)

private def tree330 : Trace :=
  (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B (B L (B L (B L (B L L)))) (B L (B L (B (B L (B L L)) L)))) (B (B
   (B (B L (B L (B L L))) L) L) (B L (B (B (B L L) L) (B L L))))) (B (B (B (B L L) L) (B (B L L) L)) (B L (B (B L L)
   L)))) (B L (B (B (B L L) L) (B (B L L) L)))) (B (B (B (B L (B L L)) L) L) (B L L))) (B (B L (B (B L L) L)) L)) (B L
   (B (B (B L L) L) L))) L) L) (B L L)) L) L) (B L L)) L) L) (B L L)) L) L)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart330 : Certified chart330 :=
  inspect_sound chart330 tree330 .x initial (by decide +kernel)

private def tree336 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart336 : Certified chart336 :=
  inspect_sound chart336 tree336 .x initial (by decide +kernel)

private def tree345 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart345 : Certified chart345 :=
  inspect_sound chart345 tree345 .x initial (by decide +kernel)

private def tree361 : Trace :=
  L

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certifiedChart361 : Certified chart361 :=
  inspect_sound chart361 tree361 .x initial (by decide +kernel)

end Conjectures.CubePath
