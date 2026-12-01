module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c544 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174253541=677617144 :=
  positive_midpoint (a:=15171352845) (b:=15174253541) (c:=15176878936) (lo:=677493253) (mid:=677617144) (hi:=677729185) (u:=123891) (v:=112041) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172918162=677559935 :=
  positive_midpoint (a:=15171352845) (b:=15172918162) (c:=15174253541) (lo:=677493253) (mid:=677559935) (hi:=677617144) (u:=66682) (v:=57209) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172181502=677528462 :=
  positive_midpoint (a:=15171352845) (b:=15172181502) (c:=15172918162) (lo:=677493253) (mid:=677528462) (hi:=677559935) (u:=35209) (v:=31473) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171747840=677510079 :=
  positive_midpoint (a:=15171352845) (b:=15171747840) (c:=15172181502) (lo:=677493253) (mid:=677510079) (hi:=677528462) (u:=16826) (v:=18383) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171502080=677499614 :=
  positive_midpoint (a:=15171352845) (b:=15171502080) (c:=15171747840) (lo:=677493253) (mid:=677499614) (hi:=677510079) (u:=6361) (v:=10465) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171379200=677494395 :=
  positive_midpoint (a:=15171352845) (b:=15171379200) (c:=15171502080) (lo:=677493253) (mid:=677494395) (hi:=677499614) (u:=1142) (v:=5219) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171624960=677504890 :=
  positive_midpoint (a:=15171502080) (b:=15171624960) (c:=15171747840) (lo:=677499614) (mid:=677504890) (hi:=677510079) (u:=5276) (v:=5189) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171993600=677520537 :=
  positive_midpoint (a:=15171747840) (b:=15171993600) (c:=15172181502) (lo:=677510079) (mid:=677520537) (hi:=677528462) (u:=10458) (v:=7925) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15171870720=677515346 :=
  positive_midpoint (a:=15171747840) (b:=15171870720) (c:=15171993600) (lo:=677510079) (mid:=677515346) (hi:=677520537) (u:=5267) (v:=5191) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172116480=677525740 :=
  positive_midpoint (a:=15171993600) (b:=15172116480) (c:=15172181502) (lo:=677520537) (mid:=677525740) (hi:=677528462) (u:=5203) (v:=2722) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172608000=677546706 :=
  positive_midpoint (a:=15172181502) (b:=15172608000) (c:=15172918162) (lo:=677528462) (mid:=677546706) (hi:=677559935) (u:=18244) (v:=13229) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172362240=677536169 :=
  positive_midpoint (a:=15172181502) (b:=15172362240) (c:=15172608000) (lo:=677528462) (mid:=677536169) (hi:=677546706) (u:=7707) (v:=10537) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172239360=677530900 :=
  positive_midpoint (a:=15172181502) (b:=15172239360) (c:=15172362240) (lo:=677528462) (mid:=677530900) (hi:=677536169) (u:=2438) (v:=5269) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172485120=677541475 :=
  positive_midpoint (a:=15172362240) (b:=15172485120) (c:=15172608000) (lo:=677536169) (mid:=677541475) (hi:=677546706) (u:=5306) (v:=5231) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172733991=677552106 :=
  positive_midpoint (a:=15172608000) (b:=15172733991) (c:=15172918162) (lo:=677546706) (mid:=677552106) (hi:=677559935) (u:=5400) (v:=7829) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172730880=677551980 :=
  positive_midpoint (a:=15172608000) (b:=15172730880) (c:=15172733991) (lo:=677546706) (mid:=677551980) (hi:=677552106) (u:=5274) (v:=126) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172853760=677557153 :=
  positive_midpoint (a:=15172733991) (b:=15172853760) (c:=15172918162) (lo:=677552106) (mid:=677557153) (hi:=677559935) (u:=5047) (v:=2782) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173468160=677583500 :=
  positive_midpoint (a:=15172918162) (b:=15173468160) (c:=15174253541) (lo:=677559935) (mid:=677583500) (hi:=677617144) (u:=23565) (v:=33644) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173148383=677569828 :=
  positive_midpoint (a:=15172918162) (b:=15173148383) (c:=15173468160) (lo:=677559935) (mid:=677569828) (hi:=677583500) (u:=9893) (v:=13672) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173056294=677565870 :=
  positive_midpoint (a:=15172918162) (b:=15173056294) (c:=15173148383) (lo:=677559935) (mid:=677565870) (hi:=677569828) (u:=5935) (v:=3958) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15172976640=677562435 :=
  positive_midpoint (a:=15172918162) (b:=15172976640) (c:=15173056294) (lo:=677559935) (mid:=677562435) (hi:=677565870) (u:=2500) (v:=3435) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173099520=677567738 :=
  positive_midpoint (a:=15173056294) (b:=15173099520) (c:=15173148383) (lo:=677565870) (mid:=677567738) (hi:=677569828) (u:=1868) (v:=2090) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173345280=677578203 :=
  positive_midpoint (a:=15173148383) (b:=15173345280) (c:=15173468160) (lo:=677569828) (mid:=677578203) (hi:=677583500) (u:=8375) (v:=5297) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173222400=677573013 :=
  positive_midpoint (a:=15173148383) (b:=15173222400) (c:=15173345280) (lo:=677569828) (mid:=677573013) (hi:=677578203) (u:=3185) (v:=5190) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173424658=677581670 :=
  positive_midpoint (a:=15173345280) (b:=15173424658) (c:=15173468160) (lo:=677578203) (mid:=677581670) (hi:=677583500) (u:=3467) (v:=1830) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173959680=677604550 :=
  positive_midpoint (a:=15173468160) (b:=15173959680) (c:=15174253541) (lo:=677583500) (mid:=677604550) (hi:=677617144) (u:=21050) (v:=12594) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173713920=677594091 :=
  positive_midpoint (a:=15173468160) (b:=15173713920) (c:=15173959680) (lo:=677583500) (mid:=677594091) (hi:=677604550) (u:=10591) (v:=10459) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173591040=677588810 :=
  positive_midpoint (a:=15173468160) (b:=15173591040) (c:=15173713920) (lo:=677583500) (mid:=677588810) (hi:=677594091) (u:=5310) (v:=5281) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173836800=677599336 :=
  positive_midpoint (a:=15173713920) (b:=15173836800) (c:=15173959680) (lo:=677594091) (mid:=677599336) (hi:=677604550) (u:=5245) (v:=5214) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174082560=677609833 :=
  positive_midpoint (a:=15173959680) (b:=15174082560) (c:=15174253541) (lo:=677604550) (mid:=677609833) (hi:=677617144) (u:=5283) (v:=7311) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15173977236=677605313 :=
  positive_midpoint (a:=15173959680) (b:=15173977236) (c:=15174082560) (lo:=677604550) (mid:=677605313) (hi:=677609833) (u:=763) (v:=4520) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174205440=677615083 :=
  positive_midpoint (a:=15174082560) (b:=15174205440) (c:=15174253541) (lo:=677609833) (mid:=677615083) (hi:=677617144) (u:=5250) (v:=2061) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175434240=677667515 :=
  positive_midpoint (a:=15174253541) (b:=15175434240) (c:=15176878936) (lo:=677617144) (mid:=677667515) (hi:=677729185) (u:=50371) (v:=61670) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174942720=677646546 :=
  positive_midpoint (a:=15174253541) (b:=15174942720) (c:=15175434240) (lo:=677617144) (mid:=677646546) (hi:=677667515) (u:=29402) (v:=20969) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174575909=677630920 :=
  positive_midpoint (a:=15174253541) (b:=15174575909) (c:=15174942720) (lo:=677617144) (mid:=677630920) (hi:=677646546) (u:=13776) (v:=15626) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174451200=677625558 :=
  positive_midpoint (a:=15174253541) (b:=15174451200) (c:=15174575909) (lo:=677617144) (mid:=677625558) (hi:=677630920) (u:=8414) (v:=5362) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174328320=677620349 :=
  positive_midpoint (a:=15174253541) (b:=15174328320) (c:=15174451200) (lo:=677617144) (mid:=677620349) (hi:=677625558) (u:=3205) (v:=5209) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174574080=677630838 :=
  positive_midpoint (a:=15174451200) (b:=15174574080) (c:=15174575909) (lo:=677625558) (mid:=677630838) (hi:=677630920) (u:=5280) (v:=82) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174714071=677636816 :=
  positive_midpoint (a:=15174575909) (b:=15174714071) (c:=15174942720) (lo:=677630920) (mid:=677636816) (hi:=677646546) (u:=5896) (v:=9730) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174696960=677636064 :=
  positive_midpoint (a:=15174575909) (b:=15174696960) (c:=15174714071) (lo:=677630920) (mid:=677636064) (hi:=677636816) (u:=5144) (v:=752) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174819840=677641366 :=
  positive_midpoint (a:=15174714071) (b:=15174819840) (c:=15174942720) (lo:=677636816) (mid:=677641366) (hi:=677646546) (u:=4550) (v:=5180) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175220686=677658387 :=
  positive_midpoint (a:=15174942720) (b:=15175220686) (c:=15175434240) (lo:=677646546) (mid:=677658387) (hi:=677667515) (u:=11841) (v:=9128) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175065600=677651703 :=
  positive_midpoint (a:=15174942720) (b:=15175065600) (c:=15175220686) (lo:=677646546) (mid:=677651703) (hi:=677658387) (u:=5157) (v:=6684) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15174990402=677648555 :=
  positive_midpoint (a:=15174942720) (b:=15174990402) (c:=15175065600) (lo:=677646546) (mid:=677648555) (hi:=677651703) (u:=2009) (v:=3148) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175188480=677656996 :=
  positive_midpoint (a:=15175065600) (b:=15175188480) (c:=15175220686) (lo:=677651703) (mid:=677656996) (hi:=677658387) (u:=5293) (v:=1391) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175358860=677664321 :=
  positive_midpoint (a:=15175220686) (b:=15175358860) (c:=15175434240) (lo:=677658387) (mid:=677664321) (hi:=677667515) (u:=5934) (v:=3194) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175311360=677662274 :=
  positive_midpoint (a:=15175220686) (b:=15175311360) (c:=15175358860) (lo:=677658387) (mid:=677662274) (hi:=677664321) (u:=3887) (v:=2047) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175404918=677666289 :=
  positive_midpoint (a:=15175358860) (b:=15175404918) (c:=15175434240) (lo:=677664321) (mid:=677666289) (hi:=677667515) (u:=1968) (v:=1226) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176294400=677704184 :=
  positive_midpoint (a:=15175434240) (b:=15176294400) (c:=15176878936) (lo:=677667515) (mid:=677704184) (hi:=677729185) (u:=36669) (v:=25001) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175819457=677683874 :=
  positive_midpoint (a:=15175434240) (b:=15175819457) (c:=15176294400) (lo:=677667515) (mid:=677683874) (hi:=677704184) (u:=16359) (v:=20310) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175680000=677677936 :=
  positive_midpoint (a:=15175434240) (b:=15175680000) (c:=15175819457) (lo:=677667515) (mid:=677677936) (hi:=677683874) (u:=10421) (v:=5938) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175557120=677672780 :=
  positive_midpoint (a:=15175434240) (b:=15175557120) (c:=15175680000) (lo:=677667515) (mid:=677672780) (hi:=677677936) (u:=5265) (v:=5156) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175802880=677683163 :=
  positive_midpoint (a:=15175680000) (b:=15175802880) (c:=15175819457) (lo:=677677936) (mid:=677683163) (hi:=677683874) (u:=5227) (v:=711) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176048640=677693596 :=
  positive_midpoint (a:=15175819457) (b:=15176048640) (c:=15176294400) (lo:=677683874) (mid:=677693596) (hi:=677704184) (u:=9722) (v:=10588) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15175925760=677688376 :=
  positive_midpoint (a:=15175819457) (b:=15175925760) (c:=15176048640) (lo:=677683874) (mid:=677688376) (hi:=677693596) (u:=4502) (v:=5220) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176171520=677698879 :=
  positive_midpoint (a:=15176048640) (b:=15176171520) (c:=15176294400) (lo:=677693596) (mid:=677698879) (hi:=677704184) (u:=5283) (v:=5305) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176540160=677714712 :=
  positive_midpoint (a:=15176294400) (b:=15176540160) (c:=15176878936) (lo:=677704184) (mid:=677714712) (hi:=677729185) (u:=10528) (v:=14473) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176417280=677709373 :=
  positive_midpoint (a:=15176294400) (b:=15176417280) (c:=15176540160) (lo:=677704184) (mid:=677709373) (hi:=677714712) (u:=5189) (v:=5339) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176372210=677707465 :=
  positive_midpoint (a:=15176294400) (b:=15176372210) (c:=15176417280) (lo:=677704184) (mid:=677707465) (hi:=677709373) (u:=3281) (v:=1908) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176510405=677713399 :=
  positive_midpoint (a:=15176417280) (b:=15176510405) (c:=15176540160) (lo:=677709373) (mid:=677713399) (hi:=677714712) (u:=4026) (v:=1313) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176663040=677719943 :=
  positive_midpoint (a:=15176540160) (b:=15176663040) (c:=15176878936) (lo:=677714712) (mid:=677719943) (hi:=677729185) (u:=5231) (v:=9242) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176648602=677719309 :=
  positive_midpoint (a:=15176540160) (b:=15176648602) (c:=15176663040) (lo:=677714712) (mid:=677719309) (hi:=677719943) (u:=4597) (v:=634) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15176785920=677725188 :=
  positive_midpoint (a:=15176663040) (b:=15176785920) (c:=15176878936) (lo:=677719943) (mid:=677725188) (hi:=677729185) (u:=5245) (v:=3997) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank659137FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15171352844:ℕ).primeCounting=677493253 := c512 h0 h1
