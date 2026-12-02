module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus11729756160To12107243520Boundaries
import ConfirmedCensus11729756160To12107243520Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus11729756160To12107243520
theorem c416 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761213440=531263807 :=
  positive_midpoint (a:=11759124480) (b:=11761213440) (c:=11763548160) (lo:=531173820) (mid:=531263807) (hi:=531364736) (u:=89987) (v:=100929) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760107520=531216142 :=
  positive_midpoint (a:=11759124480) (b:=11760107520) (c:=11761213440) (lo:=531173820) (mid:=531216142) (hi:=531263807) (u:=42322) (v:=47665) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759545518=531192014 :=
  positive_midpoint (a:=11759124480) (b:=11759545518) (c:=11760107520) (lo:=531173820) (mid:=531192014) (hi:=531216142) (u:=18194) (v:=24128) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759268950=531180106 :=
  positive_midpoint (a:=11759124480) (b:=11759268950) (c:=11759545518) (lo:=531173820) (mid:=531180106) (hi:=531192014) (u:=6286) (v:=11908) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759213638=531177731 :=
  positive_midpoint (a:=11759124480) (b:=11759213638) (c:=11759268950) (lo:=531173820) (mid:=531177731) (hi:=531180106) (u:=3911) (v:=2375) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759130671=531174076 :=
  positive_midpoint (a:=11759124480) (b:=11759130671) (c:=11759213638) (lo:=531173820) (mid:=531174076) (hi:=531177731) (u:=256) (v:=3655) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759247360=531179191 :=
  positive_midpoint (a:=11759213638) (b:=11759247360) (c:=11759268950) (lo:=531177731) (mid:=531179191) (hi:=531180106) (u:=1460) (v:=915) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759370240=531184476 :=
  positive_midpoint (a:=11759268950) (b:=11759370240) (c:=11759545518) (lo:=531180106) (mid:=531184476) (hi:=531192014) (u:=4370) (v:=7538) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759351919=531183668 :=
  positive_midpoint (a:=11759268950) (b:=11759351919) (c:=11759370240) (lo:=531180106) (mid:=531183668) (hi:=531184476) (u:=3562) (v:=808) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759493120=531189774 :=
  positive_midpoint (a:=11759370240) (b:=11759493120) (c:=11759545518) (lo:=531184476) (mid:=531189774) (hi:=531192014) (u:=5298) (v:=2240) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759861760=531205501 :=
  positive_midpoint (a:=11759545518) (b:=11759861760) (c:=11760107520) (lo:=531192014) (mid:=531205501) (hi:=531216142) (u:=13487) (v:=10641) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759738880=531200280 :=
  positive_midpoint (a:=11759545518) (b:=11759738880) (c:=11759861760) (lo:=531192014) (mid:=531200280) (hi:=531205501) (u:=8266) (v:=5221) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759616000=531195056 :=
  positive_midpoint (a:=11759545518) (b:=11759616000) (c:=11759738880) (lo:=531192014) (mid:=531195056) (hi:=531200280) (u:=3042) (v:=5224) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759849757=531204991 :=
  positive_midpoint (a:=11759738880) (b:=11759849757) (c:=11759861760) (lo:=531200280) (mid:=531204991) (hi:=531205501) (u:=4711) (v:=510) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759984640=531210831 :=
  positive_midpoint (a:=11759861760) (b:=11759984640) (c:=11760107520) (lo:=531205501) (mid:=531210831) (hi:=531216142) (u:=5330) (v:=5311) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11759877416=531206177 :=
  positive_midpoint (a:=11759861760) (b:=11759877416) (c:=11759984640) (lo:=531205501) (mid:=531206177) (hi:=531210831) (u:=676) (v:=4654) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760043372=531213352 :=
  positive_midpoint (a:=11759984640) (b:=11760043372) (c:=11760107520) (lo:=531210831) (mid:=531213352) (hi:=531216142) (u:=2521) (v:=2790) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760721920=531242656 :=
  positive_midpoint (a:=11760107520) (b:=11760721920) (c:=11761213440) (lo:=531216142) (mid:=531242656) (hi:=531263807) (u:=26514) (v:=21151) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760476160=531232016 :=
  positive_midpoint (a:=11760107520) (b:=11760476160) (c:=11760721920) (lo:=531216142) (mid:=531232016) (hi:=531242656) (u:=15874) (v:=10640) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760230400=531221515 :=
  positive_midpoint (a:=11760107520) (b:=11760230400) (c:=11760476160) (lo:=531216142) (mid:=531221515) (hi:=531232016) (u:=5373) (v:=10501) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760126351=531216957 :=
  positive_midpoint (a:=11760107520) (b:=11760126351) (c:=11760230400) (lo:=531216142) (mid:=531216957) (hi:=531221515) (u:=815) (v:=4558) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760353280=531226798 :=
  positive_midpoint (a:=11760230400) (b:=11760353280) (c:=11760476160) (lo:=531221515) (mid:=531226798) (hi:=531232016) (u:=5283) (v:=5218) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760541268=531234807 :=
  positive_midpoint (a:=11760476160) (b:=11760541268) (c:=11760721920) (lo:=531232016) (mid:=531234807) (hi:=531242656) (u:=2791) (v:=7849) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760513606=531233641 :=
  positive_midpoint (a:=11760476160) (b:=11760513606) (c:=11760541268) (lo:=531232016) (mid:=531233641) (hi:=531234807) (u:=1625) (v:=1166) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760599040=531237252 :=
  positive_midpoint (a:=11760541268) (b:=11760599040) (c:=11760721920) (lo:=531234807) (mid:=531237252) (hi:=531242656) (u:=2445) (v:=5404) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760967680=531253306 :=
  positive_midpoint (a:=11760721920) (b:=11760967680) (c:=11761213440) (lo:=531242656) (mid:=531253306) (hi:=531263807) (u:=10650) (v:=10501) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760928549=531251593 :=
  positive_midpoint (a:=11760721920) (b:=11760928549) (c:=11760967680) (lo:=531242656) (mid:=531251593) (hi:=531253306) (u:=8937) (v:=1713) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760844800=531247983 :=
  positive_midpoint (a:=11760721920) (b:=11760844800) (c:=11760928549) (lo:=531242656) (mid:=531247983) (hi:=531251593) (u:=5327) (v:=3610) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11760956213=531252820 :=
  positive_midpoint (a:=11760928549) (b:=11760956213) (c:=11760967680) (lo:=531251593) (mid:=531252820) (hi:=531253306) (u:=1227) (v:=486) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761094535=531258796 :=
  positive_midpoint (a:=11760967680) (b:=11761094535) (c:=11761213440) (lo:=531253306) (mid:=531258796) (hi:=531263807) (u:=5490) (v:=5011) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761090560=531258622 :=
  positive_midpoint (a:=11760967680) (b:=11761090560) (c:=11761094535) (lo:=531253306) (mid:=531258622) (hi:=531258796) (u:=5316) (v:=174) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761205195=531263459 :=
  positive_midpoint (a:=11761094535) (b:=11761205195) (c:=11761213440) (lo:=531258796) (mid:=531263459) (hi:=531263807) (u:=4663) (v:=348) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762256566=531308703 :=
  positive_midpoint (a:=11761213440) (b:=11762256566) (c:=11763548160) (lo:=531263807) (mid:=531308703) (hi:=531364736) (u:=44896) (v:=56033) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761786192=531288409 :=
  positive_midpoint (a:=11761213440) (b:=11761786192) (c:=11762256566) (lo:=531263807) (mid:=531288409) (hi:=531308703) (u:=24602) (v:=20294) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761459200=531274373 :=
  positive_midpoint (a:=11761213440) (b:=11761459200) (c:=11761786192) (lo:=531263807) (mid:=531274373) (hi:=531288409) (u:=10566) (v:=14036) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761336320=531269086 :=
  positive_midpoint (a:=11761213440) (b:=11761336320) (c:=11761459200) (lo:=531263807) (mid:=531269086) (hi:=531274373) (u:=5279) (v:=5287) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761288191=531266977 :=
  positive_midpoint (a:=11761213440) (b:=11761288191) (c:=11761336320) (lo:=531263807) (mid:=531266977) (hi:=531269086) (u:=3170) (v:=2109) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761343522=531269413 :=
  positive_midpoint (a:=11761336320) (b:=11761343522) (c:=11761459200) (lo:=531269086) (mid:=531269413) (hi:=531274373) (u:=327) (v:=4960) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761582080=531279700 :=
  positive_midpoint (a:=11761459200) (b:=11761582080) (c:=11761786192) (lo:=531274373) (mid:=531279700) (hi:=531288409) (u:=5327) (v:=8709) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761537186=531277715 :=
  positive_midpoint (a:=11761459200) (b:=11761537186) (c:=11761582080) (lo:=531274373) (mid:=531277715) (hi:=531279700) (u:=3342) (v:=1985) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761704960=531284968 :=
  positive_midpoint (a:=11761582080) (b:=11761704960) (c:=11761786192) (lo:=531279700) (mid:=531284968) (hi:=531288409) (u:=5268) (v:=3441) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762073600=531300780 :=
  positive_midpoint (a:=11761786192) (b:=11762073600) (c:=11762256566) (lo:=531288409) (mid:=531300780) (hi:=531308703) (u:=12371) (v:=7923) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761841529=531290821 :=
  positive_midpoint (a:=11761786192) (b:=11761841529) (c:=11762073600) (lo:=531288409) (mid:=531290821) (hi:=531300780) (u:=2412) (v:=9959) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761827840=531290205 :=
  positive_midpoint (a:=11761786192) (b:=11761827840) (c:=11761841529) (lo:=531288409) (mid:=531290205) (hi:=531290821) (u:=1796) (v:=616) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11761950720=531295530 :=
  positive_midpoint (a:=11761841529) (b:=11761950720) (c:=11762073600) (lo:=531290821) (mid:=531295530) (hi:=531300780) (u:=4709) (v:=5250) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762196480=531306142 :=
  positive_midpoint (a:=11762073600) (b:=11762196480) (c:=11762256566) (lo:=531300780) (mid:=531306142) (hi:=531308703) (u:=5362) (v:=2561) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762090547=531301511 :=
  positive_midpoint (a:=11762073600) (b:=11762090547) (c:=11762196480) (lo:=531300780) (mid:=531301511) (hi:=531306142) (u:=731) (v:=4631) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762201226=531306345 :=
  positive_midpoint (a:=11762196480) (b:=11762201226) (c:=11762256566) (lo:=531306142) (mid:=531306345) (hi:=531308703) (u:=203) (v:=2358) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762865340=531335007 :=
  positive_midpoint (a:=11762256566) (b:=11762865340) (c:=11763548160) (lo:=531308703) (mid:=531335007) (hi:=531364736) (u:=26304) (v:=29729) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762671633=531326703 :=
  positive_midpoint (a:=11762256566) (b:=11762671633) (c:=11762865340) (lo:=531308703) (mid:=531326703) (hi:=531335007) (u:=18000) (v:=8304) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762442240=531316714 :=
  positive_midpoint (a:=11762256566) (b:=11762442240) (c:=11762671633) (lo:=531308703) (mid:=531316714) (hi:=531326703) (u:=8011) (v:=9989) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762319360=531311469 :=
  positive_midpoint (a:=11762256566) (b:=11762319360) (c:=11762442240) (lo:=531308703) (mid:=531311469) (hi:=531316714) (u:=2766) (v:=5245) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762565120=531322087 :=
  positive_midpoint (a:=11762442240) (b:=11762565120) (c:=11762671633) (lo:=531316714) (mid:=531322087) (hi:=531326703) (u:=5373) (v:=4616) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762782322=531331445 :=
  positive_midpoint (a:=11762671633) (b:=11762782322) (c:=11762865340) (lo:=531326703) (mid:=531331445) (hi:=531335007) (u:=4742) (v:=3562) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762688000=531327389 :=
  positive_midpoint (a:=11762671633) (b:=11762688000) (c:=11762782322) (lo:=531326703) (mid:=531327389) (hi:=531331445) (u:=686) (v:=4056) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762810880=531332672 :=
  positive_midpoint (a:=11762782322) (b:=11762810880) (c:=11762865340) (lo:=531331445) (mid:=531332672) (hi:=531335007) (u:=1227) (v:=2335) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11763179520=531348609 :=
  positive_midpoint (a:=11762865340) (b:=11763179520) (c:=11763548160) (lo:=531335007) (mid:=531348609) (hi:=531364736) (u:=13602) (v:=16127) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11763031381=531342234 :=
  positive_midpoint (a:=11762865340) (b:=11763031381) (c:=11763179520) (lo:=531335007) (mid:=531342234) (hi:=531348609) (u:=7227) (v:=6375) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11762933760=531338044 :=
  positive_midpoint (a:=11762865340) (b:=11762933760) (c:=11763031381) (lo:=531335007) (mid:=531338044) (hi:=531342234) (u:=3037) (v:=4190) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11763056640=531343312 :=
  positive_midpoint (a:=11763031381) (b:=11763056640) (c:=11763179520) (lo:=531342234) (mid:=531343312) (hi:=531348609) (u:=1078) (v:=5297) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11763418826=531359093 :=
  positive_midpoint (a:=11763179520) (b:=11763418826) (c:=11763548160) (lo:=531348609) (mid:=531359093) (hi:=531364736) (u:=10484) (v:=5643) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11763302400=531354062 :=
  positive_midpoint (a:=11763179520) (b:=11763302400) (c:=11763418826) (lo:=531348609) (mid:=531354062) (hi:=531359093) (u:=5453) (v:=5031) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : Nat.count Nat.Prime 11763425280=531359388 :=
  positive_midpoint (a:=11763418826) (b:=11763425280) (c:=11763548160) (lo:=531359093) (mid:=531359388) (hi:=531364736) (u:=295) (v:=5348) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank850403FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759130670:ℕ).primeCounting=531174076 := c385 h0 h1
