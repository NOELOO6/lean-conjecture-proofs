module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24186839040To24690155520Boundaries
import ConfirmedCensus24186839040To24690155520Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem c416 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231936000=1059888522 :=
  positive_midpoint (a:=24228249600) (b:=24231936000) (c:=24235130880) (lo:=1059734326) (mid:=1059888522) (hi:=1060022481) (u:=154196) (v:=133959) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229969920=1059806056 :=
  positive_midpoint (a:=24228249600) (b:=24229969920) (c:=24231936000) (lo:=1059734326) (mid:=1059806056) (hi:=1059888522) (u:=71730) (v:=82466) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229109760=1059770079 :=
  positive_midpoint (a:=24228249600) (b:=24229109760) (c:=24229969920) (lo:=1059734326) (mid:=1059770079) (hi:=1059806056) (u:=35753) (v:=35977) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228618240=1059749655 :=
  positive_midpoint (a:=24228249600) (b:=24228618240) (c:=24229109760) (lo:=1059734326) (mid:=1059749655) (hi:=1059770079) (u:=15329) (v:=20424) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228386463=1059740105 :=
  positive_midpoint (a:=24228249600) (b:=24228386463) (c:=24228618240) (lo:=1059734326) (mid:=1059740105) (hi:=1059749655) (u:=5779) (v:=9550) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228372480=1059739487 :=
  positive_midpoint (a:=24228249600) (b:=24228372480) (c:=24228386463) (lo:=1059734326) (mid:=1059739487) (hi:=1059740105) (u:=5161) (v:=618) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228495360=1059744590 :=
  positive_midpoint (a:=24228386463) (b:=24228495360) (c:=24228618240) (lo:=1059740105) (mid:=1059744590) (hi:=1059749655) (u:=4485) (v:=5065) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228864000=1059759828 :=
  positive_midpoint (a:=24228618240) (b:=24228864000) (c:=24229109760) (lo:=1059749655) (mid:=1059759828) (hi:=1059770079) (u:=10173) (v:=10251) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228741120=1059754727 :=
  positive_midpoint (a:=24228618240) (b:=24228741120) (c:=24228864000) (lo:=1059749655) (mid:=1059754727) (hi:=1059759828) (u:=5072) (v:=5101) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24228986880=1059764996 :=
  positive_midpoint (a:=24228864000) (b:=24228986880) (c:=24229109760) (lo:=1059759828) (mid:=1059764996) (hi:=1059770079) (u:=5168) (v:=5083) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229601280=1059790667 :=
  positive_midpoint (a:=24229109760) (b:=24229601280) (c:=24229969920) (lo:=1059770079) (mid:=1059790667) (hi:=1059806056) (u:=20588) (v:=15389) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229355520=1059780330 :=
  positive_midpoint (a:=24229109760) (b:=24229355520) (c:=24229601280) (lo:=1059770079) (mid:=1059780330) (hi:=1059790667) (u:=10251) (v:=10337) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229232640=1059775263 :=
  positive_midpoint (a:=24229109760) (b:=24229232640) (c:=24229355520) (lo:=1059770079) (mid:=1059775263) (hi:=1059780330) (u:=5184) (v:=5067) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229478400=1059785509 :=
  positive_midpoint (a:=24229355520) (b:=24229478400) (c:=24229601280) (lo:=1059780330) (mid:=1059785509) (hi:=1059790667) (u:=5179) (v:=5158) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229724160=1059795773 :=
  positive_midpoint (a:=24229601280) (b:=24229724160) (c:=24229969920) (lo:=1059790667) (mid:=1059795773) (hi:=1059806056) (u:=5106) (v:=10283) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229677964=1059793873 :=
  positive_midpoint (a:=24229601280) (b:=24229677964) (c:=24229724160) (lo:=1059790667) (mid:=1059793873) (hi:=1059795773) (u:=3206) (v:=1900) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24229847040=1059800940 :=
  positive_midpoint (a:=24229724160) (b:=24229847040) (c:=24229969920) (lo:=1059795773) (mid:=1059800940) (hi:=1059806056) (u:=5167) (v:=5116) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230952960=1059847416 :=
  positive_midpoint (a:=24229969920) (b:=24230952960) (c:=24231936000) (lo:=1059806056) (mid:=1059847416) (hi:=1059888522) (u:=41360) (v:=41106) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230461440=1059826688 :=
  positive_midpoint (a:=24229969920) (b:=24230461440) (c:=24230952960) (lo:=1059806056) (mid:=1059826688) (hi:=1059847416) (u:=20632) (v:=20728) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230215680=1059816407 :=
  positive_midpoint (a:=24229969920) (b:=24230215680) (c:=24230461440) (lo:=1059806056) (mid:=1059816407) (hi:=1059826688) (u:=10351) (v:=10281) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230092800=1059811179 :=
  positive_midpoint (a:=24229969920) (b:=24230092800) (c:=24230215680) (lo:=1059806056) (mid:=1059811179) (hi:=1059816407) (u:=5123) (v:=5228) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230338560=1059821586 :=
  positive_midpoint (a:=24230215680) (b:=24230338560) (c:=24230461440) (lo:=1059816407) (mid:=1059821586) (hi:=1059826688) (u:=5179) (v:=5102) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230707200=1059837051 :=
  positive_midpoint (a:=24230461440) (b:=24230707200) (c:=24230952960) (lo:=1059826688) (mid:=1059837051) (hi:=1059847416) (u:=10363) (v:=10365) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230584320=1059831929 :=
  positive_midpoint (a:=24230461440) (b:=24230584320) (c:=24230707200) (lo:=1059826688) (mid:=1059831929) (hi:=1059837051) (u:=5241) (v:=5122) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24230830080=1059842182 :=
  positive_midpoint (a:=24230707200) (b:=24230830080) (c:=24230952960) (lo:=1059837051) (mid:=1059842182) (hi:=1059847416) (u:=5131) (v:=5234) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231444480=1059867942 :=
  positive_midpoint (a:=24230952960) (b:=24231444480) (c:=24231936000) (lo:=1059847416) (mid:=1059867942) (hi:=1059888522) (u:=20526) (v:=20580) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231198720=1059857704 :=
  positive_midpoint (a:=24230952960) (b:=24231198720) (c:=24231444480) (lo:=1059847416) (mid:=1059857704) (hi:=1059867942) (u:=10288) (v:=10238) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231075840=1059852546 :=
  positive_midpoint (a:=24230952960) (b:=24231075840) (c:=24231198720) (lo:=1059847416) (mid:=1059852546) (hi:=1059857704) (u:=5130) (v:=5158) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231321600=1059862771 :=
  positive_midpoint (a:=24231198720) (b:=24231321600) (c:=24231444480) (lo:=1059857704) (mid:=1059862771) (hi:=1059867942) (u:=5067) (v:=5171) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231690240=1059878174 :=
  positive_midpoint (a:=24231444480) (b:=24231690240) (c:=24231936000) (lo:=1059867942) (mid:=1059878174) (hi:=1059888522) (u:=10232) (v:=10348) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231567360=1059873069 :=
  positive_midpoint (a:=24231444480) (b:=24231567360) (c:=24231690240) (lo:=1059867942) (mid:=1059873069) (hi:=1059878174) (u:=5127) (v:=5105) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24231813120=1059883278 :=
  positive_midpoint (a:=24231690240) (b:=24231813120) (c:=24231936000) (lo:=1059878174) (mid:=1059883278) (hi:=1059888522) (u:=5104) (v:=5244) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233553294=1059956320 :=
  positive_midpoint (a:=24231936000) (b:=24233553294) (c:=24235130880) (lo:=1059888522) (mid:=1059956320) (hi:=1060022481) (u:=67798) (v:=66161) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232796160=1059924494 :=
  positive_midpoint (a:=24231936000) (b:=24232796160) (c:=24233553294) (lo:=1059888522) (mid:=1059924494) (hi:=1059956320) (u:=35972) (v:=31826) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232427520=1059909104 :=
  positive_midpoint (a:=24231936000) (b:=24232427520) (c:=24232796160) (lo:=1059888522) (mid:=1059909104) (hi:=1059924494) (u:=20582) (v:=15390) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232181760=1059898825 :=
  positive_midpoint (a:=24231936000) (b:=24232181760) (c:=24232427520) (lo:=1059888522) (mid:=1059898825) (hi:=1059909104) (u:=10303) (v:=10279) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232058880=1059893647 :=
  positive_midpoint (a:=24231936000) (b:=24232058880) (c:=24232181760) (lo:=1059888522) (mid:=1059893647) (hi:=1059898825) (u:=5125) (v:=5178) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232304640=1059903966 :=
  positive_midpoint (a:=24232181760) (b:=24232304640) (c:=24232427520) (lo:=1059898825) (mid:=1059903966) (hi:=1059909104) (u:=5141) (v:=5138) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232613706=1059916899 :=
  positive_midpoint (a:=24232427520) (b:=24232613706) (c:=24232796160) (lo:=1059909104) (mid:=1059916899) (hi:=1059924494) (u:=7795) (v:=7595) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232550400=1059914278 :=
  positive_midpoint (a:=24232427520) (b:=24232550400) (c:=24232613706) (lo:=1059909104) (mid:=1059914278) (hi:=1059916899) (u:=5174) (v:=2621) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232673280=1059919387 :=
  positive_midpoint (a:=24232613706) (b:=24232673280) (c:=24232796160) (lo:=1059916899) (mid:=1059919387) (hi:=1059924494) (u:=2488) (v:=5107) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233164800=1059939931 :=
  positive_midpoint (a:=24232796160) (b:=24233164800) (c:=24233553294) (lo:=1059924494) (mid:=1059939931) (hi:=1059956320) (u:=15437) (v:=16389) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232919040=1059929654 :=
  positive_midpoint (a:=24232796160) (b:=24232919040) (c:=24233164800) (lo:=1059924494) (mid:=1059929654) (hi:=1059939931) (u:=5160) (v:=10277) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24232848596=1059926666 :=
  positive_midpoint (a:=24232796160) (b:=24232848596) (c:=24232919040) (lo:=1059924494) (mid:=1059926666) (hi:=1059929654) (u:=2172) (v:=2988) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233041920=1059934764 :=
  positive_midpoint (a:=24232919040) (b:=24233041920) (c:=24233164800) (lo:=1059929654) (mid:=1059934764) (hi:=1059939931) (u:=5110) (v:=5167) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233410560=1059950281 :=
  positive_midpoint (a:=24233164800) (b:=24233410560) (c:=24233553294) (lo:=1059939931) (mid:=1059950281) (hi:=1059956320) (u:=10350) (v:=6039) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233287680=1059945132 :=
  positive_midpoint (a:=24233164800) (b:=24233287680) (c:=24233410560) (lo:=1059939931) (mid:=1059945132) (hi:=1059950281) (u:=5201) (v:=5149) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233533440=1059955505 :=
  positive_midpoint (a:=24233410560) (b:=24233533440) (c:=24233553294) (lo:=1059950281) (mid:=1059955505) (hi:=1059956320) (u:=5224) (v:=815) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234375493=1059990729 :=
  positive_midpoint (a:=24233553294) (b:=24234375493) (c:=24235130880) (lo:=1059956320) (mid:=1059990729) (hi:=1060022481) (u:=34409) (v:=31752) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234024960=1059976093 :=
  positive_midpoint (a:=24233553294) (b:=24234024960) (c:=24234375493) (lo:=1059956320) (mid:=1059976093) (hi:=1059990729) (u:=19773) (v:=14636) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233779200=1059965761 :=
  positive_midpoint (a:=24233553294) (b:=24233779200) (c:=24234024960) (lo:=1059956320) (mid:=1059965761) (hi:=1059976093) (u:=9441) (v:=10332) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233656320=1059960587 :=
  positive_midpoint (a:=24233553294) (b:=24233656320) (c:=24233779200) (lo:=1059956320) (mid:=1059960587) (hi:=1059965761) (u:=4267) (v:=5174) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24233902080=1059970936 :=
  positive_midpoint (a:=24233779200) (b:=24233902080) (c:=24234024960) (lo:=1059965761) (mid:=1059970936) (hi:=1059976093) (u:=5175) (v:=5157) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234258032=1059985874 :=
  positive_midpoint (a:=24234024960) (b:=24234258032) (c:=24234375493) (lo:=1059976093) (mid:=1059985874) (hi:=1059990729) (u:=9781) (v:=4855) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234147840=1059981249 :=
  positive_midpoint (a:=24234024960) (b:=24234147840) (c:=24234258032) (lo:=1059976093) (mid:=1059981249) (hi:=1059985874) (u:=5156) (v:=4625) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234270720=1059986393 :=
  positive_midpoint (a:=24234258032) (b:=24234270720) (c:=24234375493) (lo:=1059985874) (mid:=1059986393) (hi:=1059990729) (u:=519) (v:=4336) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234762240=1060006902 :=
  positive_midpoint (a:=24234375493) (b:=24234762240) (c:=24235130880) (lo:=1059990729) (mid:=1060006902) (hi:=1060022481) (u:=16173) (v:=15579) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234516480=1059996582 :=
  positive_midpoint (a:=24234375493) (b:=24234516480) (c:=24234762240) (lo:=1059990729) (mid:=1059996582) (hi:=1060006902) (u:=5853) (v:=10320) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234393600=1059991457 :=
  positive_midpoint (a:=24234375493) (b:=24234393600) (c:=24234516480) (lo:=1059990729) (mid:=1059991457) (hi:=1059996582) (u:=728) (v:=5125) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234639360=1060001714 :=
  positive_midpoint (a:=24234516480) (b:=24234639360) (c:=24234762240) (lo:=1059996582) (mid:=1060001714) (hi:=1060006902) (u:=5132) (v:=5188) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234962812=1060015478 :=
  positive_midpoint (a:=24234762240) (b:=24234962812) (c:=24235130880) (lo:=1060006902) (mid:=1060015478) (hi:=1060022481) (u:=8576) (v:=7003) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24234885120=1060012153 :=
  positive_midpoint (a:=24234762240) (b:=24234885120) (c:=24234962812) (lo:=1060006902) (mid:=1060012153) (hi:=1060015478) (u:=5251) (v:=3325) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24235008000=1060017372 :=
  positive_midpoint (a:=24234962812) (b:=24235008000) (c:=24235130880) (lo:=1060015478) (mid:=1060017372) (hi:=1060022481) (u:=1894) (v:=5109) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank412739FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24228386462:ℕ).primeCounting=1059740105 := c386 h0 h1
theorem rank412717FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24229677963:ℕ).primeCounting=1059793873 := c397 h0 h1
theorem rank412667FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24232613705:ℕ).primeCounting=1059916899 := c422 h0 h1
theorem rank412663FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24232848595:ℕ).primeCounting=1059926666 := c425 h0 h1
theorem rank412651FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24233553293:ℕ).primeCounting=1059956320 := c432 h0 h1
theorem rank412639FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24234258031:ℕ).primeCounting=1059985874 := c438 h0 h1
theorem rank412637FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24234375492:ℕ).primeCounting=1059990729 := c440 h0 h1
theorem rank412627FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24234962811:ℕ).primeCounting=1060015478 := c446 h0 h1
end ConfirmedCensus24186839040To24690155520
