module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c416 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200611840=890662746 :=
  positive_midpoint (a:=20197416960) (b:=20200611840) (c:=20204175360) (lo:=890527998) (mid:=890662746) (hi:=890813244) (u:=134748) (v:=150498) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199137280=890600760 :=
  positive_midpoint (a:=20197416960) (b:=20199137280) (c:=20200611840) (lo:=890527998) (mid:=890600760) (hi:=890662746) (u:=72762) (v:=61986) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198277120=890564514 :=
  positive_midpoint (a:=20197416960) (b:=20198277120) (c:=20199137280) (lo:=890527998) (mid:=890564514) (hi:=890600760) (u:=36516) (v:=36246) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197785600=890543633 :=
  positive_midpoint (a:=20197416960) (b:=20197785600) (c:=20198277120) (lo:=890527998) (mid:=890543633) (hi:=890564514) (u:=15635) (v:=20881) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197572656=890534547 :=
  positive_midpoint (a:=20197416960) (b:=20197572656) (c:=20197785600) (lo:=890527998) (mid:=890534547) (hi:=890543633) (u:=6549) (v:=9086) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197539840=890533179 :=
  positive_midpoint (a:=20197416960) (b:=20197539840) (c:=20197572656) (lo:=890527998) (mid:=890533179) (hi:=890534547) (u:=5181) (v:=1368) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197662720=890538400 :=
  positive_midpoint (a:=20197572656) (b:=20197662720) (c:=20197785600) (lo:=890534547) (mid:=890538400) (hi:=890543633) (u:=3853) (v:=5233) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198031360=890554002 :=
  positive_midpoint (a:=20197785600) (b:=20198031360) (c:=20198277120) (lo:=890543633) (mid:=890554002) (hi:=890564514) (u:=10369) (v:=10512) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20197908480=890548839 :=
  positive_midpoint (a:=20197785600) (b:=20197908480) (c:=20198031360) (lo:=890543633) (mid:=890548839) (hi:=890554002) (u:=5206) (v:=5163) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198154240=890559293 :=
  positive_midpoint (a:=20198031360) (b:=20198154240) (c:=20198277120) (lo:=890554002) (mid:=890559293) (hi:=890564514) (u:=5291) (v:=5221) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198768640=890585240 :=
  positive_midpoint (a:=20198277120) (b:=20198768640) (c:=20199137280) (lo:=890564514) (mid:=890585240) (hi:=890600760) (u:=20726) (v:=15520) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198522880=890574891 :=
  positive_midpoint (a:=20198277120) (b:=20198522880) (c:=20198768640) (lo:=890564514) (mid:=890574891) (hi:=890585240) (u:=10377) (v:=10349) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198400000=890569718 :=
  positive_midpoint (a:=20198277120) (b:=20198400000) (c:=20198522880) (lo:=890564514) (mid:=890569718) (hi:=890574891) (u:=5204) (v:=5173) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198645760=890580046 :=
  positive_midpoint (a:=20198522880) (b:=20198645760) (c:=20198768640) (lo:=890574891) (mid:=890580046) (hi:=890585240) (u:=5155) (v:=5194) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199014400=890595575 :=
  positive_midpoint (a:=20198768640) (b:=20199014400) (c:=20199137280) (lo:=890585240) (mid:=890595575) (hi:=890600760) (u:=10335) (v:=5185) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20198891520=890590426 :=
  positive_midpoint (a:=20198768640) (b:=20198891520) (c:=20199014400) (lo:=890585240) (mid:=890590426) (hi:=890595575) (u:=5186) (v:=5149) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199122955=890600142 :=
  positive_midpoint (a:=20199014400) (b:=20199122955) (c:=20199137280) (lo:=890595575) (mid:=890600142) (hi:=890600760) (u:=4567) (v:=618) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199997440=890636810 :=
  positive_midpoint (a:=20199137280) (b:=20199997440) (c:=20200611840) (lo:=890600760) (mid:=890636810) (hi:=890662746) (u:=36050) (v:=25936) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199505920=890616218 :=
  positive_midpoint (a:=20199137280) (b:=20199505920) (c:=20199997440) (lo:=890600760) (mid:=890616218) (hi:=890636810) (u:=15458) (v:=20592) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199286158=890606979 :=
  positive_midpoint (a:=20199137280) (b:=20199286158) (c:=20199505920) (lo:=890600760) (mid:=890606979) (hi:=890616218) (u:=6219) (v:=9239) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199260160=890605886 :=
  positive_midpoint (a:=20199137280) (b:=20199260160) (c:=20199286158) (lo:=890600760) (mid:=890605886) (hi:=890606979) (u:=5126) (v:=1093) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199383040=890611093 :=
  positive_midpoint (a:=20199286158) (b:=20199383040) (c:=20199505920) (lo:=890606979) (mid:=890611093) (hi:=890616218) (u:=4114) (v:=5125) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199751680=890626488 :=
  positive_midpoint (a:=20199505920) (b:=20199751680) (c:=20199997440) (lo:=890616218) (mid:=890626488) (hi:=890636810) (u:=10270) (v:=10322) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199628800=890621294 :=
  positive_midpoint (a:=20199505920) (b:=20199628800) (c:=20199751680) (lo:=890616218) (mid:=890621294) (hi:=890626488) (u:=5076) (v:=5194) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20199874560=890631706 :=
  positive_midpoint (a:=20199751680) (b:=20199874560) (c:=20199997440) (lo:=890626488) (mid:=890631706) (hi:=890636810) (u:=5218) (v:=5104) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200347042=890651527 :=
  positive_midpoint (a:=20199997440) (b:=20200347042) (c:=20200611840) (lo:=890636810) (mid:=890651527) (hi:=890662746) (u:=14717) (v:=11219) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200243200=890647180 :=
  positive_midpoint (a:=20199997440) (b:=20200243200) (c:=20200347042) (lo:=890636810) (mid:=890647180) (hi:=890651527) (u:=10370) (v:=4347) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200120320=890642053 :=
  positive_midpoint (a:=20199997440) (b:=20200120320) (c:=20200243200) (lo:=890636810) (mid:=890642053) (hi:=890647180) (u:=5243) (v:=5127) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200265432=890648116 :=
  positive_midpoint (a:=20200243200) (b:=20200265432) (c:=20200347042) (lo:=890647180) (mid:=890648116) (hi:=890651527) (u:=936) (v:=3411) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200488960=890657581 :=
  positive_midpoint (a:=20200347042) (b:=20200488960) (c:=20200611840) (lo:=890651527) (mid:=890657581) (hi:=890662746) (u:=6054) (v:=5165) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200366080=890652343 :=
  positive_midpoint (a:=20200347042) (b:=20200366080) (c:=20200488960) (lo:=890651527) (mid:=890652343) (hi:=890657581) (u:=816) (v:=5238) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200510265=890658474 :=
  positive_midpoint (a:=20200488960) (b:=20200510265) (c:=20200611840) (lo:=890657581) (mid:=890658474) (hi:=890662746) (u:=893) (v:=4272) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202455040=890740748 :=
  positive_midpoint (a:=20200611840) (b:=20202455040) (c:=20204175360) (lo:=890662746) (mid:=890740748) (hi:=890813244) (u:=78002) (v:=72496) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201472000=890699224 :=
  positive_midpoint (a:=20200611840) (b:=20201472000) (c:=20202455040) (lo:=890662746) (mid:=890699224) (hi:=890740748) (u:=36478) (v:=41524) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201103360=890683497 :=
  positive_midpoint (a:=20200611840) (b:=20201103360) (c:=20201472000) (lo:=890662746) (mid:=890683497) (hi:=890699224) (u:=20751) (v:=15727) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200857600=890673118 :=
  positive_midpoint (a:=20200611840) (b:=20200857600) (c:=20201103360) (lo:=890662746) (mid:=890673118) (hi:=890683497) (u:=10372) (v:=10379) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200734720=890667891 :=
  positive_midpoint (a:=20200611840) (b:=20200734720) (c:=20200857600) (lo:=890662746) (mid:=890667891) (hi:=890673118) (u:=5145) (v:=5227) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20200980480=890678336 :=
  positive_midpoint (a:=20200857600) (b:=20200980480) (c:=20201103360) (lo:=890673118) (mid:=890678336) (hi:=890683497) (u:=5218) (v:=5161) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201326420=890692998 :=
  positive_midpoint (a:=20201103360) (b:=20201326420) (c:=20201472000) (lo:=890683497) (mid:=890692998) (hi:=890699224) (u:=9501) (v:=6226) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201226240=890688725 :=
  positive_midpoint (a:=20201103360) (b:=20201226240) (c:=20201326420) (lo:=890683497) (mid:=890688725) (hi:=890692998) (u:=5228) (v:=4273) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201349120=890693944 :=
  positive_midpoint (a:=20201326420) (b:=20201349120) (c:=20201472000) (lo:=890692998) (mid:=890693944) (hi:=890699224) (u:=946) (v:=5280) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201963520=890719970 :=
  positive_midpoint (a:=20201472000) (b:=20201963520) (c:=20202455040) (lo:=890699224) (mid:=890719970) (hi:=890740748) (u:=20746) (v:=20778) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201717760=890709662 :=
  positive_midpoint (a:=20201472000) (b:=20201717760) (c:=20201963520) (lo:=890699224) (mid:=890709662) (hi:=890719970) (u:=10438) (v:=10308) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201594880=890704434 :=
  positive_midpoint (a:=20201472000) (b:=20201594880) (c:=20201717760) (lo:=890699224) (mid:=890704434) (hi:=890709662) (u:=5210) (v:=5228) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20201840640=890714858 :=
  positive_midpoint (a:=20201717760) (b:=20201840640) (c:=20201963520) (lo:=890709662) (mid:=890714858) (hi:=890719970) (u:=5196) (v:=5112) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202209280=890730316 :=
  positive_midpoint (a:=20201963520) (b:=20202209280) (c:=20202455040) (lo:=890719970) (mid:=890730316) (hi:=890740748) (u:=10346) (v:=10432) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202086400=890725158 :=
  positive_midpoint (a:=20201963520) (b:=20202086400) (c:=20202209280) (lo:=890719970) (mid:=890725158) (hi:=890730316) (u:=5188) (v:=5158) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202332160=890735515 :=
  positive_midpoint (a:=20202209280) (b:=20202332160) (c:=20202455040) (lo:=890730316) (mid:=890735515) (hi:=890740748) (u:=5199) (v:=5233) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203315200=890776890 :=
  positive_midpoint (a:=20202455040) (b:=20203315200) (c:=20204175360) (lo:=890740748) (mid:=890776890) (hi:=890813244) (u:=36142) (v:=36354) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202823680=890756162 :=
  positive_midpoint (a:=20202455040) (b:=20202823680) (c:=20203315200) (lo:=890740748) (mid:=890756162) (hi:=890776890) (u:=15414) (v:=20728) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202577920=890745870 :=
  positive_midpoint (a:=20202455040) (b:=20202577920) (c:=20202823680) (lo:=890740748) (mid:=890745870) (hi:=890756162) (u:=5122) (v:=10292) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202550775=890744766 :=
  positive_midpoint (a:=20202455040) (b:=20202550775) (c:=20202577920) (lo:=890740748) (mid:=890744766) (hi:=890745870) (u:=4018) (v:=1104) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202700800=890751028 :=
  positive_midpoint (a:=20202577920) (b:=20202700800) (c:=20202823680) (lo:=890745870) (mid:=890751028) (hi:=890756162) (u:=5158) (v:=5134) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203069440=890766579 :=
  positive_midpoint (a:=20202823680) (b:=20203069440) (c:=20203315200) (lo:=890756162) (mid:=890766579) (hi:=890776890) (u:=10417) (v:=10311) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20202946560=890761409 :=
  positive_midpoint (a:=20202823680) (b:=20202946560) (c:=20203069440) (lo:=890756162) (mid:=890761409) (hi:=890766579) (u:=5247) (v:=5170) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203192320=890771717 :=
  positive_midpoint (a:=20203069440) (b:=20203192320) (c:=20203315200) (lo:=890766579) (mid:=890771717) (hi:=890776890) (u:=5138) (v:=5173) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203693640=890792937 :=
  positive_midpoint (a:=20203315200) (b:=20203693640) (c:=20204175360) (lo:=890776890) (mid:=890792937) (hi:=890813244) (u:=16047) (v:=20307) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203560960=890787318 :=
  positive_midpoint (a:=20203315200) (b:=20203560960) (c:=20203693640) (lo:=890776890) (mid:=890787318) (hi:=890792937) (u:=10428) (v:=5619) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203438080=890782159 :=
  positive_midpoint (a:=20203315200) (b:=20203438080) (c:=20203560960) (lo:=890776890) (mid:=890782159) (hi:=890787318) (u:=5269) (v:=5159) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203683840=890792548 :=
  positive_midpoint (a:=20203560960) (b:=20203683840) (c:=20203693640) (lo:=890787318) (mid:=890792548) (hi:=890792937) (u:=5230) (v:=389) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203929600=890802886 :=
  positive_midpoint (a:=20203693640) (b:=20203929600) (c:=20204175360) (lo:=890792937) (mid:=890802886) (hi:=890813244) (u:=9949) (v:=10358) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20203806720=890797756 :=
  positive_midpoint (a:=20203693640) (b:=20203806720) (c:=20203929600) (lo:=890792937) (mid:=890797756) (hi:=890802886) (u:=4819) (v:=5130) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20204052480=890807968 :=
  positive_midpoint (a:=20203929600) (b:=20204052480) (c:=20204175360) (lo:=890802886) (mid:=890807968) (hi:=890813244) (u:=5082) (v:=5276) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank495109FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20197572655:ℕ).primeCounting=890534547 := c386 h0 h1
theorem rank495071FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20199122954:ℕ).primeCounting=890600142 := c399 h0 h1
theorem rank495067FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20199286157:ℕ).primeCounting=890606979 := c402 h0 h1
theorem rank495043FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20200265431:ℕ).primeCounting=890648116 := c411 h0 h1
theorem rank495041FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20200347041:ℕ).primeCounting=890651527 := c412 h0 h1
theorem rank495037FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20200510264:ℕ).primeCounting=890658474 := c415 h0 h1
theorem rank495017FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20201326419:ℕ).primeCounting=890692998 := c422 h0 h1
theorem rank494987FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20202550774:ℕ).primeCounting=890744766 := c433 h0 h1
theorem rank494959FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20203693639:ℕ).primeCounting=890792937 := c444 h0 h1
end ConfirmedCensus20160307200To20663623680
