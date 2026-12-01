module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c480 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160322560=634299661 :=
  positive_midpoint (a:=14157864960) (b:=14160322560) (c:=14162961872) (lo:=634194594) (mid:=634299661) (hi:=634412817) (u:=105067) (v:=113156) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158970880=634241805 :=
  positive_midpoint (a:=14157864960) (b:=14158970880) (c:=14160322560) (lo:=634194594) (mid:=634241805) (hi:=634299661) (u:=47211) (v:=57856) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158356480=634215610 :=
  positive_midpoint (a:=14157864960) (b:=14158356480) (c:=14158970880) (lo:=634194594) (mid:=634215610) (hi:=634241805) (u:=21016) (v:=26195) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158110720=634205154 :=
  positive_midpoint (a:=14157864960) (b:=14158110720) (c:=14158356480) (lo:=634194594) (mid:=634205154) (hi:=634215610) (u:=10560) (v:=10456) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158029090=634201676 :=
  positive_midpoint (a:=14157864960) (b:=14158029090) (c:=14158110720) (lo:=634194594) (mid:=634201676) (hi:=634205154) (u:=7082) (v:=3478) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14157987840=634199945 :=
  positive_midpoint (a:=14157864960) (b:=14157987840) (c:=14158029090) (lo:=634194594) (mid:=634199945) (hi:=634201676) (u:=5351) (v:=1731) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158109270=634205093 :=
  positive_midpoint (a:=14158029090) (b:=14158109270) (c:=14158110720) (lo:=634201676) (mid:=634205093) (hi:=634205154) (u:=3417) (v:=61) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158269633=634211934 :=
  positive_midpoint (a:=14158110720) (b:=14158269633) (c:=14158356480) (lo:=634205154) (mid:=634211934) (hi:=634215610) (u:=6780) (v:=3676) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158233600=634210423 :=
  positive_midpoint (a:=14158110720) (b:=14158233600) (c:=14158269633) (lo:=634205154) (mid:=634210423) (hi:=634211934) (u:=5269) (v:=1511) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158349817=634215331 :=
  positive_midpoint (a:=14158269633) (b:=14158349817) (c:=14158356480) (lo:=634211934) (mid:=634215331) (hi:=634215610) (u:=3397) (v:=279) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158630464=634227319 :=
  positive_midpoint (a:=14158356480) (b:=14158630464) (c:=14158970880) (lo:=634215610) (mid:=634227319) (hi:=634241805) (u:=11709) (v:=14486) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158479360=634220824 :=
  positive_midpoint (a:=14158356480) (b:=14158479360) (c:=14158630464) (lo:=634215610) (mid:=634220824) (hi:=634227319) (u:=5214) (v:=6495) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158470093=634220416 :=
  positive_midpoint (a:=14158356480) (b:=14158470093) (c:=14158479360) (lo:=634215610) (mid:=634220416) (hi:=634220824) (u:=4806) (v:=408) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158602240=634226127 :=
  positive_midpoint (a:=14158479360) (b:=14158602240) (c:=14158630464) (lo:=634220824) (mid:=634226127) (hi:=634227319) (u:=5303) (v:=1192) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158848000=634236533 :=
  positive_midpoint (a:=14158630464) (b:=14158848000) (c:=14158970880) (lo:=634227319) (mid:=634236533) (hi:=634241805) (u:=9214) (v:=5272) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158725120=634231303 :=
  positive_midpoint (a:=14158630464) (b:=14158725120) (c:=14158848000) (lo:=634227319) (mid:=634231303) (hi:=634236533) (u:=3984) (v:=5230) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14158951219=634240954 :=
  positive_midpoint (a:=14158848000) (b:=14158951219) (c:=14158970880) (lo:=634236533) (mid:=634240954) (hi:=634241805) (u:=4421) (v:=851) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159713068=634273467 :=
  positive_midpoint (a:=14158970880) (b:=14159713068) (c:=14160322560) (lo:=634241805) (mid:=634273467) (hi:=634299661) (u:=31662) (v:=26194) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159339520=634257514 :=
  positive_midpoint (a:=14158970880) (b:=14159339520) (c:=14159713068) (lo:=634241805) (mid:=634257514) (hi:=634273467) (u:=15709) (v:=15953) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159216640=634252168 :=
  positive_midpoint (a:=14158970880) (b:=14159216640) (c:=14159339520) (lo:=634241805) (mid:=634252168) (hi:=634257514) (u:=10363) (v:=5346) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159093760=634247005 :=
  positive_midpoint (a:=14158970880) (b:=14159093760) (c:=14159216640) (lo:=634241805) (mid:=634247005) (hi:=634252168) (u:=5200) (v:=5163) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159231890=634252868 :=
  positive_midpoint (a:=14159216640) (b:=14159231890) (c:=14159339520) (lo:=634252168) (mid:=634252868) (hi:=634257514) (u:=700) (v:=4646) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159585280=634268039 :=
  positive_midpoint (a:=14159339520) (b:=14159585280) (c:=14159713068) (lo:=634257514) (mid:=634268039) (hi:=634273467) (u:=10525) (v:=5428) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159462400=634262791 :=
  positive_midpoint (a:=14159339520) (b:=14159462400) (c:=14159585280) (lo:=634257514) (mid:=634262791) (hi:=634268039) (u:=5277) (v:=5248) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159708160=634273245 :=
  positive_midpoint (a:=14159585280) (b:=14159708160) (c:=14159713068) (lo:=634268039) (mid:=634273245) (hi:=634273467) (u:=5206) (v:=222) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160076800=634289113 :=
  positive_midpoint (a:=14159713068) (b:=14160076800) (c:=14160322560) (lo:=634273467) (mid:=634289113) (hi:=634299661) (u:=15646) (v:=10548) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159953920=634283876 :=
  positive_midpoint (a:=14159713068) (b:=14159953920) (c:=14160076800) (lo:=634273467) (mid:=634283876) (hi:=634289113) (u:=10409) (v:=5237) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14159831040=634278579 :=
  positive_midpoint (a:=14159713068) (b:=14159831040) (c:=14159953920) (lo:=634273467) (mid:=634278579) (hi:=634283876) (u:=5112) (v:=5297) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160033871=634287280 :=
  positive_midpoint (a:=14159953920) (b:=14160033871) (c:=14160076800) (lo:=634283876) (mid:=634287280) (hi:=634289113) (u:=3404) (v:=1833) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160199680=634294368 :=
  positive_midpoint (a:=14160076800) (b:=14160199680) (c:=14160322560) (lo:=634289113) (mid:=634294368) (hi:=634299661) (u:=5255) (v:=5293) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160154176=634292435 :=
  positive_midpoint (a:=14160076800) (b:=14160154176) (c:=14160199680) (lo:=634289113) (mid:=634292435) (hi:=634294368) (u:=3322) (v:=1933) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160274483=634297571 :=
  positive_midpoint (a:=14160199680) (b:=14160274483) (c:=14160322560) (lo:=634294368) (mid:=634297571) (hi:=634299661) (u:=3203) (v:=2090) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161551360=634352265 :=
  positive_midpoint (a:=14160322560) (b:=14161551360) (c:=14162961872) (lo:=634299661) (mid:=634352265) (hi:=634412817) (u:=52604) (v:=60552) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161059840=634331163 :=
  positive_midpoint (a:=14160322560) (b:=14161059840) (c:=14161551360) (lo:=634299661) (mid:=634331163) (hi:=634352265) (u:=31502) (v:=21102) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160635417=634313014 :=
  positive_midpoint (a:=14160322560) (b:=14160635417) (c:=14161059840) (lo:=634299661) (mid:=634313014) (hi:=634331163) (u:=13353) (v:=18149) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160445440=634304873 :=
  positive_midpoint (a:=14160322560) (b:=14160445440) (c:=14160635417) (lo:=634299661) (mid:=634304873) (hi:=634313014) (u:=5212) (v:=8141) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160434896=634304452 :=
  positive_midpoint (a:=14160322560) (b:=14160434896) (c:=14160445440) (lo:=634299661) (mid:=634304452) (hi:=634304873) (u:=4791) (v:=421) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160568320=634310119 :=
  positive_midpoint (a:=14160445440) (b:=14160568320) (c:=14160635417) (lo:=634304873) (mid:=634310119) (hi:=634313014) (u:=5246) (v:=2895) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160814080=634320628 :=
  positive_midpoint (a:=14160635417) (b:=14160814080) (c:=14161059840) (lo:=634313014) (mid:=634320628) (hi:=634331163) (u:=7614) (v:=10535) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160691200=634315424 :=
  positive_midpoint (a:=14160635417) (b:=14160691200) (c:=14160814080) (lo:=634313014) (mid:=634315424) (hi:=634320628) (u:=2410) (v:=5204) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14160936960=634325916 :=
  positive_midpoint (a:=14160814080) (b:=14160936960) (c:=14161059840) (lo:=634320628) (mid:=634325916) (hi:=634331163) (u:=5288) (v:=5247) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161277121=634340496 :=
  positive_midpoint (a:=14161059840) (b:=14161277121) (c:=14161551360) (lo:=634331163) (mid:=634340496) (hi:=634352265) (u:=9333) (v:=11769) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161156797=634335312 :=
  positive_midpoint (a:=14161059840) (b:=14161156797) (c:=14161277121) (lo:=634331163) (mid:=634335312) (hi:=634340496) (u:=4149) (v:=5184) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161116690=634333565 :=
  positive_midpoint (a:=14161059840) (b:=14161116690) (c:=14161156797) (lo:=634331163) (mid:=634333565) (hi:=634335312) (u:=2402) (v:=1747) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161182720=634336434 :=
  positive_midpoint (a:=14161156797) (b:=14161182720) (c:=14161277121) (lo:=634335312) (mid:=634336434) (hi:=634340496) (u:=1122) (v:=4062) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161428480=634346964 :=
  positive_midpoint (a:=14161277121) (b:=14161428480) (c:=14161551360) (lo:=634340496) (mid:=634346964) (hi:=634352265) (u:=6468) (v:=5301) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161305600=634341719 :=
  positive_midpoint (a:=14161277121) (b:=14161305600) (c:=14161428480) (lo:=634340496) (mid:=634341719) (hi:=634346964) (u:=1223) (v:=5245) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161477666=634349120 :=
  positive_midpoint (a:=14161428480) (b:=14161477666) (c:=14161551360) (lo:=634346964) (mid:=634349120) (hi:=634352265) (u:=2156) (v:=3145) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162165760=634378664 :=
  positive_midpoint (a:=14161551360) (b:=14162165760) (c:=14162961872) (lo:=634352265) (mid:=634378664) (hi:=634412817) (u:=26399) (v:=34153) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161920000=634368187 :=
  positive_midpoint (a:=14161551360) (b:=14161920000) (c:=14162165760) (lo:=634352265) (mid:=634368187) (hi:=634378664) (u:=15922) (v:=10477) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161674240=634357548 :=
  positive_midpoint (a:=14161551360) (b:=14161674240) (c:=14161920000) (lo:=634352265) (mid:=634357548) (hi:=634368187) (u:=5283) (v:=10639) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161638106=634355982 :=
  positive_midpoint (a:=14161551360) (b:=14161638106) (c:=14161674240) (lo:=634352265) (mid:=634355982) (hi:=634357548) (u:=3717) (v:=1566) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161797120=634362864 :=
  positive_midpoint (a:=14161674240) (b:=14161797120) (c:=14161920000) (lo:=634357548) (mid:=634362864) (hi:=634368187) (u:=5316) (v:=5323) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162042880=634373393 :=
  positive_midpoint (a:=14161920000) (b:=14162042880) (c:=14162165760) (lo:=634368187) (mid:=634373393) (hi:=634378664) (u:=5206) (v:=5271) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14161958996=634369821 :=
  positive_midpoint (a:=14161920000) (b:=14161958996) (c:=14162042880) (lo:=634368187) (mid:=634369821) (hi:=634373393) (u:=1634) (v:=3572) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162119447=634376685 :=
  positive_midpoint (a:=14162042880) (b:=14162119447) (c:=14162165760) (lo:=634373393) (mid:=634376685) (hi:=634378664) (u:=3292) (v:=1979) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162534400=634394471 :=
  positive_midpoint (a:=14162165760) (b:=14162534400) (c:=14162961872) (lo:=634378664) (mid:=634394471) (hi:=634412817) (u:=15807) (v:=18346) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162320015=634385215 :=
  positive_midpoint (a:=14162165760) (b:=14162320015) (c:=14162534400) (lo:=634378664) (mid:=634385215) (hi:=634394471) (u:=6551) (v:=9256) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162288640=634383883 :=
  positive_midpoint (a:=14162165760) (b:=14162288640) (c:=14162320015) (lo:=634378664) (mid:=634383883) (hi:=634385215) (u:=5219) (v:=1332) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162411520=634389141 :=
  positive_midpoint (a:=14162320015) (b:=14162411520) (c:=14162534400) (lo:=634385215) (mid:=634389141) (hi:=634394471) (u:=3926) (v:=5330) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162780160=634405103 :=
  positive_midpoint (a:=14162534400) (b:=14162780160) (c:=14162961872) (lo:=634394471) (mid:=634405103) (hi:=634412817) (u:=10632) (v:=7714) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162657280=634399762 :=
  positive_midpoint (a:=14162534400) (b:=14162657280) (c:=14162780160) (lo:=634394471) (mid:=634399762) (hi:=634405103) (u:=5291) (v:=5341) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14162903040=634410339 :=
  positive_midpoint (a:=14162780160) (b:=14162903040) (c:=14162961872) (lo:=634405103) (mid:=634410339) (hi:=634412817) (u:=5236) (v:=2478) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank706313FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158029089:ℕ).primeCounting=634201676 := c450 h0 h1