theorem rank659101FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15172181501:ℕ).primeCounting=677528462 := c520 h0 h1
theorem rank659077FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15172733990:ℕ).primeCounting=677552106 := c526 h0 h1
theorem rank659069FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15172918161:ℕ).primeCounting=677559935 := c528 h0 h1
theorem rank659063FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15173056293:ℕ).primeCounting=677565870 := c530 h0 h1
theorem rank659059FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15173148382:ℕ).primeCounting=677569828 := c532 h0 h1
theorem rank659047FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15173424657:ℕ).primeCounting=677581670 := c535 h0 h1
theorem rank659023FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15173977235:ℕ).primeCounting=677605313 := c541 h0 h1
theorem rank659011FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15174253540:ℕ).primeCounting=677617144 := c544 h0 h1
theorem rank658997FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15174575908:ℕ).primeCounting=677630920 := c548 h0 h1
theorem rank658991FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15174714070:ℕ).primeCounting=677636816 := c550 h0 h1
theorem rank658979FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15174990401:ℕ).primeCounting=677648555 := c553 h0 h1
theorem rank658969FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15175220685:ℕ).primeCounting=677658387 := c556 h0 h1
theorem rank658963FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15175358859:ℕ).primeCounting=677664321 := c558 h0 h1
theorem rank658961FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15175404917:ℕ).primeCounting=677666289 := c559 h0 h1
theorem rank658943FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15175819456:ℕ).primeCounting=677683874 := c564 h0 h1
theorem rank658919FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15176372209:ℕ).primeCounting=677707465 := c569 h0 h1
theorem rank658913FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15176510404:ℕ).primeCounting=677713399 := c571 h0 h1
theorem rank658907FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15176648601:ℕ).primeCounting=677719309 := c573 h0 h1
end ConfirmedCensus15127142400To15630458880
