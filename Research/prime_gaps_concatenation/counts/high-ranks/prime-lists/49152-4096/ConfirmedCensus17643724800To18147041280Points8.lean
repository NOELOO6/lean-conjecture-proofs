module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c544 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694842880=784775663 :=
  positive_midpoint (a:=17691693927) (b:=17694842880) (c:=17697914880) (lo:=784642145) (mid:=784775663) (hi:=784906026) (u:=133518) (v:=130363) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693368320=784713213 :=
  positive_midpoint (a:=17691693927) (b:=17693368320) (c:=17694842880) (lo:=784642145) (mid:=784713213) (hi:=784775663) (u:=71068) (v:=62450) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692631040=784682001 :=
  positive_midpoint (a:=17691693927) (b:=17692631040) (c:=17693368320) (lo:=784642145) (mid:=784682001) (hi:=784713213) (u:=39856) (v:=31212) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692139520=784661033 :=
  positive_midpoint (a:=17691693927) (b:=17692139520) (c:=17692631040) (lo:=784642145) (mid:=784661033) (hi:=784682001) (u:=18888) (v:=20968) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691893760=784650672 :=
  positive_midpoint (a:=17691693927) (b:=17691893760) (c:=17692139520) (lo:=784642145) (mid:=784650672) (hi:=784661033) (u:=8527) (v:=10361) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17691770880=784645399 :=
  positive_midpoint (a:=17691693927) (b:=17691770880) (c:=17691893760) (lo:=784642145) (mid:=784645399) (hi:=784650672) (u:=3254) (v:=5273) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692016640=784655901 :=
  positive_midpoint (a:=17691893760) (b:=17692016640) (c:=17692139520) (lo:=784650672) (mid:=784655901) (hi:=784661033) (u:=5229) (v:=5132) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692385280=784671509 :=
  positive_midpoint (a:=17692139520) (b:=17692385280) (c:=17692631040) (lo:=784661033) (mid:=784671509) (hi:=784682001) (u:=10476) (v:=10492) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692262400=784666268 :=
  positive_midpoint (a:=17692139520) (b:=17692262400) (c:=17692385280) (lo:=784661033) (mid:=784666268) (hi:=784671509) (u:=5235) (v:=5241) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692508160=784676748 :=
  positive_midpoint (a:=17692385280) (b:=17692508160) (c:=17692631040) (lo:=784671509) (mid:=784676748) (hi:=784682001) (u:=5239) (v:=5253) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692999680=784697632 :=
  positive_midpoint (a:=17692631040) (b:=17692999680) (c:=17693368320) (lo:=784682001) (mid:=784697632) (hi:=784713213) (u:=15631) (v:=15581) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692753920=784687203 :=
  positive_midpoint (a:=17692631040) (b:=17692753920) (c:=17692999680) (lo:=784682001) (mid:=784687203) (hi:=784697632) (u:=5202) (v:=10429) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692632965=784682091 :=
  positive_midpoint (a:=17692631040) (b:=17692632965) (c:=17692753920) (lo:=784682001) (mid:=784682091) (hi:=784687203) (u:=90) (v:=5112) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17692876800=784692455 :=
  positive_midpoint (a:=17692753920) (b:=17692876800) (c:=17692999680) (lo:=784687203) (mid:=784692455) (hi:=784697632) (u:=5252) (v:=5177) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693196436=784705941 :=
  positive_midpoint (a:=17692999680) (b:=17693196436) (c:=17693368320) (lo:=784697632) (mid:=784705941) (hi:=784713213) (u:=8309) (v:=7272) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693122560=784702808 :=
  positive_midpoint (a:=17692999680) (b:=17693122560) (c:=17693196436) (lo:=784697632) (mid:=784702808) (hi:=784705941) (u:=5176) (v:=3133) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693245440=784708035 :=
  positive_midpoint (a:=17693196436) (b:=17693245440) (c:=17693368320) (lo:=784705941) (mid:=784708035) (hi:=784713213) (u:=2094) (v:=5178) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693982720=784739158 :=
  positive_midpoint (a:=17693368320) (b:=17693982720) (c:=17694842880) (lo:=784713213) (mid:=784739158) (hi:=784775663) (u:=25945) (v:=36505) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693614080=784723700 :=
  positive_midpoint (a:=17693368320) (b:=17693614080) (c:=17693982720) (lo:=784713213) (mid:=784723700) (hi:=784739158) (u:=10487) (v:=15458) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693491200=784718465 :=
  positive_midpoint (a:=17693368320) (b:=17693491200) (c:=17693614080) (lo:=784713213) (mid:=784718465) (hi:=784723700) (u:=5252) (v:=5235) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693384267=784713890 :=
  positive_midpoint (a:=17693368320) (b:=17693384267) (c:=17693491200) (lo:=784713213) (mid:=784713890) (hi:=784718465) (u:=677) (v:=4575) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693572103=784721912 :=
  positive_midpoint (a:=17693491200) (b:=17693572103) (c:=17693614080) (lo:=784718465) (mid:=784721912) (hi:=784723700) (u:=3447) (v:=1788) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693759942=784729894 :=
  positive_midpoint (a:=17693614080) (b:=17693759942) (c:=17693982720) (lo:=784723700) (mid:=784729894) (hi:=784739158) (u:=6194) (v:=9264) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693736960=784728881 :=
  positive_midpoint (a:=17693614080) (b:=17693736960) (c:=17693759942) (lo:=784723700) (mid:=784728881) (hi:=784729894) (u:=5181) (v:=1013) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17693859840=784734020 :=
  positive_midpoint (a:=17693759942) (b:=17693859840) (c:=17693982720) (lo:=784729894) (mid:=784734020) (hi:=784739158) (u:=4126) (v:=5138) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694351360=784754817 :=
  positive_midpoint (a:=17693982720) (b:=17694351360) (c:=17694842880) (lo:=784739158) (mid:=784754817) (hi:=784775663) (u:=15659) (v:=20846) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694105600=784744406 :=
  positive_midpoint (a:=17693982720) (b:=17694105600) (c:=17694351360) (lo:=784739158) (mid:=784744406) (hi:=784754817) (u:=5248) (v:=10411) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694010401=784740381 :=
  positive_midpoint (a:=17693982720) (b:=17694010401) (c:=17694105600) (lo:=784739158) (mid:=784740381) (hi:=784744406) (u:=1223) (v:=4025) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694228480=784749610 :=
  positive_midpoint (a:=17694105600) (b:=17694228480) (c:=17694351360) (lo:=784744406) (mid:=784749610) (hi:=784754817) (u:=5204) (v:=5207) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694597120=784765303 :=
  positive_midpoint (a:=17694351360) (b:=17694597120) (c:=17694842880) (lo:=784754817) (mid:=784765303) (hi:=784775663) (u:=10486) (v:=10360) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694474240=784760072 :=
  positive_midpoint (a:=17694351360) (b:=17694474240) (c:=17694597120) (lo:=784754817) (mid:=784760072) (hi:=784765303) (u:=5255) (v:=5231) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694720000=784770467 :=
  positive_midpoint (a:=17694597120) (b:=17694720000) (c:=17694842880) (lo:=784765303) (mid:=784770467) (hi:=784775663) (u:=5164) (v:=5196) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696440320=784843396 :=
  positive_midpoint (a:=17694842880) (b:=17696440320) (c:=17697914880) (lo:=784775663) (mid:=784843396) (hi:=784906026) (u:=67733) (v:=62630) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695638556=784809270 :=
  positive_midpoint (a:=17694842880) (b:=17695638556) (c:=17696440320) (lo:=784775663) (mid:=784809270) (hi:=784843396) (u:=33607) (v:=34126) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695211520=784791265 :=
  positive_midpoint (a:=17694842880) (b:=17695211520) (c:=17695638556) (lo:=784775663) (mid:=784791265) (hi:=784809270) (u:=15602) (v:=18005) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695088640=784785981 :=
  positive_midpoint (a:=17694842880) (b:=17695088640) (c:=17695211520) (lo:=784775663) (mid:=784785981) (hi:=784791265) (u:=10318) (v:=5284) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17694965760=784780777 :=
  positive_midpoint (a:=17694842880) (b:=17694965760) (c:=17695088640) (lo:=784775663) (mid:=784780777) (hi:=784785981) (u:=5114) (v:=5204) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695137554=784788087 :=
  positive_midpoint (a:=17695088640) (b:=17695137554) (c:=17695211520) (lo:=784785981) (mid:=784788087) (hi:=784791265) (u:=2106) (v:=3178) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695457280=784801651 :=
  positive_midpoint (a:=17695211520) (b:=17695457280) (c:=17695638556) (lo:=784791265) (mid:=784801651) (hi:=784809270) (u:=10386) (v:=7619) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695334400=784796508 :=
  positive_midpoint (a:=17695211520) (b:=17695334400) (c:=17695457280) (lo:=784791265) (mid:=784796508) (hi:=784801651) (u:=5243) (v:=5143) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695580160=784806803 :=
  positive_midpoint (a:=17695457280) (b:=17695580160) (c:=17695638556) (lo:=784801651) (mid:=784806803) (hi:=784809270) (u:=5152) (v:=2467) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695948800=784822462 :=
  positive_midpoint (a:=17695638556) (b:=17695948800) (c:=17696440320) (lo:=784809270) (mid:=784822462) (hi:=784843396) (u:=13192) (v:=20934) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695703040=784811953 :=
  positive_midpoint (a:=17695638556) (b:=17695703040) (c:=17695948800) (lo:=784809270) (mid:=784811953) (hi:=784822462) (u:=2683) (v:=10509) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695701184=784811854 :=
  positive_midpoint (a:=17695638556) (b:=17695701184) (c:=17695703040) (lo:=784809270) (mid:=784811854) (hi:=784811953) (u:=2584) (v:=99) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17695825920=784817274 :=
  positive_midpoint (a:=17695703040) (b:=17695825920) (c:=17695948800) (lo:=784811953) (mid:=784817274) (hi:=784822462) (u:=5321) (v:=5188) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696194560=784832932 :=
  positive_midpoint (a:=17695948800) (b:=17696194560) (c:=17696440320) (lo:=784822462) (mid:=784832932) (hi:=784843396) (u:=10470) (v:=10464) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696071680=784827643 :=
  positive_midpoint (a:=17695948800) (b:=17696071680) (c:=17696194560) (lo:=784822462) (mid:=784827643) (hi:=784832932) (u:=5181) (v:=5289) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696317440=784838161 :=
  positive_midpoint (a:=17696194560) (b:=17696317440) (c:=17696440320) (lo:=784832932) (mid:=784838161) (hi:=784843396) (u:=5229) (v:=5235) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697300480=784879931 :=
  positive_midpoint (a:=17696440320) (b:=17697300480) (c:=17697914880) (lo:=784843396) (mid:=784879931) (hi:=784906026) (u:=36535) (v:=26095) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696931840=784864246 :=
  positive_midpoint (a:=17696440320) (b:=17696931840) (c:=17697300480) (lo:=784843396) (mid:=784864246) (hi:=784879931) (u:=20850) (v:=15685) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696686080=784853823 :=
  positive_midpoint (a:=17696440320) (b:=17696686080) (c:=17696931840) (lo:=784843396) (mid:=784853823) (hi:=784864246) (u:=10427) (v:=10423) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696563200=784848618 :=
  positive_midpoint (a:=17696440320) (b:=17696563200) (c:=17696686080) (lo:=784843396) (mid:=784848618) (hi:=784853823) (u:=5222) (v:=5205) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696808960=784859018 :=
  positive_midpoint (a:=17696686080) (b:=17696808960) (c:=17696931840) (lo:=784853823) (mid:=784859018) (hi:=784864246) (u:=5195) (v:=5228) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697054720=784869478 :=
  positive_midpoint (a:=17696931840) (b:=17697054720) (c:=17697300480) (lo:=784864246) (mid:=784869478) (hi:=784879931) (u:=5232) (v:=10453) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17696953824=784865216 :=
  positive_midpoint (a:=17696931840) (b:=17696953824) (c:=17697054720) (lo:=784864246) (mid:=784865216) (hi:=784869478) (u:=970) (v:=4262) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697177600=784874653 :=
  positive_midpoint (a:=17697054720) (b:=17697177600) (c:=17697300480) (lo:=784869478) (mid:=784874653) (hi:=784879931) (u:=5175) (v:=5278) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697580210=784891878 :=
  positive_midpoint (a:=17697300480) (b:=17697580210) (c:=17697914880) (lo:=784879931) (mid:=784891878) (hi:=784906026) (u:=11947) (v:=14148) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697423360=784885262 :=
  positive_midpoint (a:=17697300480) (b:=17697423360) (c:=17697580210) (lo:=784879931) (mid:=784885262) (hi:=784891878) (u:=5331) (v:=6616) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697329650=784881198 :=
  positive_midpoint (a:=17697300480) (b:=17697329650) (c:=17697423360) (lo:=784879931) (mid:=784881198) (hi:=784885262) (u:=1267) (v:=4064) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697546240=784890410 :=
  positive_midpoint (a:=17697423360) (b:=17697546240) (c:=17697580210) (lo:=784885262) (mid:=784890410) (hi:=784891878) (u:=5148) (v:=1468) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697792000=784900810 :=
  positive_midpoint (a:=17697580210) (b:=17697792000) (c:=17697914880) (lo:=784891878) (mid:=784900810) (hi:=784906026) (u:=8932) (v:=5216) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697669120=784895597 :=
  positive_midpoint (a:=17697580210) (b:=17697669120) (c:=17697792000) (lo:=784891878) (mid:=784895597) (hi:=784900810) (u:=3719) (v:=5213) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17697893420=784905094 :=
  positive_midpoint (a:=17697792000) (b:=17697893420) (c:=17697914880) (lo:=784900810) (mid:=784905094) (hi:=784906026) (u:=4284) (v:=932) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank565237FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17691693926:ℕ).primeCounting=784642145 := c512 h0 h1
