module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c416 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642752479=569220021 :=
  positive_midpoint (a:=12640419840) (b:=12642752479) (c:=12645150522) (lo:=569119735) (mid:=569220021) (hi:=569322972) (u:=100286) (v:=102951) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641648640=569172740 :=
  positive_midpoint (a:=12640419840) (b:=12641648640) (c:=12642752479) (lo:=569119735) (mid:=569172740) (hi:=569220021) (u:=53005) (v:=47281) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640930575=569141831 :=
  positive_midpoint (a:=12640419840) (b:=12640930575) (c:=12641648640) (lo:=569119735) (mid:=569141831) (hi:=569172740) (u:=22096) (v:=30909) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640665600=569130356 :=
  positive_midpoint (a:=12640419840) (b:=12640665600) (c:=12640930575) (lo:=569119735) (mid:=569130356) (hi:=569141831) (u:=10621) (v:=11475) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640542720=569125012 :=
  positive_midpoint (a:=12640419840) (b:=12640542720) (c:=12640665600) (lo:=569119735) (mid:=569125012) (hi:=569130356) (u:=5277) (v:=5344) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640451214=569121087 :=
  positive_midpoint (a:=12640419840) (b:=12640451214) (c:=12640542720) (lo:=569119735) (mid:=569121087) (hi:=569125012) (u:=1352) (v:=3925) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640642954=569129413 :=
  positive_midpoint (a:=12640542720) (b:=12640642954) (c:=12640665600) (lo:=569125012) (mid:=569129413) (hi:=569130356) (u:=4401) (v:=943) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640788480=569135682 :=
  positive_midpoint (a:=12640665600) (b:=12640788480) (c:=12640930575) (lo:=569130356) (mid:=569135682) (hi:=569141831) (u:=5326) (v:=6149) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640738826=569133540 :=
  positive_midpoint (a:=12640665600) (b:=12640738826) (c:=12640788480) (lo:=569130356) (mid:=569133540) (hi:=569135682) (u:=3184) (v:=2142) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12640911360=569141029 :=
  positive_midpoint (a:=12640788480) (b:=12640911360) (c:=12640930575) (lo:=569135682) (mid:=569141029) (hi:=569141831) (u:=5347) (v:=802) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641378012=569161098 :=
  positive_midpoint (a:=12640930575) (b:=12641378012) (c:=12641648640) (lo:=569141831) (mid:=569161098) (hi:=569172740) (u:=19267) (v:=11642) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641157120=569151609 :=
  positive_midpoint (a:=12640930575) (b:=12641157120) (c:=12641378012) (lo:=569141831) (mid:=569151609) (hi:=569161098) (u:=9778) (v:=9489) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641034240=569146298 :=
  positive_midpoint (a:=12640930575) (b:=12641034240) (c:=12641157120) (lo:=569141831) (mid:=569146298) (hi:=569151609) (u:=4467) (v:=5311) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641280000=569156836 :=
  positive_midpoint (a:=12641157120) (b:=12641280000) (c:=12641378012) (lo:=569151609) (mid:=569156836) (hi:=569161098) (u:=5227) (v:=4262) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641473895=569165188 :=
  positive_midpoint (a:=12641378012) (b:=12641473895) (c:=12641648640) (lo:=569161098) (mid:=569165188) (hi:=569172740) (u:=4090) (v:=7552) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641402880=569162149 :=
  positive_midpoint (a:=12641378012) (b:=12641402880) (c:=12641473895) (lo:=569161098) (mid:=569162149) (hi:=569165188) (u:=1051) (v:=3039) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641525760=569167456 :=
  positive_midpoint (a:=12641473895) (b:=12641525760) (c:=12641648640) (lo:=569165188) (mid:=569167456) (hi:=569172740) (u:=2268) (v:=5284) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642177085=569195304 :=
  positive_midpoint (a:=12641648640) (b:=12642177085) (c:=12642752479) (lo:=569172740) (mid:=569195304) (hi:=569220021) (u:=22564) (v:=24717) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641953334=569185791 :=
  positive_midpoint (a:=12641648640) (b:=12641953334) (c:=12642177085) (lo:=569172740) (mid:=569185791) (hi:=569195304) (u:=13051) (v:=9513) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641771520=569177981 :=
  positive_midpoint (a:=12641648640) (b:=12641771520) (c:=12641953334) (lo:=569172740) (mid:=569177981) (hi:=569185791) (u:=5241) (v:=7810) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641761554=569177568 :=
  positive_midpoint (a:=12641648640) (b:=12641761554) (c:=12641771520) (lo:=569172740) (mid:=569177568) (hi:=569177981) (u:=4828) (v:=413) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12641894400=569183268 :=
  positive_midpoint (a:=12641771520) (b:=12641894400) (c:=12641953334) (lo:=569177981) (mid:=569183268) (hi:=569185791) (u:=5287) (v:=2523) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642081190=569191175 :=
  positive_midpoint (a:=12641953334) (b:=12642081190) (c:=12642177085) (lo:=569185791) (mid:=569191175) (hi:=569195304) (u:=5384) (v:=4129) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642017280=569188489 :=
  positive_midpoint (a:=12641953334) (b:=12642017280) (c:=12642081190) (lo:=569185791) (mid:=569188489) (hi:=569191175) (u:=2698) (v:=2686) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642140160=569193709 :=
  positive_midpoint (a:=12642081190) (b:=12642140160) (c:=12642177085) (lo:=569191175) (mid:=569193709) (hi:=569195304) (u:=2534) (v:=1595) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642385920=569204227 :=
  positive_midpoint (a:=12642177085) (b:=12642385920) (c:=12642752479) (lo:=569195304) (mid:=569204227) (hi:=569220021) (u:=8923) (v:=15794) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642272980=569199444 :=
  positive_midpoint (a:=12642177085) (b:=12642272980) (c:=12642385920) (lo:=569195304) (mid:=569199444) (hi:=569204227) (u:=4140) (v:=4783) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642263040=569199020 :=
  positive_midpoint (a:=12642177085) (b:=12642263040) (c:=12642272980) (lo:=569195304) (mid:=569199020) (hi:=569199444) (u:=3716) (v:=424) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642368877=569203517 :=
  positive_midpoint (a:=12642272980) (b:=12642368877) (c:=12642385920) (lo:=569199444) (mid:=569203517) (hi:=569204227) (u:=4073) (v:=710) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642631680=569214845 :=
  positive_midpoint (a:=12642385920) (b:=12642631680) (c:=12642752479) (lo:=569204227) (mid:=569214845) (hi:=569220021) (u:=10618) (v:=5176) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642508800=569209551 :=
  positive_midpoint (a:=12642385920) (b:=12642508800) (c:=12642631680) (lo:=569204227) (mid:=569209551) (hi:=569214845) (u:=5324) (v:=5294) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642720512=569218636 :=
  positive_midpoint (a:=12642631680) (b:=12642720512) (c:=12642752479) (lo:=569214845) (mid:=569218636) (hi:=569220021) (u:=3791) (v:=1385) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644095271=569277597 :=
  positive_midpoint (a:=12642752479) (b:=12644095271) (c:=12645150522) (lo:=569220021) (mid:=569277597) (hi:=569322972) (u:=57576) (v:=45375) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643368960=569246370 :=
  positive_midpoint (a:=12642752479) (b:=12643368960) (c:=12644095271) (lo:=569220021) (mid:=569246370) (hi:=569277597) (u:=26349) (v:=31227) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642912321=569226873 :=
  positive_midpoint (a:=12642752479) (b:=12642912321) (c:=12643368960) (lo:=569220021) (mid:=569226873) (hi:=569246370) (u:=6852) (v:=19497) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642848384=569224099 :=
  positive_midpoint (a:=12642752479) (b:=12642848384) (c:=12642912321) (lo:=569220021) (mid:=569224099) (hi:=569226873) (u:=4078) (v:=2774) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642754560=569220112 :=
  positive_midpoint (a:=12642752479) (b:=12642754560) (c:=12642848384) (lo:=569220021) (mid:=569220112) (hi:=569224099) (u:=91) (v:=3987) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12642877440=569225376 :=
  positive_midpoint (a:=12642848384) (b:=12642877440) (c:=12642912321) (lo:=569224099) (mid:=569225376) (hi:=569226873) (u:=1277) (v:=1497) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643123200=569235924 :=
  positive_midpoint (a:=12642912321) (b:=12643123200) (c:=12643368960) (lo:=569226873) (mid:=569235924) (hi:=569246370) (u:=9051) (v:=10446) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643000320=569230627 :=
  positive_midpoint (a:=12642912321) (b:=12643000320) (c:=12643123200) (lo:=569226873) (mid:=569230627) (hi:=569235924) (u:=3754) (v:=5297) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643246080=569241179 :=
  positive_midpoint (a:=12643123200) (b:=12643246080) (c:=12643368960) (lo:=569235924) (mid:=569241179) (hi:=569246370) (u:=5255) (v:=5191) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643737600=569262197 :=
  positive_midpoint (a:=12643368960) (b:=12643737600) (c:=12644095271) (lo:=569246370) (mid:=569262197) (hi:=569277597) (u:=15827) (v:=15400) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643491840=569251606 :=
  positive_midpoint (a:=12643368960) (b:=12643491840) (c:=12643737600) (lo:=569246370) (mid:=569251606) (hi:=569262197) (u:=5236) (v:=10591) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643391869=569247359 :=
  positive_midpoint (a:=12643368960) (b:=12643391869) (c:=12643491840) (lo:=569246370) (mid:=569247359) (hi:=569251606) (u:=989) (v:=4247) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643614720=569256934 :=
  positive_midpoint (a:=12643491840) (b:=12643614720) (c:=12643737600) (lo:=569251606) (mid:=569256934) (hi:=569262197) (u:=5328) (v:=5263) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643871453=569267949 :=
  positive_midpoint (a:=12643737600) (b:=12643871453) (c:=12644095271) (lo:=569262197) (mid:=569267949) (hi:=569277597) (u:=5752) (v:=9648) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643860480=569267467 :=
  positive_midpoint (a:=12643737600) (b:=12643860480) (c:=12643871453) (lo:=569262197) (mid:=569267467) (hi:=569267949) (u:=5270) (v:=482) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12643983360=569272796 :=
  positive_midpoint (a:=12643871453) (b:=12643983360) (c:=12644095271) (lo:=569267949) (mid:=569272796) (hi:=569277597) (u:=4847) (v:=4801) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644597760=569299174 :=
  positive_midpoint (a:=12644095271) (b:=12644597760) (c:=12645150522) (lo:=569277597) (mid:=569299174) (hi:=569322972) (u:=21577) (v:=23798) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644287122=569285811 :=
  positive_midpoint (a:=12644095271) (b:=12644287122) (c:=12644597760) (lo:=569277597) (mid:=569285811) (hi:=569299174) (u:=8214) (v:=13363) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644159221=569280351 :=
  positive_midpoint (a:=12644095271) (b:=12644159221) (c:=12644287122) (lo:=569277597) (mid:=569280351) (hi:=569285811) (u:=2754) (v:=5460) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644106240=569278075 :=
  positive_midpoint (a:=12644095271) (b:=12644106240) (c:=12644159221) (lo:=569277597) (mid:=569278075) (hi:=569280351) (u:=478) (v:=2276) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644229120=569283328 :=
  positive_midpoint (a:=12644159221) (b:=12644229120) (c:=12644287122) (lo:=569280351) (mid:=569283328) (hi:=569285811) (u:=2977) (v:=2483) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644447002=569292726 :=
  positive_midpoint (a:=12644287122) (b:=12644447002) (c:=12644597760) (lo:=569285811) (mid:=569292726) (hi:=569299174) (u:=6915) (v:=6448) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644352000=569288662 :=
  positive_midpoint (a:=12644287122) (b:=12644352000) (c:=12644447002) (lo:=569285811) (mid:=569288662) (hi:=569292726) (u:=2851) (v:=4064) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644474880=569293931 :=
  positive_midpoint (a:=12644447002) (b:=12644474880) (c:=12644597760) (lo:=569292726) (mid:=569293931) (hi:=569299174) (u:=1205) (v:=5243) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644926666=569313256 :=
  positive_midpoint (a:=12644597760) (b:=12644926666) (c:=12645150522) (lo:=569299174) (mid:=569313256) (hi:=569322972) (u:=14082) (v:=9716) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644734796=569305099 :=
  positive_midpoint (a:=12644597760) (b:=12644734796) (c:=12644926666) (lo:=569299174) (mid:=569305099) (hi:=569313256) (u:=5925) (v:=8157) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644720640=569304475 :=
  positive_midpoint (a:=12644597760) (b:=12644720640) (c:=12644734796) (lo:=569299174) (mid:=569304475) (hi:=569305099) (u:=5301) (v:=624) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644843520=569309721 :=
  positive_midpoint (a:=12644734796) (b:=12644843520) (c:=12644926666) (lo:=569305099) (mid:=569309721) (hi:=569313256) (u:=4622) (v:=3535) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12645089280=569320308 :=
  positive_midpoint (a:=12644926666) (b:=12645089280) (c:=12645150522) (lo:=569313256) (mid:=569320308) (hi:=569322972) (u:=7052) (v:=2664) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12644966400=569314963 :=
  positive_midpoint (a:=12644926666) (b:=12644966400) (c:=12645089280) (lo:=569313256) (mid:=569314963) (hi:=569320308) (u:=1707) (v:=5345) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12645118542=569321607 :=
  positive_midpoint (a:=12645089280) (b:=12645118542) (c:=12645150522) (lo:=569320308) (mid:=569321607) (hi:=569322972) (u:=1299) (v:=1365) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank791111FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12640451213:ℕ).primeCounting=569121087 := c385 h0 h1
