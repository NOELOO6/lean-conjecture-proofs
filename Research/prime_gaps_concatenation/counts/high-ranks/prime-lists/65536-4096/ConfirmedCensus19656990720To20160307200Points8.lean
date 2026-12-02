module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c544 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711075062=870022877 :=
  positive_midpoint (a:=19708108800) (b:=19711075062) (c:=19714498560) (lo:=869897601) (mid:=870022877) (hi:=870167206) (u:=125276) (v:=144329) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709706240=869965105 :=
  positive_midpoint (a:=19708108800) (b:=19709706240) (c:=19711075062) (lo:=869897601) (mid:=869965105) (hi:=870022877) (u:=67504) (v:=57772) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708968960=869933950 :=
  positive_midpoint (a:=19708108800) (b:=19708968960) (c:=19709706240) (lo:=869897601) (mid:=869933950) (hi:=869965105) (u:=36349) (v:=31155) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708477440=869913164 :=
  positive_midpoint (a:=19708108800) (b:=19708477440) (c:=19708968960) (lo:=869897601) (mid:=869913164) (hi:=869933950) (u:=15563) (v:=20786) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708278069=869904783 :=
  positive_midpoint (a:=19708108800) (b:=19708278069) (c:=19708477440) (lo:=869897601) (mid:=869904783) (hi:=869913164) (u:=7182) (v:=8381) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708231680=869902797 :=
  positive_midpoint (a:=19708108800) (b:=19708231680) (c:=19708278069) (lo:=869897601) (mid:=869902797) (hi:=869904783) (u:=5196) (v:=1986) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708354560=869907990 :=
  positive_midpoint (a:=19708278069) (b:=19708354560) (c:=19708477440) (lo:=869904783) (mid:=869907990) (hi:=869913164) (u:=3207) (v:=5174) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708723200=869923658 :=
  positive_midpoint (a:=19708477440) (b:=19708723200) (c:=19708968960) (lo:=869913164) (mid:=869923658) (hi:=869933950) (u:=10494) (v:=10292) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708600320=869918405 :=
  positive_midpoint (a:=19708477440) (b:=19708600320) (c:=19708723200) (lo:=869913164) (mid:=869918405) (hi:=869923658) (u:=5241) (v:=5253) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708846080=869928830 :=
  positive_midpoint (a:=19708723200) (b:=19708846080) (c:=19708968960) (lo:=869923658) (mid:=869928830) (hi:=869933950) (u:=5172) (v:=5120) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709337600=869949498 :=
  positive_midpoint (a:=19708968960) (b:=19709337600) (c:=19709706240) (lo:=869933950) (mid:=869949498) (hi:=869965105) (u:=15548) (v:=15607) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709091840=869939138 :=
  positive_midpoint (a:=19708968960) (b:=19709091840) (c:=19709337600) (lo:=869933950) (mid:=869939138) (hi:=869949498) (u:=5188) (v:=10360) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19708977243=869934299 :=
  positive_midpoint (a:=19708968960) (b:=19708977243) (c:=19709091840) (lo:=869933950) (mid:=869934299) (hi:=869939138) (u:=349) (v:=4839) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709214720=869944305 :=
  positive_midpoint (a:=19709091840) (b:=19709214720) (c:=19709337600) (lo:=869939138) (mid:=869944305) (hi:=869949498) (u:=5167) (v:=5193) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709460480=869954683 :=
  positive_midpoint (a:=19709337600) (b:=19709460480) (c:=19709706240) (lo:=869949498) (mid:=869954683) (hi:=869965105) (u:=5185) (v:=10422) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709443386=869953963 :=
  positive_midpoint (a:=19709337600) (b:=19709443386) (c:=19709460480) (lo:=869949498) (mid:=869953963) (hi:=869954683) (u:=4465) (v:=720) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709583360=869959882 :=
  positive_midpoint (a:=19709460480) (b:=19709583360) (c:=19709706240) (lo:=869954683) (mid:=869959882) (hi:=869965105) (u:=5199) (v:=5223) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710320640=869991028 :=
  positive_midpoint (a:=19709706240) (b:=19710320640) (c:=19711075062) (lo:=869965105) (mid:=869991028) (hi:=870022877) (u:=25923) (v:=31849) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709952000=869975490 :=
  positive_midpoint (a:=19709706240) (b:=19709952000) (c:=19710320640) (lo:=869965105) (mid:=869975490) (hi:=869991028) (u:=10385) (v:=15538) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709831856=869970341 :=
  positive_midpoint (a:=19709706240) (b:=19709831856) (c:=19709952000) (lo:=869965105) (mid:=869970341) (hi:=869975490) (u:=5236) (v:=5149) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709829120=869970231 :=
  positive_midpoint (a:=19709706240) (b:=19709829120) (c:=19709831856) (lo:=869965105) (mid:=869970231) (hi:=869970341) (u:=5126) (v:=110) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19709909552=869973690 :=
  positive_midpoint (a:=19709831856) (b:=19709909552) (c:=19709952000) (lo:=869970341) (mid:=869973690) (hi:=869975490) (u:=3349) (v:=1800) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710197760=869985815 :=
  positive_midpoint (a:=19709952000) (b:=19710197760) (c:=19710320640) (lo:=869975490) (mid:=869985815) (hi:=869991028) (u:=10325) (v:=5213) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710074880=869980647 :=
  positive_midpoint (a:=19709952000) (b:=19710074880) (c:=19710197760) (lo:=869975490) (mid:=869980647) (hi:=869985815) (u:=5157) (v:=5168) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710298040=869990086 :=
  positive_midpoint (a:=19710197760) (b:=19710298040) (c:=19710320640) (lo:=869985815) (mid:=869990086) (hi:=869991028) (u:=4271) (v:=942) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710689280=870006680 :=
  positive_midpoint (a:=19710320640) (b:=19710689280) (c:=19711075062) (lo:=869991028) (mid:=870006680) (hi:=870022877) (u:=15652) (v:=16197) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710443520=869996306 :=
  positive_midpoint (a:=19710320640) (b:=19710443520) (c:=19710689280) (lo:=869991028) (mid:=869996306) (hi:=870006680) (u:=5278) (v:=10374) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710375739=869993374 :=
  positive_midpoint (a:=19710320640) (b:=19710375739) (c:=19710443520) (lo:=869991028) (mid:=869993374) (hi:=869996306) (u:=2346) (v:=2932) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710566400=870001426 :=
  positive_midpoint (a:=19710443520) (b:=19710566400) (c:=19710689280) (lo:=869996306) (mid:=870001426) (hi:=870006680) (u:=5120) (v:=5254) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710935040=870017072 :=
  positive_midpoint (a:=19710689280) (b:=19710935040) (c:=19711075062) (lo:=870006680) (mid:=870017072) (hi:=870022877) (u:=10392) (v:=5805) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19710812160=870011885 :=
  positive_midpoint (a:=19710689280) (b:=19710812160) (c:=19710935040) (lo:=870006680) (mid:=870011885) (hi:=870017072) (u:=5205) (v:=5187) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711057920=870022190 :=
  positive_midpoint (a:=19710935040) (b:=19711057920) (c:=19711075062) (lo:=870017072) (mid:=870022190) (hi:=870022877) (u:=5118) (v:=687) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712629291=870088440 :=
  positive_midpoint (a:=19711075062) (b:=19712629291) (c:=19714498560) (lo:=870022877) (mid:=870088440) (hi:=870167206) (u:=65563) (v:=78766) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711795200=870053243 :=
  positive_midpoint (a:=19711075062) (b:=19711795200) (c:=19712629291) (lo:=870022877) (mid:=870053243) (hi:=870088440) (u:=30366) (v:=35197) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711541305=870042559 :=
  positive_midpoint (a:=19711075062) (b:=19711541305) (c:=19711795200) (lo:=870022877) (mid:=870042559) (hi:=870053243) (u:=19682) (v:=10684) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711303680=870032548 :=
  positive_midpoint (a:=19711075062) (b:=19711303680) (c:=19711541305) (lo:=870022877) (mid:=870032548) (hi:=870042559) (u:=9671) (v:=10011) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711180800=870027349 :=
  positive_midpoint (a:=19711075062) (b:=19711180800) (c:=19711303680) (lo:=870022877) (mid:=870027349) (hi:=870032548) (u:=4472) (v:=5199) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711426560=870037764 :=
  positive_midpoint (a:=19711303680) (b:=19711426560) (c:=19711541305) (lo:=870032548) (mid:=870037764) (hi:=870042559) (u:=5216) (v:=4795) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711672320=870048135 :=
  positive_midpoint (a:=19711541305) (b:=19711672320) (c:=19711795200) (lo:=870042559) (mid:=870048135) (hi:=870053243) (u:=5576) (v:=5108) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711549440=870042898 :=
  positive_midpoint (a:=19711541305) (b:=19711549440) (c:=19711672320) (lo:=870042559) (mid:=870042898) (hi:=870048135) (u:=339) (v:=5237) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711696724=870049162 :=
  positive_midpoint (a:=19711672320) (b:=19711696724) (c:=19711795200) (lo:=870048135) (mid:=870049162) (hi:=870053243) (u:=1027) (v:=4081) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712163840=870068858 :=
  positive_midpoint (a:=19711795200) (b:=19712163840) (c:=19712629291) (lo:=870053243) (mid:=870068858) (hi:=870088440) (u:=15615) (v:=19582) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712040960=870063682 :=
  positive_midpoint (a:=19711795200) (b:=19712040960) (c:=19712163840) (lo:=870053243) (mid:=870063682) (hi:=870068858) (u:=10439) (v:=5176) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19711918080=870058442 :=
  positive_midpoint (a:=19711795200) (b:=19711918080) (c:=19712040960) (lo:=870053243) (mid:=870058442) (hi:=870063682) (u:=5199) (v:=5240) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712162996=870068828 :=
  positive_midpoint (a:=19712040960) (b:=19712162996) (c:=19712163840) (lo:=870063682) (mid:=870068828) (hi:=870068858) (u:=5146) (v:=30) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712409600=870079140 :=
  positive_midpoint (a:=19712163840) (b:=19712409600) (c:=19712629291) (lo:=870068858) (mid:=870079140) (hi:=870088440) (u:=10282) (v:=9300) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712286720=870073930 :=
  positive_midpoint (a:=19712163840) (b:=19712286720) (c:=19712409600) (lo:=870068858) (mid:=870073930) (hi:=870079140) (u:=5072) (v:=5210) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712532480=870084319 :=
  positive_midpoint (a:=19712409600) (b:=19712532480) (c:=19712629291) (lo:=870079140) (mid:=870084319) (hi:=870088440) (u:=5179) (v:=4121) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713515520=870125983 :=
  positive_midpoint (a:=19712629291) (b:=19713515520) (c:=19714498560) (lo:=870088440) (mid:=870125983) (hi:=870167206) (u:=37543) (v:=41223) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713024000=870105186 :=
  positive_midpoint (a:=19712629291) (b:=19713024000) (c:=19713515520) (lo:=870088440) (mid:=870105186) (hi:=870125983) (u:=16746) (v:=20797) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712778240=870094765 :=
  positive_midpoint (a:=19712629291) (b:=19712778240) (c:=19713024000) (lo:=870088440) (mid:=870094765) (hi:=870105186) (u:=6325) (v:=10421) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712655360=870089529 :=
  positive_midpoint (a:=19712629291) (b:=19712655360) (c:=19712778240) (lo:=870088440) (mid:=870089529) (hi:=870094765) (u:=1089) (v:=5236) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19712901120=870099990 :=
  positive_midpoint (a:=19712778240) (b:=19712901120) (c:=19713024000) (lo:=870094765) (mid:=870099990) (hi:=870105186) (u:=5225) (v:=5196) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713269760=870115461 :=
  positive_midpoint (a:=19713024000) (b:=19713269760) (c:=19713515520) (lo:=870105186) (mid:=870115461) (hi:=870125983) (u:=10275) (v:=10522) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713146880=870110339 :=
  positive_midpoint (a:=19713024000) (b:=19713146880) (c:=19713269760) (lo:=870105186) (mid:=870110339) (hi:=870115461) (u:=5153) (v:=5122) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713392640=870120704 :=
  positive_midpoint (a:=19713269760) (b:=19713392640) (c:=19713515520) (lo:=870115461) (mid:=870120704) (hi:=870125983) (u:=5243) (v:=5279) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19714007040=870146528 :=
  positive_midpoint (a:=19713515520) (b:=19714007040) (c:=19714498560) (lo:=870125983) (mid:=870146528) (hi:=870167206) (u:=20545) (v:=20678) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713761280=870136256 :=
  positive_midpoint (a:=19713515520) (b:=19713761280) (c:=19714007040) (lo:=870125983) (mid:=870136256) (hi:=870146528) (u:=10273) (v:=10272) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713638400=870131063 :=
  positive_midpoint (a:=19713515520) (b:=19713638400) (c:=19713761280) (lo:=870125983) (mid:=870131063) (hi:=870136256) (u:=5080) (v:=5193) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19713884160=870141394 :=
  positive_midpoint (a:=19713761280) (b:=19713884160) (c:=19714007040) (lo:=870136256) (mid:=870141394) (hi:=870146528) (u:=5138) (v:=5134) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19714252800=870156887 :=
  positive_midpoint (a:=19714007040) (b:=19714252800) (c:=19714498560) (lo:=870146528) (mid:=870156887) (hi:=870167206) (u:=10359) (v:=10319) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19714129920=870151721 :=
  positive_midpoint (a:=19714007040) (b:=19714129920) (c:=19714252800) (lo:=870146528) (mid:=870151721) (hi:=870156887) (u:=5193) (v:=5166) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19714375680=870162076 :=
  positive_midpoint (a:=19714252800) (b:=19714375680) (c:=19714498560) (lo:=870156887) (mid:=870162076) (hi:=870167206) (u:=5189) (v:=5130) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank507401FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19708278068:ℕ).primeCounting=869904783 := c514 h0 h1
theorem rank507383FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19708977242:ℕ).primeCounting=869934299 := c521 h0 h1
theorem rank507371FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19709443385:ℕ).primeCounting=869953963 := c525 h0 h1
theorem rank507361FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19709831855:ℕ).primeCounting=869970341 := c530 h0 h1
theorem rank507359FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19709909551:ℕ).primeCounting=869973690 := c531 h0 h1
theorem rank507349FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19710298039:ℕ).primeCounting=869990086 := c535 h0 h1
theorem rank507347FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19710375738:ℕ).primeCounting=869993374 := c537 h0 h1
theorem rank507329FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19711075061:ℕ).primeCounting=870022877 := c544 h0 h1
theorem rank507317FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19711541304:ℕ).primeCounting=870042559 := c548 h0 h1
theorem rank507313FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19711696723:ℕ).primeCounting=870049162 := c551 h0 h1
theorem rank507301FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19712162995:ℕ).primeCounting=870068828 := c555 h0 h1
theorem rank507289FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19712629290:ℕ).primeCounting=870088440 := c560 h0 h1
end ConfirmedCensus19656990720To20160307200
