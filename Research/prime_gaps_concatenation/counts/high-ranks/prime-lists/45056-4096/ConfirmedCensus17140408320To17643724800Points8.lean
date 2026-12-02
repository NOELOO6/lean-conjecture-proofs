module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c544 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191280640=763423619 :=
  positive_midpoint (a:=17188331520) (b:=17191280640) (c:=17194229760) (lo:=763298382) (mid:=763423619) (hi:=763548930) (u:=125237) (v:=125311) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189806080=763360879 :=
  positive_midpoint (a:=17188331520) (b:=17189806080) (c:=17191280640) (lo:=763298382) (mid:=763360879) (hi:=763423619) (u:=62497) (v:=62740) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189068800=763329583 :=
  positive_midpoint (a:=17188331520) (b:=17189068800) (c:=17189806080) (lo:=763298382) (mid:=763329583) (hi:=763360879) (u:=31201) (v:=31296) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188823040=763319097 :=
  positive_midpoint (a:=17188331520) (b:=17188823040) (c:=17189068800) (lo:=763298382) (mid:=763319097) (hi:=763329583) (u:=20715) (v:=10486) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188577280=763308713 :=
  positive_midpoint (a:=17188331520) (b:=17188577280) (c:=17188823040) (lo:=763298382) (mid:=763308713) (hi:=763319097) (u:=10331) (v:=10384) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188454400=763303567 :=
  positive_midpoint (a:=17188331520) (b:=17188454400) (c:=17188577280) (lo:=763298382) (mid:=763303567) (hi:=763308713) (u:=5185) (v:=5146) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188700160=763313912 :=
  positive_midpoint (a:=17188577280) (b:=17188700160) (c:=17188823040) (lo:=763308713) (mid:=763313912) (hi:=763319097) (u:=5199) (v:=5185) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188945920=763324356 :=
  positive_midpoint (a:=17188823040) (b:=17188945920) (c:=17189068800) (lo:=763319097) (mid:=763324356) (hi:=763329583) (u:=5259) (v:=5227) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17188834821=763319605 :=
  positive_midpoint (a:=17188823040) (b:=17188834821) (c:=17188945920) (lo:=763319097) (mid:=763319605) (hi:=763324356) (u:=508) (v:=4751) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189012096=763327195 :=
  positive_midpoint (a:=17188945920) (b:=17189012096) (c:=17189068800) (lo:=763324356) (mid:=763327195) (hi:=763329583) (u:=2839) (v:=2388) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189437440=763345167 :=
  positive_midpoint (a:=17189068800) (b:=17189437440) (c:=17189806080) (lo:=763329583) (mid:=763345167) (hi:=763360879) (u:=15584) (v:=15712) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189314560=763340000 :=
  positive_midpoint (a:=17189068800) (b:=17189314560) (c:=17189437440) (lo:=763329583) (mid:=763340000) (hi:=763345167) (u:=10417) (v:=5167) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189191680=763334777 :=
  positive_midpoint (a:=17189068800) (b:=17189191680) (c:=17189314560) (lo:=763329583) (mid:=763334777) (hi:=763340000) (u:=5194) (v:=5223) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189425753=763344678 :=
  positive_midpoint (a:=17189314560) (b:=17189425753) (c:=17189437440) (lo:=763340000) (mid:=763344678) (hi:=763345167) (u:=4678) (v:=489) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189683200=763355678 :=
  positive_midpoint (a:=17189437440) (b:=17189683200) (c:=17189806080) (lo:=763345167) (mid:=763355678) (hi:=763360879) (u:=10511) (v:=5201) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189560320=763350466 :=
  positive_midpoint (a:=17189437440) (b:=17189560320) (c:=17189683200) (lo:=763345167) (mid:=763350466) (hi:=763355678) (u:=5299) (v:=5212) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189721235=763357268 :=
  positive_midpoint (a:=17189683200) (b:=17189721235) (c:=17189806080) (lo:=763355678) (mid:=763357268) (hi:=763360879) (u:=1590) (v:=3611) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190543360=763392171 :=
  positive_midpoint (a:=17189806080) (b:=17190543360) (c:=17191280640) (lo:=763360879) (mid:=763392171) (hi:=763423619) (u:=31292) (v:=31448) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190134926=763374874 :=
  positive_midpoint (a:=17189806080) (b:=17190134926) (c:=17190543360) (lo:=763360879) (mid:=763374874) (hi:=763392171) (u:=13995) (v:=17297) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190051840=763371369 :=
  positive_midpoint (a:=17189806080) (b:=17190051840) (c:=17190134926) (lo:=763360879) (mid:=763371369) (hi:=763374874) (u:=10490) (v:=3505) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17189928960=763366120 :=
  positive_midpoint (a:=17189806080) (b:=17189928960) (c:=17190051840) (lo:=763360879) (mid:=763366120) (hi:=763371369) (u:=5241) (v:=5249) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190075826=763372373 :=
  positive_midpoint (a:=17190051840) (b:=17190075826) (c:=17190134926) (lo:=763371369) (mid:=763372373) (hi:=763374874) (u:=1004) (v:=2501) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190297600=763381770 :=
  positive_midpoint (a:=17190134926) (b:=17190297600) (c:=17190543360) (lo:=763374874) (mid:=763381770) (hi:=763392171) (u:=6896) (v:=10401) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190174720=763376522 :=
  positive_midpoint (a:=17190134926) (b:=17190174720) (c:=17190297600) (lo:=763374874) (mid:=763376522) (hi:=763381770) (u:=1648) (v:=5248) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190420480=763386979 :=
  positive_midpoint (a:=17190297600) (b:=17190420480) (c:=17190543360) (lo:=763381770) (mid:=763386979) (hi:=763392171) (u:=5209) (v:=5192) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190962368=763410142 :=
  positive_midpoint (a:=17190543360) (b:=17190962368) (c:=17191280640) (lo:=763392171) (mid:=763410142) (hi:=763423619) (u:=17971) (v:=13477) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190789120=763402721 :=
  positive_midpoint (a:=17190543360) (b:=17190789120) (c:=17190962368) (lo:=763392171) (mid:=763402721) (hi:=763410142) (u:=10550) (v:=7421) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190666240=763397478 :=
  positive_midpoint (a:=17190543360) (b:=17190666240) (c:=17190789120) (lo:=763392171) (mid:=763397478) (hi:=763402721) (u:=5307) (v:=5243) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17190912000=763408032 :=
  positive_midpoint (a:=17190789120) (b:=17190912000) (c:=17190962368) (lo:=763402721) (mid:=763408032) (hi:=763410142) (u:=5311) (v:=2110) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191034880=763413234 :=
  positive_midpoint (a:=17190962368) (b:=17191034880) (c:=17191280640) (lo:=763410142) (mid:=763413234) (hi:=763423619) (u:=3092) (v:=10385) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191021474=763412651 :=
  positive_midpoint (a:=17190962368) (b:=17191021474) (c:=17191034880) (lo:=763410142) (mid:=763412651) (hi:=763413234) (u:=2509) (v:=583) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191157760=763418395 :=
  positive_midpoint (a:=17191034880) (b:=17191157760) (c:=17191280640) (lo:=763413234) (mid:=763418395) (hi:=763423619) (u:=5161) (v:=5224) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192755200=763486366 :=
  positive_midpoint (a:=17191280640) (b:=17192755200) (c:=17194229760) (lo:=763423619) (mid:=763486366) (hi:=763548930) (u:=62747) (v:=62564) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192017920=763454821 :=
  positive_midpoint (a:=17191280640) (b:=17192017920) (c:=17192755200) (lo:=763423619) (mid:=763454821) (hi:=763486366) (u:=31202) (v:=31545) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191526400=763434090 :=
  positive_midpoint (a:=17191280640) (b:=17191526400) (c:=17192017920) (lo:=763423619) (mid:=763434090) (hi:=763454821) (u:=10471) (v:=20731) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191403520=763428894 :=
  positive_midpoint (a:=17191280640) (b:=17191403520) (c:=17191526400) (lo:=763423619) (mid:=763428894) (hi:=763434090) (u:=5275) (v:=5196) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191376119=763427704 :=
  positive_midpoint (a:=17191280640) (b:=17191376119) (c:=17191403520) (lo:=763423619) (mid:=763427704) (hi:=763428894) (u:=4085) (v:=1190) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191494337=763432725 :=
  positive_midpoint (a:=17191403520) (b:=17191494337) (c:=17191526400) (lo:=763428894) (mid:=763432725) (hi:=763434090) (u:=3831) (v:=1365) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191772160=763444374 :=
  positive_midpoint (a:=17191526400) (b:=17191772160) (c:=17192017920) (lo:=763434090) (mid:=763444374) (hi:=763454821) (u:=10284) (v:=10447) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191649280=763439188 :=
  positive_midpoint (a:=17191526400) (b:=17191649280) (c:=17191772160) (lo:=763434090) (mid:=763439188) (hi:=763444374) (u:=5098) (v:=5186) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17191895040=763449599 :=
  positive_midpoint (a:=17191772160) (b:=17191895040) (c:=17192017920) (lo:=763444374) (mid:=763449599) (hi:=763454821) (u:=5225) (v:=5222) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192263680=763465380 :=
  positive_midpoint (a:=17192017920) (b:=17192263680) (c:=17192755200) (lo:=763454821) (mid:=763465380) (hi:=763486366) (u:=10559) (v:=20986) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192140800=763460096 :=
  positive_midpoint (a:=17192017920) (b:=17192140800) (c:=17192263680) (lo:=763454821) (mid:=763460096) (hi:=763465380) (u:=5275) (v:=5284) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192085452=763457700 :=
  positive_midpoint (a:=17192017920) (b:=17192085452) (c:=17192140800) (lo:=763454821) (mid:=763457700) (hi:=763460096) (u:=2879) (v:=2396) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192262795=763465348 :=
  positive_midpoint (a:=17192140800) (b:=17192262795) (c:=17192263680) (lo:=763460096) (mid:=763465348) (hi:=763465380) (u:=5252) (v:=32) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192509440=763475836 :=
  positive_midpoint (a:=17192263680) (b:=17192509440) (c:=17192755200) (lo:=763465380) (mid:=763475836) (hi:=763486366) (u:=10456) (v:=10530) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192386560=763470639 :=
  positive_midpoint (a:=17192263680) (b:=17192386560) (c:=17192509440) (lo:=763465380) (mid:=763470639) (hi:=763475836) (u:=5259) (v:=5197) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192632320=763481077 :=
  positive_midpoint (a:=17192509440) (b:=17192632320) (c:=17192755200) (lo:=763475836) (mid:=763481077) (hi:=763486366) (u:=5241) (v:=5289) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193492480=763517493 :=
  positive_midpoint (a:=17192755200) (b:=17193492480) (c:=17194229760) (lo:=763486366) (mid:=763517493) (hi:=763548930) (u:=31127) (v:=31437) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193123840=763501919 :=
  positive_midpoint (a:=17192755200) (b:=17193123840) (c:=17193492480) (lo:=763486366) (mid:=763501919) (hi:=763517493) (u:=15553) (v:=15574) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192878080=763491542 :=
  positive_midpoint (a:=17192755200) (b:=17192878080) (c:=17193123840) (lo:=763486366) (mid:=763491542) (hi:=763501919) (u:=5176) (v:=10377) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17192794844=763488043 :=
  positive_midpoint (a:=17192755200) (b:=17192794844) (c:=17192878080) (lo:=763486366) (mid:=763488043) (hi:=763491542) (u:=1677) (v:=3499) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193000960=763496714 :=
  positive_midpoint (a:=17192878080) (b:=17193000960) (c:=17193123840) (lo:=763491542) (mid:=763496714) (hi:=763501919) (u:=5172) (v:=5205) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193369600=763512284 :=
  positive_midpoint (a:=17193123840) (b:=17193369600) (c:=17193492480) (lo:=763501919) (mid:=763512284) (hi:=763517493) (u:=10365) (v:=5209) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193246720=763507102 :=
  positive_midpoint (a:=17193123840) (b:=17193246720) (c:=17193369600) (lo:=763501919) (mid:=763507102) (hi:=763512284) (u:=5183) (v:=5182) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193445171=763515488 :=
  positive_midpoint (a:=17193369600) (b:=17193445171) (c:=17193492480) (lo:=763512284) (mid:=763515488) (hi:=763517493) (u:=3204) (v:=2005) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193977294=763538163 :=
  positive_midpoint (a:=17193492480) (b:=17193977294) (c:=17194229760) (lo:=763517493) (mid:=763538163) (hi:=763548930) (u:=20670) (v:=10767) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193738240=763528009 :=
  positive_midpoint (a:=17193492480) (b:=17193738240) (c:=17193977294) (lo:=763517493) (mid:=763528009) (hi:=763538163) (u:=10516) (v:=10154) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193615360=763522715 :=
  positive_midpoint (a:=17193492480) (b:=17193615360) (c:=17193738240) (lo:=763517493) (mid:=763522715) (hi:=763528009) (u:=5222) (v:=5294) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193861120=763533277 :=
  positive_midpoint (a:=17193738240) (b:=17193861120) (c:=17193977294) (lo:=763528009) (mid:=763533277) (hi:=763538163) (u:=5268) (v:=4886) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17194036421=763540670 :=
  positive_midpoint (a:=17193977294) (b:=17194036421) (c:=17194229760) (lo:=763538163) (mid:=763540670) (hi:=763548930) (u:=2507) (v:=8260) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17193984000=763538452 :=
  positive_midpoint (a:=17193977294) (b:=17193984000) (c:=17194036421) (lo:=763538163) (mid:=763538452) (hi:=763540670) (u:=289) (v:=2218) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17194106880=763543658 :=
  positive_midpoint (a:=17194036421) (b:=17194106880) (c:=17194229760) (lo:=763540670) (mid:=763543658) (hi:=763548930) (u:=2988) (v:=5272) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank581773FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17188834820:ℕ).primeCounting=763319605 := c517 h0 h1
