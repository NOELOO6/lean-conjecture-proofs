module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus35259801600To35763118080Boundaries
import ConfirmedCensus35259801600To35763118080Bounds5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus35259801600To35763118080
theorem c352 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300352000=1518957367 :=
  positive_midpoint (a:=35296665600) (b:=35300352000) (c:=35304038400) (lo:=1518805718) (mid:=1518957367) (hi:=1519109210) (u:=151649) (v:=151843) b320_352 b352_384 (c320 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c336 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298508800=1518881425 :=
  positive_midpoint (a:=35296665600) (b:=35298508800) (c:=35300352000) (lo:=1518805718) (mid:=1518881425) (hi:=1518957367) (u:=75707) (v:=75942) b320_336 b336_352 (c320 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c328 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297648640=1518846034 :=
  positive_midpoint (a:=35296665600) (b:=35297648640) (c:=35298508800) (lo:=1518805718) (mid:=1518846034) (hi:=1518881425) (u:=40316) (v:=35391) b320_328 b328_336 (c320 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c324 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297157120=1518825978 :=
  positive_midpoint (a:=35296665600) (b:=35297157120) (c:=35297648640) (lo:=1518805718) (mid:=1518825978) (hi:=1518846034) (u:=20260) (v:=20056) b320_324 b324_328 (c320 h0 h1) (c328 h0 h1) (by decide) (by decide)
theorem c322 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296911360=1518815935 :=
  positive_midpoint (a:=35296665600) (b:=35296911360) (c:=35297157120) (lo:=1518805718) (mid:=1518815935) (hi:=1518825978) (u:=10217) (v:=10043) b320_322 b322_324 (c320 h0 h1) (c324 h0 h1) (by decide) (by decide)
theorem c321 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35296788480=1518810834 :=
  positive_midpoint (a:=35296665600) (b:=35296788480) (c:=35296911360) (lo:=1518805718) (mid:=1518810834) (hi:=1518815935) (u:=5116) (v:=5101) delta320 delta321 (c320 h0 h1) (c322 h0 h1) (by decide) (by decide)
theorem c323 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297034240=1518820976 :=
  positive_midpoint (a:=35296911360) (b:=35297034240) (c:=35297157120) (lo:=1518815935) (mid:=1518820976) (hi:=1518825978) (u:=5041) (v:=5002) delta322 delta323 (c322 h0 h1) (c324 h0 h1) (by decide) (by decide)
theorem c326 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297402880=1518835905 :=
  positive_midpoint (a:=35297157120) (b:=35297402880) (c:=35297648640) (lo:=1518825978) (mid:=1518835905) (hi:=1518846034) (u:=9927) (v:=10129) b324_326 b326_328 (c324 h0 h1) (c328 h0 h1) (by decide) (by decide)
theorem c325 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297280000=1518830988 :=
  positive_midpoint (a:=35297157120) (b:=35297280000) (c:=35297402880) (lo:=1518825978) (mid:=1518830988) (hi:=1518835905) (u:=5010) (v:=4917) delta324 delta325 (c324 h0 h1) (c326 h0 h1) (by decide) (by decide)
theorem c327 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297525760=1518840984 :=
  positive_midpoint (a:=35297402880) (b:=35297525760) (c:=35297648640) (lo:=1518835905) (mid:=1518840984) (hi:=1518846034) (u:=5079) (v:=5050) delta326 delta327 (c326 h0 h1) (c328 h0 h1) (by decide) (by decide)
theorem c332 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298017280=1518861107 :=
  positive_midpoint (a:=35297648640) (b:=35298017280) (c:=35298508800) (lo:=1518846034) (mid:=1518861107) (hi:=1518881425) (u:=15073) (v:=20318) b328_332 b332_336 (c328 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c330 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297894400=1518856184 :=
  positive_midpoint (a:=35297648640) (b:=35297894400) (c:=35298017280) (lo:=1518846034) (mid:=1518856184) (hi:=1518861107) (u:=10150) (v:=4923) b328_330 b330_332 (c328 h0 h1) (c332 h0 h1) (by decide) (by decide)
theorem c329 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297771520=1518851142 :=
  positive_midpoint (a:=35297648640) (b:=35297771520) (c:=35297894400) (lo:=1518846034) (mid:=1518851142) (hi:=1518856184) (u:=5108) (v:=5042) delta328 delta329 (c328 h0 h1) (c330 h0 h1) (by decide) (by decide)
theorem c331 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35297896599=1518856276 :=
  positive_midpoint (a:=35297894400) (b:=35297896599) (c:=35298017280) (lo:=1518856184) (mid:=1518856276) (hi:=1518861107) (u:=92) (v:=4831) delta330 delta331 (c330 h0 h1) (c332 h0 h1) (by decide) (by decide)
theorem c334 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298263040=1518871307 :=
  positive_midpoint (a:=35298017280) (b:=35298263040) (c:=35298508800) (lo:=1518861107) (mid:=1518871307) (hi:=1518881425) (u:=10200) (v:=10118) b332_334 b334_336 (c332 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c333 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298140160=1518866247 :=
  positive_midpoint (a:=35298017280) (b:=35298140160) (c:=35298263040) (lo:=1518861107) (mid:=1518866247) (hi:=1518871307) (u:=5140) (v:=5060) delta332 delta333 (c332 h0 h1) (c334 h0 h1) (by decide) (by decide)
theorem c335 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298385920=1518876386 :=
  positive_midpoint (a:=35298263040) (b:=35298385920) (c:=35298508800) (lo:=1518871307) (mid:=1518876386) (hi:=1518881425) (u:=5079) (v:=5039) delta334 delta335 (c334 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c344 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299491840=1518921843 :=
  positive_midpoint (a:=35298508800) (b:=35299491840) (c:=35300352000) (lo:=1518881425) (mid:=1518921843) (hi:=1518957367) (u:=40418) (v:=35524) b336_344 b344_352 (c336 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c340 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299000320=1518901754 :=
  positive_midpoint (a:=35298508800) (b:=35299000320) (c:=35299491840) (lo:=1518881425) (mid:=1518901754) (hi:=1518921843) (u:=20329) (v:=20089) b336_340 b340_344 (c336 h0 h1) (c344 h0 h1) (by decide) (by decide)
theorem c338 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298754560=1518891658 :=
  positive_midpoint (a:=35298508800) (b:=35298754560) (c:=35299000320) (lo:=1518881425) (mid:=1518891658) (hi:=1518901754) (u:=10233) (v:=10096) b336_338 b338_340 (c336 h0 h1) (c340 h0 h1) (by decide) (by decide)
theorem c337 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298631680=1518886542 :=
  positive_midpoint (a:=35298508800) (b:=35298631680) (c:=35298754560) (lo:=1518881425) (mid:=1518886542) (hi:=1518891658) (u:=5117) (v:=5116) delta336 delta337 (c336 h0 h1) (c338 h0 h1) (by decide) (by decide)
theorem c339 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35298877440=1518896706 :=
  positive_midpoint (a:=35298754560) (b:=35298877440) (c:=35299000320) (lo:=1518891658) (mid:=1518896706) (hi:=1518901754) (u:=5048) (v:=5048) delta338 delta339 (c338 h0 h1) (c340 h0 h1) (by decide) (by decide)
theorem c342 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299246080=1518911815 :=
  positive_midpoint (a:=35299000320) (b:=35299246080) (c:=35299491840) (lo:=1518901754) (mid:=1518911815) (hi:=1518921843) (u:=10061) (v:=10028) b340_342 b342_344 (c340 h0 h1) (c344 h0 h1) (by decide) (by decide)
theorem c341 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299123200=1518906776 :=
  positive_midpoint (a:=35299000320) (b:=35299123200) (c:=35299246080) (lo:=1518901754) (mid:=1518906776) (hi:=1518911815) (u:=5022) (v:=5039) delta340 delta341 (c340 h0 h1) (c342 h0 h1) (by decide) (by decide)
theorem c343 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299368960=1518916905 :=
  positive_midpoint (a:=35299246080) (b:=35299368960) (c:=35299491840) (lo:=1518911815) (mid:=1518916905) (hi:=1518921843) (u:=5090) (v:=4938) delta342 delta343 (c342 h0 h1) (c344 h0 h1) (by decide) (by decide)
theorem c348 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299860480=1518937135 :=
  positive_midpoint (a:=35299491840) (b:=35299860480) (c:=35300352000) (lo:=1518921843) (mid:=1518937135) (hi:=1518957367) (u:=15292) (v:=20232) b344_348 b348_352 (c344 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c346 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299641003=1518928016 :=
  positive_midpoint (a:=35299491840) (b:=35299641003) (c:=35299860480) (lo:=1518921843) (mid:=1518928016) (hi:=1518937135) (u:=6173) (v:=9119) b344_346 b346_348 (c344 h0 h1) (c348 h0 h1) (by decide) (by decide)
theorem c345 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299614720=1518926963 :=
  positive_midpoint (a:=35299491840) (b:=35299614720) (c:=35299641003) (lo:=1518921843) (mid:=1518926963) (hi:=1518928016) (u:=5120) (v:=1053) delta344 delta345 (c344 h0 h1) (c346 h0 h1) (by decide) (by decide)
theorem c347 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299737600=1518932065 :=
  positive_midpoint (a:=35299641003) (b:=35299737600) (c:=35299860480) (lo:=1518928016) (mid:=1518932065) (hi:=1518937135) (u:=4049) (v:=5070) delta346 delta347 (c346 h0 h1) (c348 h0 h1) (by decide) (by decide)
theorem c350 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300106240=1518947349 :=
  positive_midpoint (a:=35299860480) (b:=35300106240) (c:=35300352000) (lo:=1518937135) (mid:=1518947349) (hi:=1518957367) (u:=10214) (v:=10018) b348_350 b350_352 (c348 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c349 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35299983360=1518942275 :=
  positive_midpoint (a:=35299860480) (b:=35299983360) (c:=35300106240) (lo:=1518937135) (mid:=1518942275) (hi:=1518947349) (u:=5140) (v:=5074) delta348 delta349 (c348 h0 h1) (c350 h0 h1) (by decide) (by decide)
theorem c351 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300229120=1518952302 :=
  positive_midpoint (a:=35300106240) (b:=35300229120) (c:=35300352000) (lo:=1518947349) (mid:=1518952302) (hi:=1518957367) (u:=4953) (v:=5065) delta350 delta351 (c350 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c368 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302195200=1519033261 :=
  positive_midpoint (a:=35300352000) (b:=35302195200) (c:=35304038400) (lo:=1518957367) (mid:=1519033261) (hi:=1519109210) (u:=75894) (v:=75949) b352_368 b368_384 (c352 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c360 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301212160=1518992877 :=
  positive_midpoint (a:=35300352000) (b:=35301212160) (c:=35302195200) (lo:=1518957367) (mid:=1518992877) (hi:=1519033261) (u:=35510) (v:=40384) b352_360 b360_368 (c352 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c356 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300843520=1518977691 :=
  positive_midpoint (a:=35300352000) (b:=35300843520) (c:=35301212160) (lo:=1518957367) (mid:=1518977691) (hi:=1518992877) (u:=20324) (v:=15186) b352_356 b356_360 (c352 h0 h1) (c360 h0 h1) (by decide) (by decide)
theorem c354 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300597760=1518967607 :=
  positive_midpoint (a:=35300352000) (b:=35300597760) (c:=35300843520) (lo:=1518957367) (mid:=1518967607) (hi:=1518977691) (u:=10240) (v:=10084) b352_354 b354_356 (c352 h0 h1) (c356 h0 h1) (by decide) (by decide)
theorem c353 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300474880=1518962490 :=
  positive_midpoint (a:=35300352000) (b:=35300474880) (c:=35300597760) (lo:=1518957367) (mid:=1518962490) (hi:=1518967607) (u:=5123) (v:=5117) delta352 delta353 (c352 h0 h1) (c354 h0 h1) (by decide) (by decide)
theorem c355 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300720640=1518972588 :=
  positive_midpoint (a:=35300597760) (b:=35300720640) (c:=35300843520) (lo:=1518967607) (mid:=1518972588) (hi:=1518977691) (u:=4981) (v:=5103) delta354 delta355 (c354 h0 h1) (c356 h0 h1) (by decide) (by decide)
theorem c358 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301089280=1518987840 :=
  positive_midpoint (a:=35300843520) (b:=35301089280) (c:=35301212160) (lo:=1518977691) (mid:=1518987840) (hi:=1518992877) (u:=10149) (v:=5037) b356_358 b358_360 (c356 h0 h1) (c360 h0 h1) (by decide) (by decide)
theorem c357 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35300966400=1518982717 :=
  positive_midpoint (a:=35300843520) (b:=35300966400) (c:=35301089280) (lo:=1518977691) (mid:=1518982717) (hi:=1518987840) (u:=5026) (v:=5123) delta356 delta357 (c356 h0 h1) (c358 h0 h1) (by decide) (by decide)
theorem c359 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301136344=1518989761 :=
  positive_midpoint (a:=35301089280) (b:=35301136344) (c:=35301212160) (lo:=1518987840) (mid:=1518989761) (hi:=1518992877) (u:=1921) (v:=3116) delta358 delta359 (c358 h0 h1) (c360 h0 h1) (by decide) (by decide)
theorem c364 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301703680=1519013119 :=
  positive_midpoint (a:=35301212160) (b:=35301703680) (c:=35302195200) (lo:=1518992877) (mid:=1519013119) (hi:=1519033261) (u:=20242) (v:=20142) b360_364 b364_368 (c360 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c362 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301457920=1519003045 :=
  positive_midpoint (a:=35301212160) (b:=35301457920) (c:=35301703680) (lo:=1518992877) (mid:=1519003045) (hi:=1519013119) (u:=10168) (v:=10074) b360_362 b362_364 (c360 h0 h1) (c364 h0 h1) (by decide) (by decide)
theorem c361 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301335040=1518997930 :=
  positive_midpoint (a:=35301212160) (b:=35301335040) (c:=35301457920) (lo:=1518992877) (mid:=1518997930) (hi:=1519003045) (u:=5053) (v:=5115) delta360 delta361 (c360 h0 h1) (c362 h0 h1) (by decide) (by decide)
theorem c363 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301580800=1519008022 :=
  positive_midpoint (a:=35301457920) (b:=35301580800) (c:=35301703680) (lo:=1519003045) (mid:=1519008022) (hi:=1519013119) (u:=4977) (v:=5097) delta362 delta363 (c362 h0 h1) (c364 h0 h1) (by decide) (by decide)
theorem c366 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301949440=1519023178 :=
  positive_midpoint (a:=35301703680) (b:=35301949440) (c:=35302195200) (lo:=1519013119) (mid:=1519023178) (hi:=1519033261) (u:=10059) (v:=10083) b364_366 b366_368 (c364 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c365 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35301826560=1519018104 :=
  positive_midpoint (a:=35301703680) (b:=35301826560) (c:=35301949440) (lo:=1519013119) (mid:=1519018104) (hi:=1519023178) (u:=4985) (v:=5074) delta364 delta365 (c364 h0 h1) (c366 h0 h1) (by decide) (by decide)
theorem c367 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302072320=1519028207 :=
  positive_midpoint (a:=35301949440) (b:=35302072320) (c:=35302195200) (lo:=1519023178) (mid:=1519028207) (hi:=1519033261) (u:=5029) (v:=5054) delta366 delta367 (c366 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c376 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303055360=1519068833 :=
  positive_midpoint (a:=35302195200) (b:=35303055360) (c:=35304038400) (lo:=1519033261) (mid:=1519068833) (hi:=1519109210) (u:=35572) (v:=40377) b368_376 b376_384 (c368 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c372 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302563840=1519048586 :=
  positive_midpoint (a:=35302195200) (b:=35302563840) (c:=35303055360) (lo:=1519033261) (mid:=1519048586) (hi:=1519068833) (u:=15325) (v:=20247) b368_372 b372_376 (c368 h0 h1) (c376 h0 h1) (by decide) (by decide)
theorem c370 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302382558=1519041032 :=
  positive_midpoint (a:=35302195200) (b:=35302382558) (c:=35302563840) (lo:=1519033261) (mid:=1519041032) (hi:=1519048586) (u:=7771) (v:=7554) b368_370 b370_372 (c368 h0 h1) (c372 h0 h1) (by decide) (by decide)
theorem c369 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302318080=1519038316 :=
  positive_midpoint (a:=35302195200) (b:=35302318080) (c:=35302382558) (lo:=1519033261) (mid:=1519038316) (hi:=1519041032) (u:=5055) (v:=2716) delta368 delta369 (c368 h0 h1) (c370 h0 h1) (by decide) (by decide)
theorem c371 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302440960=1519043485 :=
  positive_midpoint (a:=35302382558) (b:=35302440960) (c:=35302563840) (lo:=1519041032) (mid:=1519043485) (hi:=1519048586) (u:=2453) (v:=5101) delta370 delta371 (c370 h0 h1) (c372 h0 h1) (by decide) (by decide)
theorem c374 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302809600=1519058669 :=
  positive_midpoint (a:=35302563840) (b:=35302809600) (c:=35303055360) (lo:=1519048586) (mid:=1519058669) (hi:=1519068833) (u:=10083) (v:=10164) b372_374 b374_376 (c372 h0 h1) (c376 h0 h1) (by decide) (by decide)
theorem c373 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302686720=1519053676 :=
  positive_midpoint (a:=35302563840) (b:=35302686720) (c:=35302809600) (lo:=1519048586) (mid:=1519053676) (hi:=1519058669) (u:=5090) (v:=4993) delta372 delta373 (c372 h0 h1) (c374 h0 h1) (by decide) (by decide)
theorem c375 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35302932480=1519063721 :=
  positive_midpoint (a:=35302809600) (b:=35302932480) (c:=35303055360) (lo:=1519058669) (mid:=1519063721) (hi:=1519068833) (u:=5052) (v:=5112) delta374 delta375 (c374 h0 h1) (c376 h0 h1) (by decide) (by decide)
theorem c380 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303546880=1519089095 :=
  positive_midpoint (a:=35303055360) (b:=35303546880) (c:=35304038400) (lo:=1519068833) (mid:=1519089095) (hi:=1519109210) (u:=20262) (v:=20115) b376_380 b380_384 (c376 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c378 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303301120=1519078959 :=
  positive_midpoint (a:=35303055360) (b:=35303301120) (c:=35303546880) (lo:=1519068833) (mid:=1519078959) (hi:=1519089095) (u:=10126) (v:=10136) b376_378 b378_380 (c376 h0 h1) (c380 h0 h1) (by decide) (by decide)
theorem c377 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303178240=1519073904 :=
  positive_midpoint (a:=35303055360) (b:=35303178240) (c:=35303301120) (lo:=1519068833) (mid:=1519073904) (hi:=1519078959) (u:=5071) (v:=5055) delta376 delta377 (c376 h0 h1) (c378 h0 h1) (by decide) (by decide)
theorem c379 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303424000=1519084048 :=
  positive_midpoint (a:=35303301120) (b:=35303424000) (c:=35303546880) (lo:=1519078959) (mid:=1519084048) (hi:=1519089095) (u:=5089) (v:=5047) delta378 delta379 (c378 h0 h1) (c380 h0 h1) (by decide) (by decide)
theorem c382 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303792640=1519099217 :=
  positive_midpoint (a:=35303546880) (b:=35303792640) (c:=35304038400) (lo:=1519089095) (mid:=1519099217) (hi:=1519109210) (u:=10122) (v:=9993) b380_382 b382_384 (c380 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c381 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303669760=1519094158 :=
  positive_midpoint (a:=35303546880) (b:=35303669760) (c:=35303792640) (lo:=1519089095) (mid:=1519094158) (hi:=1519099217) (u:=5063) (v:=5059) delta380 delta381 (c380 h0 h1) (c382 h0 h1) (by decide) (by decide)
theorem c383 (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : Nat.count Nat.Prime 35303915520=1519104249 :=
  positive_midpoint (a:=35303792640) (b:=35303915520) (c:=35304038400) (lo:=1519099217) (mid:=1519104249) (hi:=1519109210) (u:=5032) (v:=4961) delta382 delta383 (c382 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem rank283303FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35297896598:ℕ).primeCounting=1518856276 := c331 h0 h1
theorem rank283289FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35299641002:ℕ).primeCounting=1518928016 := c346 h0 h1
theorem rank283277FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35301136343:ℕ).primeCounting=1518989761 := c359 h0 h1
theorem rank283267FromCounts (h0 : Nat.count Nat.Prime 35259801600=1517288072) (h1 : Nat.count Nat.Prime 35763118080=1538009255) : (35302382557:ℕ).primeCounting=1519041032 := c370 h0 h1
end ConfirmedCensus35259801600To35763118080
