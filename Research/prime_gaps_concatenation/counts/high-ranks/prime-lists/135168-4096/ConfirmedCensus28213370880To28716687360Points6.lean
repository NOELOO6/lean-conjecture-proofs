module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c416 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258246463=1227721148 :=
  positive_midpoint (a:=28254904320) (b:=28258246463) (c:=28261908480) (lo:=1227582188) (mid:=1227721148) (hi:=1227873173) (u:=138960) (v:=152025) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256624640=1227653610 :=
  positive_midpoint (a:=28254904320) (b:=28256624640) (c:=28258246463) (lo:=1227582188) (mid:=1227653610) (hi:=1227721148) (u:=71422) (v:=67538) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255691403=1227614833 :=
  positive_midpoint (a:=28254904320) (b:=28255691403) (c:=28256624640) (lo:=1227582188) (mid:=1227614833) (hi:=1227653610) (u:=32645) (v:=38777) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255272960=1227597573 :=
  positive_midpoint (a:=28254904320) (b:=28255272960) (c:=28255691403) (lo:=1227582188) (mid:=1227597573) (hi:=1227614833) (u:=15385) (v:=17260) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255150080=1227592490 :=
  positive_midpoint (a:=28254904320) (b:=28255150080) (c:=28255272960) (lo:=1227582188) (mid:=1227592490) (hi:=1227597573) (u:=10302) (v:=5083) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255027200=1227587341 :=
  positive_midpoint (a:=28254904320) (b:=28255027200) (c:=28255150080) (lo:=1227582188) (mid:=1227587341) (hi:=1227592490) (u:=5153) (v:=5149) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255212381=1227595081 :=
  positive_midpoint (a:=28255150080) (b:=28255212381) (c:=28255272960) (lo:=1227592490) (mid:=1227595081) (hi:=1227597573) (u:=2591) (v:=2492) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255518720=1227607694 :=
  positive_midpoint (a:=28255272960) (b:=28255518720) (c:=28255691403) (lo:=1227597573) (mid:=1227607694) (hi:=1227614833) (u:=10121) (v:=7139) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255395840=1227602614 :=
  positive_midpoint (a:=28255272960) (b:=28255395840) (c:=28255518720) (lo:=1227597573) (mid:=1227602614) (hi:=1227607694) (u:=5041) (v:=5080) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255641600=1227612797 :=
  positive_midpoint (a:=28255518720) (b:=28255641600) (c:=28255691403) (lo:=1227607694) (mid:=1227612797) (hi:=1227614833) (u:=5103) (v:=2036) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256133120=1227633155 :=
  positive_midpoint (a:=28255691403) (b:=28256133120) (c:=28256624640) (lo:=1227614833) (mid:=1227633155) (hi:=1227653610) (u:=18322) (v:=20455) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255887360=1227622954 :=
  positive_midpoint (a:=28255691403) (b:=28255887360) (c:=28256133120) (lo:=1227614833) (mid:=1227622954) (hi:=1227633155) (u:=8121) (v:=10201) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28255764480=1227617903 :=
  positive_midpoint (a:=28255691403) (b:=28255764480) (c:=28255887360) (lo:=1227614833) (mid:=1227617903) (hi:=1227622954) (u:=3070) (v:=5051) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256010240=1227628065 :=
  positive_midpoint (a:=28255887360) (b:=28256010240) (c:=28256133120) (lo:=1227622954) (mid:=1227628065) (hi:=1227633155) (u:=5111) (v:=5090) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256378880=1227643326 :=
  positive_midpoint (a:=28256133120) (b:=28256378880) (c:=28256624640) (lo:=1227633155) (mid:=1227643326) (hi:=1227653610) (u:=10171) (v:=10284) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256256000=1227638189 :=
  positive_midpoint (a:=28256133120) (b:=28256256000) (c:=28256378880) (lo:=1227633155) (mid:=1227638189) (hi:=1227643326) (u:=5034) (v:=5137) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256501760=1227648481 :=
  positive_midpoint (a:=28256378880) (b:=28256501760) (c:=28256624640) (lo:=1227643326) (mid:=1227648481) (hi:=1227653610) (u:=5155) (v:=5129) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257361920=1227684172 :=
  positive_midpoint (a:=28256624640) (b:=28257361920) (c:=28258246463) (lo:=1227653610) (mid:=1227684172) (hi:=1227721148) (u:=30562) (v:=36976) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256993280=1227668824 :=
  positive_midpoint (a:=28256624640) (b:=28256993280) (c:=28257361920) (lo:=1227653610) (mid:=1227668824) (hi:=1227684172) (u:=15214) (v:=15348) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256809185=1227661253 :=
  positive_midpoint (a:=28256624640) (b:=28256809185) (c:=28256993280) (lo:=1227653610) (mid:=1227661253) (hi:=1227668824) (u:=7643) (v:=7571) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256747520=1227658716 :=
  positive_midpoint (a:=28256624640) (b:=28256747520) (c:=28256809185) (lo:=1227653610) (mid:=1227658716) (hi:=1227661253) (u:=5106) (v:=2537) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28256870400=1227663744 :=
  positive_midpoint (a:=28256809185) (b:=28256870400) (c:=28256993280) (lo:=1227661253) (mid:=1227663744) (hi:=1227668824) (u:=2491) (v:=5080) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257239040=1227679124 :=
  positive_midpoint (a:=28256993280) (b:=28257239040) (c:=28257361920) (lo:=1227668824) (mid:=1227679124) (hi:=1227684172) (u:=10300) (v:=5048) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257116160=1227673970 :=
  positive_midpoint (a:=28256993280) (b:=28257116160) (c:=28257239040) (lo:=1227668824) (mid:=1227673970) (hi:=1227679124) (u:=5146) (v:=5154) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257288262=1227681165 :=
  positive_midpoint (a:=28257239040) (b:=28257288262) (c:=28257361920) (lo:=1227679124) (mid:=1227681165) (hi:=1227684172) (u:=2041) (v:=3007) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257853440=1227704673 :=
  positive_midpoint (a:=28257361920) (b:=28257853440) (c:=28258246463) (lo:=1227684172) (mid:=1227704673) (hi:=1227721148) (u:=20501) (v:=16475) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257607680=1227694442 :=
  positive_midpoint (a:=28257361920) (b:=28257607680) (c:=28257853440) (lo:=1227684172) (mid:=1227694442) (hi:=1227704673) (u:=10270) (v:=10231) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257484800=1227689259 :=
  positive_midpoint (a:=28257361920) (b:=28257484800) (c:=28257607680) (lo:=1227684172) (mid:=1227689259) (hi:=1227694442) (u:=5087) (v:=5183) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257730560=1227699556 :=
  positive_midpoint (a:=28257607680) (b:=28257730560) (c:=28257853440) (lo:=1227694442) (mid:=1227699556) (hi:=1227704673) (u:=5114) (v:=5117) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258099200=1227714976 :=
  positive_midpoint (a:=28257853440) (b:=28258099200) (c:=28258246463) (lo:=1227704673) (mid:=1227714976) (hi:=1227721148) (u:=10303) (v:=6172) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28257976320=1227709834 :=
  positive_midpoint (a:=28257853440) (b:=28257976320) (c:=28258099200) (lo:=1227704673) (mid:=1227709834) (hi:=1227714976) (u:=5161) (v:=5142) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258222080=1227720126 :=
  positive_midpoint (a:=28258099200) (b:=28258222080) (c:=28258246463) (lo:=1227714976) (mid:=1227720126) (hi:=1227721148) (u:=5150) (v:=1022) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259942400=1227791471 :=
  positive_midpoint (a:=28258246463) (b:=28259942400) (c:=28261908480) (lo:=1227721148) (mid:=1227791471) (hi:=1227873173) (u:=70323) (v:=81702) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259082240=1227755917 :=
  positive_midpoint (a:=28258246463) (b:=28259082240) (c:=28259942400) (lo:=1227721148) (mid:=1227755917) (hi:=1227791471) (u:=34769) (v:=35554) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258713600=1227740454 :=
  positive_midpoint (a:=28258246463) (b:=28258713600) (c:=28259082240) (lo:=1227721148) (mid:=1227740454) (hi:=1227755917) (u:=19306) (v:=15463) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258467840=1227730315 :=
  positive_midpoint (a:=28258246463) (b:=28258467840) (c:=28258713600) (lo:=1227721148) (mid:=1227730315) (hi:=1227740454) (u:=9167) (v:=10139) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258344960=1227725222 :=
  positive_midpoint (a:=28258246463) (b:=28258344960) (c:=28258467840) (lo:=1227721148) (mid:=1227725222) (hi:=1227730315) (u:=4074) (v:=5093) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258590720=1227735331 :=
  positive_midpoint (a:=28258467840) (b:=28258590720) (c:=28258713600) (lo:=1227730315) (mid:=1227735331) (hi:=1227740454) (u:=5016) (v:=5123) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258959360=1227750755 :=
  positive_midpoint (a:=28258713600) (b:=28258959360) (c:=28259082240) (lo:=1227740454) (mid:=1227750755) (hi:=1227755917) (u:=10301) (v:=5162) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28258836480=1227745522 :=
  positive_midpoint (a:=28258713600) (b:=28258836480) (c:=28258959360) (lo:=1227740454) (mid:=1227745522) (hi:=1227750755) (u:=5068) (v:=5233) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259045014=1227754337 :=
  positive_midpoint (a:=28258959360) (b:=28259045014) (c:=28259082240) (lo:=1227750755) (mid:=1227754337) (hi:=1227755917) (u:=3582) (v:=1580) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259450880=1227771135 :=
  positive_midpoint (a:=28259082240) (b:=28259450880) (c:=28259942400) (lo:=1227755917) (mid:=1227771135) (hi:=1227791471) (u:=15218) (v:=20336) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259205120=1227760939 :=
  positive_midpoint (a:=28259082240) (b:=28259205120) (c:=28259450880) (lo:=1227755917) (mid:=1227760939) (hi:=1227771135) (u:=5022) (v:=10196) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259204730=1227760924 :=
  positive_midpoint (a:=28259082240) (b:=28259204730) (c:=28259205120) (lo:=1227755917) (mid:=1227760924) (hi:=1227760939) (u:=5007) (v:=15) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259328000=1227766036 :=
  positive_midpoint (a:=28259205120) (b:=28259328000) (c:=28259450880) (lo:=1227760939) (mid:=1227766036) (hi:=1227771135) (u:=5097) (v:=5099) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259696640=1227781315 :=
  positive_midpoint (a:=28259450880) (b:=28259696640) (c:=28259942400) (lo:=1227771135) (mid:=1227781315) (hi:=1227791471) (u:=10180) (v:=10156) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259573760=1227776214 :=
  positive_midpoint (a:=28259450880) (b:=28259573760) (c:=28259696640) (lo:=1227771135) (mid:=1227776214) (hi:=1227781315) (u:=5079) (v:=5101) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28259819520=1227786388 :=
  positive_midpoint (a:=28259696640) (b:=28259819520) (c:=28259942400) (lo:=1227781315) (mid:=1227786388) (hi:=1227791471) (u:=5073) (v:=5083) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260925440=1227832365 :=
  positive_midpoint (a:=28259942400) (b:=28260925440) (c:=28261908480) (lo:=1227791471) (mid:=1227832365) (hi:=1227873173) (u:=40894) (v:=40808) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260433920=1227811947 :=
  positive_midpoint (a:=28259942400) (b:=28260433920) (c:=28260925440) (lo:=1227791471) (mid:=1227811947) (hi:=1227832365) (u:=20476) (v:=20418) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260188160=1227801691 :=
  positive_midpoint (a:=28259942400) (b:=28260188160) (c:=28260433920) (lo:=1227791471) (mid:=1227801691) (hi:=1227811947) (u:=10220) (v:=10256) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260065280=1227796595 :=
  positive_midpoint (a:=28259942400) (b:=28260065280) (c:=28260188160) (lo:=1227791471) (mid:=1227796595) (hi:=1227801691) (u:=5124) (v:=5096) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260311040=1227806869 :=
  positive_midpoint (a:=28260188160) (b:=28260311040) (c:=28260433920) (lo:=1227801691) (mid:=1227806869) (hi:=1227811947) (u:=5178) (v:=5078) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260679680=1227822187 :=
  positive_midpoint (a:=28260433920) (b:=28260679680) (c:=28260925440) (lo:=1227811947) (mid:=1227822187) (hi:=1227832365) (u:=10240) (v:=10178) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260556800=1227817054 :=
  positive_midpoint (a:=28260433920) (b:=28260556800) (c:=28260679680) (lo:=1227811947) (mid:=1227817054) (hi:=1227822187) (u:=5107) (v:=5133) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28260802560=1227827303 :=
  positive_midpoint (a:=28260679680) (b:=28260802560) (c:=28260925440) (lo:=1227822187) (mid:=1227827303) (hi:=1227832365) (u:=5116) (v:=5062) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261416960=1227852616 :=
  positive_midpoint (a:=28260925440) (b:=28261416960) (c:=28261908480) (lo:=1227832365) (mid:=1227852616) (hi:=1227873173) (u:=20251) (v:=20557) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261171200=1227842438 :=
  positive_midpoint (a:=28260925440) (b:=28261171200) (c:=28261416960) (lo:=1227832365) (mid:=1227842438) (hi:=1227852616) (u:=10073) (v:=10178) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261048320=1227837367 :=
  positive_midpoint (a:=28260925440) (b:=28261048320) (c:=28261171200) (lo:=1227832365) (mid:=1227837367) (hi:=1227842438) (u:=5002) (v:=5071) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261294080=1227847503 :=
  positive_midpoint (a:=28261171200) (b:=28261294080) (c:=28261416960) (lo:=1227842438) (mid:=1227847503) (hi:=1227852616) (u:=5065) (v:=5113) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261662720=1227862905 :=
  positive_midpoint (a:=28261416960) (b:=28261662720) (c:=28261908480) (lo:=1227852616) (mid:=1227862905) (hi:=1227873173) (u:=10289) (v:=10268) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261539840=1227857773 :=
  positive_midpoint (a:=28261416960) (b:=28261539840) (c:=28261662720) (lo:=1227852616) (mid:=1227857773) (hi:=1227862905) (u:=5157) (v:=5132) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28261785600=1227868027 :=
  positive_midpoint (a:=28261662720) (b:=28261785600) (c:=28261908480) (lo:=1227862905) (mid:=1227868027) (hi:=1227873173) (u:=5122) (v:=5146) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank353917FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28255212380:ℕ).primeCounting=1227595081 := c387 h0 h1
theorem rank353911FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28255691402:ℕ).primeCounting=1227614833 := c392 h0 h1
theorem rank353897FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28256809184:ℕ).primeCounting=1227661253 := c402 h0 h1
theorem rank353891FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28257288261:ℕ).primeCounting=1227681165 := c407 h0 h1
theorem rank353879FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28258246462:ℕ).primeCounting=1227721148 := c416 h0 h1
theorem rank353869FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28259045013:ℕ).primeCounting=1227754337 := c423 h0 h1
theorem rank353867FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28259204729:ℕ).primeCounting=1227760924 := c425 h0 h1
end ConfirmedCensus28213370880To28716687360
