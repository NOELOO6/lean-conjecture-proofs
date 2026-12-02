module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c416 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858332160=1828873308 :=
  positive_midpoint (a:=42854768640) (b:=42858332160) (c:=42862141440) (lo:=1828727808) (mid:=1828873308) (hi:=1829028783) (u:=145500) (v:=155475) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856611840=1828803008 :=
  positive_midpoint (a:=42854768640) (b:=42856611840) (c:=42858332160) (lo:=1828727808) (mid:=1828803008) (hi:=1828873308) (u:=75200) (v:=70300) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855734741=1828767163 :=
  positive_midpoint (a:=42854768640) (b:=42855734741) (c:=42856611840) (lo:=1828727808) (mid:=1828767163) (hi:=1828803008) (u:=39355) (v:=35845) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855260160=1828747743 :=
  positive_midpoint (a:=42854768640) (b:=42855260160) (c:=42855734741) (lo:=1828727808) (mid:=1828747743) (hi:=1828767163) (u:=19935) (v:=19420) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855014400=1828737781 :=
  positive_midpoint (a:=42854768640) (b:=42855014400) (c:=42855260160) (lo:=1828727808) (mid:=1828737781) (hi:=1828747743) (u:=9973) (v:=9962) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42854891520=1828732815 :=
  positive_midpoint (a:=42854768640) (b:=42854891520) (c:=42855014400) (lo:=1828727808) (mid:=1828732815) (hi:=1828737781) (u:=5007) (v:=4966) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855137280=1828742767 :=
  positive_midpoint (a:=42855014400) (b:=42855137280) (c:=42855260160) (lo:=1828737781) (mid:=1828742767) (hi:=1828747743) (u:=4986) (v:=4976) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855505920=1828757745 :=
  positive_midpoint (a:=42855260160) (b:=42855505920) (c:=42855734741) (lo:=1828747743) (mid:=1828757745) (hi:=1828767163) (u:=10002) (v:=9418) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855383040=1828752805 :=
  positive_midpoint (a:=42855260160) (b:=42855383040) (c:=42855505920) (lo:=1828747743) (mid:=1828752805) (hi:=1828757745) (u:=5062) (v:=4940) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855628800=1828762748 :=
  positive_midpoint (a:=42855505920) (b:=42855628800) (c:=42855734741) (lo:=1828757745) (mid:=1828762748) (hi:=1828767163) (u:=5003) (v:=4415) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856120320=1828782953 :=
  positive_midpoint (a:=42855734741) (b:=42856120320) (c:=42856611840) (lo:=1828767163) (mid:=1828782953) (hi:=1828803008) (u:=15790) (v:=20055) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855874560=1828772912 :=
  positive_midpoint (a:=42855734741) (b:=42855874560) (c:=42856120320) (lo:=1828767163) (mid:=1828772912) (hi:=1828782953) (u:=5749) (v:=10041) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855751680=1828767865 :=
  positive_midpoint (a:=42855734741) (b:=42855751680) (c:=42855874560) (lo:=1828767163) (mid:=1828767865) (hi:=1828772912) (u:=702) (v:=5047) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42855997440=1828777916 :=
  positive_midpoint (a:=42855874560) (b:=42855997440) (c:=42856120320) (lo:=1828772912) (mid:=1828777916) (hi:=1828782953) (u:=5004) (v:=5037) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856366080=1828792980 :=
  positive_midpoint (a:=42856120320) (b:=42856366080) (c:=42856611840) (lo:=1828782953) (mid:=1828792980) (hi:=1828803008) (u:=10027) (v:=10028) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856243200=1828787965 :=
  positive_midpoint (a:=42856120320) (b:=42856243200) (c:=42856366080) (lo:=1828782953) (mid:=1828787965) (hi:=1828792980) (u:=5012) (v:=5015) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856488960=1828797981 :=
  positive_midpoint (a:=42856366080) (b:=42856488960) (c:=42856611840) (lo:=1828792980) (mid:=1828797981) (hi:=1828803008) (u:=5001) (v:=5027) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857594880=1828843284 :=
  positive_midpoint (a:=42856611840) (b:=42857594880) (c:=42858332160) (lo:=1828803008) (mid:=1828843284) (hi:=1828873308) (u:=40276) (v:=30024) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857103360=1828823146 :=
  positive_midpoint (a:=42856611840) (b:=42857103360) (c:=42857594880) (lo:=1828803008) (mid:=1828823146) (hi:=1828843284) (u:=20138) (v:=20138) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856857600=1828813127 :=
  positive_midpoint (a:=42856611840) (b:=42856857600) (c:=42857103360) (lo:=1828803008) (mid:=1828813127) (hi:=1828823146) (u:=10119) (v:=10019) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856734720=1828808098 :=
  positive_midpoint (a:=42856611840) (b:=42856734720) (c:=42856857600) (lo:=1828803008) (mid:=1828808098) (hi:=1828813127) (u:=5090) (v:=5029) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42856980480=1828818179 :=
  positive_midpoint (a:=42856857600) (b:=42856980480) (c:=42857103360) (lo:=1828813127) (mid:=1828818179) (hi:=1828823146) (u:=5052) (v:=4967) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857349120=1828833222 :=
  positive_midpoint (a:=42857103360) (b:=42857349120) (c:=42857594880) (lo:=1828823146) (mid:=1828833222) (hi:=1828843284) (u:=10076) (v:=10062) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857226240=1828828234 :=
  positive_midpoint (a:=42857103360) (b:=42857226240) (c:=42857349120) (lo:=1828823146) (mid:=1828828234) (hi:=1828833222) (u:=5088) (v:=4988) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857472000=1828838172 :=
  positive_midpoint (a:=42857349120) (b:=42857472000) (c:=42857594880) (lo:=1828833222) (mid:=1828838172) (hi:=1828843284) (u:=4950) (v:=5112) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857963520=1828858201 :=
  positive_midpoint (a:=42857594880) (b:=42857963520) (c:=42858332160) (lo:=1828843284) (mid:=1828858201) (hi:=1828873308) (u:=14917) (v:=15107) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857840640=1828853230 :=
  positive_midpoint (a:=42857594880) (b:=42857840640) (c:=42857963520) (lo:=1828843284) (mid:=1828853230) (hi:=1828858201) (u:=9946) (v:=4971) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857717760=1828848276 :=
  positive_midpoint (a:=42857594880) (b:=42857717760) (c:=42857840640) (lo:=1828843284) (mid:=1828848276) (hi:=1828853230) (u:=4992) (v:=4954) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42857938791=1828857200 :=
  positive_midpoint (a:=42857840640) (b:=42857938791) (c:=42857963520) (lo:=1828853230) (mid:=1828857200) (hi:=1828858201) (u:=3970) (v:=1001) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858209280=1828868306 :=
  positive_midpoint (a:=42857963520) (b:=42858209280) (c:=42858332160) (lo:=1828858201) (mid:=1828868306) (hi:=1828873308) (u:=10105) (v:=5002) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858086400=1828863239 :=
  positive_midpoint (a:=42857963520) (b:=42858086400) (c:=42858209280) (lo:=1828858201) (mid:=1828863239) (hi:=1828868306) (u:=5038) (v:=5067) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858306155=1828872275 :=
  positive_midpoint (a:=42858209280) (b:=42858306155) (c:=42858332160) (lo:=1828868306) (mid:=1828872275) (hi:=1828873308) (u:=3969) (v:=1033) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860175360=1828948780 :=
  positive_midpoint (a:=42858332160) (b:=42860175360) (c:=42862141440) (lo:=1828873308) (mid:=1828948780) (hi:=1829028783) (u:=75472) (v:=80003) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859192320=1828908468 :=
  positive_midpoint (a:=42858332160) (b:=42859192320) (c:=42860175360) (lo:=1828873308) (mid:=1828908468) (hi:=1828948780) (u:=35160) (v:=40312) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858823680=1828893363 :=
  positive_midpoint (a:=42858332160) (b:=42858823680) (c:=42859192320) (lo:=1828873308) (mid:=1828893363) (hi:=1828908468) (u:=20055) (v:=15105) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858577920=1828883325 :=
  positive_midpoint (a:=42858332160) (b:=42858577920) (c:=42858823680) (lo:=1828873308) (mid:=1828883325) (hi:=1828893363) (u:=10017) (v:=10038) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858455040=1828878355 :=
  positive_midpoint (a:=42858332160) (b:=42858455040) (c:=42858577920) (lo:=1828873308) (mid:=1828878355) (hi:=1828883325) (u:=5047) (v:=4970) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858700800=1828888347 :=
  positive_midpoint (a:=42858577920) (b:=42858700800) (c:=42858823680) (lo:=1828883325) (mid:=1828888347) (hi:=1828893363) (u:=5022) (v:=5016) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859040901=1828902290 :=
  positive_midpoint (a:=42858823680) (b:=42859040901) (c:=42859192320) (lo:=1828893363) (mid:=1828902290) (hi:=1828908468) (u:=8927) (v:=6178) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42858946560=1828898415 :=
  positive_midpoint (a:=42858823680) (b:=42858946560) (c:=42859040901) (lo:=1828893363) (mid:=1828898415) (hi:=1828902290) (u:=5052) (v:=3875) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859069440=1828903418 :=
  positive_midpoint (a:=42859040901) (b:=42859069440) (c:=42859192320) (lo:=1828902290) (mid:=1828903418) (hi:=1828908468) (u:=1128) (v:=5050) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859683840=1828928732 :=
  positive_midpoint (a:=42859192320) (b:=42859683840) (c:=42860175360) (lo:=1828908468) (mid:=1828928732) (hi:=1828948780) (u:=20264) (v:=20048) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859438080=1828918687 :=
  positive_midpoint (a:=42859192320) (b:=42859438080) (c:=42859683840) (lo:=1828908468) (mid:=1828918687) (hi:=1828928732) (u:=10219) (v:=10045) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859315200=1828913614 :=
  positive_midpoint (a:=42859192320) (b:=42859315200) (c:=42859438080) (lo:=1828908468) (mid:=1828913614) (hi:=1828918687) (u:=5146) (v:=5073) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859560960=1828923637 :=
  positive_midpoint (a:=42859438080) (b:=42859560960) (c:=42859683840) (lo:=1828918687) (mid:=1828923637) (hi:=1828928732) (u:=4950) (v:=5095) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859929600=1828938784 :=
  positive_midpoint (a:=42859683840) (b:=42859929600) (c:=42860175360) (lo:=1828928732) (mid:=1828938784) (hi:=1828948780) (u:=10052) (v:=9996) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42859806720=1828933814 :=
  positive_midpoint (a:=42859683840) (b:=42859806720) (c:=42859929600) (lo:=1828928732) (mid:=1828933814) (hi:=1828938784) (u:=5082) (v:=4970) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860052480=1828943801 :=
  positive_midpoint (a:=42859929600) (b:=42860052480) (c:=42860175360) (lo:=1828938784) (mid:=1828943801) (hi:=1828948780) (u:=5017) (v:=4979) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861158400=1828988732 :=
  positive_midpoint (a:=42860175360) (b:=42861158400) (c:=42862141440) (lo:=1828948780) (mid:=1828988732) (hi:=1829028783) (u:=39952) (v:=40051) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860666880=1828968774 :=
  positive_midpoint (a:=42860175360) (b:=42860666880) (c:=42861158400) (lo:=1828948780) (mid:=1828968774) (hi:=1828988732) (u:=19994) (v:=19958) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860421120=1828958758 :=
  positive_midpoint (a:=42860175360) (b:=42860421120) (c:=42860666880) (lo:=1828948780) (mid:=1828958758) (hi:=1828968774) (u:=9978) (v:=10016) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860298240=1828953813 :=
  positive_midpoint (a:=42860175360) (b:=42860298240) (c:=42860421120) (lo:=1828948780) (mid:=1828953813) (hi:=1828958758) (u:=5033) (v:=4945) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860544000=1828963807 :=
  positive_midpoint (a:=42860421120) (b:=42860544000) (c:=42860666880) (lo:=1828958758) (mid:=1828963807) (hi:=1828968774) (u:=5049) (v:=4967) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860912640=1828978769 :=
  positive_midpoint (a:=42860666880) (b:=42860912640) (c:=42861158400) (lo:=1828968774) (mid:=1828978769) (hi:=1828988732) (u:=9995) (v:=9963) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42860789760=1828973741 :=
  positive_midpoint (a:=42860666880) (b:=42860789760) (c:=42860912640) (lo:=1828968774) (mid:=1828973741) (hi:=1828978769) (u:=4967) (v:=5028) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861035520=1828983739 :=
  positive_midpoint (a:=42860912640) (b:=42861035520) (c:=42861158400) (lo:=1828978769) (mid:=1828983739) (hi:=1828988732) (u:=4970) (v:=4993) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861649920=1829008722 :=
  positive_midpoint (a:=42861158400) (b:=42861649920) (c:=42862141440) (lo:=1828988732) (mid:=1829008722) (hi:=1829028783) (u:=19990) (v:=20061) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861404160=1828998655 :=
  positive_midpoint (a:=42861158400) (b:=42861404160) (c:=42861649920) (lo:=1828988732) (mid:=1828998655) (hi:=1829008722) (u:=9923) (v:=10067) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861281280=1828993668 :=
  positive_midpoint (a:=42861158400) (b:=42861281280) (c:=42861404160) (lo:=1828988732) (mid:=1828993668) (hi:=1828998655) (u:=4936) (v:=4987) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861527040=1829003703 :=
  positive_midpoint (a:=42861404160) (b:=42861527040) (c:=42861649920) (lo:=1828998655) (mid:=1829003703) (hi:=1829008722) (u:=5048) (v:=5019) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861895680=1829018664 :=
  positive_midpoint (a:=42861649920) (b:=42861895680) (c:=42862141440) (lo:=1829008722) (mid:=1829018664) (hi:=1829028783) (u:=9942) (v:=10119) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42861772800=1829013705 :=
  positive_midpoint (a:=42861649920) (b:=42861772800) (c:=42861895680) (lo:=1829008722) (mid:=1829013705) (hi:=1829018664) (u:=4983) (v:=4959) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42862018560=1829023753 :=
  positive_midpoint (a:=42861895680) (b:=42862018560) (c:=42862141440) (lo:=1829018664) (mid:=1829023753) (hi:=1829028783) (u:=5089) (v:=5030) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank233341FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42855734740:ℕ).primeCounting=1828767163 := c392 h0 h1
theorem rank233329FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42857938790:ℕ).primeCounting=1828857200 := c411 h0 h1
theorem rank233327FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42858306154:ℕ).primeCounting=1828872275 := c415 h0 h1
theorem rank233323FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42859040900:ℕ).primeCounting=1828902290 := c422 h0 h1
end ConfirmedCensus42809548800To43312865280
