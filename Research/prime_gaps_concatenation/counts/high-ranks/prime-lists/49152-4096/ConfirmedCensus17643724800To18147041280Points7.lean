module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c480 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688944640=784525662 :=
  positive_midpoint (a:=17686118400) (b:=17688944640) (c:=17691693927) (lo:=784405812) (mid:=784525662) (hi:=784642145) (u:=119850) (v:=116483) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687470080=784463161 :=
  positive_midpoint (a:=17686118400) (b:=17687470080) (c:=17688944640) (lo:=784405812) (mid:=784463161) (hi:=784525662) (u:=57349) (v:=62501) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686875101=784437964 :=
  positive_midpoint (a:=17686118400) (b:=17686875101) (c:=17687470080) (lo:=784405812) (mid:=784437964) (hi:=784463161) (u:=32152) (v:=25197) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686609920=784426722 :=
  positive_midpoint (a:=17686118400) (b:=17686609920) (c:=17686875101) (lo:=784405812) (mid:=784426722) (hi:=784437964) (u:=20910) (v:=11242) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686364160=784416245 :=
  positive_midpoint (a:=17686118400) (b:=17686364160) (c:=17686609920) (lo:=784405812) (mid:=784416245) (hi:=784426722) (u:=10433) (v:=10477) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686241280=784411025 :=
  positive_midpoint (a:=17686118400) (b:=17686241280) (c:=17686364160) (lo:=784405812) (mid:=784411025) (hi:=784416245) (u:=5213) (v:=5220) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686487040=784421463 :=
  positive_midpoint (a:=17686364160) (b:=17686487040) (c:=17686609920) (lo:=784416245) (mid:=784421463) (hi:=784426722) (u:=5218) (v:=5259) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686812536=784435290 :=
  positive_midpoint (a:=17686609920) (b:=17686812536) (c:=17686875101) (lo:=784426722) (mid:=784435290) (hi:=784437964) (u:=8568) (v:=2674) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686732800=784431882 :=
  positive_midpoint (a:=17686609920) (b:=17686732800) (c:=17686812536) (lo:=784426722) (mid:=784431882) (hi:=784435290) (u:=5160) (v:=3408) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686855680=784437131 :=
  positive_midpoint (a:=17686812536) (b:=17686855680) (c:=17686875101) (lo:=784435290) (mid:=784437131) (hi:=784437964) (u:=1841) (v:=833) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687187932=784451224 :=
  positive_midpoint (a:=17686875101) (b:=17687187932) (c:=17687470080) (lo:=784437964) (mid:=784451224) (hi:=784463161) (u:=13260) (v:=11937) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687000232=784443277 :=
  positive_midpoint (a:=17686875101) (b:=17687000232) (c:=17687187932) (lo:=784437964) (mid:=784443277) (hi:=784451224) (u:=5313) (v:=7947) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17686978560=784442371 :=
  positive_midpoint (a:=17686875101) (b:=17686978560) (c:=17687000232) (lo:=784437964) (mid:=784442371) (hi:=784443277) (u:=4407) (v:=906) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687101440=784447587 :=
  positive_midpoint (a:=17687000232) (b:=17687101440) (c:=17687187932) (lo:=784443277) (mid:=784447587) (hi:=784451224) (u:=4310) (v:=3637) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687250500=784453836 :=
  positive_midpoint (a:=17687187932) (b:=17687250500) (c:=17687470080) (lo:=784451224) (mid:=784453836) (hi:=784463161) (u:=2612) (v:=9325) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687224320=784452726 :=
  positive_midpoint (a:=17687187932) (b:=17687224320) (c:=17687250500) (lo:=784451224) (mid:=784452726) (hi:=784453836) (u:=1502) (v:=1110) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687347200=784457969 :=
  positive_midpoint (a:=17687250500) (b:=17687347200) (c:=17687470080) (lo:=784453836) (mid:=784457969) (hi:=784463161) (u:=4133) (v:=5192) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688330240=784499536 :=
  positive_midpoint (a:=17687470080) (b:=17688330240) (c:=17688944640) (lo:=784463161) (mid:=784499536) (hi:=784525662) (u:=36375) (v:=26126) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687838720=784478753 :=
  positive_midpoint (a:=17687470080) (b:=17687838720) (c:=17688330240) (lo:=784463161) (mid:=784478753) (hi:=784499536) (u:=15592) (v:=20783) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687715840=784473476 :=
  positive_midpoint (a:=17687470080) (b:=17687715840) (c:=17687838720) (lo:=784463161) (mid:=784473476) (hi:=784478753) (u:=10315) (v:=5277) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687592960=784468259 :=
  positive_midpoint (a:=17687470080) (b:=17687592960) (c:=17687715840) (lo:=784463161) (mid:=784468259) (hi:=784473476) (u:=5098) (v:=5217) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687813628=784477719 :=
  positive_midpoint (a:=17687715840) (b:=17687813628) (c:=17687838720) (lo:=784473476) (mid:=784477719) (hi:=784478753) (u:=4243) (v:=1034) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688084480=784489139 :=
  positive_midpoint (a:=17687838720) (b:=17688084480) (c:=17688330240) (lo:=784478753) (mid:=784489139) (hi:=784499536) (u:=10386) (v:=10397) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17687961600=784483970 :=
  positive_midpoint (a:=17687838720) (b:=17687961600) (c:=17688084480) (lo:=784478753) (mid:=784483970) (hi:=784489139) (u:=5217) (v:=5169) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688207360=784494379 :=
  positive_midpoint (a:=17688084480) (b:=17688207360) (c:=17688330240) (lo:=784489139) (mid:=784494379) (hi:=784499536) (u:=5240) (v:=5157) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688576000=784510033 :=
  positive_midpoint (a:=17688330240) (b:=17688576000) (c:=17688944640) (lo:=784499536) (mid:=784510033) (hi:=784525662) (u:=10497) (v:=15629) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688453120=784504847 :=
  positive_midpoint (a:=17688330240) (b:=17688453120) (c:=17688576000) (lo:=784499536) (mid:=784504847) (hi:=784510033) (u:=5311) (v:=5186) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688376791=784501522 :=
  positive_midpoint (a:=17688330240) (b:=17688376791) (c:=17688453120) (lo:=784499536) (mid:=784501522) (hi:=784504847) (u:=1986) (v:=3325) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688564520=784509556 :=
  positive_midpoint (a:=17688453120) (b:=17688564520) (c:=17688576000) (lo:=784504847) (mid:=784509556) (hi:=784510033) (u:=4709) (v:=477) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688698880=784515232 :=
  positive_midpoint (a:=17688576000) (b:=17688698880) (c:=17688944640) (lo:=784510033) (mid:=784515232) (hi:=784525662) (u:=5199) (v:=10430) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688689675=784514858 :=
  positive_midpoint (a:=17688576000) (b:=17688689675) (c:=17688698880) (lo:=784510033) (mid:=784514858) (hi:=784515232) (u:=4825) (v:=374) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17688821760=784520444 :=
  positive_midpoint (a:=17688698880) (b:=17688821760) (c:=17688944640) (lo:=784515232) (mid:=784520444) (hi:=784525662) (u:=5212) (v:=5218) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690419200=784588233 :=
  positive_midpoint (a:=17688944640) (b:=17690419200) (c:=17691693927) (lo:=784525662) (mid:=784588233) (hi:=784642145) (u:=62571) (v:=53912) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689681920=784556852 :=
  positive_midpoint (a:=17688944640) (b:=17689681920) (c:=17690419200) (lo:=784525662) (mid:=784556852) (hi:=784588233) (u:=31190) (v:=31381) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689313280=784541334 :=
  positive_midpoint (a:=17688944640) (b:=17689313280) (c:=17689681920) (lo:=784525662) (mid:=784541334) (hi:=784556852) (u:=15672) (v:=15518) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689127732=784533526 :=
  positive_midpoint (a:=17688944640) (b:=17689127732) (c:=17689313280) (lo:=784525662) (mid:=784533526) (hi:=784541334) (u:=7864) (v:=7808) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689067520=784530910 :=
  positive_midpoint (a:=17688944640) (b:=17689067520) (c:=17689127732) (lo:=784525662) (mid:=784530910) (hi:=784533526) (u:=5248) (v:=2616) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689190400=784536181 :=
  positive_midpoint (a:=17689127732) (b:=17689190400) (c:=17689313280) (lo:=784533526) (mid:=784536181) (hi:=784541334) (u:=2655) (v:=5153) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689559040=784551712 :=
  positive_midpoint (a:=17689313280) (b:=17689559040) (c:=17689681920) (lo:=784541334) (mid:=784551712) (hi:=784556852) (u:=10378) (v:=5140) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689436160=784546533 :=
  positive_midpoint (a:=17689313280) (b:=17689436160) (c:=17689559040) (lo:=784541334) (mid:=784546533) (hi:=784551712) (u:=5199) (v:=5179) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689628394=784554592 :=
  positive_midpoint (a:=17689559040) (b:=17689628394) (c:=17689681920) (lo:=784551712) (mid:=784554592) (hi:=784556852) (u:=2880) (v:=2260) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690066497=784573123 :=
  positive_midpoint (a:=17689681920) (b:=17690066497) (c:=17690419200) (lo:=784556852) (mid:=784573123) (hi:=784588233) (u:=16271) (v:=15110) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689927680=784567263 :=
  positive_midpoint (a:=17689681920) (b:=17689927680) (c:=17690066497) (lo:=784556852) (mid:=784567263) (hi:=784573123) (u:=10411) (v:=5860) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17689804800=784562124 :=
  positive_midpoint (a:=17689681920) (b:=17689804800) (c:=17689927680) (lo:=784556852) (mid:=784562124) (hi:=784567263) (u:=5272) (v:=5139) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690050560=784572453 :=
  positive_midpoint (a:=17689927680) (b:=17690050560) (c:=17690066497) (lo:=784567263) (mid:=784572453) (hi:=784573123) (u:=5190) (v:=670) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690254263=784581144 :=
  positive_midpoint (a:=17690066497) (b:=17690254263) (c:=17690419200) (lo:=784573123) (mid:=784581144) (hi:=784588233) (u:=8021) (v:=7089) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690173440=784577665 :=
  positive_midpoint (a:=17690066497) (b:=17690173440) (c:=17690254263) (lo:=784573123) (mid:=784577665) (hi:=784581144) (u:=4542) (v:=3479) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690296320=784582902 :=
  positive_midpoint (a:=17690254263) (b:=17690296320) (c:=17690419200) (lo:=784581144) (mid:=784582902) (hi:=784588233) (u:=1758) (v:=5331) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691033600=784614020 :=
  positive_midpoint (a:=17690419200) (b:=17691033600) (c:=17691693927) (lo:=784588233) (mid:=784614020) (hi:=784642145) (u:=25787) (v:=28125) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690787840=784603699 :=
  positive_midpoint (a:=17690419200) (b:=17690787840) (c:=17691033600) (lo:=784588233) (mid:=784603699) (hi:=784614020) (u:=15466) (v:=10321) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690567213=784594434 :=
  positive_midpoint (a:=17690419200) (b:=17690567213) (c:=17690787840) (lo:=784588233) (mid:=784594434) (hi:=784603699) (u:=6201) (v:=9265) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690542080=784593404 :=
  positive_midpoint (a:=17690419200) (b:=17690542080) (c:=17690567213) (lo:=784588233) (mid:=784593404) (hi:=784594434) (u:=5171) (v:=1030) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690664960=784598539 :=
  positive_midpoint (a:=17690567213) (b:=17690664960) (c:=17690787840) (lo:=784594434) (mid:=784598539) (hi:=784603699) (u:=4105) (v:=5160) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690942769=784610216 :=
  positive_midpoint (a:=17690787840) (b:=17690942769) (c:=17691033600) (lo:=784603699) (mid:=784610216) (hi:=784614020) (u:=6517) (v:=3804) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17690910720=784608909 :=
  positive_midpoint (a:=17690787840) (b:=17690910720) (c:=17690942769) (lo:=784603699) (mid:=784608909) (hi:=784610216) (u:=5210) (v:=1307) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691005363=784612856 :=
  positive_midpoint (a:=17690942769) (b:=17691005363) (c:=17691033600) (lo:=784610216) (mid:=784612856) (hi:=784614020) (u:=2640) (v:=1164) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691402240=784629781 :=
  positive_midpoint (a:=17691033600) (b:=17691402240) (c:=17691693927) (lo:=784614020) (mid:=784629781) (hi:=784642145) (u:=15761) (v:=12364) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691279360=784624529 :=
  positive_midpoint (a:=17691033600) (b:=17691279360) (c:=17691402240) (lo:=784614020) (mid:=784624529) (hi:=784629781) (u:=10509) (v:=5252) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691156480=784619309 :=
  positive_midpoint (a:=17691033600) (b:=17691156480) (c:=17691279360) (lo:=784614020) (mid:=784619309) (hi:=784624529) (u:=5289) (v:=5220) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691380937=784628850 :=
  positive_midpoint (a:=17691279360) (b:=17691380937) (c:=17691402240) (lo:=784624529) (mid:=784628850) (hi:=784629781) (u:=4321) (v:=931) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691568730=784636815 :=
  positive_midpoint (a:=17691402240) (b:=17691568730) (c:=17691693927) (lo:=784629781) (mid:=784636815) (hi:=784642145) (u:=7034) (v:=5330) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691525120=784634964 :=
  positive_midpoint (a:=17691402240) (b:=17691525120) (c:=17691568730) (lo:=784629781) (mid:=784634964) (hi:=784636815) (u:=5183) (v:=1851) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691648000=784640163 :=
  positive_midpoint (a:=17691568730) (b:=17691648000) (c:=17691693927) (lo:=784636815) (mid:=784640163) (hi:=784642145) (u:=3348) (v:=1982) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank565393FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17686812535:ℕ).primeCounting=784435290 := c454 h0 h1