theorem rank565207FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17692632964:ℕ).primeCounting=784682091 := c521 h0 h1
theorem rank565189FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17693196435:ℕ).primeCounting=784705941 := c526 h0 h1
theorem rank565183FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17693384266:ℕ).primeCounting=784713890 := c529 h0 h1
theorem rank565177FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17693572102:ℕ).primeCounting=784721912 := c531 h0 h1
theorem rank565171FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17693759941:ℕ).primeCounting=784729894 := c534 h0 h1
theorem rank565163FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17694010400:ℕ).primeCounting=784740381 := c537 h0 h1
theorem rank565127FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17695137553:ℕ).primeCounting=784788087 := c547 h0 h1
theorem rank565111FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17695638555:ℕ).primeCounting=784809270 := c552 h0 h1
theorem rank565109FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17695701183:ℕ).primeCounting=784811854 := c553 h0 h1
theorem rank565069FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17696953823:ℕ).primeCounting=784865216 := c565 h0 h1
theorem rank565057FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17697329649:ℕ).primeCounting=784881198 := c569 h0 h1
theorem rank565049FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17697580209:ℕ).primeCounting=784891878 := c572 h0 h1
theorem rank565039FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17697893419:ℕ).primeCounting=784905094 := c575 h0 h1
end ConfirmedCensus17643724800To18147041280
