module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c544 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213514240=891206643 :=
  positive_midpoint (a:=20210688000) (b:=20213514240) (c:=20216463360) (lo:=891087715) (mid:=891206643) (hi:=891330786) (u:=118928) (v:=124143) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212269252=891154169 :=
  positive_midpoint (a:=20210688000) (b:=20212269252) (c:=20213514240) (lo:=891087715) (mid:=891154169) (hi:=891206643) (u:=66454) (v:=52474) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211548160=891123908 :=
  positive_midpoint (a:=20210688000) (b:=20211548160) (c:=20212269252) (lo:=891087715) (mid:=891123908) (hi:=891154169) (u:=36193) (v:=30261) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211056640=891103181 :=
  positive_midpoint (a:=20210688000) (b:=20211056640) (c:=20211548160) (lo:=891087715) (mid:=891103181) (hi:=891123908) (u:=15466) (v:=20727) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210880326=891095879 :=
  positive_midpoint (a:=20210688000) (b:=20210880326) (c:=20211056640) (lo:=891087715) (mid:=891095879) (hi:=891103181) (u:=8164) (v:=7302) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210810880=891092928 :=
  positive_midpoint (a:=20210688000) (b:=20210810880) (c:=20210880326) (lo:=891087715) (mid:=891092928) (hi:=891095879) (u:=5213) (v:=2951) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20210933760=891098105 :=
  positive_midpoint (a:=20210880326) (b:=20210933760) (c:=20211056640) (lo:=891095879) (mid:=891098105) (hi:=891103181) (u:=2226) (v:=5076) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211302400=891113616 :=
  positive_midpoint (a:=20211056640) (b:=20211302400) (c:=20211548160) (lo:=891103181) (mid:=891113616) (hi:=891123908) (u:=10435) (v:=10292) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211179520=891108409 :=
  positive_midpoint (a:=20211056640) (b:=20211179520) (c:=20211302400) (lo:=891103181) (mid:=891108409) (hi:=891113616) (u:=5228) (v:=5207) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211425280=891118765 :=
  positive_midpoint (a:=20211302400) (b:=20211425280) (c:=20211548160) (lo:=891113616) (mid:=891118765) (hi:=891123908) (u:=5149) (v:=5143) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211860725=891137074 :=
  positive_midpoint (a:=20211548160) (b:=20211860725) (c:=20212269252) (lo:=891123908) (mid:=891137074) (hi:=891154169) (u:=13166) (v:=17095) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211779021=891133608 :=
  positive_midpoint (a:=20211548160) (b:=20211779021) (c:=20211860725) (lo:=891123908) (mid:=891133608) (hi:=891137074) (u:=9700) (v:=3466) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211671040=891129143 :=
  positive_midpoint (a:=20211548160) (b:=20211671040) (c:=20211779021) (lo:=891123908) (mid:=891129143) (hi:=891133608) (u:=5235) (v:=4465) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211793920=891134224 :=
  positive_midpoint (a:=20211779021) (b:=20211793920) (c:=20211860725) (lo:=891133608) (mid:=891134224) (hi:=891137074) (u:=616) (v:=2850) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212039680=891144604 :=
  positive_midpoint (a:=20211860725) (b:=20212039680) (c:=20212269252) (lo:=891137074) (mid:=891144604) (hi:=891154169) (u:=7530) (v:=9565) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20211916800=891139407 :=
  positive_midpoint (a:=20211860725) (b:=20211916800) (c:=20212039680) (lo:=891137074) (mid:=891139407) (hi:=891144604) (u:=2333) (v:=5197) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212162560=891149730 :=
  positive_midpoint (a:=20212039680) (b:=20212162560) (c:=20212269252) (lo:=891144604) (mid:=891149730) (hi:=891154169) (u:=5126) (v:=4439) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212899840=891180780 :=
  positive_midpoint (a:=20212269252) (b:=20212899840) (c:=20213514240) (lo:=891154169) (mid:=891180780) (hi:=891206643) (u:=26611) (v:=25863) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212531200=891165248 :=
  positive_midpoint (a:=20212269252) (b:=20212531200) (c:=20212899840) (lo:=891154169) (mid:=891165248) (hi:=891180780) (u:=11079) (v:=15532) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212408320=891160052 :=
  positive_midpoint (a:=20212269252) (b:=20212408320) (c:=20212531200) (lo:=891154169) (mid:=891160052) (hi:=891165248) (u:=5883) (v:=5196) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212285440=891154852 :=
  positive_midpoint (a:=20212269252) (b:=20212285440) (c:=20212408320) (lo:=891154169) (mid:=891154852) (hi:=891160052) (u:=683) (v:=5200) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212514377=891164532 :=
  positive_midpoint (a:=20212408320) (b:=20212514377) (c:=20212531200) (lo:=891160052) (mid:=891164532) (hi:=891165248) (u:=4480) (v:=716) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212759507=891174896 :=
  positive_midpoint (a:=20212531200) (b:=20212759507) (c:=20212899840) (lo:=891165248) (mid:=891174896) (hi:=891180780) (u:=9648) (v:=5884) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212654080=891170467 :=
  positive_midpoint (a:=20212531200) (b:=20212654080) (c:=20212759507) (lo:=891165248) (mid:=891170467) (hi:=891174896) (u:=5219) (v:=4429) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20212776960=891175620 :=
  positive_midpoint (a:=20212759507) (b:=20212776960) (c:=20212899840) (lo:=891174896) (mid:=891175620) (hi:=891180780) (u:=724) (v:=5160) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213268480=891196233 :=
  positive_midpoint (a:=20212899840) (b:=20213268480) (c:=20213514240) (lo:=891180780) (mid:=891196233) (hi:=891206643) (u:=15453) (v:=10410) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213022720=891185936 :=
  positive_midpoint (a:=20212899840) (b:=20213022720) (c:=20213268480) (lo:=891180780) (mid:=891185936) (hi:=891196233) (u:=5156) (v:=10297) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213004643=891185181 :=
  positive_midpoint (a:=20212899840) (b:=20213004643) (c:=20213022720) (lo:=891180780) (mid:=891185181) (hi:=891185936) (u:=4401) (v:=755) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213145600=891191122 :=
  positive_midpoint (a:=20213022720) (b:=20213145600) (c:=20213268480) (lo:=891185936) (mid:=891191122) (hi:=891196233) (u:=5186) (v:=5111) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213391360=891201478 :=
  positive_midpoint (a:=20213268480) (b:=20213391360) (c:=20213514240) (lo:=891196233) (mid:=891201478) (hi:=891206643) (u:=5245) (v:=5165) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213331501=891198922 :=
  positive_midpoint (a:=20213268480) (b:=20213331501) (c:=20213391360) (lo:=891196233) (mid:=891198922) (hi:=891201478) (u:=2689) (v:=2556) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213494934=891205830 :=
  positive_midpoint (a:=20213391360) (b:=20213494934) (c:=20213514240) (lo:=891201478) (mid:=891205830) (hi:=891206643) (u:=4352) (v:=813) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214988800=891268727 :=
  positive_midpoint (a:=20213514240) (b:=20214988800) (c:=20216463360) (lo:=891206643) (mid:=891268727) (hi:=891330786) (u:=62084) (v:=62059) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214312138=891240272 :=
  positive_midpoint (a:=20213514240) (b:=20214312138) (c:=20214988800) (lo:=891206643) (mid:=891240272) (hi:=891268727) (u:=33629) (v:=28455) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213882880=891222200 :=
  positive_midpoint (a:=20213514240) (b:=20213882880) (c:=20214312138) (lo:=891206643) (mid:=891222200) (hi:=891240272) (u:=15557) (v:=18072) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213740088=891216198 :=
  positive_midpoint (a:=20213514240) (b:=20213740088) (c:=20213882880) (lo:=891206643) (mid:=891216198) (hi:=891222200) (u:=9555) (v:=6002) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213637120=891211872 :=
  positive_midpoint (a:=20213514240) (b:=20213637120) (c:=20213740088) (lo:=891206643) (mid:=891211872) (hi:=891216198) (u:=5229) (v:=4326) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20213760000=891217023 :=
  positive_midpoint (a:=20213740088) (b:=20213760000) (c:=20213882880) (lo:=891216198) (mid:=891217023) (hi:=891222200) (u:=825) (v:=5177) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214128640=891232625 :=
  positive_midpoint (a:=20213882880) (b:=20214128640) (c:=20214312138) (lo:=891222200) (mid:=891232625) (hi:=891240272) (u:=10425) (v:=7647) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214005760=891227445 :=
  positive_midpoint (a:=20213882880) (b:=20214005760) (c:=20214128640) (lo:=891222200) (mid:=891227445) (hi:=891232625) (u:=5245) (v:=5180) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214251520=891237772 :=
  positive_midpoint (a:=20214128640) (b:=20214251520) (c:=20214312138) (lo:=891232625) (mid:=891237772) (hi:=891240272) (u:=5147) (v:=2500) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214620160=891253154 :=
  positive_midpoint (a:=20214312138) (b:=20214620160) (c:=20214988800) (lo:=891240272) (mid:=891253154) (hi:=891268727) (u:=12882) (v:=15573) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214497280=891248003 :=
  positive_midpoint (a:=20214312138) (b:=20214497280) (c:=20214620160) (lo:=891240272) (mid:=891248003) (hi:=891253154) (u:=7731) (v:=5151) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214374400=891242857 :=
  positive_midpoint (a:=20214312138) (b:=20214374400) (c:=20214497280) (lo:=891240272) (mid:=891242857) (hi:=891248003) (u:=2585) (v:=5146) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214557312=891250491 :=
  positive_midpoint (a:=20214497280) (b:=20214557312) (c:=20214620160) (lo:=891248003) (mid:=891250491) (hi:=891253154) (u:=2488) (v:=2663) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214802492=891260810 :=
  positive_midpoint (a:=20214620160) (b:=20214802492) (c:=20214988800) (lo:=891253154) (mid:=891260810) (hi:=891268727) (u:=7656) (v:=7917) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214743040=891258283 :=
  positive_midpoint (a:=20214620160) (b:=20214743040) (c:=20214802492) (lo:=891253154) (mid:=891258283) (hi:=891260810) (u:=5129) (v:=2527) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20214865920=891263495 :=
  positive_midpoint (a:=20214802492) (b:=20214865920) (c:=20214988800) (lo:=891260810) (mid:=891263495) (hi:=891268727) (u:=2685) (v:=5232) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215726080=891299815 :=
  positive_midpoint (a:=20214988800) (b:=20215726080) (c:=20216463360) (lo:=891268727) (mid:=891299815) (hi:=891330786) (u:=31088) (v:=30971) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215357440=891284189 :=
  positive_midpoint (a:=20214988800) (b:=20215357440) (c:=20215726080) (lo:=891268727) (mid:=891284189) (hi:=891299815) (u:=15462) (v:=15626) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215211138=891278057 :=
  positive_midpoint (a:=20214988800) (b:=20215211138) (c:=20215357440) (lo:=891268727) (mid:=891278057) (hi:=891284189) (u:=9330) (v:=6132) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215111680=891273900 :=
  positive_midpoint (a:=20214988800) (b:=20215111680) (c:=20215211138) (lo:=891268727) (mid:=891273900) (hi:=891278057) (u:=5173) (v:=4157) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215234560=891279024 :=
  positive_midpoint (a:=20215211138) (b:=20215234560) (c:=20215357440) (lo:=891278057) (mid:=891279024) (hi:=891284189) (u:=967) (v:=5165) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215480320=891289379 :=
  positive_midpoint (a:=20215357440) (b:=20215480320) (c:=20215726080) (lo:=891284189) (mid:=891289379) (hi:=891299815) (u:=5190) (v:=10436) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215456334=891288401 :=
  positive_midpoint (a:=20215357440) (b:=20215456334) (c:=20215480320) (lo:=891284189) (mid:=891288401) (hi:=891289379) (u:=4212) (v:=978) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215603200=891294609 :=
  positive_midpoint (a:=20215480320) (b:=20215603200) (c:=20215726080) (lo:=891289379) (mid:=891294609) (hi:=891299815) (u:=5230) (v:=5206) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20216217600=891320484 :=
  positive_midpoint (a:=20215726080) (b:=20216217600) (c:=20216463360) (lo:=891299815) (mid:=891320484) (hi:=891330786) (u:=20669) (v:=10302) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215971840=891310095 :=
  positive_midpoint (a:=20215726080) (b:=20215971840) (c:=20216217600) (lo:=891299815) (mid:=891310095) (hi:=891320484) (u:=10280) (v:=10389) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20215848960=891304961 :=
  positive_midpoint (a:=20215726080) (b:=20215848960) (c:=20215971840) (lo:=891299815) (mid:=891304961) (hi:=891310095) (u:=5146) (v:=5134) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20216094720=891315295 :=
  positive_midpoint (a:=20215971840) (b:=20216094720) (c:=20216217600) (lo:=891310095) (mid:=891315295) (hi:=891320484) (u:=5200) (v:=5189) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20216340480=891325667 :=
  positive_midpoint (a:=20216217600) (b:=20216340480) (c:=20216463360) (lo:=891320484) (mid:=891325667) (hi:=891330786) (u:=5183) (v:=5119) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20216273696=891322854 :=
  positive_midpoint (a:=20216217600) (b:=20216273696) (c:=20216340480) (lo:=891320484) (mid:=891322854) (hi:=891325667) (u:=2370) (v:=2813) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20216437177=891329699 :=
  positive_midpoint (a:=20216340480) (b:=20216437177) (c:=20216463360) (lo:=891325667) (mid:=891329699) (hi:=891330786) (u:=4032) (v:=1087) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank494783FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20210880325:ℕ).primeCounting=891095879 := c514 h0 h1
