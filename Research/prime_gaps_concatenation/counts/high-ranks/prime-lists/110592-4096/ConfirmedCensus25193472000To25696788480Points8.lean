module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c544 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252208640=1102519147 :=
  positive_midpoint (a:=25248768000) (b:=25252208640) (c:=25255649280) (lo:=1102375454) (mid:=1102519147) (hi:=1102663061) (u:=143693) (v:=143914) b512_544 b544_576 (c512 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c528 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250488320=1102447289 :=
  positive_midpoint (a:=25248768000) (b:=25250488320) (c:=25252208640) (lo:=1102375454) (mid:=1102447289) (hi:=1102519147) (u:=71835) (v:=71858) b512_528 b528_544 (c512 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c520 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249751040=1102416408 :=
  positive_midpoint (a:=25248768000) (b:=25249751040) (c:=25250488320) (lo:=1102375454) (mid:=1102416408) (hi:=1102447289) (u:=40954) (v:=30881) b512_520 b520_528 (c512 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c516 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249259520=1102395988 :=
  positive_midpoint (a:=25248768000) (b:=25249259520) (c:=25249751040) (lo:=1102375454) (mid:=1102395988) (hi:=1102416408) (u:=20534) (v:=20420) b512_516 b516_520 (c512 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c514 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249013760=1102385687 :=
  positive_midpoint (a:=25248768000) (b:=25249013760) (c:=25249259520) (lo:=1102375454) (mid:=1102385687) (hi:=1102395988) (u:=10233) (v:=10301) b512_514 b514_516 (c512 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c513 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25248890880=1102380564 :=
  positive_midpoint (a:=25248768000) (b:=25248890880) (c:=25249013760) (lo:=1102375454) (mid:=1102380564) (hi:=1102385687) (u:=5110) (v:=5123) delta512 delta513 (c512 h0 h1) (c514 h0 h1) (by decide) (by decide)
theorem c515 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249136640=1102390853 :=
  positive_midpoint (a:=25249013760) (b:=25249136640) (c:=25249259520) (lo:=1102385687) (mid:=1102390853) (hi:=1102395988) (u:=5166) (v:=5135) delta514 delta515 (c514 h0 h1) (c516 h0 h1) (by decide) (by decide)
theorem c518 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249505280=1102406280 :=
  positive_midpoint (a:=25249259520) (b:=25249505280) (c:=25249751040) (lo:=1102395988) (mid:=1102406280) (hi:=1102416408) (u:=10292) (v:=10128) b516_518 b518_520 (c516 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c517 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249382400=1102401156 :=
  positive_midpoint (a:=25249259520) (b:=25249382400) (c:=25249505280) (lo:=1102395988) (mid:=1102401156) (hi:=1102406280) (u:=5168) (v:=5124) delta516 delta517 (c516 h0 h1) (c518 h0 h1) (by decide) (by decide)
theorem c519 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249628160=1102411297 :=
  positive_midpoint (a:=25249505280) (b:=25249628160) (c:=25249751040) (lo:=1102406280) (mid:=1102411297) (hi:=1102416408) (u:=5017) (v:=5111) delta518 delta519 (c518 h0 h1) (c520 h0 h1) (by decide) (by decide)
theorem c524 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249996800=1102426679 :=
  positive_midpoint (a:=25249751040) (b:=25249996800) (c:=25250488320) (lo:=1102416408) (mid:=1102426679) (hi:=1102447289) (u:=10271) (v:=20610) b520_524 b524_528 (c520 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c522 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249873920=1102421614 :=
  positive_midpoint (a:=25249751040) (b:=25249873920) (c:=25249996800) (lo:=1102416408) (mid:=1102421614) (hi:=1102426679) (u:=5206) (v:=5065) b520_522 b522_524 (c520 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c521 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249783484=1102417786 :=
  positive_midpoint (a:=25249751040) (b:=25249783484) (c:=25249873920) (lo:=1102416408) (mid:=1102417786) (hi:=1102421614) (u:=1378) (v:=3828) delta520 delta521 (c520 h0 h1) (c522 h0 h1) (by decide) (by decide)
theorem c523 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25249910995=1102423119 :=
  positive_midpoint (a:=25249873920) (b:=25249910995) (c:=25249996800) (lo:=1102421614) (mid:=1102423119) (hi:=1102426679) (u:=1505) (v:=3560) delta522 delta523 (c522 h0 h1) (c524 h0 h1) (by decide) (by decide)
theorem c526 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250242560=1102437020 :=
  positive_midpoint (a:=25249996800) (b:=25250242560) (c:=25250488320) (lo:=1102426679) (mid:=1102437020) (hi:=1102447289) (u:=10341) (v:=10269) b524_526 b526_528 (c524 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c525 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250119680=1102431810 :=
  positive_midpoint (a:=25249996800) (b:=25250119680) (c:=25250242560) (lo:=1102426679) (mid:=1102431810) (hi:=1102437020) (u:=5131) (v:=5210) delta524 delta525 (c524 h0 h1) (c526 h0 h1) (by decide) (by decide)
theorem c527 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250365440=1102442119 :=
  positive_midpoint (a:=25250242560) (b:=25250365440) (c:=25250488320) (lo:=1102437020) (mid:=1102442119) (hi:=1102447289) (u:=5099) (v:=5170) delta526 delta527 (c526 h0 h1) (c528 h0 h1) (by decide) (by decide)
theorem c536 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251225600=1102478225 :=
  positive_midpoint (a:=25250488320) (b:=25251225600) (c:=25252208640) (lo:=1102447289) (mid:=1102478225) (hi:=1102519147) (u:=30936) (v:=40922) b528_536 b536_544 (c528 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c532 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250734080=1102457581 :=
  positive_midpoint (a:=25250488320) (b:=25250734080) (c:=25251225600) (lo:=1102447289) (mid:=1102457581) (hi:=1102478225) (u:=10292) (v:=20644) b528_532 b532_536 (c528 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c530 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250611200=1102452446 :=
  positive_midpoint (a:=25250488320) (b:=25250611200) (c:=25250734080) (lo:=1102447289) (mid:=1102452446) (hi:=1102457581) (u:=5157) (v:=5135) b528_530 b530_532 (c528 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c529 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250548569=1102449789 :=
  positive_midpoint (a:=25250488320) (b:=25250548569) (c:=25250611200) (lo:=1102447289) (mid:=1102449789) (hi:=1102452446) (u:=2500) (v:=2657) delta528 delta529 (c528 h0 h1) (c530 h0 h1) (by decide) (by decide)
theorem c531 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250676087=1102455153 :=
  positive_midpoint (a:=25250611200) (b:=25250676087) (c:=25250734080) (lo:=1102452446) (mid:=1102455153) (hi:=1102457581) (u:=2707) (v:=2428) delta530 delta531 (c530 h0 h1) (c532 h0 h1) (by decide) (by decide)
theorem c534 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250979840=1102467885 :=
  positive_midpoint (a:=25250734080) (b:=25250979840) (c:=25251225600) (lo:=1102457581) (mid:=1102467885) (hi:=1102478225) (u:=10304) (v:=10340) b532_534 b534_536 (c532 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c533 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25250856960=1102462726 :=
  positive_midpoint (a:=25250734080) (b:=25250856960) (c:=25250979840) (lo:=1102457581) (mid:=1102462726) (hi:=1102467885) (u:=5145) (v:=5159) delta532 delta533 (c532 h0 h1) (c534 h0 h1) (by decide) (by decide)
theorem c535 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251102720=1102473056 :=
  positive_midpoint (a:=25250979840) (b:=25251102720) (c:=25251225600) (lo:=1102467885) (mid:=1102473056) (hi:=1102478225) (u:=5171) (v:=5169) delta534 delta535 (c534 h0 h1) (c536 h0 h1) (by decide) (by decide)
theorem c540 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251717120=1102498657 :=
  positive_midpoint (a:=25251225600) (b:=25251717120) (c:=25252208640) (lo:=1102478225) (mid:=1102498657) (hi:=1102519147) (u:=20432) (v:=20490) b536_540 b540_544 (c536 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c538 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251471360=1102488475 :=
  positive_midpoint (a:=25251225600) (b:=25251471360) (c:=25251717120) (lo:=1102478225) (mid:=1102488475) (hi:=1102498657) (u:=10250) (v:=10182) b536_538 b538_540 (c536 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c537 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251348480=1102483366 :=
  positive_midpoint (a:=25251225600) (b:=25251348480) (c:=25251471360) (lo:=1102478225) (mid:=1102483366) (hi:=1102488475) (u:=5141) (v:=5109) delta536 delta537 (c536 h0 h1) (c538 h0 h1) (by decide) (by decide)
theorem c539 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251594240=1102493608 :=
  positive_midpoint (a:=25251471360) (b:=25251594240) (c:=25251717120) (lo:=1102488475) (mid:=1102493608) (hi:=1102498657) (u:=5133) (v:=5049) delta538 delta539 (c538 h0 h1) (c540 h0 h1) (by decide) (by decide)
theorem c542 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251962880=1102508957 :=
  positive_midpoint (a:=25251717120) (b:=25251962880) (c:=25252208640) (lo:=1102498657) (mid:=1102508957) (hi:=1102519147) (u:=10300) (v:=10190) b540_542 b542_544 (c540 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c541 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25251840000=1102503810 :=
  positive_midpoint (a:=25251717120) (b:=25251840000) (c:=25251962880) (lo:=1102498657) (mid:=1102503810) (hi:=1102508957) (u:=5153) (v:=5147) delta540 delta541 (c540 h0 h1) (c542 h0 h1) (by decide) (by decide)
theorem c543 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252085760=1102514051 :=
  positive_midpoint (a:=25251962880) (b:=25252085760) (c:=25252208640) (lo:=1102508957) (mid:=1102514051) (hi:=1102519147) (u:=5094) (v:=5096) delta542 delta543 (c542 h0 h1) (c544 h0 h1) (by decide) (by decide)
theorem c560 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254051840=1102596147 :=
  positive_midpoint (a:=25252208640) (b:=25254051840) (c:=25255649280) (lo:=1102519147) (mid:=1102596147) (hi:=1102663061) (u:=77000) (v:=66914) b544_560 b560_576 (c544 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c552 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253068800=1102555128 :=
  positive_midpoint (a:=25252208640) (b:=25253068800) (c:=25254051840) (lo:=1102519147) (mid:=1102555128) (hi:=1102596147) (u:=35981) (v:=41019) b544_552 b552_560 (c544 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c548 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252577280=1102534556 :=
  positive_midpoint (a:=25252208640) (b:=25252577280) (c:=25253068800) (lo:=1102519147) (mid:=1102534556) (hi:=1102555128) (u:=15409) (v:=20572) b544_548 b548_552 (c544 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c546 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252454400=1102529482 :=
  positive_midpoint (a:=25252208640) (b:=25252454400) (c:=25252577280) (lo:=1102519147) (mid:=1102529482) (hi:=1102534556) (u:=10335) (v:=5074) b544_546 b546_548 (c544 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c545 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252331520=1102524334 :=
  positive_midpoint (a:=25252208640) (b:=25252331520) (c:=25252454400) (lo:=1102519147) (mid:=1102524334) (hi:=1102529482) (u:=5187) (v:=5148) delta544 delta545 (c544 h0 h1) (c546 h0 h1) (by decide) (by decide)
theorem c547 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252461484=1102529769 :=
  positive_midpoint (a:=25252454400) (b:=25252461484) (c:=25252577280) (lo:=1102529482) (mid:=1102529769) (hi:=1102534556) (u:=287) (v:=4787) delta546 delta547 (c546 h0 h1) (c548 h0 h1) (by decide) (by decide)
theorem c550 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252823040=1102544753 :=
  positive_midpoint (a:=25252577280) (b:=25252823040) (c:=25253068800) (lo:=1102534556) (mid:=1102544753) (hi:=1102555128) (u:=10197) (v:=10375) b548_550 b550_552 (c548 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c549 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252700160=1102539664 :=
  positive_midpoint (a:=25252577280) (b:=25252700160) (c:=25252823040) (lo:=1102534556) (mid:=1102539664) (hi:=1102544753) (u:=5108) (v:=5089) delta548 delta549 (c548 h0 h1) (c550 h0 h1) (by decide) (by decide)
theorem c551 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25252945920=1102549944 :=
  positive_midpoint (a:=25252823040) (b:=25252945920) (c:=25253068800) (lo:=1102544753) (mid:=1102549944) (hi:=1102555128) (u:=5191) (v:=5184) delta550 delta551 (c550 h0 h1) (c552 h0 h1) (by decide) (by decide)
theorem c556 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253560320=1102575696 :=
  positive_midpoint (a:=25253068800) (b:=25253560320) (c:=25254051840) (lo:=1102555128) (mid:=1102575696) (hi:=1102596147) (u:=20568) (v:=20451) b552_556 b556_560 (c552 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c554 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253314560=1102565426 :=
  positive_midpoint (a:=25253068800) (b:=25253314560) (c:=25253560320) (lo:=1102555128) (mid:=1102565426) (hi:=1102575696) (u:=10298) (v:=10270) b552_554 b554_556 (c552 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c553 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253191680=1102560255 :=
  positive_midpoint (a:=25253068800) (b:=25253191680) (c:=25253314560) (lo:=1102555128) (mid:=1102560255) (hi:=1102565426) (u:=5127) (v:=5171) delta552 delta553 (c552 h0 h1) (c554 h0 h1) (by decide) (by decide)
theorem c555 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253437440=1102570605 :=
  positive_midpoint (a:=25253314560) (b:=25253437440) (c:=25253560320) (lo:=1102565426) (mid:=1102570605) (hi:=1102575696) (u:=5179) (v:=5091) delta554 delta555 (c554 h0 h1) (c556 h0 h1) (by decide) (by decide)
theorem c558 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253806080=1102585992 :=
  positive_midpoint (a:=25253560320) (b:=25253806080) (c:=25254051840) (lo:=1102575696) (mid:=1102585992) (hi:=1102596147) (u:=10296) (v:=10155) b556_558 b558_560 (c556 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c557 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253683200=1102580866 :=
  positive_midpoint (a:=25253560320) (b:=25253683200) (c:=25253806080) (lo:=1102575696) (mid:=1102580866) (hi:=1102585992) (u:=5170) (v:=5126) delta556 delta557 (c556 h0 h1) (c558 h0 h1) (by decide) (by decide)
theorem c559 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25253928960=1102591084 :=
  positive_midpoint (a:=25253806080) (b:=25253928960) (c:=25254051840) (lo:=1102585992) (mid:=1102591084) (hi:=1102596147) (u:=5092) (v:=5063) delta558 delta559 (c558 h0 h1) (c560 h0 h1) (by decide) (by decide)
theorem c568 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254912000=1102632204 :=
  positive_midpoint (a:=25254051840) (b:=25254912000) (c:=25255649280) (lo:=1102596147) (mid:=1102632204) (hi:=1102663061) (u:=36057) (v:=30857) b560_568 b568_576 (c560 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c564 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254420480=1102611440 :=
  positive_midpoint (a:=25254051840) (b:=25254420480) (c:=25254912000) (lo:=1102596147) (mid:=1102611440) (hi:=1102632204) (u:=15293) (v:=20764) b560_564 b564_568 (c560 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c562 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254297600=1102606405 :=
  positive_midpoint (a:=25254051840) (b:=25254297600) (c:=25254420480) (lo:=1102596147) (mid:=1102606405) (hi:=1102611440) (u:=10258) (v:=5035) b560_562 b562_564 (c560 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c561 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254174720=1102601270 :=
  positive_midpoint (a:=25254051840) (b:=25254174720) (c:=25254297600) (lo:=1102596147) (mid:=1102601270) (hi:=1102606405) (u:=5123) (v:=5135) delta560 delta561 (c560 h0 h1) (c562 h0 h1) (by decide) (by decide)
theorem c563 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254374690=1102609592 :=
  positive_midpoint (a:=25254297600) (b:=25254374690) (c:=25254420480) (lo:=1102606405) (mid:=1102609592) (hi:=1102611440) (u:=3187) (v:=1848) delta562 delta563 (c562 h0 h1) (c564 h0 h1) (by decide) (by decide)
theorem c566 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254666240=1102621824 :=
  positive_midpoint (a:=25254420480) (b:=25254666240) (c:=25254912000) (lo:=1102611440) (mid:=1102621824) (hi:=1102632204) (u:=10384) (v:=10380) b564_566 b566_568 (c564 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c565 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254543360=1102616654 :=
  positive_midpoint (a:=25254420480) (b:=25254543360) (c:=25254666240) (lo:=1102611440) (mid:=1102616654) (hi:=1102621824) (u:=5214) (v:=5170) delta564 delta565 (c564 h0 h1) (c566 h0 h1) (by decide) (by decide)
theorem c567 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25254789120=1102627012 :=
  positive_midpoint (a:=25254666240) (b:=25254789120) (c:=25254912000) (lo:=1102621824) (mid:=1102627012) (hi:=1102632204) (u:=5188) (v:=5192) delta566 delta567 (c566 h0 h1) (c568 h0 h1) (by decide) (by decide)
theorem c572 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255280640=1102647698 :=
  positive_midpoint (a:=25254912000) (b:=25255280640) (c:=25255649280) (lo:=1102632204) (mid:=1102647698) (hi:=1102663061) (u:=15494) (v:=15363) b568_572 b572_576 (c568 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c570 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255140053=1102641756 :=
  positive_midpoint (a:=25254912000) (b:=25255140053) (c:=25255280640) (lo:=1102632204) (mid:=1102641756) (hi:=1102647698) (u:=9552) (v:=5942) b568_570 b570_572 (c568 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c569 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255034880=1102637345 :=
  positive_midpoint (a:=25254912000) (b:=25255034880) (c:=25255140053) (lo:=1102632204) (mid:=1102637345) (hi:=1102641756) (u:=5141) (v:=4411) delta568 delta569 (c568 h0 h1) (c570 h0 h1) (by decide) (by decide)
theorem c571 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255157760=1102642491 :=
  positive_midpoint (a:=25255140053) (b:=25255157760) (c:=25255280640) (lo:=1102641756) (mid:=1102642491) (hi:=1102647698) (u:=735) (v:=5207) delta570 delta571 (c570 h0 h1) (c572 h0 h1) (by decide) (by decide)
theorem c574 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255522752=1102657786 :=
  positive_midpoint (a:=25255280640) (b:=25255522752) (c:=25255649280) (lo:=1102647698) (mid:=1102657786) (hi:=1102663061) (u:=10088) (v:=5275) b572_574 b574_576 (c572 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem c573 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255403520=1102652803 :=
  positive_midpoint (a:=25255280640) (b:=25255403520) (c:=25255522752) (lo:=1102647698) (mid:=1102652803) (hi:=1102657786) (u:=5105) (v:=4983) delta572 delta573 (c572 h0 h1) (c574 h0 h1) (by decide) (by decide)
theorem c575 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25255526400=1102657940 :=
  positive_midpoint (a:=25255522752) (b:=25255526400) (c:=25255649280) (lo:=1102657786) (mid:=1102657940) (hi:=1102663061) (u:=154) (v:=5121) delta574 delta575 (c574 h0 h1) (c576 h0 h1) (by decide) (by decide)
theorem rank396043FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25249783483:ℕ).primeCounting=1102417786 := c521 h0 h1
theorem rank396041FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25249910994:ℕ).primeCounting=1102423119 := c523 h0 h1
theorem rank396031FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25250548568:ℕ).primeCounting=1102449789 := c529 h0 h1
theorem rank396029FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25250676086:ℕ).primeCounting=1102455153 := c531 h0 h1
theorem rank396001FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25252461483:ℕ).primeCounting=1102529769 := c547 h0 h1
theorem rank395971FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25254374689:ℕ).primeCounting=1102609592 := c563 h0 h1
theorem rank395959FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25255140052:ℕ).primeCounting=1102641756 := c570 h0 h1
theorem rank395953FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25255522751:ℕ).primeCounting=1102657786 := c574 h0 h1
end ConfirmedCensus25193472000To25696788480
