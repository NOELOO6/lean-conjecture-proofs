module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27710054400To28213370880Boundaries
import ConfirmedCensus27710054400To28213370880Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27710054400To28213370880
theorem c416 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756503040=1206865726 :=
  positive_midpoint (a:=27753308160) (b:=27756503040) (c:=27760066560) (lo:=1206732759) (mid:=1206865726) (hi:=1207014181) (u:=132967) (v:=148455) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755028480=1206804483 :=
  positive_midpoint (a:=27753308160) (b:=27755028480) (c:=27756503040) (lo:=1206732759) (mid:=1206804483) (hi:=1206865726) (u:=71724) (v:=61243) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754109690=1206766254 :=
  positive_midpoint (a:=27753308160) (b:=27754109690) (c:=27755028480) (lo:=1206732759) (mid:=1206766254) (hi:=1206804483) (u:=33495) (v:=38229) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753676800=1206748202 :=
  positive_midpoint (a:=27753308160) (b:=27753676800) (c:=27754109690) (lo:=1206732759) (mid:=1206748202) (hi:=1206766254) (u:=15443) (v:=18052) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753431040=1206737896 :=
  positive_midpoint (a:=27753308160) (b:=27753431040) (c:=27753676800) (lo:=1206732759) (mid:=1206737896) (hi:=1206748202) (u:=5137) (v:=10306) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753339421=1206734090 :=
  positive_midpoint (a:=27753308160) (b:=27753339421) (c:=27753431040) (lo:=1206732759) (mid:=1206734090) (hi:=1206737896) (u:=1331) (v:=3806) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753553920=1206743004 :=
  positive_midpoint (a:=27753431040) (b:=27753553920) (c:=27753676800) (lo:=1206737896) (mid:=1206743004) (hi:=1206748202) (u:=5108) (v:=5198) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753922560=1206758396 :=
  positive_midpoint (a:=27753676800) (b:=27753922560) (c:=27754109690) (lo:=1206748202) (mid:=1206758396) (hi:=1206766254) (u:=10194) (v:=7858) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27753799680=1206753280 :=
  positive_midpoint (a:=27753676800) (b:=27753799680) (c:=27753922560) (lo:=1206748202) (mid:=1206753280) (hi:=1206758396) (u:=5078) (v:=5116) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754045440=1206763548 :=
  positive_midpoint (a:=27753922560) (b:=27754045440) (c:=27754109690) (lo:=1206758396) (mid:=1206763548) (hi:=1206766254) (u:=5152) (v:=2706) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754536960=1206783933 :=
  positive_midpoint (a:=27754109690) (b:=27754536960) (c:=27755028480) (lo:=1206766254) (mid:=1206783933) (hi:=1206804483) (u:=17679) (v:=20550) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754291200=1206773642 :=
  positive_midpoint (a:=27754109690) (b:=27754291200) (c:=27754536960) (lo:=1206766254) (mid:=1206773642) (hi:=1206783933) (u:=7388) (v:=10291) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754168320=1206768661 :=
  positive_midpoint (a:=27754109690) (b:=27754168320) (c:=27754291200) (lo:=1206766254) (mid:=1206768661) (hi:=1206773642) (u:=2407) (v:=4981) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754414080=1206778744 :=
  positive_midpoint (a:=27754291200) (b:=27754414080) (c:=27754536960) (lo:=1206773642) (mid:=1206778744) (hi:=1206783933) (u:=5102) (v:=5189) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754782720=1206794195 :=
  positive_midpoint (a:=27754536960) (b:=27754782720) (c:=27755028480) (lo:=1206783933) (mid:=1206794195) (hi:=1206804483) (u:=10262) (v:=10288) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754659840=1206789093 :=
  positive_midpoint (a:=27754536960) (b:=27754659840) (c:=27754782720) (lo:=1206783933) (mid:=1206789093) (hi:=1206794195) (u:=5160) (v:=5102) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27754905600=1206799369 :=
  positive_midpoint (a:=27754782720) (b:=27754905600) (c:=27755028480) (lo:=1206794195) (mid:=1206799369) (hi:=1206804483) (u:=5174) (v:=5114) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755650357=1206830383 :=
  positive_midpoint (a:=27755028480) (b:=27755650357) (c:=27756503040) (lo:=1206804483) (mid:=1206830383) (hi:=1206865726) (u:=25900) (v:=35343) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755397120=1206819797 :=
  positive_midpoint (a:=27755028480) (b:=27755397120) (c:=27755650357) (lo:=1206804483) (mid:=1206819797) (hi:=1206830383) (u:=15314) (v:=10586) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755188139=1206811133 :=
  positive_midpoint (a:=27755028480) (b:=27755188139) (c:=27755397120) (lo:=1206804483) (mid:=1206811133) (hi:=1206819797) (u:=6650) (v:=8664) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755151360=1206809600 :=
  positive_midpoint (a:=27755028480) (b:=27755151360) (c:=27755188139) (lo:=1206804483) (mid:=1206809600) (hi:=1206811133) (u:=5117) (v:=1533) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755274240=1206814679 :=
  positive_midpoint (a:=27755188139) (b:=27755274240) (c:=27755397120) (lo:=1206811133) (mid:=1206814679) (hi:=1206819797) (u:=3546) (v:=5118) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755520000=1206824894 :=
  positive_midpoint (a:=27755397120) (b:=27755520000) (c:=27755650357) (lo:=1206819797) (mid:=1206824894) (hi:=1206830383) (u:=5097) (v:=5489) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755496283=1206823874 :=
  positive_midpoint (a:=27755397120) (b:=27755496283) (c:=27755520000) (lo:=1206819797) (mid:=1206823874) (hi:=1206824894) (u:=4077) (v:=1020) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755642880=1206830060 :=
  positive_midpoint (a:=27755520000) (b:=27755642880) (c:=27755650357) (lo:=1206824894) (mid:=1206830060) (hi:=1206830383) (u:=5166) (v:=323) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756134400=1206850416 :=
  positive_midpoint (a:=27755650357) (b:=27756134400) (c:=27756503040) (lo:=1206830383) (mid:=1206850416) (hi:=1206865726) (u:=20033) (v:=15310) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755888640=1206840216 :=
  positive_midpoint (a:=27755650357) (b:=27755888640) (c:=27756134400) (lo:=1206830383) (mid:=1206840216) (hi:=1206850416) (u:=9833) (v:=10200) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27755765760=1206835172 :=
  positive_midpoint (a:=27755650357) (b:=27755765760) (c:=27755888640) (lo:=1206830383) (mid:=1206835172) (hi:=1206840216) (u:=4789) (v:=5044) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756011520=1206845301 :=
  positive_midpoint (a:=27755888640) (b:=27756011520) (c:=27756134400) (lo:=1206840216) (mid:=1206845301) (hi:=1206850416) (u:=5085) (v:=5115) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756380160=1206860636 :=
  positive_midpoint (a:=27756134400) (b:=27756380160) (c:=27756503040) (lo:=1206850416) (mid:=1206860636) (hi:=1206865726) (u:=10220) (v:=5090) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756257280=1206855516 :=
  positive_midpoint (a:=27756134400) (b:=27756257280) (c:=27756380160) (lo:=1206850416) (mid:=1206855516) (hi:=1206860636) (u:=5100) (v:=5120) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756420755=1206862326 :=
  positive_midpoint (a:=27756380160) (b:=27756420755) (c:=27756503040) (lo:=1206860636) (mid:=1206862326) (hi:=1206865726) (u:=1690) (v:=3400) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758223360=1206937449 :=
  positive_midpoint (a:=27756503040) (b:=27758223360) (c:=27760066560) (lo:=1206865726) (mid:=1206937449) (hi:=1207014181) (u:=71723) (v:=76732) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757363200=1206901577 :=
  positive_midpoint (a:=27756503040) (b:=27757363200) (c:=27758223360) (lo:=1206865726) (mid:=1206901577) (hi:=1206937449) (u:=35851) (v:=35872) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756883014=1206881582 :=
  positive_midpoint (a:=27756503040) (b:=27756883014) (c:=27757363200) (lo:=1206865726) (mid:=1206881582) (hi:=1206901577) (u:=15856) (v:=19995) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756748800=1206876021 :=
  positive_midpoint (a:=27756503040) (b:=27756748800) (c:=27756883014) (lo:=1206865726) (mid:=1206876021) (hi:=1206881582) (u:=10295) (v:=5561) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756625920=1206870845 :=
  positive_midpoint (a:=27756503040) (b:=27756625920) (c:=27756748800) (lo:=1206865726) (mid:=1206870845) (hi:=1206876021) (u:=5119) (v:=5176) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756871680=1206881111 :=
  positive_midpoint (a:=27756748800) (b:=27756871680) (c:=27756883014) (lo:=1206876021) (mid:=1206881111) (hi:=1206881582) (u:=5090) (v:=471) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757117440=1206891310 :=
  positive_midpoint (a:=27756883014) (b:=27757117440) (c:=27757363200) (lo:=1206881582) (mid:=1206891310) (hi:=1206901577) (u:=9728) (v:=10267) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27756994560=1206886200 :=
  positive_midpoint (a:=27756883014) (b:=27756994560) (c:=27757117440) (lo:=1206881582) (mid:=1206886200) (hi:=1206891310) (u:=4618) (v:=5110) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757240320=1206896453 :=
  positive_midpoint (a:=27757117440) (b:=27757240320) (c:=27757363200) (lo:=1206891310) (mid:=1206896453) (hi:=1206901577) (u:=5143) (v:=5124) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757854720=1206922142 :=
  positive_midpoint (a:=27757363200) (b:=27757854720) (c:=27758223360) (lo:=1206901577) (mid:=1206922142) (hi:=1206937449) (u:=20565) (v:=15307) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757608960=1206911856 :=
  positive_midpoint (a:=27757363200) (b:=27757608960) (c:=27757854720) (lo:=1206901577) (mid:=1206911856) (hi:=1206922142) (u:=10279) (v:=10286) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757486080=1206906750 :=
  positive_midpoint (a:=27757363200) (b:=27757486080) (c:=27757608960) (lo:=1206901577) (mid:=1206906750) (hi:=1206911856) (u:=5173) (v:=5106) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757731840=1206916979 :=
  positive_midpoint (a:=27757608960) (b:=27757731840) (c:=27757854720) (lo:=1206911856) (mid:=1206916979) (hi:=1206922142) (u:=5123) (v:=5163) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757977600=1206927214 :=
  positive_midpoint (a:=27757854720) (b:=27757977600) (c:=27758223360) (lo:=1206922142) (mid:=1206927214) (hi:=1206937449) (u:=5072) (v:=10235) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27757961678=1206926560 :=
  positive_midpoint (a:=27757854720) (b:=27757961678) (c:=27757977600) (lo:=1206922142) (mid:=1206926560) (hi:=1206927214) (u:=4418) (v:=654) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758100480=1206932336 :=
  positive_midpoint (a:=27757977600) (b:=27758100480) (c:=27758223360) (lo:=1206927214) (mid:=1206932336) (hi:=1206937449) (u:=5122) (v:=5113) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759206400=1206978255 :=
  positive_midpoint (a:=27758223360) (b:=27759206400) (c:=27760066560) (lo:=1206937449) (mid:=1206978255) (hi:=1207014181) (u:=40806) (v:=35926) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758714880=1206957810 :=
  positive_midpoint (a:=27758223360) (b:=27758714880) (c:=27759206400) (lo:=1206937449) (mid:=1206957810) (hi:=1206978255) (u:=20361) (v:=20445) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758469120=1206947689 :=
  positive_midpoint (a:=27758223360) (b:=27758469120) (c:=27758714880) (lo:=1206937449) (mid:=1206947689) (hi:=1206957810) (u:=10240) (v:=10121) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758346240=1206942588 :=
  positive_midpoint (a:=27758223360) (b:=27758346240) (c:=27758469120) (lo:=1206937449) (mid:=1206942588) (hi:=1206947689) (u:=5139) (v:=5101) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758592000=1206952805 :=
  positive_midpoint (a:=27758469120) (b:=27758592000) (c:=27758714880) (lo:=1206947689) (mid:=1206952805) (hi:=1206957810) (u:=5116) (v:=5005) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758960640=1206968016 :=
  positive_midpoint (a:=27758714880) (b:=27758960640) (c:=27759206400) (lo:=1206957810) (mid:=1206968016) (hi:=1206978255) (u:=10206) (v:=10239) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27758837760=1206962915 :=
  positive_midpoint (a:=27758714880) (b:=27758837760) (c:=27758960640) (lo:=1206957810) (mid:=1206962915) (hi:=1206968016) (u:=5105) (v:=5101) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759083520=1206973151 :=
  positive_midpoint (a:=27758960640) (b:=27759083520) (c:=27759206400) (lo:=1206968016) (mid:=1206973151) (hi:=1206978255) (u:=5135) (v:=5104) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759697920=1206998826 :=
  positive_midpoint (a:=27759206400) (b:=27759697920) (c:=27760066560) (lo:=1206978255) (mid:=1206998826) (hi:=1207014181) (u:=20571) (v:=15355) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759452160=1206988519 :=
  positive_midpoint (a:=27759206400) (b:=27759452160) (c:=27759697920) (lo:=1206978255) (mid:=1206988519) (hi:=1206998826) (u:=10264) (v:=10307) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759329280=1206983366 :=
  positive_midpoint (a:=27759206400) (b:=27759329280) (c:=27759452160) (lo:=1206978255) (mid:=1206983366) (hi:=1206988519) (u:=5111) (v:=5153) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759575040=1206993639 :=
  positive_midpoint (a:=27759452160) (b:=27759575040) (c:=27759697920) (lo:=1206988519) (mid:=1206993639) (hi:=1206998826) (u:=5120) (v:=5187) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759820800=1207003892 :=
  positive_midpoint (a:=27759697920) (b:=27759820800) (c:=27760066560) (lo:=1206998826) (mid:=1207003892) (hi:=1207014181) (u:=5066) (v:=10289) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759811012=1207003515 :=
  positive_midpoint (a:=27759697920) (b:=27759811012) (c:=27759820800) (lo:=1206998826) (mid:=1207003515) (hi:=1207003892) (u:=4689) (v:=377) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27759943680=1207009001 :=
  positive_midpoint (a:=27759820800) (b:=27759943680) (c:=27760066560) (lo:=1207003892) (mid:=1207009001) (hi:=1207014181) (u:=5109) (v:=5180) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank360317FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27753339420:ℕ).primeCounting=1206734090 := c385 h0 h1
theorem rank360307FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27754109689:ℕ).primeCounting=1206766254 := c392 h0 h1
theorem rank360293FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27755188138:ℕ).primeCounting=1206811133 := c402 h0 h1
theorem rank360289FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27755496282:ℕ).primeCounting=1206823874 := c405 h0 h1
theorem rank360287FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27755650356:ℕ).primeCounting=1206830383 := c408 h0 h1
theorem rank360277FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27756420754:ℕ).primeCounting=1206862326 := c415 h0 h1
theorem rank360271FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27756883013:ℕ).primeCounting=1206881582 := c420 h0 h1
theorem rank360257FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27757961677:ℕ).primeCounting=1206926560 := c429 h0 h1
theorem rank360233FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27759811011:ℕ).primeCounting=1207003515 := c445 h0 h1
end ConfirmedCensus27710054400To28213370880
