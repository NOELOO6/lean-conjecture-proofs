module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c480 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215232000=933378797 :=
  positive_midpoint (a:=21211791360) (b:=21215232000) (c:=21218672640) (lo:=933233956) (mid:=933378797) (hi:=933523308) (u:=144841) (v:=144511) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213511680=933306257 :=
  positive_midpoint (a:=21211791360) (b:=21213511680) (c:=21215232000) (lo:=933233956) (mid:=933306257) (hi:=933378797) (u:=72301) (v:=72540) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212774400=933275305 :=
  positive_midpoint (a:=21211791360) (b:=21212774400) (c:=21213511680) (lo:=933233956) (mid:=933275305) (hi:=933306257) (u:=41349) (v:=30952) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212282880=933254587 :=
  positive_midpoint (a:=21211791360) (b:=21212282880) (c:=21212774400) (lo:=933233956) (mid:=933254587) (hi:=933275305) (u:=20631) (v:=20718) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212037120=933244247 :=
  positive_midpoint (a:=21211791360) (b:=21212037120) (c:=21212282880) (lo:=933233956) (mid:=933244247) (hi:=933254587) (u:=10291) (v:=10340) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211914240=933239086 :=
  positive_midpoint (a:=21211791360) (b:=21211914240) (c:=21212037120) (lo:=933233956) (mid:=933239086) (hi:=933244247) (u:=5130) (v:=5161) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212160000=933249402 :=
  positive_midpoint (a:=21212037120) (b:=21212160000) (c:=21212282880) (lo:=933244247) (mid:=933249402) (hi:=933254587) (u:=5155) (v:=5185) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212528640=933264889 :=
  positive_midpoint (a:=21212282880) (b:=21212528640) (c:=21212774400) (lo:=933254587) (mid:=933264889) (hi:=933275305) (u:=10302) (v:=10416) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212405760=933259714 :=
  positive_midpoint (a:=21212282880) (b:=21212405760) (c:=21212528640) (lo:=933254587) (mid:=933259714) (hi:=933264889) (u:=5127) (v:=5175) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212651520=933270122 :=
  positive_midpoint (a:=21212528640) (b:=21212651520) (c:=21212774400) (lo:=933264889) (mid:=933270122) (hi:=933275305) (u:=5233) (v:=5183) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213143040=933290843 :=
  positive_midpoint (a:=21212774400) (b:=21213143040) (c:=21213511680) (lo:=933275305) (mid:=933290843) (hi:=933306257) (u:=15538) (v:=15414) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213020160=933285725 :=
  positive_midpoint (a:=21212774400) (b:=21213020160) (c:=21213143040) (lo:=933275305) (mid:=933285725) (hi:=933290843) (u:=10420) (v:=5118) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21212897280=933280528 :=
  positive_midpoint (a:=21212774400) (b:=21212897280) (c:=21213020160) (lo:=933275305) (mid:=933280528) (hi:=933285725) (u:=5223) (v:=5197) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213091872=933288724 :=
  positive_midpoint (a:=21213020160) (b:=21213091872) (c:=21213143040) (lo:=933285725) (mid:=933288724) (hi:=933290843) (u:=2999) (v:=2119) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213271872=933296314 :=
  positive_midpoint (a:=21213143040) (b:=21213271872) (c:=21213511680) (lo:=933290843) (mid:=933296314) (hi:=933306257) (u:=5471) (v:=9943) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213265920=933296060 :=
  positive_midpoint (a:=21213143040) (b:=21213265920) (c:=21213271872) (lo:=933290843) (mid:=933296060) (hi:=933296314) (u:=5217) (v:=254) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213388800=933301172 :=
  positive_midpoint (a:=21213271872) (b:=21213388800) (c:=21213511680) (lo:=933296314) (mid:=933301172) (hi:=933306257) (u:=4858) (v:=5085) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214248960=933337511 :=
  positive_midpoint (a:=21213511680) (b:=21214248960) (c:=21215232000) (lo:=933306257) (mid:=933337511) (hi:=933378797) (u:=31254) (v:=41286) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213880320=933321735 :=
  positive_midpoint (a:=21213511680) (b:=21213880320) (c:=21214248960) (lo:=933306257) (mid:=933321735) (hi:=933337511) (u:=15478) (v:=15776) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213757440=933316639 :=
  positive_midpoint (a:=21213511680) (b:=21213757440) (c:=21213880320) (lo:=933306257) (mid:=933316639) (hi:=933321735) (u:=10382) (v:=5096) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213634560=933311480 :=
  positive_midpoint (a:=21213511680) (b:=21213634560) (c:=21213757440) (lo:=933306257) (mid:=933311480) (hi:=933316639) (u:=5223) (v:=5159) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213811889=933318903 :=
  positive_midpoint (a:=21213757440) (b:=21213811889) (c:=21213880320) (lo:=933316639) (mid:=933318903) (hi:=933321735) (u:=2264) (v:=2832) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214003200=933326995 :=
  positive_midpoint (a:=21213880320) (b:=21214003200) (c:=21214248960) (lo:=933321735) (mid:=933326995) (hi:=933337511) (u:=5260) (v:=10516) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21213901895=933322701 :=
  positive_midpoint (a:=21213880320) (b:=21213901895) (c:=21214003200) (lo:=933321735) (mid:=933322701) (hi:=933326995) (u:=966) (v:=4294) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214126080=933332224 :=
  positive_midpoint (a:=21214003200) (b:=21214126080) (c:=21214248960) (lo:=933326995) (mid:=933332224) (hi:=933337511) (u:=5229) (v:=5287) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214740480=933358209 :=
  positive_midpoint (a:=21214248960) (b:=21214740480) (c:=21215232000) (lo:=933337511) (mid:=933358209) (hi:=933378797) (u:=20698) (v:=20588) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214494720=933347876 :=
  positive_midpoint (a:=21214248960) (b:=21214494720) (c:=21214740480) (lo:=933337511) (mid:=933347876) (hi:=933358209) (u:=10365) (v:=10333) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214371840=933342655 :=
  positive_midpoint (a:=21214248960) (b:=21214371840) (c:=21214494720) (lo:=933337511) (mid:=933342655) (hi:=933347876) (u:=5144) (v:=5221) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214617600=933353079 :=
  positive_midpoint (a:=21214494720) (b:=21214617600) (c:=21214740480) (lo:=933347876) (mid:=933353079) (hi:=933358209) (u:=5203) (v:=5130) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214986240=933368541 :=
  positive_midpoint (a:=21214740480) (b:=21214986240) (c:=21215232000) (lo:=933358209) (mid:=933368541) (hi:=933378797) (u:=10332) (v:=10256) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21214863360=933363429 :=
  positive_midpoint (a:=21214740480) (b:=21214863360) (c:=21214986240) (lo:=933358209) (mid:=933363429) (hi:=933368541) (u:=5220) (v:=5112) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215109120=933373635 :=
  positive_midpoint (a:=21214986240) (b:=21215109120) (c:=21215232000) (lo:=933368541) (mid:=933373635) (hi:=933378797) (u:=5094) (v:=5162) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217075200=933456236 :=
  positive_midpoint (a:=21215232000) (b:=21217075200) (c:=21218672640) (lo:=933378797) (mid:=933456236) (hi:=933523308) (u:=77439) (v:=67072) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216092160=933415050 :=
  positive_midpoint (a:=21215232000) (b:=21216092160) (c:=21217075200) (lo:=933378797) (mid:=933415050) (hi:=933456236) (u:=36253) (v:=41186) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215600640=933394281 :=
  positive_midpoint (a:=21215232000) (b:=21215600640) (c:=21216092160) (lo:=933378797) (mid:=933394281) (hi:=933415050) (u:=15484) (v:=20769) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215477760=933389111 :=
  positive_midpoint (a:=21215232000) (b:=21215477760) (c:=21215600640) (lo:=933378797) (mid:=933389111) (hi:=933394281) (u:=10314) (v:=5170) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215354880=933383949 :=
  positive_midpoint (a:=21215232000) (b:=21215354880) (c:=21215477760) (lo:=933378797) (mid:=933383949) (hi:=933389111) (u:=5152) (v:=5162) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215522125=933391013 :=
  positive_midpoint (a:=21215477760) (b:=21215522125) (c:=21215600640) (lo:=933389111) (mid:=933391013) (hi:=933394281) (u:=1902) (v:=3268) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215846400=933404765 :=
  positive_midpoint (a:=21215600640) (b:=21215846400) (c:=21216092160) (lo:=933394281) (mid:=933404765) (hi:=933415050) (u:=10484) (v:=10285) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215723520=933399493 :=
  positive_midpoint (a:=21215600640) (b:=21215723520) (c:=21215846400) (lo:=933394281) (mid:=933399493) (hi:=933404765) (u:=5212) (v:=5272) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21215969280=933409890 :=
  positive_midpoint (a:=21215846400) (b:=21215969280) (c:=21216092160) (lo:=933404765) (mid:=933409890) (hi:=933415050) (u:=5125) (v:=5160) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216583680=933435702 :=
  positive_midpoint (a:=21216092160) (b:=21216583680) (c:=21217075200) (lo:=933415050) (mid:=933435702) (hi:=933456236) (u:=20652) (v:=20534) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216337920=933425363 :=
  positive_midpoint (a:=21216092160) (b:=21216337920) (c:=21216583680) (lo:=933415050) (mid:=933425363) (hi:=933435702) (u:=10313) (v:=10339) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216215040=933420204 :=
  positive_midpoint (a:=21216092160) (b:=21216215040) (c:=21216337920) (lo:=933415050) (mid:=933420204) (hi:=933425363) (u:=5154) (v:=5159) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216460800=933430501 :=
  positive_midpoint (a:=21216337920) (b:=21216460800) (c:=21216583680) (lo:=933425363) (mid:=933430501) (hi:=933435702) (u:=5138) (v:=5201) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216829440=933445993 :=
  positive_midpoint (a:=21216583680) (b:=21216829440) (c:=21217075200) (lo:=933435702) (mid:=933445993) (hi:=933456236) (u:=10291) (v:=10243) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216706560=933440802 :=
  positive_midpoint (a:=21216583680) (b:=21216706560) (c:=21216829440) (lo:=933435702) (mid:=933440802) (hi:=933445993) (u:=5100) (v:=5191) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21216952320=933451116 :=
  positive_midpoint (a:=21216829440) (b:=21216952320) (c:=21217075200) (lo:=933445993) (mid:=933451116) (hi:=933456236) (u:=5123) (v:=5120) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217862895=933489314 :=
  positive_midpoint (a:=21217075200) (b:=21217862895) (c:=21218672640) (lo:=933456236) (mid:=933489314) (hi:=933523308) (u:=33078) (v:=33994) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217443840=933471720 :=
  positive_midpoint (a:=21217075200) (b:=21217443840) (c:=21217862895) (lo:=933456236) (mid:=933471720) (hi:=933489314) (u:=15484) (v:=17594) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217320960=933466567 :=
  positive_midpoint (a:=21217075200) (b:=21217320960) (c:=21217443840) (lo:=933456236) (mid:=933466567) (hi:=933471720) (u:=10331) (v:=5153) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217198080=933461385 :=
  positive_midpoint (a:=21217075200) (b:=21217198080) (c:=21217320960) (lo:=933456236) (mid:=933461385) (hi:=933466567) (u:=5149) (v:=5182) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217322671=933466642 :=
  positive_midpoint (a:=21217320960) (b:=21217322671) (c:=21217443840) (lo:=933466567) (mid:=933466642) (hi:=933471720) (u:=75) (v:=5078) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217689600=933482049 :=
  positive_midpoint (a:=21217443840) (b:=21217689600) (c:=21217862895) (lo:=933471720) (mid:=933482049) (hi:=933489314) (u:=10329) (v:=7265) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217566720=933476890 :=
  positive_midpoint (a:=21217443840) (b:=21217566720) (c:=21217689600) (lo:=933471720) (mid:=933476890) (hi:=933482049) (u:=5170) (v:=5159) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217812480=933487214 :=
  positive_midpoint (a:=21217689600) (b:=21217812480) (c:=21217862895) (lo:=933482049) (mid:=933487214) (hi:=933489314) (u:=5165) (v:=2100) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21218181120=933502815 :=
  positive_midpoint (a:=21217862895) (b:=21218181120) (c:=21218672640) (lo:=933489314) (mid:=933502815) (hi:=933523308) (u:=13501) (v:=20493) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217952935=933493117 :=
  positive_midpoint (a:=21217862895) (b:=21217952935) (c:=21218181120) (lo:=933489314) (mid:=933493117) (hi:=933502815) (u:=3803) (v:=9698) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21217935360=933492395 :=
  positive_midpoint (a:=21217862895) (b:=21217935360) (c:=21217952935) (lo:=933489314) (mid:=933492395) (hi:=933493117) (u:=3081) (v:=722) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21218058240=933497676 :=
  positive_midpoint (a:=21217952935) (b:=21218058240) (c:=21218181120) (lo:=933493117) (mid:=933497676) (hi:=933502815) (u:=4559) (v:=5139) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21218426880=933513064 :=
  positive_midpoint (a:=21218181120) (b:=21218426880) (c:=21218672640) (lo:=933502815) (mid:=933513064) (hi:=933523308) (u:=10249) (v:=10244) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21218304000=933507967 :=
  positive_midpoint (a:=21218181120) (b:=21218304000) (c:=21218426880) (lo:=933502815) (mid:=933507967) (hi:=933513064) (u:=5152) (v:=5097) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21218549760=933518216 :=
  positive_midpoint (a:=21218426880) (b:=21218549760) (c:=21218672640) (lo:=933513064) (mid:=933518216) (hi:=933523308) (u:=5152) (v:=5092) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank471407FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21213091871:ℕ).primeCounting=933288724 := c459 h0 h1
theorem rank471403FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21213271871:ℕ).primeCounting=933296314 := c462 h0 h1
theorem rank471391FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21213811888:ℕ).primeCounting=933318903 := c467 h0 h1
theorem rank471389FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21213901894:ℕ).primeCounting=933322701 := c469 h0 h1
theorem rank471353FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21215522124:ℕ).primeCounting=933391013 := c483 h0 h1
theorem rank471313FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21217322670:ℕ).primeCounting=933466642 := c499 h0 h1
theorem rank471301FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21217862894:ℕ).primeCounting=933489314 := c504 h0 h1
theorem rank471299FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21217952934:ℕ).primeCounting=933493117 := c506 h0 h1
end ConfirmedCensus21166940160To21670256640
