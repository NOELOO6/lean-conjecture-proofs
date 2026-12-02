module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c416 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683247069=784283983 :=
  positive_midpoint (a:=17680588800) (b:=17683247069) (c:=17686118400) (lo:=784171110) (mid:=784283983) (hi:=784405812) (u:=112873) (v:=121829) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681817600=784223417 :=
  positive_midpoint (a:=17680588800) (b:=17681817600) (c:=17683247069) (lo:=784171110) (mid:=784223417) (hi:=784283983) (u:=52307) (v:=60566) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681246033=784199155 :=
  positive_midpoint (a:=17680588800) (b:=17681246033) (c:=17681817600) (lo:=784171110) (mid:=784199155) (hi:=784223417) (u:=28045) (v:=24262) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17680870889=784183070 :=
  positive_midpoint (a:=17680588800) (b:=17680870889) (c:=17681246033) (lo:=784171110) (mid:=784183070) (hi:=784199155) (u:=11960) (v:=16085) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17680711680=784176371 :=
  positive_midpoint (a:=17680588800) (b:=17680711680) (c:=17680870889) (lo:=784171110) (mid:=784176371) (hi:=784183070) (u:=5261) (v:=6699) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17680683324=784175144 :=
  positive_midpoint (a:=17680588800) (b:=17680683324) (c:=17680711680) (lo:=784171110) (mid:=784175144) (hi:=784176371) (u:=4034) (v:=1227) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17680834560=784181513 :=
  positive_midpoint (a:=17680711680) (b:=17680834560) (c:=17680870889) (lo:=784176371) (mid:=784181513) (hi:=784183070) (u:=5142) (v:=1557) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681080320=784192078 :=
  positive_midpoint (a:=17680870889) (b:=17681080320) (c:=17681246033) (lo:=784183070) (mid:=784192078) (hi:=784199155) (u:=9008) (v:=7077) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17680957440=784186809 :=
  positive_midpoint (a:=17680870889) (b:=17680957440) (c:=17681080320) (lo:=784183070) (mid:=784186809) (hi:=784192078) (u:=3739) (v:=5269) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681203200=784197350 :=
  positive_midpoint (a:=17681080320) (b:=17681203200) (c:=17681246033) (lo:=784192078) (mid:=784197350) (hi:=784199155) (u:=5272) (v:=1805) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681571840=784212928 :=
  positive_midpoint (a:=17681246033) (b:=17681571840) (c:=17681817600) (lo:=784199155) (mid:=784212928) (hi:=784223417) (u:=13773) (v:=10489) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681371085=784204422 :=
  positive_midpoint (a:=17681246033) (b:=17681371085) (c:=17681571840) (lo:=784199155) (mid:=784204422) (hi:=784212928) (u:=5267) (v:=8506) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681326080=784202530 :=
  positive_midpoint (a:=17681246033) (b:=17681326080) (c:=17681371085) (lo:=784199155) (mid:=784202530) (hi:=784204422) (u:=3375) (v:=1892) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681448960=784207724 :=
  positive_midpoint (a:=17681371085) (b:=17681448960) (c:=17681571840) (lo:=784204422) (mid:=784207724) (hi:=784212928) (u:=3302) (v:=5204) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681694720=784218207 :=
  positive_midpoint (a:=17681571840) (b:=17681694720) (c:=17681817600) (lo:=784212928) (mid:=784218207) (hi:=784223417) (u:=5279) (v:=5210) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681621193=784215071 :=
  positive_midpoint (a:=17681571840) (b:=17681621193) (c:=17681694720) (lo:=784212928) (mid:=784215071) (hi:=784218207) (u:=2143) (v:=3136) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681808779=784223031 :=
  positive_midpoint (a:=17681694720) (b:=17681808779) (c:=17681817600) (lo:=784218207) (mid:=784223031) (hi:=784223417) (u:=4824) (v:=386) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682677760=784259869 :=
  positive_midpoint (a:=17681817600) (b:=17682677760) (c:=17683247069) (lo:=784223417) (mid:=784259869) (hi:=784283983) (u:=36452) (v:=24114) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682186240=784239015 :=
  positive_midpoint (a:=17681817600) (b:=17682186240) (c:=17682677760) (lo:=784223417) (mid:=784239015) (hi:=784259869) (u:=15598) (v:=20854) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681940480=784228597 :=
  positive_midpoint (a:=17681817600) (b:=17681940480) (c:=17682186240) (lo:=784223417) (mid:=784228597) (hi:=784239015) (u:=5180) (v:=10418) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17681933838=784228342 :=
  positive_midpoint (a:=17681817600) (b:=17681933838) (c:=17681940480) (lo:=784223417) (mid:=784228342) (hi:=784228597) (u:=4925) (v:=255) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682063360=784233744 :=
  positive_midpoint (a:=17681940480) (b:=17682063360) (c:=17682186240) (lo:=784228597) (mid:=784233744) (hi:=784239015) (u:=5147) (v:=5271) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682432000=784249467 :=
  positive_midpoint (a:=17682186240) (b:=17682432000) (c:=17682677760) (lo:=784239015) (mid:=784249467) (hi:=784259869) (u:=10452) (v:=10402) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682309120=784244244 :=
  positive_midpoint (a:=17682186240) (b:=17682309120) (c:=17682432000) (lo:=784239015) (mid:=784244244) (hi:=784249467) (u:=5229) (v:=5223) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682554880=784254634 :=
  positive_midpoint (a:=17682432000) (b:=17682554880) (c:=17682677760) (lo:=784249467) (mid:=784254634) (hi:=784259869) (u:=5167) (v:=5235) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682934377=784270657 :=
  positive_midpoint (a:=17682677760) (b:=17682934377) (c:=17683247069) (lo:=784259869) (mid:=784270657) (hi:=784283983) (u:=10788) (v:=13326) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682871840=784268056 :=
  positive_midpoint (a:=17682677760) (b:=17682871840) (c:=17682934377) (lo:=784259869) (mid:=784268056) (hi:=784270657) (u:=8187) (v:=2601) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682800640=784265118 :=
  positive_midpoint (a:=17682677760) (b:=17682800640) (c:=17682871840) (lo:=784259869) (mid:=784265118) (hi:=784268056) (u:=5249) (v:=2938) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17682923520=784270230 :=
  positive_midpoint (a:=17682871840) (b:=17682923520) (c:=17682934377) (lo:=784268056) (mid:=784270230) (hi:=784270657) (u:=2174) (v:=427) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683121991=784278674 :=
  positive_midpoint (a:=17682934377) (b:=17683121991) (c:=17683247069) (lo:=784270657) (mid:=784278674) (hi:=784283983) (u:=8017) (v:=5309) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683046400=784275422 :=
  positive_midpoint (a:=17682934377) (b:=17683046400) (c:=17683121991) (lo:=784270657) (mid:=784275422) (hi:=784278674) (u:=4765) (v:=3252) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683169280=784280680 :=
  positive_midpoint (a:=17683121991) (b:=17683169280) (c:=17683247069) (lo:=784278674) (mid:=784280680) (hi:=784283983) (u:=2006) (v:=3303) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684643840=784343161 :=
  positive_midpoint (a:=17683247069) (b:=17684643840) (c:=17686118400) (lo:=784283983) (mid:=784343161) (hi:=784405812) (u:=59178) (v:=62651) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683997574=784315737 :=
  positive_midpoint (a:=17683247069) (b:=17683997574) (c:=17684643840) (lo:=784283983) (mid:=784315737) (hi:=784343161) (u:=31754) (v:=27424) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683660800=784301404 :=
  positive_midpoint (a:=17683247069) (b:=17683660800) (c:=17683997574) (lo:=784283983) (mid:=784301404) (hi:=784315737) (u:=17421) (v:=14333) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683415040=784290986 :=
  positive_midpoint (a:=17683247069) (b:=17683415040) (c:=17683660800) (lo:=784283983) (mid:=784290986) (hi:=784301404) (u:=7003) (v:=10418) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683292160=784285862 :=
  positive_midpoint (a:=17683247069) (b:=17683292160) (c:=17683415040) (lo:=784283983) (mid:=784285862) (hi:=784290986) (u:=1879) (v:=5124) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683537920=784296253 :=
  positive_midpoint (a:=17683415040) (b:=17683537920) (c:=17683660800) (lo:=784290986) (mid:=784296253) (hi:=784301404) (u:=5267) (v:=5151) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683809942=784307733 :=
  positive_midpoint (a:=17683660800) (b:=17683809942) (c:=17683997574) (lo:=784301404) (mid:=784307733) (hi:=784315737) (u:=6329) (v:=8004) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683783680=784306636 :=
  positive_midpoint (a:=17683660800) (b:=17683783680) (c:=17683809942) (lo:=784301404) (mid:=784306636) (hi:=784307733) (u:=5232) (v:=1097) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17683906560=784311893 :=
  positive_midpoint (a:=17683809942) (b:=17683906560) (c:=17683997574) (lo:=784307733) (mid:=784311893) (hi:=784315737) (u:=4160) (v:=3844) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684398080=784332751 :=
  positive_midpoint (a:=17683997574) (b:=17684398080) (c:=17684643840) (lo:=784315737) (mid:=784332751) (hi:=784343161) (u:=17014) (v:=10410) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684152320=784322184 :=
  positive_midpoint (a:=17683997574) (b:=17684152320) (c:=17684398080) (lo:=784315737) (mid:=784322184) (hi:=784332751) (u:=6447) (v:=10567) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684029440=784317052 :=
  positive_midpoint (a:=17683997574) (b:=17684029440) (c:=17684152320) (lo:=784315737) (mid:=784317052) (hi:=784322184) (u:=1315) (v:=5132) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684275200=784327442 :=
  positive_midpoint (a:=17684152320) (b:=17684275200) (c:=17684398080) (lo:=784322184) (mid:=784327442) (hi:=784332751) (u:=5258) (v:=5309) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684520960=784337987 :=
  positive_midpoint (a:=17684398080) (b:=17684520960) (c:=17684643840) (lo:=784332751) (mid:=784337987) (hi:=784343161) (u:=5236) (v:=5174) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684435398=784334357 :=
  positive_midpoint (a:=17684398080) (b:=17684435398) (c:=17684520960) (lo:=784332751) (mid:=784334357) (hi:=784337987) (u:=1606) (v:=3630) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684623044=784342270 :=
  positive_midpoint (a:=17684520960) (b:=17684623044) (c:=17684643840) (lo:=784337987) (mid:=784342270) (hi:=784343161) (u:=4283) (v:=891) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685381120=784374577 :=
  positive_midpoint (a:=17684643840) (b:=17685381120) (c:=17686118400) (lo:=784343161) (mid:=784374577) (hi:=784405812) (u:=31416) (v:=31235) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685012480=784358960 :=
  positive_midpoint (a:=17684643840) (b:=17685012480) (c:=17685381120) (lo:=784343161) (mid:=784358960) (hi:=784374577) (u:=15799) (v:=15617) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684889600=784353643 :=
  positive_midpoint (a:=17684643840) (b:=17684889600) (c:=17685012480) (lo:=784343161) (mid:=784353643) (hi:=784358960) (u:=10482) (v:=5317) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684766720=784348431 :=
  positive_midpoint (a:=17684643840) (b:=17684766720) (c:=17684889600) (lo:=784343161) (mid:=784348431) (hi:=784353643) (u:=5270) (v:=5212) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17684998347=784358331 :=
  positive_midpoint (a:=17684889600) (b:=17684998347) (c:=17685012480) (lo:=784353643) (mid:=784358331) (hi:=784358960) (u:=4688) (v:=629) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685258240=784369343 :=
  positive_midpoint (a:=17685012480) (b:=17685258240) (c:=17685381120) (lo:=784358960) (mid:=784369343) (hi:=784374577) (u:=10383) (v:=5234) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685135360=784364077 :=
  positive_midpoint (a:=17685012480) (b:=17685135360) (c:=17685258240) (lo:=784358960) (mid:=784364077) (hi:=784369343) (u:=5117) (v:=5266) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685311112=784371616 :=
  positive_midpoint (a:=17685258240) (b:=17685311112) (c:=17685381120) (lo:=784369343) (mid:=784371616) (hi:=784374577) (u:=2273) (v:=2961) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685749001=784390138 :=
  positive_midpoint (a:=17685381120) (b:=17685749001) (c:=17686118400) (lo:=784374577) (mid:=784390138) (hi:=784405812) (u:=15561) (v:=15674) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685626880=784384976 :=
  positive_midpoint (a:=17685381120) (b:=17685626880) (c:=17685749001) (lo:=784374577) (mid:=784384976) (hi:=784390138) (u:=10399) (v:=5162) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685504000=784379749 :=
  positive_midpoint (a:=17685381120) (b:=17685504000) (c:=17685626880) (lo:=784374577) (mid:=784379749) (hi:=784384976) (u:=5172) (v:=5227) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685686444=784387466 :=
  positive_midpoint (a:=17685626880) (b:=17685686444) (c:=17685749001) (lo:=784384976) (mid:=784387466) (hi:=784390138) (u:=2490) (v:=2672) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685872640=784395441 :=
  positive_midpoint (a:=17685749001) (b:=17685872640) (c:=17686118400) (lo:=784390138) (mid:=784395441) (hi:=784405812) (u:=5303) (v:=10371) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685749760=784390170 :=
  positive_midpoint (a:=17685749001) (b:=17685749760) (c:=17685872640) (lo:=784390138) (mid:=784390170) (hi:=784395441) (u:=32) (v:=5271) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17685995520=784400518 :=
  positive_midpoint (a:=17685872640) (b:=17685995520) (c:=17686118400) (lo:=784395441) (mid:=784400518) (hi:=784405812) (u:=5077) (v:=5294) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank565589FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17680683323:ℕ).primeCounting=784175144 := c385 h0 h1