theorem rank850397FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759213637:ℕ).primeCounting=531177731 := c386 h0 h1
theorem rank850393FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759268949:ℕ).primeCounting=531180106 := c388 h0 h1
theorem rank850387FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759351918:ℕ).primeCounting=531183668 := c389 h0 h1
theorem rank850373FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759545517:ℕ).primeCounting=531192014 := c392 h0 h1
theorem rank850351FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759849756:ℕ).primeCounting=531204991 := c395 h0 h1
theorem rank850349FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11759877415:ℕ).primeCounting=531206177 := c397 h0 h1
theorem rank850337FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11760043371:ℕ).primeCounting=531213352 := c399 h0 h1
theorem rank850331FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11760126350:ℕ).primeCounting=531216957 := c401 h0 h1
theorem rank850303FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11760513605:ℕ).primeCounting=531233641 := c405 h0 h1
theorem rank850301FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11760541267:ℕ).primeCounting=531234807 := c406 h0 h1
theorem rank850273FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11760928548:ℕ).primeCounting=531251593 := c410 h0 h1
theorem rank850271FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11760956212:ℕ).primeCounting=531252820 := c411 h0 h1
theorem rank850261FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761094534:ℕ).primeCounting=531258796 := c414 h0 h1
theorem rank850253FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761205194:ℕ).primeCounting=531263459 := c415 h0 h1
theorem rank850247FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761288190:ℕ).primeCounting=531266977 := c417 h0 h1
theorem rank850243FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761343521:ℕ).primeCounting=531269413 := c419 h0 h1
theorem rank850229FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761537185:ℕ).primeCounting=531277715 := c421 h0 h1
theorem rank850211FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761786191:ℕ).primeCounting=531288409 := c424 h0 h1
theorem rank850207FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11761841528:ℕ).primeCounting=531290821 := c426 h0 h1
theorem rank850189FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11762090546:ℕ).primeCounting=531301511 := c429 h0 h1
theorem rank850181FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11762201225:ℕ).primeCounting=531306345 := c431 h0 h1
theorem rank850177FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11762256565:ℕ).primeCounting=531308703 := c432 h0 h1
theorem rank850147FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11762671632:ℕ).primeCounting=531326703 := c436 h0 h1
theorem rank850139FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11762782321:ℕ).primeCounting=531331445 := c438 h0 h1
theorem rank850133FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11762865339:ℕ).primeCounting=531335007 := c440 h0 h1
theorem rank850121FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11763031380:ℕ).primeCounting=531342234 := c442 h0 h1
theorem rank850093FromCounts (h0 : Nat.count Nat.Prime 11729756160=529907158) (h1 : Nat.count Nat.Prime 12107243520=546176346) : (11763418825:ℕ).primeCounting=531359093 := c446 h0 h1
end ConfirmedCensus11729756160To12107243520
