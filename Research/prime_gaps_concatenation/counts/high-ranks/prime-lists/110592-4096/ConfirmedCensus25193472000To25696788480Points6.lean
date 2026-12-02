module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c416 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238568960=1101950127 :=
  positive_midpoint (a:=25235128320) (b:=25238568960) (c:=25241763840) (lo:=1101806223) (mid:=1101950127) (hi:=1102083216) (u:=143904) (v:=133089) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236784128=1101875571 :=
  positive_midpoint (a:=25235128320) (b:=25236784128) (c:=25238568960) (lo:=1101806223) (mid:=1101875571) (hi:=1101950127) (u:=69348) (v:=74556) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235988480=1101842227 :=
  positive_midpoint (a:=25235128320) (b:=25235988480) (c:=25236784128) (lo:=1101806223) (mid:=1101842227) (hi:=1101875571) (u:=36004) (v:=33344) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235496960=1101821654 :=
  positive_midpoint (a:=25235128320) (b:=25235496960) (c:=25235988480) (lo:=1101806223) (mid:=1101821654) (hi:=1101842227) (u:=15431) (v:=20573) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235374080=1101816554 :=
  positive_midpoint (a:=25235128320) (b:=25235374080) (c:=25235496960) (lo:=1101806223) (mid:=1101816554) (hi:=1101821654) (u:=10331) (v:=5100) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235251200=1101811379 :=
  positive_midpoint (a:=25235128320) (b:=25235251200) (c:=25235374080) (lo:=1101806223) (mid:=1101811379) (hi:=1101816554) (u:=5156) (v:=5175) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235383036=1101816928 :=
  positive_midpoint (a:=25235374080) (b:=25235383036) (c:=25235496960) (lo:=1101816554) (mid:=1101816928) (hi:=1101821654) (u:=374) (v:=4726) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235742720=1101831924 :=
  positive_midpoint (a:=25235496960) (b:=25235742720) (c:=25235988480) (lo:=1101821654) (mid:=1101831924) (hi:=1101842227) (u:=10270) (v:=10303) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235619840=1101826801 :=
  positive_midpoint (a:=25235496960) (b:=25235619840) (c:=25235742720) (lo:=1101821654) (mid:=1101826801) (hi:=1101831924) (u:=5147) (v:=5123) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25235865600=1101837086 :=
  positive_midpoint (a:=25235742720) (b:=25235865600) (c:=25235988480) (lo:=1101831924) (mid:=1101837086) (hi:=1101842227) (u:=5162) (v:=5141) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236357120=1101857653 :=
  positive_midpoint (a:=25235988480) (b:=25236357120) (c:=25236784128) (lo:=1101842227) (mid:=1101857653) (hi:=1101875571) (u:=15426) (v:=17918) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236111360=1101847364 :=
  positive_midpoint (a:=25235988480) (b:=25236111360) (c:=25236357120) (lo:=1101842227) (mid:=1101847364) (hi:=1101857653) (u:=5137) (v:=10289) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236019876=1101843554 :=
  positive_midpoint (a:=25235988480) (b:=25236019876) (c:=25236111360) (lo:=1101842227) (mid:=1101843554) (hi:=1101847364) (u:=1327) (v:=3810) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236234240=1101852422 :=
  positive_midpoint (a:=25236111360) (b:=25236234240) (c:=25236357120) (lo:=1101847364) (mid:=1101852422) (hi:=1101857653) (u:=5058) (v:=5231) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236602880=1101867981 :=
  positive_midpoint (a:=25236357120) (b:=25236602880) (c:=25236784128) (lo:=1101857653) (mid:=1101867981) (hi:=1101875571) (u:=10328) (v:=7590) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236480000=1101862839 :=
  positive_midpoint (a:=25236357120) (b:=25236480000) (c:=25236602880) (lo:=1101857653) (mid:=1101862839) (hi:=1101867981) (u:=5186) (v:=5142) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236725760=1101873152 :=
  positive_midpoint (a:=25236602880) (b:=25236725760) (c:=25236784128) (lo:=1101867981) (mid:=1101873152) (hi:=1101875571) (u:=5171) (v:=2419) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237585920=1101909113 :=
  positive_midpoint (a:=25236784128) (b:=25237585920) (c:=25238568960) (lo:=1101875571) (mid:=1101909113) (hi:=1101950127) (u:=33542) (v:=41014) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237217280=1101893578 :=
  positive_midpoint (a:=25236784128) (b:=25237217280) (c:=25237585920) (lo:=1101875571) (mid:=1101893578) (hi:=1101909113) (u:=18007) (v:=15535) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236971520=1101883343 :=
  positive_midpoint (a:=25236784128) (b:=25236971520) (c:=25237217280) (lo:=1101875571) (mid:=1101883343) (hi:=1101893578) (u:=7772) (v:=10235) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25236848640=1101878268 :=
  positive_midpoint (a:=25236784128) (b:=25236848640) (c:=25236971520) (lo:=1101875571) (mid:=1101878268) (hi:=1101883343) (u:=2697) (v:=5075) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237094400=1101888439 :=
  positive_midpoint (a:=25236971520) (b:=25237094400) (c:=25237217280) (lo:=1101883343) (mid:=1101888439) (hi:=1101893578) (u:=5096) (v:=5139) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237340160=1101898742 :=
  positive_midpoint (a:=25237217280) (b:=25237340160) (c:=25237585920) (lo:=1101893578) (mid:=1101898742) (hi:=1101909113) (u:=5164) (v:=10371) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237293654=1101896821 :=
  positive_midpoint (a:=25237217280) (b:=25237293654) (c:=25237340160) (lo:=1101893578) (mid:=1101896821) (hi:=1101898742) (u:=3243) (v:=1921) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237463040=1101903944 :=
  positive_midpoint (a:=25237340160) (b:=25237463040) (c:=25237585920) (lo:=1101898742) (mid:=1101903944) (hi:=1101909113) (u:=5202) (v:=5169) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238077440=1101929602 :=
  positive_midpoint (a:=25237585920) (b:=25238077440) (c:=25238568960) (lo:=1101909113) (mid:=1101929602) (hi:=1101950127) (u:=20489) (v:=20525) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237831680=1101919373 :=
  positive_midpoint (a:=25237585920) (b:=25237831680) (c:=25238077440) (lo:=1101909113) (mid:=1101919373) (hi:=1101929602) (u:=10260) (v:=10229) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237708800=1101914219 :=
  positive_midpoint (a:=25237585920) (b:=25237708800) (c:=25237831680) (lo:=1101909113) (mid:=1101914219) (hi:=1101919373) (u:=5106) (v:=5154) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25237954560=1101924518 :=
  positive_midpoint (a:=25237831680) (b:=25237954560) (c:=25238077440) (lo:=1101919373) (mid:=1101924518) (hi:=1101929602) (u:=5145) (v:=5084) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238323200=1101939861 :=
  positive_midpoint (a:=25238077440) (b:=25238323200) (c:=25238568960) (lo:=1101929602) (mid:=1101939861) (hi:=1101950127) (u:=10259) (v:=10266) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238200320=1101934744 :=
  positive_midpoint (a:=25238077440) (b:=25238200320) (c:=25238323200) (lo:=1101929602) (mid:=1101934744) (hi:=1101939861) (u:=5142) (v:=5117) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238446080=1101944979 :=
  positive_midpoint (a:=25238323200) (b:=25238446080) (c:=25238568960) (lo:=1101939861) (mid:=1101944979) (hi:=1101950127) (u:=5118) (v:=5148) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240043520=1102011658 :=
  positive_midpoint (a:=25238568960) (b:=25240043520) (c:=25241763840) (lo:=1101950127) (mid:=1102011658) (hi:=1102083216) (u:=61531) (v:=71558) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239429120=1101985963 :=
  positive_midpoint (a:=25238568960) (b:=25239429120) (c:=25240043520) (lo:=1101950127) (mid:=1101985963) (hi:=1102011658) (u:=35836) (v:=25695) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238937600=1101965476 :=
  positive_midpoint (a:=25238568960) (b:=25238937600) (c:=25239429120) (lo:=1101950127) (mid:=1101965476) (hi:=1101985963) (u:=15349) (v:=20487) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238694958=1101955420 :=
  positive_midpoint (a:=25238568960) (b:=25238694958) (c:=25238937600) (lo:=1101950127) (mid:=1101955420) (hi:=1101965476) (u:=5293) (v:=10056) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238691840=1101955285 :=
  positive_midpoint (a:=25238568960) (b:=25238691840) (c:=25238694958) (lo:=1101950127) (mid:=1101955285) (hi:=1101955420) (u:=5158) (v:=135) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25238814720=1101960383 :=
  positive_midpoint (a:=25238694958) (b:=25238814720) (c:=25238937600) (lo:=1101955420) (mid:=1101960383) (hi:=1101965476) (u:=4963) (v:=5093) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239183360=1101975703 :=
  positive_midpoint (a:=25238937600) (b:=25239183360) (c:=25239429120) (lo:=1101965476) (mid:=1101975703) (hi:=1101985963) (u:=10227) (v:=10260) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239060480=1101970545 :=
  positive_midpoint (a:=25238937600) (b:=25239060480) (c:=25239183360) (lo:=1101965476) (mid:=1101970545) (hi:=1101975703) (u:=5069) (v:=5158) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239306240=1101980811 :=
  positive_midpoint (a:=25239183360) (b:=25239306240) (c:=25239429120) (lo:=1101975703) (mid:=1101980811) (hi:=1101985963) (u:=5108) (v:=5152) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239797760=1102001368 :=
  positive_midpoint (a:=25239429120) (b:=25239797760) (c:=25240043520) (lo:=1101985963) (mid:=1102001368) (hi:=1102011658) (u:=15405) (v:=10290) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239586778=1101992533 :=
  positive_midpoint (a:=25239429120) (b:=25239586778) (c:=25239797760) (lo:=1101985963) (mid:=1101992533) (hi:=1102001368) (u:=6570) (v:=8835) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239552000=1101991089 :=
  positive_midpoint (a:=25239429120) (b:=25239552000) (c:=25239586778) (lo:=1101985963) (mid:=1101991089) (hi:=1101992533) (u:=5126) (v:=1444) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239674880=1101996228 :=
  positive_midpoint (a:=25239586778) (b:=25239674880) (c:=25239797760) (lo:=1101992533) (mid:=1101996228) (hi:=1102001368) (u:=3695) (v:=5140) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239920640=1102006472 :=
  positive_midpoint (a:=25239797760) (b:=25239920640) (c:=25240043520) (lo:=1102001368) (mid:=1102006472) (hi:=1102011658) (u:=5104) (v:=5186) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239841595=1102003165 :=
  positive_midpoint (a:=25239797760) (b:=25239841595) (c:=25239920640) (lo:=1102001368) (mid:=1102003165) (hi:=1102006472) (u:=1797) (v:=3307) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25239969006=1102008481 :=
  positive_midpoint (a:=25239920640) (b:=25239969006) (c:=25240043520) (lo:=1102006472) (mid:=1102008481) (hi:=1102011658) (u:=2009) (v:=3177) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240988337=1102051003 :=
  positive_midpoint (a:=25240043520) (b:=25240988337) (c:=25241763840) (lo:=1102011658) (mid:=1102051003) (hi:=1102083216) (u:=39345) (v:=32213) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240535040=1102032147 :=
  positive_midpoint (a:=25240043520) (b:=25240535040) (c:=25240988337) (lo:=1102011658) (mid:=1102032147) (hi:=1102051003) (u:=20489) (v:=18856) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240289280=1102021828 :=
  positive_midpoint (a:=25240043520) (b:=25240289280) (c:=25240535040) (lo:=1102011658) (mid:=1102021828) (hi:=1102032147) (u:=10170) (v:=10319) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240166400=1102016752 :=
  positive_midpoint (a:=25240043520) (b:=25240166400) (c:=25240289280) (lo:=1102011658) (mid:=1102016752) (hi:=1102021828) (u:=5094) (v:=5076) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240412160=1102026943 :=
  positive_midpoint (a:=25240289280) (b:=25240412160) (c:=25240535040) (lo:=1102021828) (mid:=1102026943) (hi:=1102032147) (u:=5115) (v:=5204) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240780800=1102042439 :=
  positive_midpoint (a:=25240535040) (b:=25240780800) (c:=25240988337) (lo:=1102032147) (mid:=1102042439) (hi:=1102051003) (u:=10292) (v:=8564) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240657920=1102037330 :=
  positive_midpoint (a:=25240535040) (b:=25240657920) (c:=25240780800) (lo:=1102032147) (mid:=1102037330) (hi:=1102042439) (u:=5183) (v:=5109) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25240903680=1102047525 :=
  positive_midpoint (a:=25240780800) (b:=25240903680) (c:=25240988337) (lo:=1102042439) (mid:=1102047525) (hi:=1102051003) (u:=5086) (v:=3478) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241395200=1102067942 :=
  positive_midpoint (a:=25240988337) (b:=25241395200) (c:=25241763840) (lo:=1102051003) (mid:=1102067942) (hi:=1102083216) (u:=16939) (v:=15274) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241149440=1102057688 :=
  positive_midpoint (a:=25240988337) (b:=25241149440) (c:=25241395200) (lo:=1102051003) (mid:=1102057688) (hi:=1102067942) (u:=6685) (v:=10254) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241026560=1102052596 :=
  positive_midpoint (a:=25240988337) (b:=25241026560) (c:=25241149440) (lo:=1102051003) (mid:=1102052596) (hi:=1102057688) (u:=1593) (v:=5092) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241272320=1102062778 :=
  positive_midpoint (a:=25241149440) (b:=25241272320) (c:=25241395200) (lo:=1102057688) (mid:=1102062778) (hi:=1102067942) (u:=5090) (v:=5164) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241518080=1102072952 :=
  positive_midpoint (a:=25241395200) (b:=25241518080) (c:=25241763840) (lo:=1102067942) (mid:=1102072952) (hi:=1102083216) (u:=5010) (v:=10264) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241498033=1102072127 :=
  positive_midpoint (a:=25241395200) (b:=25241498033) (c:=25241518080) (lo:=1102067942) (mid:=1102072127) (hi:=1102072952) (u:=4185) (v:=825) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25241640960=1102078083 :=
  positive_midpoint (a:=25241518080) (b:=25241640960) (c:=25241763840) (lo:=1102072952) (mid:=1102078083) (hi:=1102083216) (u:=5131) (v:=5133) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank396269FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25235383035:ℕ).primeCounting=1101816928 := c387 h0 h1
theorem rank396259FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25236019875:ℕ).primeCounting=1101843554 := c393 h0 h1
theorem rank396247FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25236784127:ℕ).primeCounting=1101875571 := c400 h0 h1
theorem rank396239FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25237293653:ℕ).primeCounting=1101896821 := c405 h0 h1
theorem rank396217FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25238694957:ℕ).primeCounting=1101955420 := c418 h0 h1
theorem rank396203FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25239586777:ℕ).primeCounting=1101992533 := c426 h0 h1
theorem rank396199FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25239841594:ℕ).primeCounting=1102003165 := c429 h0 h1
theorem rank396197FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25239969005:ℕ).primeCounting=1102008481 := c431 h0 h1
theorem rank396181FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25240988336:ℕ).primeCounting=1102051003 := c440 h0 h1
theorem rank396173FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25241498032:ℕ).primeCounting=1102072127 := c445 h0 h1
end ConfirmedCensus25193472000To25696788480
