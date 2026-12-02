module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds37
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c2400 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895255040=877789767 :=
  positive_midpoint (a:=19892183040) (b:=19895255040) (c:=19898557156) (lo:=877660485) (mid:=877789767) (hi:=877929129) (u:=129282) (v:=139362) b2368_2400 b2400_2432 (c2368 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2384 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893780480=877727629 :=
  positive_midpoint (a:=19892183040) (b:=19893780480) (c:=19895255040) (lo:=877660485) (mid:=877727629) (hi:=877789767) (u:=67144) (v:=62138) b2368_2384 b2384_2400 (c2368 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2376 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892920320=877691456 :=
  positive_midpoint (a:=19892183040) (b:=19892920320) (c:=19893780480) (lo:=877660485) (mid:=877691456) (hi:=877727629) (u:=30971) (v:=36173) b2368_2376 b2376_2384 (c2368 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2372 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892551680=877675927 :=
  positive_midpoint (a:=19892183040) (b:=19892551680) (c:=19892920320) (lo:=877660485) (mid:=877675927) (hi:=877691456) (u:=15442) (v:=15529) b2368_2372 b2372_2376 (c2368 h0 h1) (c2376 h0 h1) (by decide) (by decide)
theorem c2370 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892428800=877670790 :=
  positive_midpoint (a:=19892183040) (b:=19892428800) (c:=19892551680) (lo:=877660485) (mid:=877670790) (hi:=877675927) (u:=10305) (v:=5137) b2368_2370 b2370_2372 (c2368 h0 h1) (c2372 h0 h1) (by decide) (by decide)
theorem c2369 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892305920=877665705 :=
  positive_midpoint (a:=19892183040) (b:=19892305920) (c:=19892428800) (lo:=877660485) (mid:=877665705) (hi:=877670790) (u:=5220) (v:=5085) delta2368 delta2369 (c2368 h0 h1) (c2370 h0 h1) (by decide) (by decide)
theorem c2371 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892461354=877672158 :=
  positive_midpoint (a:=19892428800) (b:=19892461354) (c:=19892551680) (lo:=877670790) (mid:=877672158) (hi:=877675927) (u:=1368) (v:=3769) delta2370 delta2371 (c2370 h0 h1) (c2372 h0 h1) (by decide) (by decide)
theorem c2374 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892674560=877681091 :=
  positive_midpoint (a:=19892551680) (b:=19892674560) (c:=19892920320) (lo:=877675927) (mid:=877681091) (hi:=877691456) (u:=5164) (v:=10365) b2372_2374 b2374_2376 (c2372 h0 h1) (c2376 h0 h1) (by decide) (by decide)
theorem c2373 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892619640=877678750 :=
  positive_midpoint (a:=19892551680) (b:=19892619640) (c:=19892674560) (lo:=877675927) (mid:=877678750) (hi:=877681091) (u:=2823) (v:=2341) delta2372 delta2373 (c2372 h0 h1) (c2374 h0 h1) (by decide) (by decide)
theorem c2375 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19892797440=877686282 :=
  positive_midpoint (a:=19892674560) (b:=19892797440) (c:=19892920320) (lo:=877681091) (mid:=877686282) (hi:=877691456) (u:=5191) (v:=5174) delta2374 delta2375 (c2374 h0 h1) (c2376 h0 h1) (by decide) (by decide)
theorem c2380 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893288960=877706975 :=
  positive_midpoint (a:=19892920320) (b:=19893288960) (c:=19893780480) (lo:=877691456) (mid:=877706975) (hi:=877727629) (u:=15519) (v:=20654) b2376_2380 b2380_2384 (c2376 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2378 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893094511=877698829 :=
  positive_midpoint (a:=19892920320) (b:=19893094511) (c:=19893288960) (lo:=877691456) (mid:=877698829) (hi:=877706975) (u:=7373) (v:=8146) b2376_2378 b2378_2380 (c2376 h0 h1) (c2380 h0 h1) (by decide) (by decide)
theorem c2377 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893043200=877696671 :=
  positive_midpoint (a:=19892920320) (b:=19893043200) (c:=19893094511) (lo:=877691456) (mid:=877696671) (hi:=877698829) (u:=5215) (v:=2158) delta2376 delta2377 (c2376 h0 h1) (c2378 h0 h1) (by decide) (by decide)
theorem c2379 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893166080=877701797 :=
  positive_midpoint (a:=19893094511) (b:=19893166080) (c:=19893288960) (lo:=877698829) (mid:=877701797) (hi:=877706975) (u:=2968) (v:=5178) delta2378 delta2379 (c2378 h0 h1) (c2380 h0 h1) (by decide) (by decide)
theorem c2382 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893534720=877717320 :=
  positive_midpoint (a:=19893288960) (b:=19893534720) (c:=19893780480) (lo:=877706975) (mid:=877717320) (hi:=877727629) (u:=10345) (v:=10309) b2380_2382 b2382_2384 (c2380 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2381 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893411840=877712160 :=
  positive_midpoint (a:=19893288960) (b:=19893411840) (c:=19893534720) (lo:=877706975) (mid:=877712160) (hi:=877717320) (u:=5185) (v:=5160) delta2380 delta2381 (c2380 h0 h1) (c2382 h0 h1) (by decide) (by decide)
theorem c2383 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893657600=877722534 :=
  positive_midpoint (a:=19893534720) (b:=19893657600) (c:=19893780480) (lo:=877717320) (mid:=877722534) (hi:=877727629) (u:=5214) (v:=5095) delta2382 delta2383 (c2382 h0 h1) (c2384 h0 h1) (by decide) (by decide)
theorem c2392 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894519259=877758834 :=
  positive_midpoint (a:=19893780480) (b:=19894519259) (c:=19895255040) (lo:=877727629) (mid:=877758834) (hi:=877789767) (u:=31205) (v:=30933) b2384_2392 b2392_2400 (c2384 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2388 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894149120=877743292 :=
  positive_midpoint (a:=19893780480) (b:=19894149120) (c:=19894519259) (lo:=877727629) (mid:=877743292) (hi:=877758834) (u:=15663) (v:=15542) b2384_2388 b2388_2392 (c2384 h0 h1) (c2392 h0 h1) (by decide) (by decide)
theorem c2386 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893903360=877732779 :=
  positive_midpoint (a:=19893780480) (b:=19893903360) (c:=19894149120) (lo:=877727629) (mid:=877732779) (hi:=877743292) (u:=5150) (v:=10513) b2384_2386 b2386_2388 (c2384 h0 h1) (c2388 h0 h1) (by decide) (by decide)
theorem c2385 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19893806859=877728712 :=
  positive_midpoint (a:=19893780480) (b:=19893806859) (c:=19893903360) (lo:=877727629) (mid:=877728712) (hi:=877732779) (u:=1083) (v:=4067) delta2384 delta2385 (c2384 h0 h1) (c2386 h0 h1) (by decide) (by decide)
theorem c2387 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894026240=877737989 :=
  positive_midpoint (a:=19893903360) (b:=19894026240) (c:=19894149120) (lo:=877732779) (mid:=877737989) (hi:=877743292) (u:=5210) (v:=5303) delta2386 delta2387 (c2386 h0 h1) (c2388 h0 h1) (by decide) (by decide)
theorem c2390 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894394880=877753573 :=
  positive_midpoint (a:=19894149120) (b:=19894394880) (c:=19894519259) (lo:=877743292) (mid:=877753573) (hi:=877758834) (u:=10281) (v:=5261) b2388_2390 b2390_2392 (c2388 h0 h1) (c2392 h0 h1) (by decide) (by decide)
theorem c2389 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894272000=877748455 :=
  positive_midpoint (a:=19894149120) (b:=19894272000) (c:=19894394880) (lo:=877743292) (mid:=877748455) (hi:=877753573) (u:=5163) (v:=5118) delta2388 delta2389 (c2388 h0 h1) (c2390 h0 h1) (by decide) (by decide)
theorem c2391 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894517760=877758766 :=
  positive_midpoint (a:=19894394880) (b:=19894517760) (c:=19894519259) (lo:=877753573) (mid:=877758766) (hi:=877758834) (u:=5193) (v:=68) delta2390 delta2391 (c2390 h0 h1) (c2392 h0 h1) (by decide) (by decide)
theorem c2396 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894886400=877774239 :=
  positive_midpoint (a:=19894519259) (b:=19894886400) (c:=19895255040) (lo:=877758834) (mid:=877774239) (hi:=877789767) (u:=15405) (v:=15528) b2392_2396 b2396_2400 (c2392 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2394 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894763520=877769146 :=
  positive_midpoint (a:=19894519259) (b:=19894763520) (c:=19894886400) (lo:=877758834) (mid:=877769146) (hi:=877774239) (u:=10312) (v:=5093) b2392_2394 b2394_2396 (c2392 h0 h1) (c2396 h0 h1) (by decide) (by decide)
theorem c2393 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894640640=877763910 :=
  positive_midpoint (a:=19894519259) (b:=19894640640) (c:=19894763520) (lo:=877758834) (mid:=877763910) (hi:=877769146) (u:=5076) (v:=5236) delta2392 delta2393 (c2392 h0 h1) (c2394 h0 h1) (by decide) (by decide)
theorem c2395 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19894835898=877772131 :=
  positive_midpoint (a:=19894763520) (b:=19894835898) (c:=19894886400) (lo:=877769146) (mid:=877772131) (hi:=877774239) (u:=2985) (v:=2108) delta2394 delta2395 (c2394 h0 h1) (c2396 h0 h1) (by decide) (by decide)
theorem c2398 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895132160=877784597 :=
  positive_midpoint (a:=19894886400) (b:=19895132160) (c:=19895255040) (lo:=877774239) (mid:=877784597) (hi:=877789767) (u:=10358) (v:=5170) b2396_2398 b2398_2400 (c2396 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2397 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895009280=877779432 :=
  positive_midpoint (a:=19894886400) (b:=19895009280) (c:=19895132160) (lo:=877774239) (mid:=877779432) (hi:=877784597) (u:=5193) (v:=5165) delta2396 delta2397 (c2396 h0 h1) (c2398 h0 h1) (by decide) (by decide)
theorem c2399 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895231710=877788789 :=
  positive_midpoint (a:=19895132160) (b:=19895231710) (c:=19895255040) (lo:=877784597) (mid:=877788789) (hi:=877789767) (u:=4192) (v:=978) delta2398 delta2399 (c2398 h0 h1) (c2400 h0 h1) (by decide) (by decide)
theorem c2416 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896852480=877857240 :=
  positive_midpoint (a:=19895255040) (b:=19896852480) (c:=19898557156) (lo:=877789767) (mid:=877857240) (hi:=877929129) (u:=67473) (v:=71889) b2400_2416 b2416_2432 (c2400 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2408 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896023382=877822150 :=
  positive_midpoint (a:=19895255040) (b:=19896023382) (c:=19896852480) (lo:=877789767) (mid:=877822150) (hi:=877857240) (u:=32383) (v:=35090) b2400_2408 b2408_2416 (c2400 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2404 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895623680=877805239 :=
  positive_midpoint (a:=19895255040) (b:=19895623680) (c:=19896023382) (lo:=877789767) (mid:=877805239) (hi:=877822150) (u:=15472) (v:=16911) b2400_2404 b2404_2408 (c2400 h0 h1) (c2408 h0 h1) (by decide) (by decide)
theorem c2402 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895377920=877794950 :=
  positive_midpoint (a:=19895255040) (b:=19895377920) (c:=19895623680) (lo:=877789767) (mid:=877794950) (hi:=877805239) (u:=5183) (v:=10289) b2400_2402 b2402_2404 (c2400 h0 h1) (c2404 h0 h1) (by decide) (by decide)
theorem c2401 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895310875=877792122 :=
  positive_midpoint (a:=19895255040) (b:=19895310875) (c:=19895377920) (lo:=877789767) (mid:=877792122) (hi:=877794950) (u:=2355) (v:=2828) delta2400 delta2401 (c2400 h0 h1) (c2402 h0 h1) (by decide) (by decide)
theorem c2403 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895500800=877800080 :=
  positive_midpoint (a:=19895377920) (b:=19895500800) (c:=19895623680) (lo:=877794950) (mid:=877800080) (hi:=877805239) (u:=5130) (v:=5159) delta2402 delta2403 (c2402 h0 h1) (c2404 h0 h1) (by decide) (by decide)
theorem c2406 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895869440=877815676 :=
  positive_midpoint (a:=19895623680) (b:=19895869440) (c:=19896023382) (lo:=877805239) (mid:=877815676) (hi:=877822150) (u:=10437) (v:=6474) b2404_2406 b2406_2408 (c2404 h0 h1) (c2408 h0 h1) (by decide) (by decide)
theorem c2405 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895746560=877810419 :=
  positive_midpoint (a:=19895623680) (b:=19895746560) (c:=19895869440) (lo:=877805239) (mid:=877810419) (hi:=877815676) (u:=5180) (v:=5257) delta2404 delta2405 (c2404 h0 h1) (c2406 h0 h1) (by decide) (by decide)
theorem c2407 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19895992320=877820854 :=
  positive_midpoint (a:=19895869440) (b:=19895992320) (c:=19896023382) (lo:=877815676) (mid:=877820854) (hi:=877822150) (u:=5178) (v:=1296) delta2406 delta2407 (c2406 h0 h1) (c2408 h0 h1) (by decide) (by decide)
theorem c2412 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896483840=877841619 :=
  positive_midpoint (a:=19896023382) (b:=19896483840) (c:=19896852480) (lo:=877822150) (mid:=877841619) (hi:=877857240) (u:=19469) (v:=15621) b2408_2412 b2412_2416 (c2408 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2410 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896238080=877831211 :=
  positive_midpoint (a:=19896023382) (b:=19896238080) (c:=19896483840) (lo:=877822150) (mid:=877831211) (hi:=877841619) (u:=9061) (v:=10408) b2408_2410 b2410_2412 (c2408 h0 h1) (c2412 h0 h1) (by decide) (by decide)
theorem c2409 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896115200=877826045 :=
  positive_midpoint (a:=19896023382) (b:=19896115200) (c:=19896238080) (lo:=877822150) (mid:=877826045) (hi:=877831211) (u:=3895) (v:=5166) delta2408 delta2409 (c2408 h0 h1) (c2410 h0 h1) (by decide) (by decide)
theorem c2411 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896360960=877836341 :=
  positive_midpoint (a:=19896238080) (b:=19896360960) (c:=19896483840) (lo:=877831211) (mid:=877836341) (hi:=877841619) (u:=5130) (v:=5278) delta2410 delta2411 (c2410 h0 h1) (c2412 h0 h1) (by decide) (by decide)
theorem c2414 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896656765=877848890 :=
  positive_midpoint (a:=19896483840) (b:=19896656765) (c:=19896852480) (lo:=877841619) (mid:=877848890) (hi:=877857240) (u:=7271) (v:=8350) b2412_2414 b2414_2416 (c2412 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2413 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896606720=877846840 :=
  positive_midpoint (a:=19896483840) (b:=19896606720) (c:=19896656765) (lo:=877841619) (mid:=877846840) (hi:=877848890) (u:=5221) (v:=2050) delta2412 delta2413 (c2412 h0 h1) (c2414 h0 h1) (by decide) (by decide)
theorem c2415 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896729600=877852007 :=
  positive_midpoint (a:=19896656765) (b:=19896729600) (c:=19896852480) (lo:=877848890) (mid:=877852007) (hi:=877857240) (u:=3117) (v:=5233) delta2414 delta2415 (c2414 h0 h1) (c2416 h0 h1) (by decide) (by decide)
theorem c2424 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897712640=877893585 :=
  positive_midpoint (a:=19896852480) (b:=19897712640) (c:=19898557156) (lo:=877857240) (mid:=877893585) (hi:=877929129) (u:=36345) (v:=35544) b2416_2424 b2424_2432 (c2416 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2420 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897221120=877872712 :=
  positive_midpoint (a:=19896852480) (b:=19897221120) (c:=19897712640) (lo:=877857240) (mid:=877872712) (hi:=877893585) (u:=15472) (v:=20873) b2416_2420 b2420_2424 (c2416 h0 h1) (c2424 h0 h1) (by decide) (by decide)
theorem c2418 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896975360=877862371 :=
  positive_midpoint (a:=19896852480) (b:=19896975360) (c:=19897221120) (lo:=877857240) (mid:=877862371) (hi:=877872712) (u:=5131) (v:=10341) b2416_2418 b2418_2420 (c2416 h0 h1) (c2420 h0 h1) (by decide) (by decide)
theorem c2417 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19896894294=877858962 :=
  positive_midpoint (a:=19896852480) (b:=19896894294) (c:=19896975360) (lo:=877857240) (mid:=877858962) (hi:=877862371) (u:=1722) (v:=3409) delta2416 delta2417 (c2416 h0 h1) (c2418 h0 h1) (by decide) (by decide)
theorem c2419 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897098240=877867569 :=
  positive_midpoint (a:=19896975360) (b:=19897098240) (c:=19897221120) (lo:=877862371) (mid:=877867569) (hi:=877872712) (u:=5198) (v:=5143) delta2418 delta2419 (c2418 h0 h1) (c2420 h0 h1) (by decide) (by decide)
theorem c2422 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897466880=877883042 :=
  positive_midpoint (a:=19897221120) (b:=19897466880) (c:=19897712640) (lo:=877872712) (mid:=877883042) (hi:=877893585) (u:=10330) (v:=10543) b2420_2422 b2422_2424 (c2420 h0 h1) (c2424 h0 h1) (by decide) (by decide)
theorem c2421 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897344000=877877862 :=
  positive_midpoint (a:=19897221120) (b:=19897344000) (c:=19897466880) (lo:=877872712) (mid:=877877862) (hi:=877883042) (u:=5150) (v:=5180) delta2420 delta2421 (c2420 h0 h1) (c2422 h0 h1) (by decide) (by decide)
theorem c2423 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897589760=877888336 :=
  positive_midpoint (a:=19897466880) (b:=19897589760) (c:=19897712640) (lo:=877883042) (mid:=877888336) (hi:=877893585) (u:=5294) (v:=5249) delta2422 delta2423 (c2422 h0 h1) (c2424 h0 h1) (by decide) (by decide)
theorem c2428 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19898204160=877914163 :=
  positive_midpoint (a:=19897712640) (b:=19898204160) (c:=19898557156) (lo:=877893585) (mid:=877914163) (hi:=877929129) (u:=20578) (v:=14966) b2424_2428 b2428_2432 (c2424 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2426 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897958400=877903827 :=
  positive_midpoint (a:=19897712640) (b:=19897958400) (c:=19898204160) (lo:=877893585) (mid:=877903827) (hi:=877914163) (u:=10242) (v:=10336) b2424_2426 b2426_2428 (c2424 h0 h1) (c2428 h0 h1) (by decide) (by decide)
theorem c2425 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19897835520=877898666 :=
  positive_midpoint (a:=19897712640) (b:=19897835520) (c:=19897958400) (lo:=877893585) (mid:=877898666) (hi:=877903827) (u:=5081) (v:=5161) delta2424 delta2425 (c2424 h0 h1) (c2426 h0 h1) (by decide) (by decide)
theorem c2427 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19898081280=877908983 :=
  positive_midpoint (a:=19897958400) (b:=19898081280) (c:=19898204160) (lo:=877903827) (mid:=877908983) (hi:=877914163) (u:=5156) (v:=5180) delta2426 delta2427 (c2426 h0 h1) (c2428 h0 h1) (by decide) (by decide)
theorem c2430 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19898398776=877922437 :=
  positive_midpoint (a:=19898204160) (b:=19898398776) (c:=19898557156) (lo:=877914163) (mid:=877922437) (hi:=877929129) (u:=8274) (v:=6692) b2428_2430 b2430_2432 (c2428 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem c2429 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19898327040=877919377 :=
  positive_midpoint (a:=19898204160) (b:=19898327040) (c:=19898398776) (lo:=877914163) (mid:=877919377) (hi:=877922437) (u:=5214) (v:=3060) delta2428 delta2429 (c2428 h0 h1) (c2430 h0 h1) (by decide) (by decide)
theorem c2431 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19898449920=877924578 :=
  positive_midpoint (a:=19898398776) (b:=19898449920) (c:=19898557156) (lo:=877922437) (mid:=877924578) (hi:=877929129) (u:=2141) (v:=4551) delta2430 delta2431 (c2430 h0 h1) (c2432 h0 h1) (by decide) (by decide)
theorem rank502703FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19892461353:ℕ).primeCounting=877672158 := c2371 h0 h1
theorem rank502699FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19892619639:ℕ).primeCounting=877678750 := c2373 h0 h1
theorem rank502687FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19893094510:ℕ).primeCounting=877698829 := c2378 h0 h1
theorem rank502669FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19893806858:ℕ).primeCounting=877728712 := c2385 h0 h1
theorem rank502651FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19894519258:ℕ).primeCounting=877758834 := c2392 h0 h1
theorem rank502643FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19894835897:ℕ).primeCounting=877772131 := c2395 h0 h1
theorem rank502633FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19895231709:ℕ).primeCounting=877788789 := c2399 h0 h1
theorem rank502631FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19895310874:ℕ).primeCounting=877792122 := c2401 h0 h1
theorem rank502613FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19896023381:ℕ).primeCounting=877822150 := c2408 h0 h1
theorem rank502597FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19896656764:ℕ).primeCounting=877848890 := c2414 h0 h1
theorem rank502591FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19896894293:ℕ).primeCounting=877858962 := c2417 h0 h1
theorem rank502553FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19898398775:ℕ).primeCounting=877922437 := c2430 h0 h1
end ConfirmedCensus19656990720To20160307200