theorem rank581767FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17189012095:ℕ).primeCounting=763327195 := c519 h0 h1
theorem rank581753FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17189425752:ℕ).primeCounting=763344678 := c523 h0 h1
theorem rank581743FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17189721234:ℕ).primeCounting=763357268 := c527 h0 h1
theorem rank581731FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17190075825:ℕ).primeCounting=763372373 := c531 h0 h1
theorem rank581729FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17190134925:ℕ).primeCounting=763374874 := c532 h0 h1
theorem rank581701FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17190962367:ℕ).primeCounting=763410142 := c540 h0 h1
theorem rank581699FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17191021473:ℕ).primeCounting=763412651 := c541 h0 h1
theorem rank581687FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17191376118:ℕ).primeCounting=763427704 := c545 h0 h1
theorem rank581683FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17191494336:ℕ).primeCounting=763432725 := c547 h0 h1
theorem rank581663FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17192085451:ℕ).primeCounting=763457700 := c553 h0 h1
theorem rank581657FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17192262794:ℕ).primeCounting=763465348 := c555 h0 h1
theorem rank581639FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17192794843:ℕ).primeCounting=763488043 := c561 h0 h1
theorem rank581617FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17193445170:ℕ).primeCounting=763515488 := c567 h0 h1
theorem rank581599FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17193977293:ℕ).primeCounting=763538163 := c572 h0 h1
theorem rank581597FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17194036420:ℕ).primeCounting=763540670 := c574 h0 h1
end ConfirmedCensus17140408320To17643724800
