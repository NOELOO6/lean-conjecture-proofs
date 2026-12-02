module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c416 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691153920=826947303 :=
  positive_midpoint (a:=18687990911) (b:=18691153920) (c:=18694471680) (lo:=826813277) (mid:=826947303) (hi:=827087537) (u:=134026) (v:=140234) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689679360=826884776 :=
  positive_midpoint (a:=18687990911) (b:=18689679360) (c:=18691153920) (lo:=826813277) (mid:=826884776) (hi:=826947303) (u:=71499) (v:=62527) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688819200=826848319 :=
  positive_midpoint (a:=18687990911) (b:=18688819200) (c:=18689679360) (lo:=826813277) (mid:=826848319) (hi:=826884776) (u:=35042) (v:=36457) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688327680=826827524 :=
  positive_midpoint (a:=18687990911) (b:=18688327680) (c:=18688819200) (lo:=826813277) (mid:=826827524) (hi:=826848319) (u:=14247) (v:=20795) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688130608=826819189 :=
  positive_midpoint (a:=18687990911) (b:=18688130608) (c:=18688327680) (lo:=826813277) (mid:=826819189) (hi:=826827524) (u:=5912) (v:=8335) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688081920=826817146 :=
  positive_midpoint (a:=18687990911) (b:=18688081920) (c:=18688130608) (lo:=826813277) (mid:=826817146) (hi:=826819189) (u:=3869) (v:=2043) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688204800=826822304 :=
  positive_midpoint (a:=18688130608) (b:=18688204800) (c:=18688327680) (lo:=826819189) (mid:=826822304) (hi:=826827524) (u:=3115) (v:=5220) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688573440=826837982 :=
  positive_midpoint (a:=18688327680) (b:=18688573440) (c:=18688819200) (lo:=826827524) (mid:=826837982) (hi:=826848319) (u:=10458) (v:=10337) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688450560=826832758 :=
  positive_midpoint (a:=18688327680) (b:=18688450560) (c:=18688573440) (lo:=826827524) (mid:=826832758) (hi:=826837982) (u:=5234) (v:=5224) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688696320=826843135 :=
  positive_midpoint (a:=18688573440) (b:=18688696320) (c:=18688819200) (lo:=826837982) (mid:=826843135) (hi:=826848319) (u:=5153) (v:=5184) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689310720=826869225 :=
  positive_midpoint (a:=18688819200) (b:=18689310720) (c:=18689679360) (lo:=826848319) (mid:=826869225) (hi:=826884776) (u:=20906) (v:=15551) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689064960=826858796 :=
  positive_midpoint (a:=18688819200) (b:=18689064960) (c:=18689310720) (lo:=826848319) (mid:=826858796) (hi:=826869225) (u:=10477) (v:=10429) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18688942080=826853562 :=
  positive_midpoint (a:=18688819200) (b:=18688942080) (c:=18689064960) (lo:=826848319) (mid:=826853562) (hi:=826858796) (u:=5243) (v:=5234) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689187840=826864046 :=
  positive_midpoint (a:=18689064960) (b:=18689187840) (c:=18689310720) (lo:=826858796) (mid:=826864046) (hi:=826869225) (u:=5250) (v:=5179) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689457838=826875595 :=
  positive_midpoint (a:=18689310720) (b:=18689457838) (c:=18689679360) (lo:=826869225) (mid:=826875595) (hi:=826884776) (u:=6370) (v:=9181) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689433600=826874579 :=
  positive_midpoint (a:=18689310720) (b:=18689433600) (c:=18689457838) (lo:=826869225) (mid:=826874579) (hi:=826875595) (u:=5354) (v:=1016) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689556480=826879729 :=
  positive_midpoint (a:=18689457838) (b:=18689556480) (c:=18689679360) (lo:=826875595) (mid:=826879729) (hi:=826884776) (u:=4134) (v:=5047) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690435918=826916865 :=
  positive_midpoint (a:=18689679360) (b:=18690435918) (c:=18691153920) (lo:=826884776) (mid:=826916865) (hi:=826947303) (u:=32089) (v:=30438) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690170880=826905642 :=
  positive_midpoint (a:=18689679360) (b:=18690170880) (c:=18690435918) (lo:=826884776) (mid:=826905642) (hi:=826916865) (u:=20866) (v:=11223) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689925120=826895195 :=
  positive_midpoint (a:=18689679360) (b:=18689925120) (c:=18690170880) (lo:=826884776) (mid:=826895195) (hi:=826905642) (u:=10419) (v:=10447) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18689802240=826890005 :=
  positive_midpoint (a:=18689679360) (b:=18689802240) (c:=18689925120) (lo:=826884776) (mid:=826890005) (hi:=826895195) (u:=5229) (v:=5190) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690048000=826900442 :=
  positive_midpoint (a:=18689925120) (b:=18690048000) (c:=18690170880) (lo:=826895195) (mid:=826900442) (hi:=826905642) (u:=5247) (v:=5200) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690296186=826910931 :=
  positive_midpoint (a:=18690170880) (b:=18690296186) (c:=18690435918) (lo:=826905642) (mid:=826910931) (hi:=826916865) (u:=5289) (v:=5934) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690293760=826910830 :=
  positive_midpoint (a:=18690170880) (b:=18690293760) (c:=18690296186) (lo:=826905642) (mid:=826910830) (hi:=826910931) (u:=5188) (v:=101) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690416640=826916057 :=
  positive_midpoint (a:=18690296186) (b:=18690416640) (c:=18690435918) (lo:=826910931) (mid:=826916057) (hi:=826916865) (u:=5126) (v:=808) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690908160=826936921 :=
  positive_midpoint (a:=18690435918) (b:=18690908160) (c:=18691153920) (lo:=826916865) (mid:=826936921) (hi:=826947303) (u:=20056) (v:=10382) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690662400=826926468 :=
  positive_midpoint (a:=18690435918) (b:=18690662400) (c:=18690908160) (lo:=826916865) (mid:=826926468) (hi:=826936921) (u:=9603) (v:=10453) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690539520=826921268 :=
  positive_midpoint (a:=18690435918) (b:=18690539520) (c:=18690662400) (lo:=826916865) (mid:=826921268) (hi:=826926468) (u:=4403) (v:=5200) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690785280=826931670 :=
  positive_midpoint (a:=18690662400) (b:=18690785280) (c:=18690908160) (lo:=826926468) (mid:=826931670) (hi:=826936921) (u:=5202) (v:=5251) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691031040=826942115 :=
  positive_midpoint (a:=18690908160) (b:=18691031040) (c:=18691153920) (lo:=826936921) (mid:=826942115) (hi:=826947303) (u:=5194) (v:=5188) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18690924996=826937628 :=
  positive_midpoint (a:=18690908160) (b:=18690924996) (c:=18691031040) (lo:=826936921) (mid:=826937628) (hi:=826942115) (u:=707) (v:=4487) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691134608=826946494 :=
  positive_midpoint (a:=18691031040) (b:=18691134608) (c:=18691153920) (lo:=826942115) (mid:=826946494) (hi:=826947303) (u:=4379) (v:=809) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692997120=827025178 :=
  positive_midpoint (a:=18691153920) (b:=18692997120) (c:=18694471680) (lo:=826947303) (mid:=827025178) (hi:=827087537) (u:=77875) (v:=62359) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692136960=826988852 :=
  positive_midpoint (a:=18691153920) (b:=18692136960) (c:=18692997120) (lo:=826947303) (mid:=826988852) (hi:=827025178) (u:=41549) (v:=36326) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691645440=826968045 :=
  positive_midpoint (a:=18691153920) (b:=18691645440) (c:=18692136960) (lo:=826947303) (mid:=826968045) (hi:=826988852) (u:=20742) (v:=20807) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691399680=826957588 :=
  positive_midpoint (a:=18691153920) (b:=18691399680) (c:=18691645440) (lo:=826947303) (mid:=826957588) (hi:=826968045) (u:=10285) (v:=10457) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691276800=826952484 :=
  positive_midpoint (a:=18691153920) (b:=18691276800) (c:=18691399680) (lo:=826947303) (mid:=826952484) (hi:=826957588) (u:=5181) (v:=5104) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691522560=826962882 :=
  positive_midpoint (a:=18691399680) (b:=18691522560) (c:=18691645440) (lo:=826957588) (mid:=826962882) (hi:=826968045) (u:=5294) (v:=5163) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691891200=826978454 :=
  positive_midpoint (a:=18691645440) (b:=18691891200) (c:=18692136960) (lo:=826968045) (mid:=826978454) (hi:=826988852) (u:=10409) (v:=10398) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18691768320=826973230 :=
  positive_midpoint (a:=18691645440) (b:=18691768320) (c:=18691891200) (lo:=826968045) (mid:=826973230) (hi:=826978454) (u:=5185) (v:=5224) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692014080=826983701 :=
  positive_midpoint (a:=18691891200) (b:=18692014080) (c:=18692136960) (lo:=826978454) (mid:=826983701) (hi:=826988852) (u:=5247) (v:=5151) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692602029=827008463 :=
  positive_midpoint (a:=18692136960) (b:=18692602029) (c:=18692997120) (lo:=826988852) (mid:=827008463) (hi:=827025178) (u:=19611) (v:=16715) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692382720=826999221 :=
  positive_midpoint (a:=18692136960) (b:=18692382720) (c:=18692602029) (lo:=826988852) (mid:=826999221) (hi:=827008463) (u:=10369) (v:=9242) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692259840=826994026 :=
  positive_midpoint (a:=18692136960) (b:=18692259840) (c:=18692382720) (lo:=826988852) (mid:=826994026) (hi:=826999221) (u:=5174) (v:=5195) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692505600=827004340 :=
  positive_midpoint (a:=18692382720) (b:=18692505600) (c:=18692602029) (lo:=826999221) (mid:=827004340) (hi:=827008463) (u:=5119) (v:=4123) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692751360=827014767 :=
  positive_midpoint (a:=18692602029) (b:=18692751360) (c:=18692997120) (lo:=827008463) (mid:=827014767) (hi:=827025178) (u:=6304) (v:=10411) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692628480=827009596 :=
  positive_midpoint (a:=18692602029) (b:=18692628480) (c:=18692751360) (lo:=827008463) (mid:=827009596) (hi:=827014767) (u:=1133) (v:=5171) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18692874240=827020030 :=
  positive_midpoint (a:=18692751360) (b:=18692874240) (c:=18692997120) (lo:=827014767) (mid:=827020030) (hi:=827025178) (u:=5263) (v:=5148) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693734400=827056304 :=
  positive_midpoint (a:=18692997120) (b:=18693734400) (c:=18694471680) (lo:=827025178) (mid:=827056304) (hi:=827087537) (u:=31126) (v:=31233) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693370770=827040947 :=
  positive_midpoint (a:=18692997120) (b:=18693370770) (c:=18693734400) (lo:=827025178) (mid:=827040947) (hi:=827056304) (u:=15769) (v:=15357) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693242880=827035548 :=
  positive_midpoint (a:=18692997120) (b:=18693242880) (c:=18693370770) (lo:=827025178) (mid:=827035548) (hi:=827040947) (u:=10370) (v:=5399) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693120000=827030356 :=
  positive_midpoint (a:=18692997120) (b:=18693120000) (c:=18693242880) (lo:=827025178) (mid:=827030356) (hi:=827035548) (u:=5178) (v:=5192) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693365760=827040716 :=
  positive_midpoint (a:=18693242880) (b:=18693365760) (c:=18693370770) (lo:=827035548) (mid:=827040716) (hi:=827040947) (u:=5168) (v:=231) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693580438=827049766 :=
  positive_midpoint (a:=18693370770) (b:=18693580438) (c:=18693734400) (lo:=827040947) (mid:=827049766) (hi:=827056304) (u:=8819) (v:=6538) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693488640=827045918 :=
  positive_midpoint (a:=18693370770) (b:=18693488640) (c:=18693580438) (lo:=827040947) (mid:=827045918) (hi:=827049766) (u:=4971) (v:=3848) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693611520=827051104 :=
  positive_midpoint (a:=18693580438) (b:=18693611520) (c:=18693734400) (lo:=827049766) (mid:=827051104) (hi:=827056304) (u:=1338) (v:=5200) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18694103040=827071945 :=
  positive_midpoint (a:=18693734400) (b:=18694103040) (c:=18694471680) (lo:=827056304) (mid:=827071945) (hi:=827087537) (u:=15641) (v:=15592) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693980160=827066771 :=
  positive_midpoint (a:=18693734400) (b:=18693980160) (c:=18694103040) (lo:=827056304) (mid:=827066771) (hi:=827071945) (u:=10467) (v:=5174) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693857280=827061493 :=
  positive_midpoint (a:=18693734400) (b:=18693857280) (c:=18693980160) (lo:=827056304) (mid:=827061493) (hi:=827066771) (u:=5189) (v:=5278) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18693999787=827067555 :=
  positive_midpoint (a:=18693980160) (b:=18693999787) (c:=18694103040) (lo:=827066771) (mid:=827067555) (hi:=827071945) (u:=784) (v:=4390) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18694279364=827079414 :=
  positive_midpoint (a:=18694103040) (b:=18694279364) (c:=18694471680) (lo:=827071945) (mid:=827079414) (hi:=827087537) (u:=7469) (v:=8123) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18694225920=827077143 :=
  positive_midpoint (a:=18694103040) (b:=18694225920) (c:=18694279364) (lo:=827071945) (mid:=827077143) (hi:=827079414) (u:=5198) (v:=2271) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18694348800=827082337 :=
  positive_midpoint (a:=18694279364) (b:=18694348800) (c:=18694471680) (lo:=827079414) (mid:=827082337) (hi:=827087537) (u:=2923) (v:=5200) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank535103FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18687990910:ℕ).primeCounting=826813277 := c384 h0 h1
theorem rank535099FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18688130607:ℕ).primeCounting=826819189 := c386 h0 h1
theorem rank535061FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18689457837:ℕ).primeCounting=826875595 := c398 h0 h1
theorem rank535037FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18690296185:ℕ).primeCounting=826910931 := c406 h0 h1
theorem rank535033FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18690435917:ℕ).primeCounting=826916865 := c408 h0 h1
theorem rank535019FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18690924995:ℕ).primeCounting=826937628 := c413 h0 h1
theorem rank535013FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18691134607:ℕ).primeCounting=826946494 := c415 h0 h1
theorem rank534971FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18692602028:ℕ).primeCounting=827008463 := c428 h0 h1
theorem rank534949FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18693370769:ℕ).primeCounting=827040947 := c436 h0 h1
theorem rank534943FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18693580437:ℕ).primeCounting=827049766 := c438 h0 h1
theorem rank534931FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18693999786:ℕ).primeCounting=827067555 := c443 h0 h1
theorem rank534923FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18694279363:ℕ).primeCounting=827079414 := c446 h0 h1
end ConfirmedCensus18650357760To19153674240
