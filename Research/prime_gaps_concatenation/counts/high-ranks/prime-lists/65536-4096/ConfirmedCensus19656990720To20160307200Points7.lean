module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c480 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704668160=869752334 :=
  positive_midpoint (a:=19701473280) (b:=19704668160) (c:=19708108800) (lo:=869617489) (mid:=869752334) (hi:=869897601) (u:=134845) (v:=145267) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703193600=869690091 :=
  positive_midpoint (a:=19701473280) (b:=19703193600) (c:=19704668160) (lo:=869617489) (mid:=869690091) (hi:=869752334) (u:=72602) (v:=62243) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702220638=869649199 :=
  positive_midpoint (a:=19701473280) (b:=19702220638) (c:=19703193600) (lo:=869617489) (mid:=869649199) (hi:=869690091) (u:=31710) (v:=40892) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701841920=869633172 :=
  positive_midpoint (a:=19701473280) (b:=19701841920) (c:=19702220638) (lo:=869617489) (mid:=869633172) (hi:=869649199) (u:=15683) (v:=16027) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701677204=869626159 :=
  positive_midpoint (a:=19701473280) (b:=19701677204) (c:=19701841920) (lo:=869617489) (mid:=869626159) (hi:=869633172) (u:=8670) (v:=7013) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701596160=869622710 :=
  positive_midpoint (a:=19701473280) (b:=19701596160) (c:=19701677204) (lo:=869617489) (mid:=869622710) (hi:=869626159) (u:=5221) (v:=3449) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701719040=869627936 :=
  positive_midpoint (a:=19701677204) (b:=19701719040) (c:=19701841920) (lo:=869626159) (mid:=869627936) (hi:=869633172) (u:=1777) (v:=5236) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702087680=869643548 :=
  positive_midpoint (a:=19701841920) (b:=19702087680) (c:=19702220638) (lo:=869633172) (mid:=869643548) (hi:=869649199) (u:=10376) (v:=5651) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19701964800=869638386 :=
  positive_midpoint (a:=19701841920) (b:=19701964800) (c:=19702087680) (lo:=869633172) (mid:=869638386) (hi:=869643548) (u:=5214) (v:=5162) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702210560=869648789 :=
  positive_midpoint (a:=19702087680) (b:=19702210560) (c:=19702220638) (lo:=869643548) (mid:=869648789) (hi:=869649199) (u:=5241) (v:=410) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702702080=869669541 :=
  positive_midpoint (a:=19702220638) (b:=19702702080) (c:=19703193600) (lo:=869649199) (mid:=869669541) (hi:=869690091) (u:=20342) (v:=20550) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702456320=869659228 :=
  positive_midpoint (a:=19702220638) (b:=19702456320) (c:=19702702080) (lo:=869649199) (mid:=869659228) (hi:=869669541) (u:=10029) (v:=10313) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702333440=869653999 :=
  positive_midpoint (a:=19702220638) (b:=19702333440) (c:=19702456320) (lo:=869649199) (mid:=869653999) (hi:=869659228) (u:=4800) (v:=5229) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702579200=869664342 :=
  positive_midpoint (a:=19702456320) (b:=19702579200) (c:=19702702080) (lo:=869659228) (mid:=869664342) (hi:=869669541) (u:=5114) (v:=5199) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702947840=869679894 :=
  positive_midpoint (a:=19702702080) (b:=19702947840) (c:=19703193600) (lo:=869669541) (mid:=869679894) (hi:=869690091) (u:=10353) (v:=10197) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19702824960=869674715 :=
  positive_midpoint (a:=19702702080) (b:=19702824960) (c:=19702947840) (lo:=869669541) (mid:=869674715) (hi:=869679894) (u:=5174) (v:=5179) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703070720=869685047 :=
  positive_midpoint (a:=19702947840) (b:=19703070720) (c:=19703193600) (lo:=869679894) (mid:=869685047) (hi:=869690091) (u:=5153) (v:=5044) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704053760=869726296 :=
  positive_midpoint (a:=19703193600) (b:=19704053760) (c:=19704668160) (lo:=869690091) (mid:=869726296) (hi:=869752334) (u:=36205) (v:=26038) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703562240=869705631 :=
  positive_midpoint (a:=19703193600) (b:=19703562240) (c:=19704053760) (lo:=869690091) (mid:=869705631) (hi:=869726296) (u:=15540) (v:=20665) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703439360=869700472 :=
  positive_midpoint (a:=19703193600) (b:=19703439360) (c:=19703562240) (lo:=869690091) (mid:=869700472) (hi:=869705631) (u:=10381) (v:=5159) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703316480=869695259 :=
  positive_midpoint (a:=19703193600) (b:=19703316480) (c:=19703439360) (lo:=869690091) (mid:=869695259) (hi:=869700472) (u:=5168) (v:=5213) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703540530=869704727 :=
  positive_midpoint (a:=19703439360) (b:=19703540530) (c:=19703562240) (lo:=869700472) (mid:=869704727) (hi:=869705631) (u:=4255) (v:=904) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703808000=869715965 :=
  positive_midpoint (a:=19703562240) (b:=19703808000) (c:=19704053760) (lo:=869705631) (mid:=869715965) (hi:=869726296) (u:=10334) (v:=10331) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703685120=869710825 :=
  positive_midpoint (a:=19703562240) (b:=19703685120) (c:=19703808000) (lo:=869705631) (mid:=869710825) (hi:=869715965) (u:=5194) (v:=5140) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19703930880=869721089 :=
  positive_midpoint (a:=19703808000) (b:=19703930880) (c:=19704053760) (lo:=869715965) (mid:=869721089) (hi:=869726296) (u:=5124) (v:=5207) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704422400=869741974 :=
  positive_midpoint (a:=19704053760) (b:=19704422400) (c:=19704668160) (lo:=869726296) (mid:=869741974) (hi:=869752334) (u:=15678) (v:=10360) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704299520=869736814 :=
  positive_midpoint (a:=19704053760) (b:=19704299520) (c:=19704422400) (lo:=869726296) (mid:=869736814) (hi:=869741974) (u:=10518) (v:=5160) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704176640=869731572 :=
  positive_midpoint (a:=19704053760) (b:=19704176640) (c:=19704299520) (lo:=869726296) (mid:=869731572) (hi:=869736814) (u:=5276) (v:=5242) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704317019=869737555 :=
  positive_midpoint (a:=19704299520) (b:=19704317019) (c:=19704422400) (lo:=869736814) (mid:=869737555) (hi:=869741974) (u:=741) (v:=4419) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704545280=869747141 :=
  positive_midpoint (a:=19704422400) (b:=19704545280) (c:=19704668160) (lo:=869741974) (mid:=869747141) (hi:=869752334) (u:=5167) (v:=5193) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704472325=869744040 :=
  positive_midpoint (a:=19704422400) (b:=19704472325) (c:=19704545280) (lo:=869741974) (mid:=869744040) (hi:=869747141) (u:=2066) (v:=3101) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704549978=869747337 :=
  positive_midpoint (a:=19704545280) (b:=19704549978) (c:=19704668160) (lo:=869747141) (mid:=869747337) (hi:=869752334) (u:=196) (v:=4997) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706388480=869824828 :=
  positive_midpoint (a:=19704668160) (b:=19706388480) (c:=19708108800) (lo:=869752334) (mid:=869824828) (hi:=869897601) (u:=72494) (v:=72773) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705528320=869788574 :=
  positive_midpoint (a:=19704668160) (b:=19705528320) (c:=19706388480) (lo:=869752334) (mid:=869788574) (hi:=869824828) (u:=36240) (v:=36254) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705036800=869767733 :=
  positive_midpoint (a:=19704668160) (b:=19705036800) (c:=19705528320) (lo:=869752334) (mid:=869767733) (hi:=869788574) (u:=15399) (v:=20841) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704791040=869757424 :=
  positive_midpoint (a:=19704668160) (b:=19704791040) (c:=19705036800) (lo:=869752334) (mid:=869757424) (hi:=869767733) (u:=5090) (v:=10309) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704782942=869757096 :=
  positive_midpoint (a:=19704668160) (b:=19704782942) (c:=19704791040) (lo:=869752334) (mid:=869757096) (hi:=869757424) (u:=4762) (v:=328) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19704913920=869762581 :=
  positive_midpoint (a:=19704791040) (b:=19704913920) (c:=19705036800) (lo:=869757424) (mid:=869762581) (hi:=869767733) (u:=5157) (v:=5152) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705282560=869778253 :=
  positive_midpoint (a:=19705036800) (b:=19705282560) (c:=19705528320) (lo:=869767733) (mid:=869778253) (hi:=869788574) (u:=10520) (v:=10321) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705159680=869772994 :=
  positive_midpoint (a:=19705036800) (b:=19705159680) (c:=19705282560) (lo:=869767733) (mid:=869772994) (hi:=869778253) (u:=5261) (v:=5259) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705405440=869783362 :=
  positive_midpoint (a:=19705282560) (b:=19705405440) (c:=19705528320) (lo:=869778253) (mid:=869783362) (hi:=869788574) (u:=5109) (v:=5212) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705947847=869806223 :=
  positive_midpoint (a:=19705528320) (b:=19705947847) (c:=19706388480) (lo:=869788574) (mid:=869806223) (hi:=869824828) (u:=17649) (v:=18605) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705774080=869798916 :=
  positive_midpoint (a:=19705528320) (b:=19705774080) (c:=19705947847) (lo:=869788574) (mid:=869798916) (hi:=869806223) (u:=10342) (v:=7307) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705651200=869793719 :=
  positive_midpoint (a:=19705528320) (b:=19705651200) (c:=19705774080) (lo:=869788574) (mid:=869793719) (hi:=869798916) (u:=5145) (v:=5197) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19705896960=869804044 :=
  positive_midpoint (a:=19705774080) (b:=19705896960) (c:=19705947847) (lo:=869798916) (mid:=869804044) (hi:=869806223) (u:=5128) (v:=2179) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706142720=869814518 :=
  positive_midpoint (a:=19705947847) (b:=19706142720) (c:=19706388480) (lo:=869806223) (mid:=869814518) (hi:=869824828) (u:=8295) (v:=10310) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706019840=869809310 :=
  positive_midpoint (a:=19705947847) (b:=19706019840) (c:=19706142720) (lo:=869806223) (mid:=869809310) (hi:=869814518) (u:=3087) (v:=5208) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706265600=869819626 :=
  positive_midpoint (a:=19706142720) (b:=19706265600) (c:=19706388480) (lo:=869814518) (mid:=869819626) (hi:=869824828) (u:=5108) (v:=5202) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707248640=869861058 :=
  positive_midpoint (a:=19706388480) (b:=19707248640) (c:=19708108800) (lo:=869824828) (mid:=869861058) (hi:=869897601) (u:=36230) (v:=36543) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706880000=869845575 :=
  positive_midpoint (a:=19706388480) (b:=19706880000) (c:=19707248640) (lo:=869824828) (mid:=869845575) (hi:=869861058) (u:=20747) (v:=15483) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706634240=869835288 :=
  positive_midpoint (a:=19706388480) (b:=19706634240) (c:=19706880000) (lo:=869824828) (mid:=869835288) (hi:=869845575) (u:=10460) (v:=10287) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706511360=869830008 :=
  positive_midpoint (a:=19706388480) (b:=19706511360) (c:=19706634240) (lo:=869824828) (mid:=869830008) (hi:=869835288) (u:=5180) (v:=5280) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19706757120=869840439 :=
  positive_midpoint (a:=19706634240) (b:=19706757120) (c:=19706880000) (lo:=869835288) (mid:=869840439) (hi:=869845575) (u:=5151) (v:=5136) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707112889=869855398 :=
  positive_midpoint (a:=19706880000) (b:=19707112889) (c:=19707248640) (lo:=869845575) (mid:=869855398) (hi:=869861058) (u:=9823) (v:=5660) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707002880=869850752 :=
  positive_midpoint (a:=19706880000) (b:=19707002880) (c:=19707112889) (lo:=869845575) (mid:=869850752) (hi:=869855398) (u:=5177) (v:=4646) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707125760=869855924 :=
  positive_midpoint (a:=19707112889) (b:=19707125760) (c:=19707248640) (lo:=869855398) (mid:=869855924) (hi:=869861058) (u:=526) (v:=5134) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707617280=869876734 :=
  positive_midpoint (a:=19707248640) (b:=19707617280) (c:=19708108800) (lo:=869861058) (mid:=869876734) (hi:=869897601) (u:=15676) (v:=20867) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707494400=869871488 :=
  positive_midpoint (a:=19707248640) (b:=19707494400) (c:=19707617280) (lo:=869861058) (mid:=869871488) (hi:=869876734) (u:=10430) (v:=5246) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707371520=869866291 :=
  positive_midpoint (a:=19707248640) (b:=19707371520) (c:=19707494400) (lo:=869861058) (mid:=869866291) (hi:=869871488) (u:=5233) (v:=5197) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707501267=869871758 :=
  positive_midpoint (a:=19707494400) (b:=19707501267) (c:=19707617280) (lo:=869871488) (mid:=869871758) (hi:=869876734) (u:=270) (v:=4976) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707863040=869887172 :=
  positive_midpoint (a:=19707617280) (b:=19707863040) (c:=19708108800) (lo:=869876734) (mid:=869887172) (hi:=869897601) (u:=10438) (v:=10429) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707740160=869881966 :=
  positive_midpoint (a:=19707617280) (b:=19707740160) (c:=19707863040) (lo:=869876734) (mid:=869881966) (hi:=869887172) (u:=5232) (v:=5206) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19707985920=869892320 :=
  positive_midpoint (a:=19707863040) (b:=19707985920) (c:=19708108800) (lo:=869887172) (mid:=869892320) (hi:=869897601) (u:=5148) (v:=5281) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank507571FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19701677203:ℕ).primeCounting=869626159 := c450 h0 h1
theorem rank507557FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19702220637:ℕ).primeCounting=869649199 := c456 h0 h1
theorem rank507523FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19703540529:ℕ).primeCounting=869704727 := c467 h0 h1
theorem rank507503FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19704317018:ℕ).primeCounting=869737555 := c475 h0 h1
theorem rank507499FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19704472324:ℕ).primeCounting=869744040 := c477 h0 h1
theorem rank507497FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19704549977:ℕ).primeCounting=869747337 := c479 h0 h1
theorem rank507491FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19704782941:ℕ).primeCounting=869757096 := c481 h0 h1
theorem rank507461FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19705947846:ℕ).primeCounting=869806223 := c492 h0 h1
theorem rank507431FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19707112888:ℕ).primeCounting=869855398 := c502 h0 h1
theorem rank507421FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19707501266:ℕ).primeCounting=869871758 := c507 h0 h1
end ConfirmedCensus19656990720To20160307200
