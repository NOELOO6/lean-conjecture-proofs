module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c416 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698278400=869482773 :=
  positive_midpoint (a:=19695083520) (b:=19698278400) (c:=19701473280) (lo:=869347946) (mid:=869482773) (hi:=869617489) (u:=134827) (v:=134716) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696787651=869420082 :=
  positive_midpoint (a:=19695083520) (b:=19696787651) (c:=19698278400) (lo:=869347946) (mid:=869420082) (hi:=869482773) (u:=72136) (v:=62691) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695943680=869384480 :=
  positive_midpoint (a:=19695083520) (b:=19695943680) (c:=19696787651) (lo:=869347946) (mid:=869384480) (hi:=869420082) (u:=36534) (v:=35602) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695575040=869368847 :=
  positive_midpoint (a:=19695083520) (b:=19695575040) (c:=19695943680) (lo:=869347946) (mid:=869368847) (hi:=869384480) (u:=20901) (v:=15633) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695329280=869358400 :=
  positive_midpoint (a:=19695083520) (b:=19695329280) (c:=19695575040) (lo:=869347946) (mid:=869358400) (hi:=869368847) (u:=10454) (v:=10447) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695206400=869353169 :=
  positive_midpoint (a:=19695083520) (b:=19695206400) (c:=19695329280) (lo:=869347946) (mid:=869353169) (hi:=869358400) (u:=5223) (v:=5231) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695452160=869363693 :=
  positive_midpoint (a:=19695329280) (b:=19695452160) (c:=19695575040) (lo:=869358400) (mid:=869363693) (hi:=869368847) (u:=5293) (v:=5154) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695820800=869379221 :=
  positive_midpoint (a:=19695575040) (b:=19695820800) (c:=19695943680) (lo:=869368847) (mid:=869379221) (hi:=869384480) (u:=10374) (v:=5259) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695697920=869374040 :=
  positive_midpoint (a:=19695575040) (b:=19695697920) (c:=19695820800) (lo:=869368847) (mid:=869374040) (hi:=869379221) (u:=5193) (v:=5181) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19695934169=869384080 :=
  positive_midpoint (a:=19695820800) (b:=19695934169) (c:=19695943680) (lo:=869379221) (mid:=869384080) (hi:=869384480) (u:=4859) (v:=400) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696312320=869399925 :=
  positive_midpoint (a:=19695943680) (b:=19696312320) (c:=19696787651) (lo:=869384480) (mid:=869399925) (hi:=869420082) (u:=15445) (v:=20157) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696166929=869393770 :=
  positive_midpoint (a:=19695943680) (b:=19696166929) (c:=19696312320) (lo:=869384480) (mid:=869393770) (hi:=869399925) (u:=9290) (v:=6155) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696066560=869389548 :=
  positive_midpoint (a:=19695943680) (b:=19696066560) (c:=19696166929) (lo:=869384480) (mid:=869389548) (hi:=869393770) (u:=5068) (v:=4222) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696189440=869394755 :=
  positive_midpoint (a:=19696166929) (b:=19696189440) (c:=19696312320) (lo:=869393770) (mid:=869394755) (hi:=869399925) (u:=985) (v:=5170) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696558080=869410325 :=
  positive_midpoint (a:=19696312320) (b:=19696558080) (c:=19696787651) (lo:=869399925) (mid:=869410325) (hi:=869420082) (u:=10400) (v:=9757) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696435200=869405064 :=
  positive_midpoint (a:=19696312320) (b:=19696435200) (c:=19696558080) (lo:=869399925) (mid:=869405064) (hi:=869410325) (u:=5139) (v:=5261) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696680960=869415536 :=
  positive_midpoint (a:=19696558080) (b:=19696680960) (c:=19696787651) (lo:=869410325) (mid:=869415536) (hi:=869420082) (u:=5211) (v:=4546) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697541120=869451862 :=
  positive_midpoint (a:=19696787651) (b:=19697541120) (c:=19698278400) (lo:=869420082) (mid:=869451862) (hi:=869482773) (u:=31780) (v:=30911) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697049600=869431151 :=
  positive_midpoint (a:=19696787651) (b:=19697049600) (c:=19697541120) (lo:=869420082) (mid:=869431151) (hi:=869451862) (u:=11069) (v:=20711) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696926720=869425929 :=
  positive_midpoint (a:=19696787651) (b:=19696926720) (c:=19697049600) (lo:=869420082) (mid:=869425929) (hi:=869431151) (u:=5847) (v:=5222) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19696803840=869420762 :=
  positive_midpoint (a:=19696787651) (b:=19696803840) (c:=19696926720) (lo:=869420082) (mid:=869420762) (hi:=869425929) (u:=680) (v:=5167) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697020432=869429894 :=
  positive_midpoint (a:=19696926720) (b:=19697020432) (c:=19697049600) (lo:=869425929) (mid:=869429894) (hi:=869431151) (u:=3965) (v:=1257) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697295360=869441529 :=
  positive_midpoint (a:=19697049600) (b:=19697295360) (c:=19697541120) (lo:=869431151) (mid:=869441529) (hi:=869451862) (u:=10378) (v:=10333) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697172480=869436347 :=
  positive_midpoint (a:=19697049600) (b:=19697172480) (c:=19697295360) (lo:=869431151) (mid:=869436347) (hi:=869441529) (u:=5196) (v:=5182) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697418240=869446675 :=
  positive_midpoint (a:=19697295360) (b:=19697418240) (c:=19697541120) (lo:=869441529) (mid:=869446675) (hi:=869451862) (u:=5146) (v:=5187) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697909760=869467220 :=
  positive_midpoint (a:=19697541120) (b:=19697909760) (c:=19698278400) (lo:=869451862) (mid:=869467220) (hi:=869482773) (u:=15358) (v:=15553) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697718808=869459233 :=
  positive_midpoint (a:=19697541120) (b:=19697718808) (c:=19697909760) (lo:=869451862) (mid:=869459233) (hi:=869467220) (u:=7371) (v:=7987) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697664000=869456987 :=
  positive_midpoint (a:=19697541120) (b:=19697664000) (c:=19697718808) (lo:=869451862) (mid:=869456987) (hi:=869459233) (u:=5125) (v:=2246) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697786880=869462087 :=
  positive_midpoint (a:=19697718808) (b:=19697786880) (c:=19697909760) (lo:=869459233) (mid:=869462087) (hi:=869467220) (u:=2854) (v:=5133) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698032640=869472423 :=
  positive_midpoint (a:=19697909760) (b:=19698032640) (c:=19698278400) (lo:=869467220) (mid:=869472423) (hi:=869482773) (u:=5203) (v:=10350) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19697951611=869468990 :=
  positive_midpoint (a:=19697909760) (b:=19697951611) (c:=19698032640) (lo:=869467220) (mid:=869468990) (hi:=869472423) (u:=1770) (v:=3433) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698155520=869477608 :=
  positive_midpoint (a:=19698032640) (b:=19698155520) (c:=19698278400) (lo:=869472423) (mid:=869477608) (hi:=869482773) (u:=5185) (v:=5165) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699998720=869555520 :=
  positive_midpoint (a:=19698278400) (b:=19699998720) (c:=19701473280) (lo:=869482773) (mid:=869555520) (hi:=869617489) (u:=72747) (v:=61969) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699138560=869519274 :=
  positive_midpoint (a:=19698278400) (b:=19699138560) (c:=19699998720) (lo:=869482773) (mid:=869519274) (hi:=869555520) (u:=36501) (v:=36246) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698769920=869503612 :=
  positive_midpoint (a:=19698278400) (b:=19698769920) (c:=19699138560) (lo:=869482773) (mid:=869503612) (hi:=869519274) (u:=20839) (v:=15662) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698524160=869493239 :=
  positive_midpoint (a:=19698278400) (b:=19698524160) (c:=19698769920) (lo:=869482773) (mid:=869493239) (hi:=869503612) (u:=10466) (v:=10373) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698401280=869488018 :=
  positive_midpoint (a:=19698278400) (b:=19698401280) (c:=19698524160) (lo:=869482773) (mid:=869488018) (hi:=869493239) (u:=5245) (v:=5221) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698647040=869498457 :=
  positive_midpoint (a:=19698524160) (b:=19698647040) (c:=19698769920) (lo:=869493239) (mid:=869498457) (hi:=869503612) (u:=5218) (v:=5155) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698960486=869511672 :=
  positive_midpoint (a:=19698769920) (b:=19698960486) (c:=19699138560) (lo:=869503612) (mid:=869511672) (hi:=869519274) (u:=8060) (v:=7602) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19698892800=869508796 :=
  positive_midpoint (a:=19698769920) (b:=19698892800) (c:=19698960486) (lo:=869503612) (mid:=869508796) (hi:=869511672) (u:=5184) (v:=2876) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699015680=869514049 :=
  positive_midpoint (a:=19698960486) (b:=19699015680) (c:=19699138560) (lo:=869511672) (mid:=869514049) (hi:=869519274) (u:=2377) (v:=5225) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699507200=869534729 :=
  positive_midpoint (a:=19699138560) (b:=19699507200) (c:=19699998720) (lo:=869519274) (mid:=869534729) (hi:=869555520) (u:=15455) (v:=20791) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699348543=869528075 :=
  positive_midpoint (a:=19699138560) (b:=19699348543) (c:=19699507200) (lo:=869519274) (mid:=869528075) (hi:=869534729) (u:=8801) (v:=6654) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699261440=869524413 :=
  positive_midpoint (a:=19699138560) (b:=19699261440) (c:=19699348543) (lo:=869519274) (mid:=869524413) (hi:=869528075) (u:=5139) (v:=3662) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699384320=869529545 :=
  positive_midpoint (a:=19699348543) (b:=19699384320) (c:=19699507200) (lo:=869528075) (mid:=869529545) (hi:=869534729) (u:=1470) (v:=5184) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699752960=869545177 :=
  positive_midpoint (a:=19699507200) (b:=19699752960) (c:=19699998720) (lo:=869534729) (mid:=869545177) (hi:=869555520) (u:=10448) (v:=10343) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699630080=869539997 :=
  positive_midpoint (a:=19699507200) (b:=19699630080) (c:=19699752960) (lo:=869534729) (mid:=869539997) (hi:=869545177) (u:=5268) (v:=5180) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19699875840=869550359 :=
  positive_midpoint (a:=19699752960) (b:=19699875840) (c:=19699998720) (lo:=869545177) (mid:=869550359) (hi:=869555520) (u:=5182) (v:=5161) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700736000=869586535 :=
  positive_midpoint (a:=19699998720) (b:=19700736000) (c:=19701473280) (lo:=869555520) (mid:=869586535) (hi:=869617489) (u:=31015) (v:=30954) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700367360=869571049 :=
  positive_midpoint (a:=19699998720) (b:=19700367360) (c:=19700736000) (lo:=869555520) (mid:=869571049) (hi:=869586535) (u:=15529) (v:=15486) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700244480=869565870 :=
  positive_midpoint (a:=19699998720) (b:=19700244480) (c:=19700367360) (lo:=869555520) (mid:=869565870) (hi:=869571049) (u:=10350) (v:=5179) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700121600=869560683 :=
  positive_midpoint (a:=19699998720) (b:=19700121600) (c:=19700244480) (lo:=869555520) (mid:=869560683) (hi:=869565870) (u:=5163) (v:=5187) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700279941=869567392 :=
  positive_midpoint (a:=19700244480) (b:=19700279941) (c:=19700367360) (lo:=869565870) (mid:=869567392) (hi:=869571049) (u:=1522) (v:=3657) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700590427=869580474 :=
  positive_midpoint (a:=19700367360) (b:=19700590427) (c:=19700736000) (lo:=869571049) (mid:=869580474) (hi:=869586535) (u:=9425) (v:=6061) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700490240=869576225 :=
  positive_midpoint (a:=19700367360) (b:=19700490240) (c:=19700590427) (lo:=869571049) (mid:=869576225) (hi:=869580474) (u:=5176) (v:=4249) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700613120=869581386 :=
  positive_midpoint (a:=19700590427) (b:=19700613120) (c:=19700736000) (lo:=869580474) (mid:=869581386) (hi:=869586535) (u:=912) (v:=5149) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700981760=869596842 :=
  positive_midpoint (a:=19700736000) (b:=19700981760) (c:=19701473280) (lo:=869586535) (mid:=869596842) (hi:=869617489) (u:=10307) (v:=20647) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700858880=869591658 :=
  positive_midpoint (a:=19700736000) (b:=19700858880) (c:=19700981760) (lo:=869586535) (mid:=869591658) (hi:=869596842) (u:=5123) (v:=5184) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700823298=869590126 :=
  positive_midpoint (a:=19700736000) (b:=19700823298) (c:=19700858880) (lo:=869586535) (mid:=869590126) (hi:=869591658) (u:=3591) (v:=1532) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19700978548=869596719 :=
  positive_midpoint (a:=19700858880) (b:=19700978548) (c:=19700981760) (lo:=869591658) (mid:=869596719) (hi:=869596842) (u:=5061) (v:=123) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701227520=869607205 :=
  positive_midpoint (a:=19700981760) (b:=19701227520) (c:=19701473280) (lo:=869596842) (mid:=869607205) (hi:=869617489) (u:=10363) (v:=10284) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701104640=869602034 :=
  positive_midpoint (a:=19700981760) (b:=19701104640) (c:=19701227520) (lo:=869596842) (mid:=869602034) (hi:=869607205) (u:=5192) (v:=5171) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701350400=869612279 :=
  positive_midpoint (a:=19701227520) (b:=19701350400) (c:=19701473280) (lo:=869607205) (mid:=869612279) (hi:=869617489) (u:=5074) (v:=5210) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank507719FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19695934168:ℕ).primeCounting=869384080 := c391 h0 h1
theorem rank507713FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19696166928:ℕ).primeCounting=869393770 := c394 h0 h1
theorem rank507697FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19696787650:ℕ).primeCounting=869420082 := c400 h0 h1
theorem rank507691FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19697020431:ℕ).primeCounting=869429894 := c403 h0 h1
theorem rank507673FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19697718807:ℕ).primeCounting=869459233 := c410 h0 h1
theorem rank507667FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19697951610:ℕ).primeCounting=869468990 := c413 h0 h1
theorem rank507641FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19698960485:ℕ).primeCounting=869511672 := c422 h0 h1
theorem rank507631FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19699348542:ℕ).primeCounting=869528075 := c426 h0 h1
theorem rank507607FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19700279940:ℕ).primeCounting=869567392 := c435 h0 h1
theorem rank507599FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19700590426:ℕ).primeCounting=869580474 := c438 h0 h1
theorem rank507593FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19700823297:ℕ).primeCounting=869590126 := c441 h0 h1
theorem rank507589FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19700978547:ℕ).primeCounting=869596719 := c443 h0 h1
end ConfirmedCensus19656990720To20160307200