theorem rank791099FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12640642953:ℕ).primeCounting=569129413 := c387 h0 h1
theorem rank791093FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12640738825:ℕ).primeCounting=569133540 := c389 h0 h1
theorem rank791081FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12640930574:ℕ).primeCounting=569141831 := c392 h0 h1
theorem rank791053FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12641378011:ℕ).primeCounting=569161098 := c396 h0 h1
theorem rank791047FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12641473894:ℕ).primeCounting=569165188 := c398 h0 h1
theorem rank791029FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12641761553:ℕ).primeCounting=569177568 := c401 h0 h1
theorem rank791017FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12641953333:ℕ).primeCounting=569185791 := c404 h0 h1
theorem rank791009FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642081189:ℕ).primeCounting=569191175 := c406 h0 h1
theorem rank791003FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642177084:ℕ).primeCounting=569195304 := c408 h0 h1
theorem rank790997FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642272979:ℕ).primeCounting=569199444 := c410 h0 h1
theorem rank790991FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642368876:ℕ).primeCounting=569203517 := c411 h0 h1
theorem rank790969FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642720511:ℕ).primeCounting=569218636 := c415 h0 h1
theorem rank790967FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642752478:ℕ).primeCounting=569220021 := c416 h0 h1
theorem rank790961FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642848383:ℕ).primeCounting=569224099 := c418 h0 h1
theorem rank790957FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12642912320:ℕ).primeCounting=569226873 := c420 h0 h1
theorem rank790927FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12643391868:ℕ).primeCounting=569247359 := c425 h0 h1
theorem rank790897FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12643871452:ℕ).primeCounting=569267949 := c430 h0 h1
theorem rank790883FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12644095270:ℕ).primeCounting=569277597 := c432 h0 h1
theorem rank790879FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12644159220:ℕ).primeCounting=569280351 := c434 h0 h1
theorem rank790871FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12644287121:ℕ).primeCounting=569285811 := c436 h0 h1
theorem rank790861FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12644447001:ℕ).primeCounting=569292726 := c438 h0 h1
theorem rank790843FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12644734795:ℕ).primeCounting=569305099 := c442 h0 h1
theorem rank790831FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12644926665:ℕ).primeCounting=569313256 := c444 h0 h1
theorem rank790819FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12645118541:ℕ).primeCounting=569321607 := c447 h0 h1
end ConfirmedCensus12610560000To13113876480
