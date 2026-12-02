module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds7
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c480 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865827840=1829179306 :=
  positive_midpoint (a:=42862141440) (b:=42865827840) (c:=42869514240) (lo:=1829028783) (mid:=1829179306) (hi:=1829329987) (u:=150523) (v:=150681) b448_480 b480_512 (c448 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c464 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863984640=1829104038 :=
  positive_midpoint (a:=42862141440) (b:=42863984640) (c:=42865827840) (lo:=1829028783) (mid:=1829104038) (hi:=1829179306) (u:=75255) (v:=75268) b448_464 b464_480 (c448 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c456 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863124480=1829068972 :=
  positive_midpoint (a:=42862141440) (b:=42863124480) (c:=42863984640) (lo:=1829028783) (mid:=1829068972) (hi:=1829104038) (u:=40189) (v:=35066) b448_456 b456_464 (c448 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c452 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862632960=1829048879 :=
  positive_midpoint (a:=42862141440) (b:=42862632960) (c:=42863124480) (lo:=1829028783) (mid:=1829048879) (hi:=1829068972) (u:=20096) (v:=20093) b448_452 b452_456 (c448 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c450 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862387200=1829038873 :=
  positive_midpoint (a:=42862141440) (b:=42862387200) (c:=42862632960) (lo:=1829028783) (mid:=1829038873) (hi:=1829048879) (u:=10090) (v:=10006) b448_450 b450_452 (c448 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c449 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862264320=1829033845 :=
  positive_midpoint (a:=42862141440) (b:=42862264320) (c:=42862387200) (lo:=1829028783) (mid:=1829033845) (hi:=1829038873) (u:=5062) (v:=5028) delta448 delta449 (c448 h0 h1) (c450 h0 h1) (by decide) (by decide)
theorem c451 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862510080=1829043852 :=
  positive_midpoint (a:=42862387200) (b:=42862510080) (c:=42862632960) (lo:=1829038873) (mid:=1829043852) (hi:=1829048879) (u:=4979) (v:=5027) delta450 delta451 (c450 h0 h1) (c452 h0 h1) (by decide) (by decide)
theorem c454 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862878720=1829058904 :=
  positive_midpoint (a:=42862632960) (b:=42862878720) (c:=42863124480) (lo:=1829048879) (mid:=1829058904) (hi:=1829068972) (u:=10025) (v:=10068) b452_454 b454_456 (c452 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c453 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862755840=1829053907 :=
  positive_midpoint (a:=42862632960) (b:=42862755840) (c:=42862878720) (lo:=1829048879) (mid:=1829053907) (hi:=1829058904) (u:=5028) (v:=4997) delta452 delta453 (c452 h0 h1) (c454 h0 h1) (by decide) (by decide)
theorem c455 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863001600=1829063883 :=
  positive_midpoint (a:=42862878720) (b:=42863001600) (c:=42863124480) (lo:=1829058904) (mid:=1829063883) (hi:=1829068972) (u:=4979) (v:=5089) delta454 delta455 (c454 h0 h1) (c456 h0 h1) (by decide) (by decide)
theorem c460 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863616000=1829089098 :=
  positive_midpoint (a:=42863124480) (b:=42863616000) (c:=42863984640) (lo:=1829068972) (mid:=1829089098) (hi:=1829104038) (u:=20126) (v:=14940) b456_460 b460_464 (c456 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c458 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863370240=1829078994 :=
  positive_midpoint (a:=42863124480) (b:=42863370240) (c:=42863616000) (lo:=1829068972) (mid:=1829078994) (hi:=1829089098) (u:=10022) (v:=10104) b456_458 b458_460 (c456 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c457 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863247360=1829073959 :=
  positive_midpoint (a:=42863124480) (b:=42863247360) (c:=42863370240) (lo:=1829068972) (mid:=1829073959) (hi:=1829078994) (u:=4987) (v:=5035) delta456 delta457 (c456 h0 h1) (c458 h0 h1) (by decide) (by decide)
theorem c459 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863493120=1829084055 :=
  positive_midpoint (a:=42863370240) (b:=42863493120) (c:=42863616000) (lo:=1829078994) (mid:=1829084055) (hi:=1829089098) (u:=5061) (v:=5043) delta458 delta459 (c458 h0 h1) (c460 h0 h1) (by decide) (by decide)
theorem c462 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863817366=1829097288 :=
  positive_midpoint (a:=42863616000) (b:=42863817366) (c:=42863984640) (lo:=1829089098) (mid:=1829097288) (hi:=1829104038) (u:=8190) (v:=6750) b460_462 b462_464 (c460 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c461 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863738880=1829094080 :=
  positive_midpoint (a:=42863616000) (b:=42863738880) (c:=42863817366) (lo:=1829089098) (mid:=1829094080) (hi:=1829097288) (u:=4982) (v:=3208) delta460 delta461 (c460 h0 h1) (c462 h0 h1) (by decide) (by decide)
theorem c463 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42863861760=1829099039 :=
  positive_midpoint (a:=42863817366) (b:=42863861760) (c:=42863984640) (lo:=1829097288) (mid:=1829099039) (hi:=1829104038) (u:=1751) (v:=4999) delta462 delta463 (c462 h0 h1) (c464 h0 h1) (by decide) (by decide)
theorem c472 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864844800=1829139059 :=
  positive_midpoint (a:=42863984640) (b:=42864844800) (c:=42865827840) (lo:=1829104038) (mid:=1829139059) (hi:=1829179306) (u:=35021) (v:=40247) b464_472 b472_480 (c464 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c468 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864476160=1829123985 :=
  positive_midpoint (a:=42863984640) (b:=42864476160) (c:=42864844800) (lo:=1829104038) (mid:=1829123985) (hi:=1829139059) (u:=19947) (v:=15074) b464_468 b468_472 (c464 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c466 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864230400=1829114001 :=
  positive_midpoint (a:=42863984640) (b:=42864230400) (c:=42864476160) (lo:=1829104038) (mid:=1829114001) (hi:=1829123985) (u:=9963) (v:=9984) b464_466 b466_468 (c464 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c465 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864107520=1829109005 :=
  positive_midpoint (a:=42863984640) (b:=42864107520) (c:=42864230400) (lo:=1829104038) (mid:=1829109005) (hi:=1829114001) (u:=4967) (v:=4996) delta464 delta465 (c464 h0 h1) (c466 h0 h1) (by decide) (by decide)
theorem c467 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864353280=1829119029 :=
  positive_midpoint (a:=42864230400) (b:=42864353280) (c:=42864476160) (lo:=1829114001) (mid:=1829119029) (hi:=1829123985) (u:=5028) (v:=4956) delta466 delta467 (c466 h0 h1) (c468 h0 h1) (by decide) (by decide)
theorem c470 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864599040=1829128976 :=
  positive_midpoint (a:=42864476160) (b:=42864599040) (c:=42864844800) (lo:=1829123985) (mid:=1829128976) (hi:=1829139059) (u:=4991) (v:=10083) b468_470 b470_472 (c468 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c469 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864552302=1829127080 :=
  positive_midpoint (a:=42864476160) (b:=42864552302) (c:=42864599040) (lo:=1829123985) (mid:=1829127080) (hi:=1829128976) (u:=3095) (v:=1896) delta468 delta469 (c468 h0 h1) (c470 h0 h1) (by decide) (by decide)
theorem c471 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864721920=1829133950 :=
  positive_midpoint (a:=42864599040) (b:=42864721920) (c:=42864844800) (lo:=1829128976) (mid:=1829133950) (hi:=1829139059) (u:=4974) (v:=5109) delta470 delta471 (c470 h0 h1) (c472 h0 h1) (by decide) (by decide)
theorem c476 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865336320=1829159288 :=
  positive_midpoint (a:=42864844800) (b:=42865336320) (c:=42865827840) (lo:=1829139059) (mid:=1829159288) (hi:=1829179306) (u:=20229) (v:=20018) b472_476 b476_480 (c472 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c474 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865090560=1829149208 :=
  positive_midpoint (a:=42864844800) (b:=42865090560) (c:=42865336320) (lo:=1829139059) (mid:=1829149208) (hi:=1829159288) (u:=10149) (v:=10080) b472_474 b474_476 (c472 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c473 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42864967680=1829144124 :=
  positive_midpoint (a:=42864844800) (b:=42864967680) (c:=42865090560) (lo:=1829139059) (mid:=1829144124) (hi:=1829149208) (u:=5065) (v:=5084) delta472 delta473 (c472 h0 h1) (c474 h0 h1) (by decide) (by decide)
theorem c475 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865213440=1829154286 :=
  positive_midpoint (a:=42865090560) (b:=42865213440) (c:=42865336320) (lo:=1829149208) (mid:=1829154286) (hi:=1829159288) (u:=5078) (v:=5002) delta474 delta475 (c474 h0 h1) (c476 h0 h1) (by decide) (by decide)
theorem c478 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865582080=1829169437 :=
  positive_midpoint (a:=42865336320) (b:=42865582080) (c:=42865827840) (lo:=1829159288) (mid:=1829169437) (hi:=1829179306) (u:=10149) (v:=9869) b476_478 b478_480 (c476 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c477 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865459200=1829164354 :=
  positive_midpoint (a:=42865336320) (b:=42865459200) (c:=42865582080) (lo:=1829159288) (mid:=1829164354) (hi:=1829169437) (u:=5066) (v:=5083) delta476 delta477 (c476 h0 h1) (c478 h0 h1) (by decide) (by decide)
theorem c479 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865704960=1829174386 :=
  positive_midpoint (a:=42865582080) (b:=42865704960) (c:=42865827840) (lo:=1829169437) (mid:=1829174386) (hi:=1829179306) (u:=4949) (v:=4920) delta478 delta479 (c478 h0 h1) (c480 h0 h1) (by decide) (by decide)
theorem c496 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867671040=1829254609 :=
  positive_midpoint (a:=42865827840) (b:=42867671040) (c:=42869514240) (lo:=1829179306) (mid:=1829254609) (hi:=1829329987) (u:=75303) (v:=75378) b480_496 b496_512 (c480 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c488 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866810880=1829219427 :=
  positive_midpoint (a:=42865827840) (b:=42866810880) (c:=42867671040) (lo:=1829179306) (mid:=1829219427) (hi:=1829254609) (u:=40121) (v:=35182) b480_488 b488_496 (c480 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c484 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866319360=1829199332 :=
  positive_midpoint (a:=42865827840) (b:=42866319360) (c:=42866810880) (lo:=1829179306) (mid:=1829199332) (hi:=1829219427) (u:=20026) (v:=20095) b480_484 b484_488 (c480 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c482 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866073600=1829189287 :=
  positive_midpoint (a:=42865827840) (b:=42866073600) (c:=42866319360) (lo:=1829179306) (mid:=1829189287) (hi:=1829199332) (u:=9981) (v:=10045) b480_482 b482_484 (c480 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c481 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42865950720=1829184306 :=
  positive_midpoint (a:=42865827840) (b:=42865950720) (c:=42866073600) (lo:=1829179306) (mid:=1829184306) (hi:=1829189287) (u:=5000) (v:=4981) delta480 delta481 (c480 h0 h1) (c482 h0 h1) (by decide) (by decide)
theorem c483 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866196480=1829194337 :=
  positive_midpoint (a:=42866073600) (b:=42866196480) (c:=42866319360) (lo:=1829189287) (mid:=1829194337) (hi:=1829199332) (u:=5050) (v:=4995) delta482 delta483 (c482 h0 h1) (c484 h0 h1) (by decide) (by decide)
theorem c486 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866565120=1829209389 :=
  positive_midpoint (a:=42866319360) (b:=42866565120) (c:=42866810880) (lo:=1829199332) (mid:=1829209389) (hi:=1829219427) (u:=10057) (v:=10038) b484_486 b486_488 (c484 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c485 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866442240=1829204263 :=
  positive_midpoint (a:=42866319360) (b:=42866442240) (c:=42866565120) (lo:=1829199332) (mid:=1829204263) (hi:=1829209389) (u:=4931) (v:=5126) delta484 delta485 (c484 h0 h1) (c486 h0 h1) (by decide) (by decide)
theorem c487 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866688000=1829214359 :=
  positive_midpoint (a:=42866565120) (b:=42866688000) (c:=42866810880) (lo:=1829209389) (mid:=1829214359) (hi:=1829219427) (u:=4970) (v:=5068) delta486 delta487 (c486 h0 h1) (c488 h0 h1) (by decide) (by decide)
theorem c492 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867179520=1829234538 :=
  positive_midpoint (a:=42866810880) (b:=42867179520) (c:=42867671040) (lo:=1829219427) (mid:=1829234538) (hi:=1829254609) (u:=15111) (v:=20071) b488_492 b492_496 (c488 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c490 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867056640=1829229523 :=
  positive_midpoint (a:=42866810880) (b:=42867056640) (c:=42867179520) (lo:=1829219427) (mid:=1829229523) (hi:=1829234538) (u:=10096) (v:=5015) b488_490 b490_492 (c488 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c489 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42866933760=1829224496 :=
  positive_midpoint (a:=42866810880) (b:=42866933760) (c:=42867056640) (lo:=1829219427) (mid:=1829224496) (hi:=1829229523) (u:=5069) (v:=5027) delta488 delta489 (c488 h0 h1) (c490 h0 h1) (by decide) (by decide)
theorem c491 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867124774=1829232295 :=
  positive_midpoint (a:=42867056640) (b:=42867124774) (c:=42867179520) (lo:=1829229523) (mid:=1829232295) (hi:=1829234538) (u:=2772) (v:=2243) delta490 delta491 (c490 h0 h1) (c492 h0 h1) (by decide) (by decide)
theorem c494 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867425280=1829244581 :=
  positive_midpoint (a:=42867179520) (b:=42867425280) (c:=42867671040) (lo:=1829234538) (mid:=1829244581) (hi:=1829254609) (u:=10043) (v:=10028) b492_494 b494_496 (c492 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c493 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867302400=1829239533 :=
  positive_midpoint (a:=42867179520) (b:=42867302400) (c:=42867425280) (lo:=1829234538) (mid:=1829239533) (hi:=1829244581) (u:=4995) (v:=5048) delta492 delta493 (c492 h0 h1) (c494 h0 h1) (by decide) (by decide)
theorem c495 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867548160=1829249572 :=
  positive_midpoint (a:=42867425280) (b:=42867548160) (c:=42867671040) (lo:=1829244581) (mid:=1829249572) (hi:=1829254609) (u:=4991) (v:=5037) delta494 delta495 (c494 h0 h1) (c496 h0 h1) (by decide) (by decide)
theorem c504 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868654080=1829294913 :=
  positive_midpoint (a:=42867671040) (b:=42868654080) (c:=42869514240) (lo:=1829254609) (mid:=1829294913) (hi:=1829329987) (u:=40304) (v:=35074) b496_504 b504_512 (c496 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c500 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868162560=1829274771 :=
  positive_midpoint (a:=42867671040) (b:=42868162560) (c:=42868654080) (lo:=1829254609) (mid:=1829274771) (hi:=1829294913) (u:=20162) (v:=20142) b496_500 b500_504 (c496 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c498 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867916800=1829264772 :=
  positive_midpoint (a:=42867671040) (b:=42867916800) (c:=42868162560) (lo:=1829254609) (mid:=1829264772) (hi:=1829274771) (u:=10163) (v:=9999) b496_498 b498_500 (c496 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c497 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42867793920=1829259686 :=
  positive_midpoint (a:=42867671040) (b:=42867793920) (c:=42867916800) (lo:=1829254609) (mid:=1829259686) (hi:=1829264772) (u:=5077) (v:=5086) delta496 delta497 (c496 h0 h1) (c498 h0 h1) (by decide) (by decide)
theorem c499 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868039680=1829269799 :=
  positive_midpoint (a:=42867916800) (b:=42868039680) (c:=42868162560) (lo:=1829264772) (mid:=1829269799) (hi:=1829274771) (u:=5027) (v:=4972) delta498 delta499 (c498 h0 h1) (c500 h0 h1) (by decide) (by decide)
theorem c502 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868408320=1829284841 :=
  positive_midpoint (a:=42868162560) (b:=42868408320) (c:=42868654080) (lo:=1829274771) (mid:=1829284841) (hi:=1829294913) (u:=10070) (v:=10072) b500_502 b502_504 (c500 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c501 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868285440=1829279765 :=
  positive_midpoint (a:=42868162560) (b:=42868285440) (c:=42868408320) (lo:=1829274771) (mid:=1829279765) (hi:=1829284841) (u:=4994) (v:=5076) delta500 delta501 (c500 h0 h1) (c502 h0 h1) (by decide) (by decide)
theorem c503 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868531200=1829289897 :=
  positive_midpoint (a:=42868408320) (b:=42868531200) (c:=42868654080) (lo:=1829284841) (mid:=1829289897) (hi:=1829294913) (u:=5056) (v:=5016) delta502 delta503 (c502 h0 h1) (c504 h0 h1) (by decide) (by decide)
theorem c508 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42869145600=1829314905 :=
  positive_midpoint (a:=42868654080) (b:=42869145600) (c:=42869514240) (lo:=1829294913) (mid:=1829314905) (hi:=1829329987) (u:=19992) (v:=15082) b504_508 b508_512 (c504 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c506 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868899840=1829304953 :=
  positive_midpoint (a:=42868654080) (b:=42868899840) (c:=42869145600) (lo:=1829294913) (mid:=1829304953) (hi:=1829314905) (u:=10040) (v:=9952) b504_506 b506_508 (c504 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c505 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42868776960=1829299874 :=
  positive_midpoint (a:=42868654080) (b:=42868776960) (c:=42868899840) (lo:=1829294913) (mid:=1829299874) (hi:=1829304953) (u:=4961) (v:=5079) delta504 delta505 (c504 h0 h1) (c506 h0 h1) (by decide) (by decide)
theorem c507 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42869022720=1829309947 :=
  positive_midpoint (a:=42868899840) (b:=42869022720) (c:=42869145600) (lo:=1829304953) (mid:=1829309947) (hi:=1829314905) (u:=4994) (v:=4958) delta506 delta507 (c506 h0 h1) (c508 h0 h1) (by decide) (by decide)
theorem c510 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42869329996=1829322443 :=
  positive_midpoint (a:=42869145600) (b:=42869329996) (c:=42869514240) (lo:=1829314905) (mid:=1829322443) (hi:=1829329987) (u:=7538) (v:=7544) b508_510 b510_512 (c508 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem c509 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42869268480=1829319896 :=
  positive_midpoint (a:=42869145600) (b:=42869268480) (c:=42869329996) (lo:=1829314905) (mid:=1829319896) (hi:=1829322443) (u:=4991) (v:=2547) delta508 delta509 (c508 h0 h1) (c510 h0 h1) (by decide) (by decide)
theorem c511 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42869391360=1829324958 :=
  positive_midpoint (a:=42869329996) (b:=42869391360) (c:=42869514240) (lo:=1829322443) (mid:=1829324958) (hi:=1829329987) (u:=2515) (v:=5029) delta510 delta511 (c510 h0 h1) (c512 h0 h1) (by decide) (by decide)
theorem rank233297FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42863817365:ℕ).primeCounting=1829097288 := c462 h0 h1
theorem rank233293FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42864552301:ℕ).primeCounting=1829127080 := c469 h0 h1
theorem rank233279FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42867124773:ℕ).primeCounting=1829232295 := c491 h0 h1
theorem rank233267FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42869329995:ℕ).primeCounting=1829322443 := c510 h0 h1
end ConfirmedCensus42809548800To43312865280