theorem rank706309FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158109269:ℕ).primeCounting=634205093 := c451 h0 h1
theorem rank706301FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158269632:ℕ).primeCounting=634211934 := c454 h0 h1
theorem rank706297FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158349816:ℕ).primeCounting=634215331 := c455 h0 h1
theorem rank706291FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158470092:ℕ).primeCounting=634220416 := c457 h0 h1
theorem rank706283FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158630463:ℕ).primeCounting=634227319 := c460 h0 h1
theorem rank706267FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14158951218:ℕ).primeCounting=634240954 := c463 h0 h1
theorem rank706253FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14159231889:ℕ).primeCounting=634252868 := c467 h0 h1
theorem rank706229FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14159713067:ℕ).primeCounting=634273467 := c472 h0 h1
theorem rank706213FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14160033870:ℕ).primeCounting=634287280 := c475 h0 h1
theorem rank706207FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14160154175:ℕ).primeCounting=634292435 := c477 h0 h1
theorem rank706201FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14160274482:ℕ).primeCounting=634297571 := c479 h0 h1
theorem rank706193FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14160434895:ℕ).primeCounting=634304452 := c481 h0 h1
theorem rank706183FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14160635416:ℕ).primeCounting=634313014 := c484 h0 h1
theorem rank706159FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14161116689:ℕ).primeCounting=634333565 := c489 h0 h1
theorem rank706157FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14161156796:ℕ).primeCounting=634335312 := c490 h0 h1
theorem rank706151FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14161277120:ℕ).primeCounting=634340496 := c492 h0 h1
theorem rank706141FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14161477665:ℕ).primeCounting=634349120 := c495 h0 h1
theorem rank706133FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14161638105:ℕ).primeCounting=634355982 := c497 h0 h1
theorem rank706117FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14161958995:ℕ).primeCounting=634369821 := c501 h0 h1
theorem rank706109FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14162119446:ℕ).primeCounting=634376685 := c503 h0 h1
theorem rank706099FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14162320014:ℕ).primeCounting=634385215 := c506 h0 h1
end ConfirmedCensus14120509440To14623825920
