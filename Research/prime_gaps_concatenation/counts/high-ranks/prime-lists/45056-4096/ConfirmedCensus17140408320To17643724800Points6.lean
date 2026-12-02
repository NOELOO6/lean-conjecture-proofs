module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c416 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179361280=762917475 :=
  positive_midpoint (a:=17176412160) (b:=17179361280) (c:=17182433280) (lo:=762791980) (mid:=762917475) (hi:=763047708) (u:=125495) (v:=130233) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177763840=762849495 :=
  positive_midpoint (a:=17176412160) (b:=17177763840) (c:=17179361280) (lo:=762791980) (mid:=762849495) (hi:=762917475) (u:=57515) (v:=67980) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177149440=762823322 :=
  positive_midpoint (a:=17176412160) (b:=17177149440) (c:=17177763840) (lo:=762791980) (mid:=762823322) (hi:=762849495) (u:=31342) (v:=26173) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17176788662=762808007 :=
  positive_midpoint (a:=17176412160) (b:=17176788662) (c:=17177149440) (lo:=762791980) (mid:=762808007) (hi:=762823322) (u:=16027) (v:=15315) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17176657920=762802366 :=
  positive_midpoint (a:=17176412160) (b:=17176657920) (c:=17176788662) (lo:=762791980) (mid:=762802366) (hi:=762808007) (u:=10386) (v:=5641) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17176535040=762797171 :=
  positive_midpoint (a:=17176412160) (b:=17176535040) (c:=17176657920) (lo:=762791980) (mid:=762797171) (hi:=762802366) (u:=5191) (v:=5195) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17176780800=762807659 :=
  positive_midpoint (a:=17176657920) (b:=17176780800) (c:=17176788662) (lo:=762802366) (mid:=762807659) (hi:=762808007) (u:=5293) (v:=348) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177024699=762818012 :=
  positive_midpoint (a:=17176788662) (b:=17177024699) (c:=17177149440) (lo:=762808007) (mid:=762818012) (hi:=762823322) (u:=10005) (v:=5310) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17176903680=762812872 :=
  positive_midpoint (a:=17176788662) (b:=17176903680) (c:=17177024699) (lo:=762808007) (mid:=762812872) (hi:=762818012) (u:=4865) (v:=5140) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177026560=762818086 :=
  positive_midpoint (a:=17177024699) (b:=17177026560) (c:=17177149440) (lo:=762818012) (mid:=762818086) (hi:=762823322) (u:=74) (v:=5236) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177395200=762833763 :=
  positive_midpoint (a:=17177149440) (b:=17177395200) (c:=17177763840) (lo:=762823322) (mid:=762833763) (hi:=762849495) (u:=10441) (v:=15732) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177272320=762828504 :=
  positive_midpoint (a:=17177149440) (b:=17177272320) (c:=17177395200) (lo:=762823322) (mid:=762828504) (hi:=762833763) (u:=5182) (v:=5259) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177201731=762825509 :=
  positive_midpoint (a:=17177149440) (b:=17177201731) (c:=17177272320) (lo:=762823322) (mid:=762825509) (hi:=762828504) (u:=2187) (v:=2995) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177378767=762833082 :=
  positive_midpoint (a:=17177272320) (b:=17177378767) (c:=17177395200) (lo:=762828504) (mid:=762833082) (hi:=762833763) (u:=4578) (v:=681) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177518080=762839014 :=
  positive_midpoint (a:=17177395200) (b:=17177518080) (c:=17177763840) (lo:=762833763) (mid:=762839014) (hi:=762849495) (u:=5251) (v:=10481) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177496793=762838076 :=
  positive_midpoint (a:=17177395200) (b:=17177496793) (c:=17177518080) (lo:=762833763) (mid:=762838076) (hi:=762839014) (u:=4313) (v:=938) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177640960=762844260 :=
  positive_midpoint (a:=17177518080) (b:=17177640960) (c:=17177763840) (lo:=762839014) (mid:=762844260) (hi:=762849495) (u:=5246) (v:=5235) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178501120=762880903 :=
  positive_midpoint (a:=17177763840) (b:=17178501120) (c:=17179361280) (lo:=762849495) (mid:=762880903) (hi:=762917475) (u:=31408) (v:=36572) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178086946=762863240 :=
  positive_midpoint (a:=17177763840) (b:=17178086946) (c:=17178501120) (lo:=762849495) (mid:=762863240) (hi:=762880903) (u:=13745) (v:=17663) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178009600=762859964 :=
  positive_midpoint (a:=17177763840) (b:=17178009600) (c:=17178086946) (lo:=762849495) (mid:=762859964) (hi:=762863240) (u:=10469) (v:=3276) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17177886720=762854739 :=
  positive_midpoint (a:=17177763840) (b:=17177886720) (c:=17178009600) (lo:=762849495) (mid:=762854739) (hi:=762859964) (u:=5244) (v:=5225) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178027929=762860734 :=
  positive_midpoint (a:=17178009600) (b:=17178027929) (c:=17178086946) (lo:=762859964) (mid:=762860734) (hi:=762863240) (u:=770) (v:=2506) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178255360=762870399 :=
  positive_midpoint (a:=17178086946) (b:=17178255360) (c:=17178501120) (lo:=762863240) (mid:=762870399) (hi:=762880903) (u:=7159) (v:=10504) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178132480=762865173 :=
  positive_midpoint (a:=17178086946) (b:=17178132480) (c:=17178255360) (lo:=762863240) (mid:=762865173) (hi:=762870399) (u:=1933) (v:=5226) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178378240=762875657 :=
  positive_midpoint (a:=17178255360) (b:=17178378240) (c:=17178501120) (lo:=762870399) (mid:=762875657) (hi:=762880903) (u:=5258) (v:=5246) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178869760=762896699 :=
  positive_midpoint (a:=17178501120) (b:=17178869760) (c:=17179361280) (lo:=762880903) (mid:=762896699) (hi:=762917475) (u:=15796) (v:=20776) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178624000=762886185 :=
  positive_midpoint (a:=17178501120) (b:=17178624000) (c:=17178869760) (lo:=762880903) (mid:=762886185) (hi:=762896699) (u:=5282) (v:=10514) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178618118=762885936 :=
  positive_midpoint (a:=17178501120) (b:=17178618118) (c:=17178624000) (lo:=762880903) (mid:=762885936) (hi:=762886185) (u:=5033) (v:=249) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178746880=762891466 :=
  positive_midpoint (a:=17178624000) (b:=17178746880) (c:=17178869760) (lo:=762886185) (mid:=762891466) (hi:=762896699) (u:=5281) (v:=5233) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179115520=762907103 :=
  positive_midpoint (a:=17178869760) (b:=17179115520) (c:=17179361280) (lo:=762896699) (mid:=762907103) (hi:=762917475) (u:=10404) (v:=10372) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17178992640=762901872 :=
  positive_midpoint (a:=17178869760) (b:=17178992640) (c:=17179115520) (lo:=762896699) (mid:=762901872) (hi:=762907103) (u:=5173) (v:=5231) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179238400=762912283 :=
  positive_midpoint (a:=17179115520) (b:=17179238400) (c:=17179361280) (lo:=762907103) (mid:=762912283) (hi:=762917475) (u:=5180) (v:=5192) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181038319=762988735 :=
  positive_midpoint (a:=17179361280) (b:=17181038319) (c:=17182433280) (lo:=762917475) (mid:=762988735) (hi:=763047708) (u:=71260) (v:=58973) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180152801=762951113 :=
  positive_midpoint (a:=17179361280) (b:=17180152801) (c:=17181038319) (lo:=762917475) (mid:=762951113) (hi:=762988735) (u:=33638) (v:=37622) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179729920=762933105 :=
  positive_midpoint (a:=17179361280) (b:=17179729920) (c:=17180152801) (lo:=762917475) (mid:=762933105) (hi:=762951113) (u:=15630) (v:=18008) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179607040=762927873 :=
  positive_midpoint (a:=17179361280) (b:=17179607040) (c:=17179729920) (lo:=762917475) (mid:=762927873) (hi:=762933105) (u:=10398) (v:=5232) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179484160=762922716 :=
  positive_midpoint (a:=17179361280) (b:=17179484160) (c:=17179607040) (lo:=762917475) (mid:=762922716) (hi:=762927873) (u:=5241) (v:=5157) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179680562=762931015 :=
  positive_midpoint (a:=17179607040) (b:=17179680562) (c:=17179729920) (lo:=762927873) (mid:=762931015) (hi:=762933105) (u:=3142) (v:=2090) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179975680=762943523 :=
  positive_midpoint (a:=17179729920) (b:=17179975680) (c:=17180152801) (lo:=762933105) (mid:=762943523) (hi:=762951113) (u:=10418) (v:=7590) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17179852800=762938417 :=
  positive_midpoint (a:=17179729920) (b:=17179852800) (c:=17179975680) (lo:=762933105) (mid:=762938417) (hi:=762943523) (u:=5312) (v:=5106) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180098560=762948832 :=
  positive_midpoint (a:=17179975680) (b:=17180098560) (c:=17180152801) (lo:=762943523) (mid:=762948832) (hi:=762951113) (u:=5309) (v:=2281) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180590080=762969725 :=
  positive_midpoint (a:=17180152801) (b:=17180590080) (c:=17181038319) (lo:=762951113) (mid:=762969725) (hi:=762988735) (u:=18612) (v:=19010) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180344320=762959347 :=
  positive_midpoint (a:=17180152801) (b:=17180344320) (c:=17180590080) (lo:=762951113) (mid:=762959347) (hi:=762969725) (u:=8234) (v:=10378) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180221440=762954056 :=
  positive_midpoint (a:=17180152801) (b:=17180221440) (c:=17180344320) (lo:=762951113) (mid:=762954056) (hi:=762959347) (u:=2943) (v:=5291) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180467200=762964518 :=
  positive_midpoint (a:=17180344320) (b:=17180467200) (c:=17180590080) (lo:=762959347) (mid:=762964518) (hi:=762969725) (u:=5171) (v:=5207) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180835840=762980067 :=
  positive_midpoint (a:=17180590080) (b:=17180835840) (c:=17181038319) (lo:=762969725) (mid:=762980067) (hi:=762988735) (u:=10342) (v:=8668) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180712960=762974872 :=
  positive_midpoint (a:=17180590080) (b:=17180712960) (c:=17180835840) (lo:=762969725) (mid:=762974872) (hi:=762980067) (u:=5147) (v:=5195) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17180958720=762985354 :=
  positive_midpoint (a:=17180835840) (b:=17180958720) (c:=17181038319) (lo:=762980067) (mid:=762985354) (hi:=762988735) (u:=5287) (v:=3381) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181696000=763016534 :=
  positive_midpoint (a:=17181038319) (b:=17181696000) (c:=17182433280) (lo:=762988735) (mid:=763016534) (hi:=763047708) (u:=27799) (v:=31174) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181327360=763000964 :=
  positive_midpoint (a:=17181038319) (b:=17181327360) (c:=17181696000) (lo:=762988735) (mid:=763000964) (hi:=763016534) (u:=12229) (v:=15570) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181204480=762995794 :=
  positive_midpoint (a:=17181038319) (b:=17181204480) (c:=17181327360) (lo:=762988735) (mid:=762995794) (hi:=763000964) (u:=7059) (v:=5170) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181081600=762990589 :=
  positive_midpoint (a:=17181038319) (b:=17181081600) (c:=17181204480) (lo:=762988735) (mid:=762990589) (hi:=762995794) (u:=1854) (v:=5205) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181215434=762996230 :=
  positive_midpoint (a:=17181204480) (b:=17181215434) (c:=17181327360) (lo:=762995794) (mid:=762996230) (hi:=763000964) (u:=436) (v:=4734) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181573120=763011327 :=
  positive_midpoint (a:=17181327360) (b:=17181573120) (c:=17181696000) (lo:=763000964) (mid:=763011327) (hi:=763016534) (u:=10363) (v:=5207) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181450240=763006142 :=
  positive_midpoint (a:=17181327360) (b:=17181450240) (c:=17181573120) (lo:=763000964) (mid:=763006142) (hi:=763011327) (u:=5178) (v:=5185) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181628716=763013725 :=
  positive_midpoint (a:=17181573120) (b:=17181628716) (c:=17181696000) (lo:=763011327) (mid:=763013725) (hi:=763016534) (u:=2398) (v:=2809) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181941760=763026914 :=
  positive_midpoint (a:=17181696000) (b:=17181941760) (c:=17182433280) (lo:=763016534) (mid:=763026914) (hi:=763047708) (u:=10380) (v:=20794) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181805843=763021192 :=
  positive_midpoint (a:=17181696000) (b:=17181805843) (c:=17181941760) (lo:=763016534) (mid:=763021192) (hi:=763026914) (u:=4658) (v:=5722) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181746800=763018669 :=
  positive_midpoint (a:=17181696000) (b:=17181746800) (c:=17181805843) (lo:=763016534) (mid:=763018669) (hi:=763021192) (u:=2135) (v:=2523) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17181818880=763021767 :=
  positive_midpoint (a:=17181805843) (b:=17181818880) (c:=17181941760) (lo:=763021192) (mid:=763021767) (hi:=763026914) (u:=575) (v:=5147) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182187520=763037231 :=
  positive_midpoint (a:=17181941760) (b:=17182187520) (c:=17182433280) (lo:=763026914) (mid:=763037231) (hi:=763047708) (u:=10317) (v:=10477) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182064640=763032078 :=
  positive_midpoint (a:=17181941760) (b:=17182064640) (c:=17182187520) (lo:=763026914) (mid:=763032078) (hi:=763037231) (u:=5164) (v:=5153) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17182310400=763042434 :=
  positive_midpoint (a:=17182187520) (b:=17182310400) (c:=17182433280) (lo:=763037231) (mid:=763042434) (hi:=763047708) (u:=5203) (v:=5274) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank582181FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17176788661:ℕ).primeCounting=762808007 := c388 h0 h1