theorem rank494761FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20211779020:ℕ).primeCounting=891133608 := c522 h0 h1
theorem rank494759FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20211860724:ℕ).primeCounting=891137074 := c524 h0 h1
theorem rank494749FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20212269251:ℕ).primeCounting=891154169 := c528 h0 h1
theorem rank494743FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20212514376:ℕ).primeCounting=891164532 := c531 h0 h1
theorem rank494737FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20212759506:ℕ).primeCounting=891174896 := c534 h0 h1
theorem rank494731FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20213004642:ℕ).primeCounting=891185181 := c537 h0 h1
theorem rank494723FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20213331500:ℕ).primeCounting=891198922 := c541 h0 h1
theorem rank494719FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20213494933:ℕ).primeCounting=891205830 := c543 h0 h1
theorem rank494713FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20213740087:ℕ).primeCounting=891216198 := c546 h0 h1
theorem rank494699FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20214312137:ℕ).primeCounting=891240272 := c552 h0 h1
theorem rank494693FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20214557311:ℕ).primeCounting=891250491 := c555 h0 h1
theorem rank494687FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20214802491:ℕ).primeCounting=891260810 := c558 h0 h1
theorem rank494677FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20215211137:ℕ).primeCounting=891278057 := c562 h0 h1
theorem rank494671FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20215456333:ℕ).primeCounting=891288401 := c565 h0 h1
theorem rank494651FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20216273695:ℕ).primeCounting=891322854 := c573 h0 h1
theorem rank494647FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20216437176:ℕ).primeCounting=891329699 := c575 h0 h1
end ConfirmedCensus20160307200To20663623680
