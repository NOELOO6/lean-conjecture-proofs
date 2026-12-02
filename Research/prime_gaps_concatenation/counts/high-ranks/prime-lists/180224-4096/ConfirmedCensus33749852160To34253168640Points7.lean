module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33749852160To34253168640Boundaries
import ConfirmedCensus33749852160To34253168640Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem c480 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803427840=1457266625 :=
  positive_midpoint (a:=33800110080) (b:=33803427840) (c:=33807237120) (lo:=1457129634) (mid:=1457266625) (hi:=1457423914) (u:=136991) (v:=157289) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801712395=1457195679 :=
  positive_midpoint (a:=33800110080) (b:=33801712395) (c:=33803427840) (lo:=1457129634) (mid:=1457195679) (hi:=1457266625) (u:=66045) (v:=70946) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800970240=1457165024 :=
  positive_midpoint (a:=33800110080) (b:=33800970240) (c:=33801712395) (lo:=1457129634) (mid:=1457165024) (hi:=1457195679) (u:=35390) (v:=30655) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800569878=1457148659 :=
  positive_midpoint (a:=33800110080) (b:=33800569878) (c:=33800970240) (lo:=1457129634) (mid:=1457148659) (hi:=1457165024) (u:=19025) (v:=16365) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800355840=1457139862 :=
  positive_midpoint (a:=33800110080) (b:=33800355840) (c:=33800569878) (lo:=1457129634) (mid:=1457139862) (hi:=1457148659) (u:=10228) (v:=8797) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800232960=1457134666 :=
  positive_midpoint (a:=33800110080) (b:=33800232960) (c:=33800355840) (lo:=1457129634) (mid:=1457134666) (hi:=1457139862) (u:=5032) (v:=5196) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800478720=1457144906 :=
  positive_midpoint (a:=33800355840) (b:=33800478720) (c:=33800569878) (lo:=1457139862) (mid:=1457144906) (hi:=1457148659) (u:=5044) (v:=3753) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800724480=1457154997 :=
  positive_midpoint (a:=33800569878) (b:=33800724480) (c:=33800970240) (lo:=1457148659) (mid:=1457154997) (hi:=1457165024) (u:=6338) (v:=10027) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800601600=1457149956 :=
  positive_midpoint (a:=33800569878) (b:=33800601600) (c:=33800724480) (lo:=1457148659) (mid:=1457149956) (hi:=1457154997) (u:=1297) (v:=5041) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33800847360=1457159991 :=
  positive_midpoint (a:=33800724480) (b:=33800847360) (c:=33800970240) (lo:=1457154997) (mid:=1457159991) (hi:=1457165024) (u:=4994) (v:=5033) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801338880=1457180254 :=
  positive_midpoint (a:=33800970240) (b:=33801338880) (c:=33801712395) (lo:=1457165024) (mid:=1457180254) (hi:=1457195679) (u:=15230) (v:=15425) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801216000=1457175202 :=
  positive_midpoint (a:=33800970240) (b:=33801216000) (c:=33801338880) (lo:=1457165024) (mid:=1457175202) (hi:=1457180254) (u:=10178) (v:=5052) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801093120=1457170145 :=
  positive_midpoint (a:=33800970240) (b:=33801093120) (c:=33801216000) (lo:=1457165024) (mid:=1457170145) (hi:=1457175202) (u:=5121) (v:=5057) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801255379=1457176811 :=
  positive_midpoint (a:=33801216000) (b:=33801255379) (c:=33801338880) (lo:=1457175202) (mid:=1457176811) (hi:=1457180254) (u:=1609) (v:=3443) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801584640=1457190435 :=
  positive_midpoint (a:=33801338880) (b:=33801584640) (c:=33801712395) (lo:=1457180254) (mid:=1457190435) (hi:=1457195679) (u:=10181) (v:=5244) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801461760=1457185408 :=
  positive_midpoint (a:=33801338880) (b:=33801461760) (c:=33801584640) (lo:=1457180254) (mid:=1457185408) (hi:=1457190435) (u:=5154) (v:=5027) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801707520=1457195460 :=
  positive_midpoint (a:=33801584640) (b:=33801707520) (c:=33801712395) (lo:=1457190435) (mid:=1457195460) (hi:=1457195679) (u:=5025) (v:=219) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802567680=1457231023 :=
  positive_midpoint (a:=33801712395) (b:=33802567680) (c:=33803427840) (lo:=1457195679) (mid:=1457231023) (hi:=1457266625) (u:=35344) (v:=35602) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802199040=1457215834 :=
  positive_midpoint (a:=33801712395) (b:=33802199040) (c:=33802567680) (lo:=1457195679) (mid:=1457215834) (hi:=1457231023) (u:=20155) (v:=15189) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801953280=1457205726 :=
  positive_midpoint (a:=33801712395) (b:=33801953280) (c:=33802199040) (lo:=1457195679) (mid:=1457205726) (hi:=1457215834) (u:=10047) (v:=10108) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33801830400=1457200593 :=
  positive_midpoint (a:=33801712395) (b:=33801830400) (c:=33801953280) (lo:=1457195679) (mid:=1457200593) (hi:=1457205726) (u:=4914) (v:=5133) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802076160=1457210758 :=
  positive_midpoint (a:=33801953280) (b:=33802076160) (c:=33802199040) (lo:=1457205726) (mid:=1457210758) (hi:=1457215834) (u:=5032) (v:=5076) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802397943=1457223982 :=
  positive_midpoint (a:=33802199040) (b:=33802397943) (c:=33802567680) (lo:=1457215834) (mid:=1457223982) (hi:=1457231023) (u:=8148) (v:=7041) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802321920=1457220862 :=
  positive_midpoint (a:=33802199040) (b:=33802321920) (c:=33802397943) (lo:=1457215834) (mid:=1457220862) (hi:=1457223982) (u:=5028) (v:=3120) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802444800=1457225939 :=
  positive_midpoint (a:=33802397943) (b:=33802444800) (c:=33802567680) (lo:=1457223982) (mid:=1457225939) (hi:=1457231023) (u:=1957) (v:=5084) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803059200=1457251366 :=
  positive_midpoint (a:=33802567680) (b:=33803059200) (c:=33803427840) (lo:=1457231023) (mid:=1457251366) (hi:=1457266625) (u:=20343) (v:=15259) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802813440=1457241263 :=
  positive_midpoint (a:=33802567680) (b:=33802813440) (c:=33803059200) (lo:=1457231023) (mid:=1457241263) (hi:=1457251366) (u:=10240) (v:=10103) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802690560=1457236125 :=
  positive_midpoint (a:=33802567680) (b:=33802690560) (c:=33802813440) (lo:=1457231023) (mid:=1457236125) (hi:=1457241263) (u:=5102) (v:=5138) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33802936320=1457246292 :=
  positive_midpoint (a:=33802813440) (b:=33802936320) (c:=33803059200) (lo:=1457241263) (mid:=1457246292) (hi:=1457251366) (u:=5029) (v:=5074) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803182080=1457256467 :=
  positive_midpoint (a:=33803059200) (b:=33803182080) (c:=33803427840) (lo:=1457251366) (mid:=1457256467) (hi:=1457266625) (u:=5101) (v:=10158) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803083518=1457252409 :=
  positive_midpoint (a:=33803059200) (b:=33803083518) (c:=33803182080) (lo:=1457251366) (mid:=1457252409) (hi:=1457256467) (u:=1043) (v:=4058) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803304960=1457261560 :=
  positive_midpoint (a:=33803182080) (b:=33803304960) (c:=33803427840) (lo:=1457256467) (mid:=1457261560) (hi:=1457266625) (u:=5093) (v:=5065) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805271040=1457342978 :=
  positive_midpoint (a:=33803427840) (b:=33805271040) (c:=33807237120) (lo:=1457266625) (mid:=1457342978) (hi:=1457423914) (u:=76353) (v:=80936) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804410880=1457307293 :=
  positive_midpoint (a:=33803427840) (b:=33804410880) (c:=33805271040) (lo:=1457266625) (mid:=1457307293) (hi:=1457342978) (u:=40668) (v:=35685) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803919360=1457286945 :=
  positive_midpoint (a:=33803427840) (b:=33803919360) (c:=33804410880) (lo:=1457266625) (mid:=1457286945) (hi:=1457307293) (u:=20320) (v:=20348) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803673600=1457276807 :=
  positive_midpoint (a:=33803427840) (b:=33803673600) (c:=33803919360) (lo:=1457266625) (mid:=1457276807) (hi:=1457286945) (u:=10182) (v:=10138) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803550720=1457271739 :=
  positive_midpoint (a:=33803427840) (b:=33803550720) (c:=33803673600) (lo:=1457266625) (mid:=1457271739) (hi:=1457276807) (u:=5114) (v:=5068) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33803796480=1457281820 :=
  positive_midpoint (a:=33803673600) (b:=33803796480) (c:=33803919360) (lo:=1457276807) (mid:=1457281820) (hi:=1457286945) (u:=5013) (v:=5125) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804165120=1457297139 :=
  positive_midpoint (a:=33803919360) (b:=33804165120) (c:=33804410880) (lo:=1457286945) (mid:=1457297139) (hi:=1457307293) (u:=10194) (v:=10154) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804042240=1457291986 :=
  positive_midpoint (a:=33803919360) (b:=33804042240) (c:=33804165120) (lo:=1457286945) (mid:=1457291986) (hi:=1457297139) (u:=5041) (v:=5153) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804288000=1457302243 :=
  positive_midpoint (a:=33804165120) (b:=33804288000) (c:=33804410880) (lo:=1457297139) (mid:=1457302243) (hi:=1457307293) (u:=5104) (v:=5050) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804779520=1457322611 :=
  positive_midpoint (a:=33804410880) (b:=33804779520) (c:=33805271040) (lo:=1457307293) (mid:=1457322611) (hi:=1457342978) (u:=15318) (v:=20367) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804533760=1457312424 :=
  positive_midpoint (a:=33804410880) (b:=33804533760) (c:=33804779520) (lo:=1457307293) (mid:=1457312424) (hi:=1457322611) (u:=5131) (v:=10187) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804454752=1457309116 :=
  positive_midpoint (a:=33804410880) (b:=33804454752) (c:=33804533760) (lo:=1457307293) (mid:=1457309116) (hi:=1457312424) (u:=1823) (v:=3308) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804656640=1457317495 :=
  positive_midpoint (a:=33804533760) (b:=33804656640) (c:=33804779520) (lo:=1457312424) (mid:=1457317495) (hi:=1457322611) (u:=5071) (v:=5116) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805025280=1457332894 :=
  positive_midpoint (a:=33804779520) (b:=33805025280) (c:=33805271040) (lo:=1457322611) (mid:=1457332894) (hi:=1457342978) (u:=10283) (v:=10084) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33804902400=1457327711 :=
  positive_midpoint (a:=33804779520) (b:=33804902400) (c:=33805025280) (lo:=1457322611) (mid:=1457327711) (hi:=1457332894) (u:=5100) (v:=5183) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805148160=1457337939 :=
  positive_midpoint (a:=33805025280) (b:=33805148160) (c:=33805271040) (lo:=1457332894) (mid:=1457337939) (hi:=1457342978) (u:=5045) (v:=5039) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806254080=1457383503 :=
  positive_midpoint (a:=33805271040) (b:=33806254080) (c:=33807237120) (lo:=1457342978) (mid:=1457383503) (hi:=1457423914) (u:=40525) (v:=40411) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805762560=1457363268 :=
  positive_midpoint (a:=33805271040) (b:=33805762560) (c:=33806254080) (lo:=1457342978) (mid:=1457363268) (hi:=1457383503) (u:=20290) (v:=20235) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805516800=1457353130 :=
  positive_midpoint (a:=33805271040) (b:=33805516800) (c:=33805762560) (lo:=1457342978) (mid:=1457353130) (hi:=1457363268) (u:=10152) (v:=10138) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805393920=1457348071 :=
  positive_midpoint (a:=33805271040) (b:=33805393920) (c:=33805516800) (lo:=1457342978) (mid:=1457348071) (hi:=1457353130) (u:=5093) (v:=5059) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805639680=1457358226 :=
  positive_midpoint (a:=33805516800) (b:=33805639680) (c:=33805762560) (lo:=1457353130) (mid:=1457358226) (hi:=1457363268) (u:=5096) (v:=5042) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806008320=1457373419 :=
  positive_midpoint (a:=33805762560) (b:=33806008320) (c:=33806254080) (lo:=1457363268) (mid:=1457373419) (hi:=1457383503) (u:=10151) (v:=10084) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33805885440=1457368293 :=
  positive_midpoint (a:=33805762560) (b:=33805885440) (c:=33806008320) (lo:=1457363268) (mid:=1457368293) (hi:=1457373419) (u:=5025) (v:=5126) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806131200=1457378487 :=
  positive_midpoint (a:=33806008320) (b:=33806131200) (c:=33806254080) (lo:=1457373419) (mid:=1457378487) (hi:=1457383503) (u:=5068) (v:=5016) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806745600=1457403795 :=
  positive_midpoint (a:=33806254080) (b:=33806745600) (c:=33807237120) (lo:=1457383503) (mid:=1457403795) (hi:=1457423914) (u:=20292) (v:=20119) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806499840=1457393659 :=
  positive_midpoint (a:=33806254080) (b:=33806499840) (c:=33806745600) (lo:=1457383503) (mid:=1457393659) (hi:=1457403795) (u:=10156) (v:=10136) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806376960=1457388550 :=
  positive_midpoint (a:=33806254080) (b:=33806376960) (c:=33806499840) (lo:=1457383503) (mid:=1457388550) (hi:=1457393659) (u:=5047) (v:=5109) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806622720=1457398703 :=
  positive_midpoint (a:=33806499840) (b:=33806622720) (c:=33806745600) (lo:=1457393659) (mid:=1457398703) (hi:=1457403795) (u:=5044) (v:=5092) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806991360=1457413799 :=
  positive_midpoint (a:=33806745600) (b:=33806991360) (c:=33807237120) (lo:=1457403795) (mid:=1457413799) (hi:=1457423914) (u:=10004) (v:=10115) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33806868480=1457408762 :=
  positive_midpoint (a:=33806745600) (b:=33806868480) (c:=33806991360) (lo:=1457403795) (mid:=1457408762) (hi:=1457413799) (u:=4967) (v:=5037) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33807114240=1457418850 :=
  positive_midpoint (a:=33806991360) (b:=33807114240) (c:=33807237120) (lo:=1457413799) (mid:=1457418850) (hi:=1457423914) (u:=5051) (v:=5064) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank295853FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33800569877:ℕ).primeCounting=1457148659 := c452 h0 h1
theorem rank295847FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33801255378:ℕ).primeCounting=1457176811 := c459 h0 h1
theorem rank295843FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33801712394:ℕ).primeCounting=1457195679 := c464 h0 h1
theorem rank295837FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33802397942:ℕ).primeCounting=1457223982 := c470 h0 h1
theorem rank295831FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33803083517:ℕ).primeCounting=1457252409 := c477 h0 h1
theorem rank295819FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33804454751:ℕ).primeCounting=1457309116 := c489 h0 h1
end ConfirmedCensus33749852160To34253168640
