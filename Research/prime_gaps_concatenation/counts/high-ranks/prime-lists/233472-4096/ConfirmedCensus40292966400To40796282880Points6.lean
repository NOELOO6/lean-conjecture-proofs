module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c416 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340643840=1725905806 :=
  positive_midpoint (a:=40336957440) (b:=40340643840) (c:=40344330240) (lo:=1725754940) (mid:=1725905806) (hi:=1726056623) (u:=150866) (v:=150817) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338800640=1725830132 :=
  positive_midpoint (a:=40336957440) (b:=40338800640) (c:=40340643840) (lo:=1725754940) (mid:=1725830132) (hi:=1725905806) (u:=75192) (v:=75674) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337940480=1725795036 :=
  positive_midpoint (a:=40336957440) (b:=40337940480) (c:=40338800640) (lo:=1725754940) (mid:=1725795036) (hi:=1725830132) (u:=40096) (v:=35096) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337448960=1725774999 :=
  positive_midpoint (a:=40336957440) (b:=40337448960) (c:=40337940480) (lo:=1725754940) (mid:=1725774999) (hi:=1725795036) (u:=20059) (v:=20037) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337203200=1725764932 :=
  positive_midpoint (a:=40336957440) (b:=40337203200) (c:=40337448960) (lo:=1725754940) (mid:=1725764932) (hi:=1725774999) (u:=9992) (v:=10067) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337080320=1725759844 :=
  positive_midpoint (a:=40336957440) (b:=40337080320) (c:=40337203200) (lo:=1725754940) (mid:=1725759844) (hi:=1725764932) (u:=4904) (v:=5088) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337326080=1725769930 :=
  positive_midpoint (a:=40337203200) (b:=40337326080) (c:=40337448960) (lo:=1725764932) (mid:=1725769930) (hi:=1725774999) (u:=4998) (v:=5069) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337694720=1725785024 :=
  positive_midpoint (a:=40337448960) (b:=40337694720) (c:=40337940480) (lo:=1725774999) (mid:=1725785024) (hi:=1725795036) (u:=10025) (v:=10012) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337571840=1725780022 :=
  positive_midpoint (a:=40337448960) (b:=40337571840) (c:=40337694720) (lo:=1725774999) (mid:=1725780022) (hi:=1725785024) (u:=5023) (v:=5002) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40337817600=1725790047 :=
  positive_midpoint (a:=40337694720) (b:=40337817600) (c:=40337940480) (lo:=1725785024) (mid:=1725790047) (hi:=1725795036) (u:=5023) (v:=4989) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338432000=1725814941 :=
  positive_midpoint (a:=40337940480) (b:=40338432000) (c:=40338800640) (lo:=1725795036) (mid:=1725814941) (hi:=1725830132) (u:=19905) (v:=15191) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338186240=1725804976 :=
  positive_midpoint (a:=40337940480) (b:=40338186240) (c:=40338432000) (lo:=1725795036) (mid:=1725804976) (hi:=1725814941) (u:=9940) (v:=9965) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338063360=1725799964 :=
  positive_midpoint (a:=40337940480) (b:=40338063360) (c:=40338186240) (lo:=1725795036) (mid:=1725799964) (hi:=1725804976) (u:=4928) (v:=5012) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338309120=1725809976 :=
  positive_midpoint (a:=40338186240) (b:=40338309120) (c:=40338432000) (lo:=1725804976) (mid:=1725809976) (hi:=1725814941) (u:=5000) (v:=4965) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338677760=1725825091 :=
  positive_midpoint (a:=40338432000) (b:=40338677760) (c:=40338800640) (lo:=1725814941) (mid:=1725825091) (hi:=1725830132) (u:=10150) (v:=5041) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338554880=1725819993 :=
  positive_midpoint (a:=40338432000) (b:=40338554880) (c:=40338677760) (lo:=1725814941) (mid:=1725819993) (hi:=1725825091) (u:=5052) (v:=5098) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338683588=1725825326 :=
  positive_midpoint (a:=40338677760) (b:=40338683588) (c:=40338800640) (lo:=1725825091) (mid:=1725825326) (hi:=1725830132) (u:=235) (v:=4806) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339783680=1725870568 :=
  positive_midpoint (a:=40338800640) (b:=40339783680) (c:=40340643840) (lo:=1725830132) (mid:=1725870568) (hi:=1725905806) (u:=40436) (v:=35238) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339292160=1725850337 :=
  positive_midpoint (a:=40338800640) (b:=40339292160) (c:=40339783680) (lo:=1725830132) (mid:=1725850337) (hi:=1725870568) (u:=20205) (v:=20231) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339046400=1725840256 :=
  positive_midpoint (a:=40338800640) (b:=40339046400) (c:=40339292160) (lo:=1725830132) (mid:=1725840256) (hi:=1725850337) (u:=10124) (v:=10081) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40338923520=1725835159 :=
  positive_midpoint (a:=40338800640) (b:=40338923520) (c:=40339046400) (lo:=1725830132) (mid:=1725835159) (hi:=1725840256) (u:=5027) (v:=5097) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339169280=1725845355 :=
  positive_midpoint (a:=40339046400) (b:=40339169280) (c:=40339292160) (lo:=1725840256) (mid:=1725845355) (hi:=1725850337) (u:=5099) (v:=4982) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339537920=1725860427 :=
  positive_midpoint (a:=40339292160) (b:=40339537920) (c:=40339783680) (lo:=1725850337) (mid:=1725860427) (hi:=1725870568) (u:=10090) (v:=10141) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339415040=1725855387 :=
  positive_midpoint (a:=40339292160) (b:=40339415040) (c:=40339537920) (lo:=1725850337) (mid:=1725855387) (hi:=1725860427) (u:=5050) (v:=5040) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339660800=1725865515 :=
  positive_midpoint (a:=40339537920) (b:=40339660800) (c:=40339783680) (lo:=1725860427) (mid:=1725865515) (hi:=1725870568) (u:=5088) (v:=5053) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340275200=1725890738 :=
  positive_midpoint (a:=40339783680) (b:=40340275200) (c:=40340643840) (lo:=1725870568) (mid:=1725890738) (hi:=1725905806) (u:=20170) (v:=15068) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340029440=1725880603 :=
  positive_midpoint (a:=40339783680) (b:=40340029440) (c:=40340275200) (lo:=1725870568) (mid:=1725880603) (hi:=1725890738) (u:=10035) (v:=10135) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40339906560=1725875520 :=
  positive_midpoint (a:=40339783680) (b:=40339906560) (c:=40340029440) (lo:=1725870568) (mid:=1725875520) (hi:=1725880603) (u:=4952) (v:=5083) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340152320=1725885630 :=
  positive_midpoint (a:=40340029440) (b:=40340152320) (c:=40340275200) (lo:=1725880603) (mid:=1725885630) (hi:=1725890738) (u:=5027) (v:=5108) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340520960=1725900743 :=
  positive_midpoint (a:=40340275200) (b:=40340520960) (c:=40340643840) (lo:=1725890738) (mid:=1725900743) (hi:=1725905806) (u:=10005) (v:=5063) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340398080=1725895747 :=
  positive_midpoint (a:=40340275200) (b:=40340398080) (c:=40340520960) (lo:=1725890738) (mid:=1725895747) (hi:=1725900743) (u:=5009) (v:=4996) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340636334=1725905503 :=
  positive_midpoint (a:=40340520960) (b:=40340636334) (c:=40340643840) (lo:=1725900743) (mid:=1725905503) (hi:=1725905806) (u:=4760) (v:=303) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342487040=1725981104 :=
  positive_midpoint (a:=40340643840) (b:=40342487040) (c:=40344330240) (lo:=1725905806) (mid:=1725981104) (hi:=1726056623) (u:=75298) (v:=75519) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341626880=1725946055 :=
  positive_midpoint (a:=40340643840) (b:=40341626880) (c:=40342487040) (lo:=1725905806) (mid:=1725946055) (hi:=1725981104) (u:=40249) (v:=35049) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341135360=1725925864 :=
  positive_midpoint (a:=40340643840) (b:=40341135360) (c:=40341626880) (lo:=1725905806) (mid:=1725925864) (hi:=1725946055) (u:=20058) (v:=20191) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340889600=1725915873 :=
  positive_midpoint (a:=40340643840) (b:=40340889600) (c:=40341135360) (lo:=1725905806) (mid:=1725915873) (hi:=1725925864) (u:=10067) (v:=9991) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40340766720=1725910856 :=
  positive_midpoint (a:=40340643840) (b:=40340766720) (c:=40340889600) (lo:=1725905806) (mid:=1725910856) (hi:=1725915873) (u:=5050) (v:=5017) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341012480=1725920916 :=
  positive_midpoint (a:=40340889600) (b:=40341012480) (c:=40341135360) (lo:=1725915873) (mid:=1725920916) (hi:=1725925864) (u:=5043) (v:=4948) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341381120=1725935955 :=
  positive_midpoint (a:=40341135360) (b:=40341381120) (c:=40341626880) (lo:=1725925864) (mid:=1725935955) (hi:=1725946055) (u:=10091) (v:=10100) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341258240=1725930893 :=
  positive_midpoint (a:=40341135360) (b:=40341258240) (c:=40341381120) (lo:=1725925864) (mid:=1725930893) (hi:=1725935955) (u:=5029) (v:=5062) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341504000=1725941045 :=
  positive_midpoint (a:=40341381120) (b:=40341504000) (c:=40341626880) (lo:=1725935955) (mid:=1725941045) (hi:=1725946055) (u:=5090) (v:=5010) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342118400=1725966171 :=
  positive_midpoint (a:=40341626880) (b:=40342118400) (c:=40342487040) (lo:=1725946055) (mid:=1725966171) (hi:=1725981104) (u:=20116) (v:=14933) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341872640=1725956132 :=
  positive_midpoint (a:=40341626880) (b:=40341872640) (c:=40342118400) (lo:=1725946055) (mid:=1725956132) (hi:=1725966171) (u:=10077) (v:=10039) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341749760=1725951056 :=
  positive_midpoint (a:=40341626880) (b:=40341749760) (c:=40341872640) (lo:=1725946055) (mid:=1725951056) (hi:=1725956132) (u:=5001) (v:=5076) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40341995520=1725961136 :=
  positive_midpoint (a:=40341872640) (b:=40341995520) (c:=40342118400) (lo:=1725956132) (mid:=1725961136) (hi:=1725966171) (u:=5004) (v:=5035) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342263766=1725972068 :=
  positive_midpoint (a:=40342118400) (b:=40342263766) (c:=40342487040) (lo:=1725966171) (mid:=1725972068) (hi:=1725981104) (u:=5897) (v:=9036) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342241280=1725971155 :=
  positive_midpoint (a:=40342118400) (b:=40342241280) (c:=40342263766) (lo:=1725966171) (mid:=1725971155) (hi:=1725972068) (u:=4984) (v:=913) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342364160=1725976115 :=
  positive_midpoint (a:=40342263766) (b:=40342364160) (c:=40342487040) (lo:=1725972068) (mid:=1725976115) (hi:=1725981104) (u:=4047) (v:=4989) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343347200=1726016482 :=
  positive_midpoint (a:=40342487040) (b:=40343347200) (c:=40344330240) (lo:=1725981104) (mid:=1726016482) (hi:=1726056623) (u:=35378) (v:=40141) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342978560=1726001365 :=
  positive_midpoint (a:=40342487040) (b:=40342978560) (c:=40343347200) (lo:=1725981104) (mid:=1726001365) (hi:=1726016482) (u:=20261) (v:=15117) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342732800=1725991146 :=
  positive_midpoint (a:=40342487040) (b:=40342732800) (c:=40342978560) (lo:=1725981104) (mid:=1725991146) (hi:=1726001365) (u:=10042) (v:=10219) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342609920=1725986130 :=
  positive_midpoint (a:=40342487040) (b:=40342609920) (c:=40342732800) (lo:=1725981104) (mid:=1725986130) (hi:=1725991146) (u:=5026) (v:=5016) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40342855680=1725996251 :=
  positive_midpoint (a:=40342732800) (b:=40342855680) (c:=40342978560) (lo:=1725991146) (mid:=1725996251) (hi:=1726001365) (u:=5105) (v:=5114) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343224320=1726011493 :=
  positive_midpoint (a:=40342978560) (b:=40343224320) (c:=40343347200) (lo:=1726001365) (mid:=1726011493) (hi:=1726016482) (u:=10128) (v:=4989) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343101440=1726006467 :=
  positive_midpoint (a:=40342978560) (b:=40343101440) (c:=40343224320) (lo:=1726001365) (mid:=1726006467) (hi:=1726011493) (u:=5102) (v:=5026) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343240289=1726012146 :=
  positive_midpoint (a:=40343224320) (b:=40343240289) (c:=40343347200) (lo:=1726011493) (mid:=1726012146) (hi:=1726016482) (u:=653) (v:=4336) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343838720=1726036494 :=
  positive_midpoint (a:=40343347200) (b:=40343838720) (c:=40344330240) (lo:=1726016482) (mid:=1726036494) (hi:=1726056623) (u:=20012) (v:=20129) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343592960=1726026509 :=
  positive_midpoint (a:=40343347200) (b:=40343592960) (c:=40343838720) (lo:=1726016482) (mid:=1726026509) (hi:=1726036494) (u:=10027) (v:=9985) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343470080=1726021508 :=
  positive_midpoint (a:=40343347200) (b:=40343470080) (c:=40343592960) (lo:=1726016482) (mid:=1726021508) (hi:=1726026509) (u:=5026) (v:=5001) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343715840=1726031521 :=
  positive_midpoint (a:=40343592960) (b:=40343715840) (c:=40343838720) (lo:=1726026509) (mid:=1726031521) (hi:=1726036494) (u:=5012) (v:=4973) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344084480=1726046505 :=
  positive_midpoint (a:=40343838720) (b:=40344084480) (c:=40344330240) (lo:=1726036494) (mid:=1726046505) (hi:=1726056623) (u:=10011) (v:=10118) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40343961600=1726041471 :=
  positive_midpoint (a:=40343838720) (b:=40343961600) (c:=40344084480) (lo:=1726036494) (mid:=1726041471) (hi:=1726046505) (u:=4977) (v:=5034) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40344207360=1726051574 :=
  positive_midpoint (a:=40344084480) (b:=40344207360) (c:=40344330240) (lo:=1726046505) (mid:=1726051574) (hi:=1726056623) (u:=5069) (v:=5049) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank247901FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40338683587:ℕ).primeCounting=1725825326 := c399 h0 h1
theorem rank247889FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40340636333:ℕ).primeCounting=1725905503 := c415 h0 h1
theorem rank247879FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40342263765:ℕ).primeCounting=1725972068 := c430 h0 h1
theorem rank247873FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40343240288:ℕ).primeCounting=1726012146 := c439 h0 h1
end ConfirmedCensus40292966400To40796282880
