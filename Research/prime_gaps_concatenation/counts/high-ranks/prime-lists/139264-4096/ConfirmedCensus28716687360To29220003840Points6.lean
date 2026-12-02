module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28716687360To29220003840Boundaries
import ConfirmedCensus28716687360To29220003840Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem c416 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762398720=1248663269 :=
  positive_midpoint (a:=28758712320) (b:=28762398720) (c:=28766085120) (lo:=1248509948) (mid:=1248663269) (hi:=1248816127) (u:=153321) (v:=152858) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760432640=1248581086 :=
  positive_midpoint (a:=28758712320) (b:=28760432640) (c:=28762398720) (lo:=1248509948) (mid:=1248581086) (hi:=1248663269) (u:=71138) (v:=82183) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759572480=1248545464 :=
  positive_midpoint (a:=28758712320) (b:=28759572480) (c:=28760432640) (lo:=1248509948) (mid:=1248545464) (hi:=1248581086) (u:=35516) (v:=35622) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759080960=1248525153 :=
  positive_midpoint (a:=28758712320) (b:=28759080960) (c:=28759572480) (lo:=1248509948) (mid:=1248525153) (hi:=1248545464) (u:=15205) (v:=20311) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28758958080=1248520164 :=
  positive_midpoint (a:=28758712320) (b:=28758958080) (c:=28759080960) (lo:=1248509948) (mid:=1248520164) (hi:=1248525153) (u:=10216) (v:=4989) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28758835200=1248515059 :=
  positive_midpoint (a:=28758712320) (b:=28758835200) (c:=28758958080) (lo:=1248509948) (mid:=1248515059) (hi:=1248520164) (u:=5111) (v:=5105) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759019548=1248522659 :=
  positive_midpoint (a:=28758958080) (b:=28759019548) (c:=28759080960) (lo:=1248520164) (mid:=1248522659) (hi:=1248525153) (u:=2495) (v:=2494) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759326720=1248535317 :=
  positive_midpoint (a:=28759080960) (b:=28759326720) (c:=28759572480) (lo:=1248525153) (mid:=1248535317) (hi:=1248545464) (u:=10164) (v:=10147) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759203840=1248530209 :=
  positive_midpoint (a:=28759080960) (b:=28759203840) (c:=28759326720) (lo:=1248525153) (mid:=1248530209) (hi:=1248535317) (u:=5056) (v:=5108) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759449600=1248540340 :=
  positive_midpoint (a:=28759326720) (b:=28759449600) (c:=28759572480) (lo:=1248535317) (mid:=1248540340) (hi:=1248545464) (u:=5023) (v:=5124) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759941120=1248560749 :=
  positive_midpoint (a:=28759572480) (b:=28759941120) (c:=28760432640) (lo:=1248545464) (mid:=1248560749) (hi:=1248581086) (u:=15285) (v:=20337) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759818240=1248555692 :=
  positive_midpoint (a:=28759572480) (b:=28759818240) (c:=28759941120) (lo:=1248545464) (mid:=1248555692) (hi:=1248560749) (u:=10228) (v:=5057) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759695360=1248550547 :=
  positive_midpoint (a:=28759572480) (b:=28759695360) (c:=28759818240) (lo:=1248545464) (mid:=1248550547) (hi:=1248555692) (u:=5083) (v:=5145) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28759846653=1248556880 :=
  positive_midpoint (a:=28759818240) (b:=28759846653) (c:=28759941120) (lo:=1248555692) (mid:=1248556880) (hi:=1248560749) (u:=1188) (v:=3869) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760186880=1248570963 :=
  positive_midpoint (a:=28759941120) (b:=28760186880) (c:=28760432640) (lo:=1248560749) (mid:=1248570963) (hi:=1248581086) (u:=10214) (v:=10123) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760064000=1248565823 :=
  positive_midpoint (a:=28759941120) (b:=28760064000) (c:=28760186880) (lo:=1248560749) (mid:=1248565823) (hi:=1248570963) (u:=5074) (v:=5140) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760309760=1248576036 :=
  positive_midpoint (a:=28760186880) (b:=28760309760) (c:=28760432640) (lo:=1248570963) (mid:=1248576036) (hi:=1248581086) (u:=5073) (v:=5050) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761415680=1248622006 :=
  positive_midpoint (a:=28760432640) (b:=28761415680) (c:=28762398720) (lo:=1248581086) (mid:=1248622006) (hi:=1248663269) (u:=40920) (v:=41263) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760924160=1248601534 :=
  positive_midpoint (a:=28760432640) (b:=28760924160) (c:=28761415680) (lo:=1248581086) (mid:=1248601534) (hi:=1248622006) (u:=20448) (v:=20472) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760678400=1248591287 :=
  positive_midpoint (a:=28760432640) (b:=28760678400) (c:=28760924160) (lo:=1248581086) (mid:=1248591287) (hi:=1248601534) (u:=10201) (v:=10247) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760555520=1248586168 :=
  positive_midpoint (a:=28760432640) (b:=28760555520) (c:=28760678400) (lo:=1248581086) (mid:=1248586168) (hi:=1248591287) (u:=5082) (v:=5119) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28760801280=1248596379 :=
  positive_midpoint (a:=28760678400) (b:=28760801280) (c:=28760924160) (lo:=1248591287) (mid:=1248596379) (hi:=1248601534) (u:=5092) (v:=5155) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761169920=1248611824 :=
  positive_midpoint (a:=28760924160) (b:=28761169920) (c:=28761415680) (lo:=1248601534) (mid:=1248611824) (hi:=1248622006) (u:=10290) (v:=10182) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761047040=1248606735 :=
  positive_midpoint (a:=28760924160) (b:=28761047040) (c:=28761169920) (lo:=1248601534) (mid:=1248606735) (hi:=1248611824) (u:=5201) (v:=5089) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761292800=1248616912 :=
  positive_midpoint (a:=28761169920) (b:=28761292800) (c:=28761415680) (lo:=1248611824) (mid:=1248616912) (hi:=1248622006) (u:=5088) (v:=5094) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761907200=1248642725 :=
  positive_midpoint (a:=28761415680) (b:=28761907200) (c:=28762398720) (lo:=1248622006) (mid:=1248642725) (hi:=1248663269) (u:=20719) (v:=20544) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761661440=1248632407 :=
  positive_midpoint (a:=28761415680) (b:=28761661440) (c:=28761907200) (lo:=1248622006) (mid:=1248632407) (hi:=1248642725) (u:=10401) (v:=10318) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761538560=1248627235 :=
  positive_midpoint (a:=28761415680) (b:=28761538560) (c:=28761661440) (lo:=1248622006) (mid:=1248627235) (hi:=1248632407) (u:=5229) (v:=5172) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28761784320=1248637585 :=
  positive_midpoint (a:=28761661440) (b:=28761784320) (c:=28761907200) (lo:=1248632407) (mid:=1248637585) (hi:=1248642725) (u:=5178) (v:=5140) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762152960=1248652985 :=
  positive_midpoint (a:=28761907200) (b:=28762152960) (c:=28762398720) (lo:=1248642725) (mid:=1248652985) (hi:=1248663269) (u:=10260) (v:=10284) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762030080=1248647896 :=
  positive_midpoint (a:=28761907200) (b:=28762030080) (c:=28762152960) (lo:=1248642725) (mid:=1248647896) (hi:=1248652985) (u:=5171) (v:=5089) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762275840=1248658141 :=
  positive_midpoint (a:=28762152960) (b:=28762275840) (c:=28762398720) (lo:=1248652985) (mid:=1248658141) (hi:=1248663269) (u:=5156) (v:=5128) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764241920=1248739585 :=
  positive_midpoint (a:=28762398720) (b:=28764241920) (c:=28766085120) (lo:=1248663269) (mid:=1248739585) (hi:=1248816127) (u:=76316) (v:=76542) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763258880=1248698921 :=
  positive_midpoint (a:=28762398720) (b:=28763258880) (c:=28764241920) (lo:=1248663269) (mid:=1248698921) (hi:=1248739585) (u:=35652) (v:=40664) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762824625=1248680894 :=
  positive_midpoint (a:=28762398720) (b:=28762824625) (c:=28763258880) (lo:=1248663269) (mid:=1248680894) (hi:=1248698921) (u:=17625) (v:=18027) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762644480=1248673427 :=
  positive_midpoint (a:=28762398720) (b:=28762644480) (c:=28762824625) (lo:=1248663269) (mid:=1248673427) (hi:=1248680894) (u:=10158) (v:=7467) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762521600=1248668365 :=
  positive_midpoint (a:=28762398720) (b:=28762521600) (c:=28762644480) (lo:=1248663269) (mid:=1248668365) (hi:=1248673427) (u:=5096) (v:=5062) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762767360=1248678540 :=
  positive_midpoint (a:=28762644480) (b:=28762767360) (c:=28762824625) (lo:=1248673427) (mid:=1248678540) (hi:=1248680894) (u:=5113) (v:=2354) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763013120=1248688697 :=
  positive_midpoint (a:=28762824625) (b:=28763013120) (c:=28763258880) (lo:=1248680894) (mid:=1248688697) (hi:=1248698921) (u:=7803) (v:=10224) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28762890240=1248683630 :=
  positive_midpoint (a:=28762824625) (b:=28762890240) (c:=28763013120) (lo:=1248680894) (mid:=1248683630) (hi:=1248688697) (u:=2736) (v:=5067) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763136000=1248693814 :=
  positive_midpoint (a:=28763013120) (b:=28763136000) (c:=28763258880) (lo:=1248688697) (mid:=1248693814) (hi:=1248698921) (u:=5117) (v:=5107) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763750400=1248719256 :=
  positive_midpoint (a:=28763258880) (b:=28763750400) (c:=28764241920) (lo:=1248698921) (mid:=1248719256) (hi:=1248739585) (u:=20335) (v:=20329) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763504640=1248709106 :=
  positive_midpoint (a:=28763258880) (b:=28763504640) (c:=28763750400) (lo:=1248698921) (mid:=1248709106) (hi:=1248719256) (u:=10185) (v:=10150) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763381760=1248704041 :=
  positive_midpoint (a:=28763258880) (b:=28763381760) (c:=28763504640) (lo:=1248698921) (mid:=1248704041) (hi:=1248709106) (u:=5120) (v:=5065) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763627520=1248714169 :=
  positive_midpoint (a:=28763504640) (b:=28763627520) (c:=28763750400) (lo:=1248709106) (mid:=1248714169) (hi:=1248719256) (u:=5063) (v:=5087) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763996160=1248729472 :=
  positive_midpoint (a:=28763750400) (b:=28763996160) (c:=28764241920) (lo:=1248719256) (mid:=1248729472) (hi:=1248739585) (u:=10216) (v:=10113) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28763873280=1248724392 :=
  positive_midpoint (a:=28763750400) (b:=28763873280) (c:=28763996160) (lo:=1248719256) (mid:=1248724392) (hi:=1248729472) (u:=5136) (v:=5080) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764119040=1248734523 :=
  positive_midpoint (a:=28763996160) (b:=28764119040) (c:=28764241920) (lo:=1248729472) (mid:=1248734523) (hi:=1248739585) (u:=5051) (v:=5062) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765102080=1248775361 :=
  positive_midpoint (a:=28764241920) (b:=28765102080) (c:=28766085120) (lo:=1248739585) (mid:=1248775361) (hi:=1248816127) (u:=35776) (v:=40766) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764610560=1248754885 :=
  positive_midpoint (a:=28764241920) (b:=28764610560) (c:=28765102080) (lo:=1248739585) (mid:=1248754885) (hi:=1248775361) (u:=15300) (v:=20476) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764479320=1248749412 :=
  positive_midpoint (a:=28764241920) (b:=28764479320) (c:=28764610560) (lo:=1248739585) (mid:=1248749412) (hi:=1248754885) (u:=9827) (v:=5473) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764364800=1248744714 :=
  positive_midpoint (a:=28764241920) (b:=28764364800) (c:=28764479320) (lo:=1248739585) (mid:=1248744714) (hi:=1248749412) (u:=5129) (v:=4698) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764487680=1248749751 :=
  positive_midpoint (a:=28764479320) (b:=28764487680) (c:=28764610560) (lo:=1248749412) (mid:=1248749751) (hi:=1248754885) (u:=339) (v:=5134) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764856320=1248765156 :=
  positive_midpoint (a:=28764610560) (b:=28764856320) (c:=28765102080) (lo:=1248754885) (mid:=1248765156) (hi:=1248775361) (u:=10271) (v:=10205) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764733440=1248760024 :=
  positive_midpoint (a:=28764610560) (b:=28764733440) (c:=28764856320) (lo:=1248754885) (mid:=1248760024) (hi:=1248765156) (u:=5139) (v:=5132) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28764979200=1248770233 :=
  positive_midpoint (a:=28764856320) (b:=28764979200) (c:=28765102080) (lo:=1248765156) (mid:=1248770233) (hi:=1248775361) (u:=5077) (v:=5128) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765593600=1248795583 :=
  positive_midpoint (a:=28765102080) (b:=28765593600) (c:=28766085120) (lo:=1248775361) (mid:=1248795583) (hi:=1248816127) (u:=20222) (v:=20544) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765347840=1248785464 :=
  positive_midpoint (a:=28765102080) (b:=28765347840) (c:=28765593600) (lo:=1248775361) (mid:=1248785464) (hi:=1248795583) (u:=10103) (v:=10119) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765224960=1248780450 :=
  positive_midpoint (a:=28765102080) (b:=28765224960) (c:=28765347840) (lo:=1248775361) (mid:=1248780450) (hi:=1248785464) (u:=5089) (v:=5014) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765470720=1248790612 :=
  positive_midpoint (a:=28765347840) (b:=28765470720) (c:=28765593600) (lo:=1248785464) (mid:=1248790612) (hi:=1248795583) (u:=5148) (v:=4971) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765839360=1248805875 :=
  positive_midpoint (a:=28765593600) (b:=28765839360) (c:=28766085120) (lo:=1248795583) (mid:=1248805875) (hi:=1248816127) (u:=10292) (v:=10252) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765716480=1248800805 :=
  positive_midpoint (a:=28765593600) (b:=28765716480) (c:=28765839360) (lo:=1248795583) (mid:=1248800805) (hi:=1248805875) (u:=5222) (v:=5070) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28765962240=1248810963 :=
  positive_midpoint (a:=28765839360) (b:=28765962240) (c:=28766085120) (lo:=1248805875) (mid:=1248810963) (hi:=1248816127) (u:=5088) (v:=5164) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank347717FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28759019547:ℕ).primeCounting=1248522659 := c387 h0 h1
theorem rank347707FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28759846652:ℕ).primeCounting=1248556880 := c395 h0 h1
theorem rank347671FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28762824624:ℕ).primeCounting=1248680894 := c420 h0 h1
theorem rank347651FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28764479319:ℕ).primeCounting=1248749412 := c434 h0 h1
end ConfirmedCensus28716687360To29220003840