theorem rank565391FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17686875100:ℕ).primeCounting=784437964 := c456 h0 h1
theorem rank565387FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17687000231:ℕ).primeCounting=784443277 := c458 h0 h1
theorem rank565381FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17687187931:ℕ).primeCounting=784451224 := c460 h0 h1
theorem rank565379FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17687250499:ℕ).primeCounting=784453836 := c462 h0 h1
theorem rank565361FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17687813627:ℕ).primeCounting=784477719 := c467 h0 h1
theorem rank565343FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17688376790:ℕ).primeCounting=784501522 := c473 h0 h1
theorem rank565337FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17688564519:ℕ).primeCounting=784509556 := c475 h0 h1
theorem rank565333FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17688689674:ℕ).primeCounting=784514858 := c477 h0 h1
theorem rank565319FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17689127731:ℕ).primeCounting=784533526 := c482 h0 h1
theorem rank565303FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17689628393:ℕ).primeCounting=784554592 := c487 h0 h1
theorem rank565289FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17690066496:ℕ).primeCounting=784573123 := c492 h0 h1
theorem rank565283FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17690254262:ℕ).primeCounting=784581144 := c494 h0 h1
theorem rank565273FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17690567212:ℕ).primeCounting=784594434 := c498 h0 h1
theorem rank565261FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17690942768:ℕ).primeCounting=784610216 := c502 h0 h1
theorem rank565259FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17691005362:ℕ).primeCounting=784612856 := c503 h0 h1
theorem rank565247FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17691380936:ℕ).primeCounting=784628850 := c507 h0 h1
theorem rank565241FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17691568729:ℕ).primeCounting=784636815 := c510 h0 h1
end ConfirmedCensus17643724800To18147041280
