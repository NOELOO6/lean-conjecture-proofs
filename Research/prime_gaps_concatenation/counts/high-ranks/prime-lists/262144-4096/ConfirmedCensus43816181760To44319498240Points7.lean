module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c480 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872460800=1870278093 :=
  positive_midpoint (a:=43868774400) (b:=43872460800) (c:=43876392960) (lo:=1870127671) (mid:=1870278093) (hi:=1870439039) (u:=150422) (v:=160946) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870494720=1870197741 :=
  positive_midpoint (a:=43868774400) (b:=43870494720) (c:=43872460800) (lo:=1870127671) (mid:=1870197741) (hi:=1870278093) (u:=70070) (v:=80352) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869634560=1870162665 :=
  positive_midpoint (a:=43868774400) (b:=43869634560) (c:=43870494720) (lo:=1870127671) (mid:=1870162665) (hi:=1870197741) (u:=34994) (v:=35076) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869143040=1870142702 :=
  positive_midpoint (a:=43868774400) (b:=43869143040) (c:=43869634560) (lo:=1870127671) (mid:=1870142702) (hi:=1870162665) (u:=15031) (v:=19963) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869020160=1870137693 :=
  positive_midpoint (a:=43868774400) (b:=43869020160) (c:=43869143040) (lo:=1870127671) (mid:=1870137693) (hi:=1870142702) (u:=10022) (v:=5009) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43868897280=1870132646 :=
  positive_midpoint (a:=43868774400) (b:=43868897280) (c:=43869020160) (lo:=1870127671) (mid:=1870132646) (hi:=1870137693) (u:=4975) (v:=5047) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869077127=1870140028 :=
  positive_midpoint (a:=43869020160) (b:=43869077127) (c:=43869143040) (lo:=1870137693) (mid:=1870140028) (hi:=1870142702) (u:=2335) (v:=2674) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869388800=1870152622 :=
  positive_midpoint (a:=43869143040) (b:=43869388800) (c:=43869634560) (lo:=1870142702) (mid:=1870152622) (hi:=1870162665) (u:=9920) (v:=10043) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869265920=1870147666 :=
  positive_midpoint (a:=43869143040) (b:=43869265920) (c:=43869388800) (lo:=1870142702) (mid:=1870147666) (hi:=1870152622) (u:=4964) (v:=4956) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869511680=1870157619 :=
  positive_midpoint (a:=43869388800) (b:=43869511680) (c:=43869634560) (lo:=1870152622) (mid:=1870157619) (hi:=1870162665) (u:=4997) (v:=5046) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870003200=1870177659 :=
  positive_midpoint (a:=43869634560) (b:=43870003200) (c:=43870494720) (lo:=1870162665) (mid:=1870177659) (hi:=1870197741) (u:=14994) (v:=20082) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869846939=1870171304 :=
  positive_midpoint (a:=43869634560) (b:=43869846939) (c:=43870003200) (lo:=1870162665) (mid:=1870171304) (hi:=1870177659) (u:=8639) (v:=6355) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869757440=1870167612 :=
  positive_midpoint (a:=43869634560) (b:=43869757440) (c:=43869846939) (lo:=1870162665) (mid:=1870167612) (hi:=1870171304) (u:=4947) (v:=3692) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43869880320=1870172693 :=
  positive_midpoint (a:=43869846939) (b:=43869880320) (c:=43870003200) (lo:=1870171304) (mid:=1870172693) (hi:=1870177659) (u:=1389) (v:=4966) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870248960=1870187722 :=
  positive_midpoint (a:=43870003200) (b:=43870248960) (c:=43870494720) (lo:=1870177659) (mid:=1870187722) (hi:=1870197741) (u:=10063) (v:=10019) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870126080=1870182678 :=
  positive_midpoint (a:=43870003200) (b:=43870126080) (c:=43870248960) (lo:=1870177659) (mid:=1870182678) (hi:=1870187722) (u:=5019) (v:=5044) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870371840=1870192755 :=
  positive_midpoint (a:=43870248960) (b:=43870371840) (c:=43870494720) (lo:=1870187722) (mid:=1870192755) (hi:=1870197741) (u:=5033) (v:=4986) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871477760=1870237969 :=
  positive_midpoint (a:=43870494720) (b:=43871477760) (c:=43872460800) (lo:=1870197741) (mid:=1870237969) (hi:=1870278093) (u:=40228) (v:=40124) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870986240=1870217710 :=
  positive_midpoint (a:=43870494720) (b:=43870986240) (c:=43871477760) (lo:=1870197741) (mid:=1870217710) (hi:=1870237969) (u:=19969) (v:=20259) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870740480=1870207786 :=
  positive_midpoint (a:=43870494720) (b:=43870740480) (c:=43870986240) (lo:=1870197741) (mid:=1870207786) (hi:=1870217710) (u:=10045) (v:=9924) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870617600=1870202756 :=
  positive_midpoint (a:=43870494720) (b:=43870617600) (c:=43870740480) (lo:=1870197741) (mid:=1870202756) (hi:=1870207786) (u:=5015) (v:=5030) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43870863360=1870212764 :=
  positive_midpoint (a:=43870740480) (b:=43870863360) (c:=43870986240) (lo:=1870207786) (mid:=1870212764) (hi:=1870217710) (u:=4978) (v:=4946) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871232000=1870227882 :=
  positive_midpoint (a:=43870986240) (b:=43871232000) (c:=43871477760) (lo:=1870217710) (mid:=1870227882) (hi:=1870237969) (u:=10172) (v:=10087) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871109120=1870222789 :=
  positive_midpoint (a:=43870986240) (b:=43871109120) (c:=43871232000) (lo:=1870217710) (mid:=1870222789) (hi:=1870227882) (u:=5079) (v:=5093) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871354880=1870232938 :=
  positive_midpoint (a:=43871232000) (b:=43871354880) (c:=43871477760) (lo:=1870227882) (mid:=1870232938) (hi:=1870237969) (u:=5056) (v:=5031) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871969280=1870258039 :=
  positive_midpoint (a:=43871477760) (b:=43871969280) (c:=43872460800) (lo:=1870237969) (mid:=1870258039) (hi:=1870278093) (u:=20070) (v:=20054) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871723520=1870248127 :=
  positive_midpoint (a:=43871477760) (b:=43871723520) (c:=43871969280) (lo:=1870237969) (mid:=1870248127) (hi:=1870258039) (u:=10158) (v:=9912) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871600640=1870243013 :=
  positive_midpoint (a:=43871477760) (b:=43871600640) (c:=43871723520) (lo:=1870237969) (mid:=1870243013) (hi:=1870248127) (u:=5044) (v:=5114) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43871846400=1870253059 :=
  positive_midpoint (a:=43871723520) (b:=43871846400) (c:=43871969280) (lo:=1870248127) (mid:=1870253059) (hi:=1870258039) (u:=4932) (v:=4980) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872215040=1870268019 :=
  positive_midpoint (a:=43871969280) (b:=43872215040) (c:=43872460800) (lo:=1870258039) (mid:=1870268019) (hi:=1870278093) (u:=9980) (v:=10074) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872092160=1870263047 :=
  positive_midpoint (a:=43871969280) (b:=43872092160) (c:=43872215040) (lo:=1870258039) (mid:=1870263047) (hi:=1870268019) (u:=5008) (v:=4972) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872337920=1870273032 :=
  positive_midpoint (a:=43872215040) (b:=43872337920) (c:=43872460800) (lo:=1870268019) (mid:=1870273032) (hi:=1870278093) (u:=5013) (v:=5061) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874426880=1870358272 :=
  positive_midpoint (a:=43872460800) (b:=43874426880) (c:=43876392960) (lo:=1870278093) (mid:=1870358272) (hi:=1870439039) (u:=80179) (v:=80767) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873443840=1870318221 :=
  positive_midpoint (a:=43872460800) (b:=43873443840) (c:=43874426880) (lo:=1870278093) (mid:=1870318221) (hi:=1870358272) (u:=40128) (v:=40051) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872952320=1870298197 :=
  positive_midpoint (a:=43872460800) (b:=43872952320) (c:=43873443840) (lo:=1870278093) (mid:=1870298197) (hi:=1870318221) (u:=20104) (v:=20024) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872706560=1870288102 :=
  positive_midpoint (a:=43872460800) (b:=43872706560) (c:=43872952320) (lo:=1870278093) (mid:=1870288102) (hi:=1870298197) (u:=10009) (v:=10095) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872583680=1870283082 :=
  positive_midpoint (a:=43872460800) (b:=43872583680) (c:=43872706560) (lo:=1870278093) (mid:=1870283082) (hi:=1870288102) (u:=4989) (v:=5020) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43872829440=1870293147 :=
  positive_midpoint (a:=43872706560) (b:=43872829440) (c:=43872952320) (lo:=1870288102) (mid:=1870293147) (hi:=1870298197) (u:=5045) (v:=5050) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873198080=1870308223 :=
  positive_midpoint (a:=43872952320) (b:=43873198080) (c:=43873443840) (lo:=1870298197) (mid:=1870308223) (hi:=1870318221) (u:=10026) (v:=9998) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873075200=1870303217 :=
  positive_midpoint (a:=43872952320) (b:=43873075200) (c:=43873198080) (lo:=1870298197) (mid:=1870303217) (hi:=1870308223) (u:=5020) (v:=5006) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873320960=1870313247 :=
  positive_midpoint (a:=43873198080) (b:=43873320960) (c:=43873443840) (lo:=1870308223) (mid:=1870313247) (hi:=1870318221) (u:=5024) (v:=4974) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873935360=1870338279 :=
  positive_midpoint (a:=43873443840) (b:=43873935360) (c:=43874426880) (lo:=1870318221) (mid:=1870338279) (hi:=1870358272) (u:=20058) (v:=19993) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873689600=1870328206 :=
  positive_midpoint (a:=43873443840) (b:=43873689600) (c:=43873935360) (lo:=1870318221) (mid:=1870328206) (hi:=1870338279) (u:=9985) (v:=10073) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873566720=1870323150 :=
  positive_midpoint (a:=43873443840) (b:=43873566720) (c:=43873689600) (lo:=1870318221) (mid:=1870323150) (hi:=1870328206) (u:=4929) (v:=5056) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43873812480=1870333276 :=
  positive_midpoint (a:=43873689600) (b:=43873812480) (c:=43873935360) (lo:=1870328206) (mid:=1870333276) (hi:=1870338279) (u:=5070) (v:=5003) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874181120=1870348283 :=
  positive_midpoint (a:=43873935360) (b:=43874181120) (c:=43874426880) (lo:=1870338279) (mid:=1870348283) (hi:=1870358272) (u:=10004) (v:=9989) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874058240=1870343292 :=
  positive_midpoint (a:=43873935360) (b:=43874058240) (c:=43874181120) (lo:=1870338279) (mid:=1870343292) (hi:=1870348283) (u:=5013) (v:=4991) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874304000=1870353289 :=
  positive_midpoint (a:=43874181120) (b:=43874304000) (c:=43874426880) (lo:=1870348283) (mid:=1870353289) (hi:=1870358272) (u:=5006) (v:=4983) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875409920=1870398673 :=
  positive_midpoint (a:=43874426880) (b:=43875409920) (c:=43876392960) (lo:=1870358272) (mid:=1870398673) (hi:=1870439039) (u:=40401) (v:=40366) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874918400=1870378359 :=
  positive_midpoint (a:=43874426880) (b:=43874918400) (c:=43875409920) (lo:=1870358272) (mid:=1870378359) (hi:=1870398673) (u:=20087) (v:=20314) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874672640=1870368330 :=
  positive_midpoint (a:=43874426880) (b:=43874672640) (c:=43874918400) (lo:=1870358272) (mid:=1870368330) (hi:=1870378359) (u:=10058) (v:=10029) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874549760=1870363285 :=
  positive_midpoint (a:=43874426880) (b:=43874549760) (c:=43874672640) (lo:=1870358272) (mid:=1870363285) (hi:=1870368330) (u:=5013) (v:=5045) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43874795520=1870373337 :=
  positive_midpoint (a:=43874672640) (b:=43874795520) (c:=43874918400) (lo:=1870368330) (mid:=1870373337) (hi:=1870378359) (u:=5007) (v:=5022) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875164160=1870388457 :=
  positive_midpoint (a:=43874918400) (b:=43875164160) (c:=43875409920) (lo:=1870378359) (mid:=1870388457) (hi:=1870398673) (u:=10098) (v:=10216) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875041280=1870383404 :=
  positive_midpoint (a:=43874918400) (b:=43875041280) (c:=43875164160) (lo:=1870378359) (mid:=1870383404) (hi:=1870388457) (u:=5045) (v:=5053) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875287040=1870393570 :=
  positive_midpoint (a:=43875164160) (b:=43875287040) (c:=43875409920) (lo:=1870388457) (mid:=1870393570) (hi:=1870398673) (u:=5113) (v:=5103) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875901440=1870418802 :=
  positive_midpoint (a:=43875409920) (b:=43875901440) (c:=43876392960) (lo:=1870398673) (mid:=1870418802) (hi:=1870439039) (u:=20129) (v:=20237) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875655680=1870408802 :=
  positive_midpoint (a:=43875409920) (b:=43875655680) (c:=43875901440) (lo:=1870398673) (mid:=1870408802) (hi:=1870418802) (u:=10129) (v:=10000) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875532800=1870403739 :=
  positive_midpoint (a:=43875409920) (b:=43875532800) (c:=43875655680) (lo:=1870398673) (mid:=1870403739) (hi:=1870408802) (u:=5066) (v:=5063) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43875778560=1870413813 :=
  positive_midpoint (a:=43875655680) (b:=43875778560) (c:=43875901440) (lo:=1870408802) (mid:=1870413813) (hi:=1870418802) (u:=5011) (v:=4989) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43876147200=1870428943 :=
  positive_midpoint (a:=43875901440) (b:=43876147200) (c:=43876392960) (lo:=1870418802) (mid:=1870428943) (hi:=1870439039) (u:=10141) (v:=10096) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43876024320=1870423897 :=
  positive_midpoint (a:=43875901440) (b:=43876024320) (c:=43876147200) (lo:=1870418802) (mid:=1870423897) (hi:=1870428943) (u:=5095) (v:=5046) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43876270080=1870433991 :=
  positive_midpoint (a:=43876147200) (b:=43876270080) (c:=43876392960) (lo:=1870428943) (mid:=1870433991) (hi:=1870439039) (u:=5048) (v:=5048) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank227951FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43869077126:ℕ).primeCounting=1870140028 := c451 h0 h1
theorem rank227947FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43869846938:ℕ).primeCounting=1870171304 := c458 h0 h1
end ConfirmedCensus43816181760To44319498240