theorem rank582173FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17177024698:ℕ).primeCounting=762818012 := c390 h0 h1
theorem rank582167FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17177201730:ℕ).primeCounting=762825509 := c393 h0 h1
theorem rank582161FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17177378766:ℕ).primeCounting=762833082 := c395 h0 h1
theorem rank582157FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17177496792:ℕ).primeCounting=762838076 := c397 h0 h1
theorem rank582139FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17178027928:ℕ).primeCounting=762860734 := c403 h0 h1
theorem rank582137FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17178086945:ℕ).primeCounting=762863240 := c404 h0 h1
theorem rank582119FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17178618117:ℕ).primeCounting=762885936 := c409 h0 h1
theorem rank582083FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17179680561:ℕ).primeCounting=762931015 := c419 h0 h1
theorem rank582067FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17180152800:ℕ).primeCounting=762951113 := c424 h0 h1
theorem rank582037FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17181038318:ℕ).primeCounting=762988735 := c432 h0 h1
theorem rank582031FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17181215433:ℕ).primeCounting=762996230 := c435 h0 h1
theorem rank582017FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17181628715:ℕ).primeCounting=763013725 := c439 h0 h1
theorem rank582013FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17181746799:ℕ).primeCounting=763018669 := c441 h0 h1
theorem rank582011FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17181805842:ℕ).primeCounting=763021192 := c442 h0 h1
end ConfirmedCensus17140408320To17643724800