theorem rank565583FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17680870888:ℕ).primeCounting=784183070 := c388 h0 h1
theorem rank565571FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17681246032:ℕ).primeCounting=784199155 := c392 h0 h1
theorem rank565567FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17681371084:ℕ).primeCounting=784204422 := c394 h0 h1
theorem rank565559FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17681621192:ℕ).primeCounting=784215071 := c397 h0 h1
theorem rank565553FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17681808778:ℕ).primeCounting=784223031 := c399 h0 h1
theorem rank565549FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17681933837:ℕ).primeCounting=784228342 := c401 h0 h1
theorem rank565519FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17682871839:ℕ).primeCounting=784268056 := c410 h0 h1
theorem rank565517FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17682934376:ℕ).primeCounting=784270657 := c412 h0 h1
theorem rank565511FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17683121990:ℕ).primeCounting=784278674 := c414 h0 h1
theorem rank565507FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17683247068:ℕ).primeCounting=784283983 := c416 h0 h1
theorem rank565489FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17683809941:ℕ).primeCounting=784307733 := c422 h0 h1
theorem rank565483FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17683997573:ℕ).primeCounting=784315737 := c424 h0 h1
theorem rank565469FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17684435397:ℕ).primeCounting=784334357 := c429 h0 h1
theorem rank565463FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17684623043:ℕ).primeCounting=784342270 := c431 h0 h1
theorem rank565451FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17684998346:ℕ).primeCounting=784358331 := c435 h0 h1
theorem rank565441FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17685311111:ℕ).primeCounting=784371616 := c439 h0 h1
theorem rank565429FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17685686443:ℕ).primeCounting=784387466 := c443 h0 h1
theorem rank565427FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17685749000:ℕ).primeCounting=784390138 := c444 h0 h1
end ConfirmedCensus17643724800To18147041280
