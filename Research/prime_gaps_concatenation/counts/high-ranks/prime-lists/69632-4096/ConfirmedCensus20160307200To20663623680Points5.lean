module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c352 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194467840=890403808 :=
  positive_midpoint (a:=20191047694) (b:=20194467840) (c:=20197416960) (lo:=890259136) (mid:=890403808) (hi:=890527998) (u:=144672) (v:=124190) b320_352 b352_384 (c320 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c336 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192870400=890336275 :=
  positive_midpoint (a:=20191047694) (b:=20192870400) (c:=20194467840) (lo:=890259136) (mid:=890336275) (hi:=890403808) (u:=77139) (v:=67533) b320_336 b336_352 (c320 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c328 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192010240=890299749 :=
  positive_midpoint (a:=20191047694) (b:=20192010240) (c:=20192870400) (lo:=890259136) (mid:=890299749) (hi:=890336275) (u:=40613) (v:=36526) b320_328 b328_336 (c320 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c324 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191518720=890279039 :=
  positive_midpoint (a:=20191047694) (b:=20191518720) (c:=20192010240) (lo:=890259136) (mid:=890279039) (hi:=890299749) (u:=19903) (v:=20710) b320_324 b324_328 (c320 h0 h1) (c328 h0 h1) (by decide) (by decide)
theorem c322 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191272960=890268635 :=
  positive_midpoint (a:=20191047694) (b:=20191272960) (c:=20191518720) (lo:=890259136) (mid:=890268635) (hi:=890279039) (u:=9499) (v:=10404) b320_322 b322_324 (c320 h0 h1) (c324 h0 h1) (by decide) (by decide)
theorem c321 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191150080=890263465 :=
  positive_midpoint (a:=20191047694) (b:=20191150080) (c:=20191272960) (lo:=890259136) (mid:=890263465) (hi:=890268635) (u:=4329) (v:=5170) delta320 delta321 (c320 h0 h1) (c322 h0 h1) (by decide) (by decide)
theorem c323 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191395840=890273854 :=
  positive_midpoint (a:=20191272960) (b:=20191395840) (c:=20191518720) (lo:=890268635) (mid:=890273854) (hi:=890279039) (u:=5219) (v:=5185) delta322 delta323 (c322 h0 h1) (c324 h0 h1) (by decide) (by decide)
theorem c326 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191764480=890289304 :=
  positive_midpoint (a:=20191518720) (b:=20191764480) (c:=20192010240) (lo:=890279039) (mid:=890289304) (hi:=890299749) (u:=10265) (v:=10445) b324_326 b326_328 (c324 h0 h1) (c328 h0 h1) (by decide) (by decide)
theorem c325 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191641600=890284223 :=
  positive_midpoint (a:=20191518720) (b:=20191641600) (c:=20191764480) (lo:=890279039) (mid:=890284223) (hi:=890289304) (u:=5184) (v:=5081) delta324 delta325 (c324 h0 h1) (c326 h0 h1) (by decide) (by decide)
theorem c327 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20191887360=890294540 :=
  positive_midpoint (a:=20191764480) (b:=20191887360) (c:=20192010240) (lo:=890289304) (mid:=890294540) (hi:=890299749) (u:=5236) (v:=5209) delta326 delta327 (c326 h0 h1) (c328 h0 h1) (by decide) (by decide)
theorem c332 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192378880=890315326 :=
  positive_midpoint (a:=20192010240) (b:=20192378880) (c:=20192870400) (lo:=890299749) (mid:=890315326) (hi:=890336275) (u:=15577) (v:=20949) b328_332 b332_336 (c328 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c330 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192189258=890307299 :=
  positive_midpoint (a:=20192010240) (b:=20192189258) (c:=20192378880) (lo:=890299749) (mid:=890307299) (hi:=890315326) (u:=7550) (v:=8027) b328_330 b330_332 (c328 h0 h1) (c332 h0 h1) (by decide) (by decide)
theorem c329 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192133120=890304927 :=
  positive_midpoint (a:=20192010240) (b:=20192133120) (c:=20192189258) (lo:=890299749) (mid:=890304927) (hi:=890307299) (u:=5178) (v:=2372) delta328 delta329 (c328 h0 h1) (c330 h0 h1) (by decide) (by decide)
theorem c331 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192256000=890310170 :=
  positive_midpoint (a:=20192189258) (b:=20192256000) (c:=20192378880) (lo:=890307299) (mid:=890310170) (hi:=890315326) (u:=2871) (v:=5156) delta330 delta331 (c330 h0 h1) (c332 h0 h1) (by decide) (by decide)
theorem c334 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192624640=890325865 :=
  positive_midpoint (a:=20192378880) (b:=20192624640) (c:=20192870400) (lo:=890315326) (mid:=890325865) (hi:=890336275) (u:=10539) (v:=10410) b332_334 b334_336 (c332 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c333 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192501760=890320542 :=
  positive_midpoint (a:=20192378880) (b:=20192501760) (c:=20192624640) (lo:=890315326) (mid:=890320542) (hi:=890325865) (u:=5216) (v:=5323) delta332 delta333 (c332 h0 h1) (c334 h0 h1) (by decide) (by decide)
theorem c335 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192747520=890331044 :=
  positive_midpoint (a:=20192624640) (b:=20192747520) (c:=20192870400) (lo:=890325865) (mid:=890331044) (hi:=890336275) (u:=5179) (v:=5231) delta334 delta335 (c334 h0 h1) (c336 h0 h1) (by decide) (by decide)
theorem c344 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193607680=890367362 :=
  positive_midpoint (a:=20192870400) (b:=20193607680) (c:=20194467840) (lo:=890336275) (mid:=890367362) (hi:=890403808) (u:=31087) (v:=36446) b336_344 b344_352 (c336 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c340 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193239040=890351870 :=
  positive_midpoint (a:=20192870400) (b:=20193239040) (c:=20193607680) (lo:=890336275) (mid:=890351870) (hi:=890367362) (u:=15595) (v:=15492) b336_340 b340_344 (c336 h0 h1) (c344 h0 h1) (by decide) (by decide)
theorem c338 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193004740=890341986 :=
  positive_midpoint (a:=20192870400) (b:=20193004740) (c:=20193239040) (lo:=890336275) (mid:=890341986) (hi:=890351870) (u:=5711) (v:=9884) b336_338 b338_340 (c336 h0 h1) (c340 h0 h1) (by decide) (by decide)
theorem c337 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20192993280=890341505 :=
  positive_midpoint (a:=20192870400) (b:=20192993280) (c:=20193004740) (lo:=890336275) (mid:=890341505) (hi:=890341986) (u:=5230) (v:=481) delta336 delta337 (c336 h0 h1) (c338 h0 h1) (by decide) (by decide)
theorem c339 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193116160=890346720 :=
  positive_midpoint (a:=20193004740) (b:=20193116160) (c:=20193239040) (lo:=890341986) (mid:=890346720) (hi:=890351870) (u:=4734) (v:=5150) delta338 delta339 (c338 h0 h1) (c340 h0 h1) (by decide) (by decide)
theorem c342 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193412505=890359188 :=
  positive_midpoint (a:=20193239040) (b:=20193412505) (c:=20193607680) (lo:=890351870) (mid:=890359188) (hi:=890367362) (u:=7318) (v:=8174) b340_342 b342_344 (c340 h0 h1) (c344 h0 h1) (by decide) (by decide)
theorem c341 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193361920=890357101 :=
  positive_midpoint (a:=20193239040) (b:=20193361920) (c:=20193412505) (lo:=890351870) (mid:=890357101) (hi:=890359188) (u:=5231) (v:=2087) delta340 delta341 (c340 h0 h1) (c342 h0 h1) (by decide) (by decide)
theorem c343 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193484800=890362247 :=
  positive_midpoint (a:=20193412505) (b:=20193484800) (c:=20193607680) (lo:=890359188) (mid:=890362247) (hi:=890367362) (u:=3059) (v:=5115) delta342 delta343 (c342 h0 h1) (c344 h0 h1) (by decide) (by decide)
theorem c348 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193976320=890383011 :=
  positive_midpoint (a:=20193607680) (b:=20193976320) (c:=20194467840) (lo:=890367362) (mid:=890383011) (hi:=890403808) (u:=15649) (v:=20797) b344_348 b348_352 (c344 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c346 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193853440=890377830 :=
  positive_midpoint (a:=20193607680) (b:=20193853440) (c:=20193976320) (lo:=890367362) (mid:=890377830) (hi:=890383011) (u:=10468) (v:=5181) b344_346 b346_348 (c344 h0 h1) (c348 h0 h1) (by decide) (by decide)
theorem c345 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193730560=890372626 :=
  positive_midpoint (a:=20193607680) (b:=20193730560) (c:=20193853440) (lo:=890367362) (mid:=890372626) (hi:=890377830) (u:=5264) (v:=5204) delta344 delta345 (c344 h0 h1) (c346 h0 h1) (by decide) (by decide)
theorem c347 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20193901846=890379859 :=
  positive_midpoint (a:=20193853440) (b:=20193901846) (c:=20193976320) (lo:=890377830) (mid:=890379859) (hi:=890383011) (u:=2029) (v:=3152) delta346 delta347 (c346 h0 h1) (c348 h0 h1) (by decide) (by decide)
theorem c350 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194222080=890393382 :=
  positive_midpoint (a:=20193976320) (b:=20194222080) (c:=20194467840) (lo:=890383011) (mid:=890393382) (hi:=890403808) (u:=10371) (v:=10426) b348_350 b350_352 (c348 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c349 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194099200=890388195 :=
  positive_midpoint (a:=20193976320) (b:=20194099200) (c:=20194222080) (lo:=890383011) (mid:=890388195) (hi:=890393382) (u:=5184) (v:=5187) delta348 delta349 (c348 h0 h1) (c350 h0 h1) (by decide) (by decide)
theorem c351 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194344960=890398567 :=
  positive_midpoint (a:=20194222080) (b:=20194344960) (c:=20194467840) (lo:=890393382) (mid:=890398567) (hi:=890403808) (u:=5185) (v:=5241) delta350 delta351 (c350 h0 h1) (c352 h0 h1) (by decide) (by decide)
theorem c368 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195942400=890465895 :=
  positive_midpoint (a:=20194467840) (b:=20195942400) (c:=20197416960) (lo:=890403808) (mid:=890465895) (hi:=890527998) (u:=62087) (v:=62103) b352_368 b368_384 (c352 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c360 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195328000=890439952 :=
  positive_midpoint (a:=20194467840) (b:=20195328000) (c:=20195942400) (lo:=890403808) (mid:=890439952) (hi:=890465895) (u:=36144) (v:=25943) b352_360 b360_368 (c352 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c356 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194836480=890419383 :=
  positive_midpoint (a:=20194467840) (b:=20194836480) (c:=20195328000) (lo:=890403808) (mid:=890419383) (hi:=890439952) (u:=15575) (v:=20569) b352_356 b356_360 (c352 h0 h1) (c360 h0 h1) (by decide) (by decide)
theorem c354 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194635901=890410965 :=
  positive_midpoint (a:=20194467840) (b:=20194635901) (c:=20194836480) (lo:=890403808) (mid:=890410965) (hi:=890419383) (u:=7157) (v:=8418) b352_354 b354_356 (c352 h0 h1) (c356 h0 h1) (by decide) (by decide)
theorem c353 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194590720=890409033 :=
  positive_midpoint (a:=20194467840) (b:=20194590720) (c:=20194635901) (lo:=890403808) (mid:=890409033) (hi:=890410965) (u:=5225) (v:=1932) delta352 delta353 (c352 h0 h1) (c354 h0 h1) (by decide) (by decide)
theorem c355 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194713600=890414198 :=
  positive_midpoint (a:=20194635901) (b:=20194713600) (c:=20194836480) (lo:=890410965) (mid:=890414198) (hi:=890419383) (u:=3233) (v:=5185) delta354 delta355 (c354 h0 h1) (c356 h0 h1) (by decide) (by decide)
theorem c358 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195082240=890429719 :=
  positive_midpoint (a:=20194836480) (b:=20195082240) (c:=20195328000) (lo:=890419383) (mid:=890429719) (hi:=890439952) (u:=10336) (v:=10233) b356_358 b358_360 (c356 h0 h1) (c360 h0 h1) (by decide) (by decide)
theorem c357 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20194959360=890424568 :=
  positive_midpoint (a:=20194836480) (b:=20194959360) (c:=20195082240) (lo:=890419383) (mid:=890424568) (hi:=890429719) (u:=5185) (v:=5151) delta356 delta357 (c356 h0 h1) (c358 h0 h1) (by decide) (by decide)
theorem c359 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195205120=890434861 :=
  positive_midpoint (a:=20195082240) (b:=20195205120) (c:=20195328000) (lo:=890429719) (mid:=890434861) (hi:=890439952) (u:=5142) (v:=5091) delta358 delta359 (c358 h0 h1) (c360 h0 h1) (by decide) (by decide)
theorem c364 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195696640=890455488 :=
  positive_midpoint (a:=20195328000) (b:=20195696640) (c:=20195942400) (lo:=890439952) (mid:=890455488) (hi:=890465895) (u:=15536) (v:=10407) b360_364 b364_368 (c360 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c362 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195451581=890445108 :=
  positive_midpoint (a:=20195328000) (b:=20195451581) (c:=20195696640) (lo:=890439952) (mid:=890445108) (hi:=890455488) (u:=5156) (v:=10380) b360_362 b362_364 (c360 h0 h1) (c364 h0 h1) (by decide) (by decide)
theorem c361 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195450880=890445077 :=
  positive_midpoint (a:=20195328000) (b:=20195450880) (c:=20195451581) (lo:=890439952) (mid:=890445077) (hi:=890445108) (u:=5125) (v:=31) delta360 delta361 (c360 h0 h1) (c362 h0 h1) (by decide) (by decide)
theorem c363 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195573760=890450344 :=
  positive_midpoint (a:=20195451581) (b:=20195573760) (c:=20195696640) (lo:=890445108) (mid:=890450344) (hi:=890455488) (u:=5236) (v:=5144) delta362 delta363 (c362 h0 h1) (c364 h0 h1) (by decide) (by decide)
theorem c366 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195859445=890462354 :=
  positive_midpoint (a:=20195696640) (b:=20195859445) (c:=20195942400) (lo:=890455488) (mid:=890462354) (hi:=890465895) (u:=6866) (v:=3541) b364_366 b366_368 (c364 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c365 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195819520=890460701 :=
  positive_midpoint (a:=20195696640) (b:=20195819520) (c:=20195859445) (lo:=890455488) (mid:=890460701) (hi:=890462354) (u:=5213) (v:=1653) delta364 delta365 (c364 h0 h1) (c366 h0 h1) (by decide) (by decide)
theorem c367 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20195941020=890465843 :=
  positive_midpoint (a:=20195859445) (b:=20195941020) (c:=20195942400) (lo:=890462354) (mid:=890465843) (hi:=890465895) (u:=3489) (v:=52) delta366 delta367 (c366 h0 h1) (c368 h0 h1) (by decide) (by decide)
theorem c376 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196679680=890496884 :=
  positive_midpoint (a:=20195942400) (b:=20196679680) (c:=20197416960) (lo:=890465895) (mid:=890496884) (hi:=890527998) (u:=30989) (v:=31114) b368_376 b376_384 (c368 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c372 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196348905=890482958 :=
  positive_midpoint (a:=20195942400) (b:=20196348905) (c:=20196679680) (lo:=890465895) (mid:=890482958) (hi:=890496884) (u:=17063) (v:=13926) b368_372 b372_376 (c368 h0 h1) (c376 h0 h1) (by decide) (by decide)
theorem c370 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196188160=890476280 :=
  positive_midpoint (a:=20195942400) (b:=20196188160) (c:=20196348905) (lo:=890465895) (mid:=890476280) (hi:=890482958) (u:=10385) (v:=6678) b368_370 b370_372 (c368 h0 h1) (c372 h0 h1) (by decide) (by decide)
theorem c369 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196065280=890471065 :=
  positive_midpoint (a:=20195942400) (b:=20196065280) (c:=20196188160) (lo:=890465895) (mid:=890471065) (hi:=890476280) (u:=5170) (v:=5215) delta368 delta369 (c368 h0 h1) (c370 h0 h1) (by decide) (by decide)
theorem c371 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196311040=890481396 :=
  positive_midpoint (a:=20196188160) (b:=20196311040) (c:=20196348905) (lo:=890476280) (mid:=890481396) (hi:=890482958) (u:=5116) (v:=1562) delta370 delta371 (c370 h0 h1) (c372 h0 h1) (by decide) (by decide)
theorem c374 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196556800=890491725 :=
  positive_midpoint (a:=20196348905) (b:=20196556800) (c:=20196679680) (lo:=890482958) (mid:=890491725) (hi:=890496884) (u:=8767) (v:=5159) b372_374 b374_376 (c372 h0 h1) (c376 h0 h1) (by decide) (by decide)
theorem c373 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196433920=890486535 :=
  positive_midpoint (a:=20196348905) (b:=20196433920) (c:=20196556800) (lo:=890482958) (mid:=890486535) (hi:=890491725) (u:=3577) (v:=5190) delta372 delta373 (c372 h0 h1) (c374 h0 h1) (by decide) (by decide)
theorem c375 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196593643=890493291 :=
  positive_midpoint (a:=20196556800) (b:=20196593643) (c:=20196679680) (lo:=890491725) (mid:=890493291) (hi:=890496884) (u:=1566) (v:=3593) delta374 delta375 (c374 h0 h1) (c376 h0 h1) (by decide) (by decide)
theorem c380 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197164723=890517385 :=
  positive_midpoint (a:=20196679680) (b:=20197164723) (c:=20197416960) (lo:=890496884) (mid:=890517385) (hi:=890527998) (u:=20501) (v:=10613) b376_380 b380_384 (c376 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c378 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196925440=890507232 :=
  positive_midpoint (a:=20196679680) (b:=20196925440) (c:=20197164723) (lo:=890496884) (mid:=890507232) (hi:=890517385) (u:=10348) (v:=10153) b376_378 b378_380 (c376 h0 h1) (c380 h0 h1) (by decide) (by decide)
theorem c377 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20196802560=890502030 :=
  positive_midpoint (a:=20196679680) (b:=20196802560) (c:=20196925440) (lo:=890496884) (mid:=890502030) (hi:=890507232) (u:=5146) (v:=5202) delta376 delta377 (c376 h0 h1) (c378 h0 h1) (by decide) (by decide)
theorem c379 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197048320=890512492 :=
  positive_midpoint (a:=20196925440) (b:=20197048320) (c:=20197164723) (lo:=890507232) (mid:=890512492) (hi:=890517385) (u:=5260) (v:=4893) delta378 delta379 (c378 h0 h1) (c380 h0 h1) (by decide) (by decide)
theorem c382 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197294080=890522821 :=
  positive_midpoint (a:=20197164723) (b:=20197294080) (c:=20197416960) (lo:=890517385) (mid:=890522821) (hi:=890527998) (u:=5436) (v:=5177) b380_382 b382_384 (c380 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem c381 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197171200=890517651 :=
  positive_midpoint (a:=20197164723) (b:=20197171200) (c:=20197294080) (lo:=890517385) (mid:=890517651) (hi:=890522821) (u:=266) (v:=5170) delta380 delta381 (c380 h0 h1) (c382 h0 h1) (by decide) (by decide)
theorem c383 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197409481=890527672 :=
  positive_midpoint (a:=20197294080) (b:=20197409481) (c:=20197416960) (lo:=890522821) (mid:=890527672) (hi:=890527998) (u:=4851) (v:=326) delta382 delta383 (c382 h0 h1) (c384 h0 h1) (by decide) (by decide)
theorem rank495269FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20191047693:ℕ).primeCounting=890259136 := c320 h0 h1
theorem rank495241FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20192189257:ℕ).primeCounting=890307299 := c330 h0 h1
theorem rank495221FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20193004739:ℕ).primeCounting=890341986 := c338 h0 h1
theorem rank495211FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20193412504:ℕ).primeCounting=890359188 := c342 h0 h1
theorem rank495199FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20193901845:ℕ).primeCounting=890379859 := c347 h0 h1
theorem rank495181FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20194635900:ℕ).primeCounting=890410965 := c354 h0 h1
theorem rank495161FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20195451580:ℕ).primeCounting=890445108 := c362 h0 h1
theorem rank495151FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20195859444:ℕ).primeCounting=890462354 := c366 h0 h1
theorem rank495149FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20195941019:ℕ).primeCounting=890465843 := c367 h0 h1
theorem rank495139FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20196348904:ℕ).primeCounting=890482958 := c372 h0 h1
theorem rank495133FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20196593642:ℕ).primeCounting=890493291 := c375 h0 h1
theorem rank495119FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20197164722:ℕ).primeCounting=890517385 := c380 h0 h1
theorem rank495113FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20197409480:ℕ).primeCounting=890527672 := c383 h0 h1
end ConfirmedCensus20160307200To20663623680
