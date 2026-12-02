module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Boundaries
import ConfirmedCensus41299599360To41802915840Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem c416 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347522560=1767114217 :=
  positive_midpoint (a:=41343959040) (b:=41347522560) (c:=41351331840) (lo:=1766968393) (mid:=1767114217) (hi:=1767270020) (u:=145824) (v:=155803) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345679360=1767038892 :=
  positive_midpoint (a:=41343959040) (b:=41345679360) (c:=41347522560) (lo:=1766968393) (mid:=1767038892) (hi:=1767114217) (u:=70499) (v:=75325) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344819200=1767003655 :=
  positive_midpoint (a:=41343959040) (b:=41344819200) (c:=41345679360) (lo:=1766968393) (mid:=1767003655) (hi:=1767038892) (u:=35262) (v:=35237) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344327680=1766983551 :=
  positive_midpoint (a:=41343959040) (b:=41344327680) (c:=41344819200) (lo:=1766968393) (mid:=1766983551) (hi:=1767003655) (u:=15158) (v:=20104) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344081920=1766973445 :=
  positive_midpoint (a:=41343959040) (b:=41344081920) (c:=41344327680) (lo:=1766968393) (mid:=1766973445) (hi:=1766983551) (u:=5052) (v:=10106) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344011114=1766970497 :=
  positive_midpoint (a:=41343959040) (b:=41344011114) (c:=41344081920) (lo:=1766968393) (mid:=1766970497) (hi:=1766973445) (u:=2104) (v:=2948) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344204800=1766978465 :=
  positive_midpoint (a:=41344081920) (b:=41344204800) (c:=41344327680) (lo:=1766973445) (mid:=1766978465) (hi:=1766983551) (u:=5020) (v:=5086) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344573440=1766993590 :=
  positive_midpoint (a:=41344327680) (b:=41344573440) (c:=41344819200) (lo:=1766983551) (mid:=1766993590) (hi:=1767003655) (u:=10039) (v:=10065) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344450560=1766988610 :=
  positive_midpoint (a:=41344327680) (b:=41344450560) (c:=41344573440) (lo:=1766983551) (mid:=1766988610) (hi:=1766993590) (u:=5059) (v:=4980) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344696320=1766998595 :=
  positive_midpoint (a:=41344573440) (b:=41344696320) (c:=41344819200) (lo:=1766993590) (mid:=1766998595) (hi:=1767003655) (u:=5005) (v:=5060) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345187840=1767018701 :=
  positive_midpoint (a:=41344819200) (b:=41345187840) (c:=41345679360) (lo:=1767003655) (mid:=1767018701) (hi:=1767038892) (u:=15046) (v:=20191) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345036736=1767012527 :=
  positive_midpoint (a:=41344819200) (b:=41345036736) (c:=41345187840) (lo:=1767003655) (mid:=1767012527) (hi:=1767018701) (u:=8872) (v:=6174) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41344942080=1767008634 :=
  positive_midpoint (a:=41344819200) (b:=41344942080) (c:=41345036736) (lo:=1767003655) (mid:=1767008634) (hi:=1767012527) (u:=4979) (v:=3893) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345064960=1767013711 :=
  positive_midpoint (a:=41345036736) (b:=41345064960) (c:=41345187840) (lo:=1767012527) (mid:=1767013711) (hi:=1767018701) (u:=1184) (v:=4990) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345433600=1767028783 :=
  positive_midpoint (a:=41345187840) (b:=41345433600) (c:=41345679360) (lo:=1767018701) (mid:=1767028783) (hi:=1767038892) (u:=10082) (v:=10109) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345310720=1767023755 :=
  positive_midpoint (a:=41345187840) (b:=41345310720) (c:=41345433600) (lo:=1767018701) (mid:=1767023755) (hi:=1767028783) (u:=5054) (v:=5028) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345556480=1767033838 :=
  positive_midpoint (a:=41345433600) (b:=41345556480) (c:=41345679360) (lo:=1767028783) (mid:=1767033838) (hi:=1767038892) (u:=5055) (v:=5054) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346539520=1767074201 :=
  positive_midpoint (a:=41345679360) (b:=41346539520) (c:=41347522560) (lo:=1767038892) (mid:=1767074201) (hi:=1767114217) (u:=35309) (v:=40016) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346062408=1767054520 :=
  positive_midpoint (a:=41345679360) (b:=41346062408) (c:=41346539520) (lo:=1767038892) (mid:=1767054520) (hi:=1767074201) (u:=15628) (v:=19681) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345925120=1767048946 :=
  positive_midpoint (a:=41345679360) (b:=41345925120) (c:=41346062408) (lo:=1767038892) (mid:=1767048946) (hi:=1767054520) (u:=10054) (v:=5574) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41345802240=1767043871 :=
  positive_midpoint (a:=41345679360) (b:=41345802240) (c:=41345925120) (lo:=1767038892) (mid:=1767043871) (hi:=1767048946) (u:=4979) (v:=5075) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346048000=1767053927 :=
  positive_midpoint (a:=41345925120) (b:=41346048000) (c:=41346062408) (lo:=1767048946) (mid:=1767053927) (hi:=1767054520) (u:=4981) (v:=593) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346293760=1767064110 :=
  positive_midpoint (a:=41346062408) (b:=41346293760) (c:=41346539520) (lo:=1767054520) (mid:=1767064110) (hi:=1767074201) (u:=9590) (v:=10091) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346170880=1767059027 :=
  positive_midpoint (a:=41346062408) (b:=41346170880) (c:=41346293760) (lo:=1767054520) (mid:=1767059027) (hi:=1767064110) (u:=4507) (v:=5083) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346416640=1767069178 :=
  positive_midpoint (a:=41346293760) (b:=41346416640) (c:=41346539520) (lo:=1767064110) (mid:=1767069178) (hi:=1767074201) (u:=5068) (v:=5023) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347031040=1767094241 :=
  positive_midpoint (a:=41346539520) (b:=41347031040) (c:=41347522560) (lo:=1767074201) (mid:=1767094241) (hi:=1767114217) (u:=20040) (v:=19976) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346785280=1767084246 :=
  positive_midpoint (a:=41346539520) (b:=41346785280) (c:=41347031040) (lo:=1767074201) (mid:=1767084246) (hi:=1767094241) (u:=10045) (v:=9995) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346662400=1767079220 :=
  positive_midpoint (a:=41346539520) (b:=41346662400) (c:=41346785280) (lo:=1767074201) (mid:=1767079220) (hi:=1767084246) (u:=5019) (v:=5026) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41346908160=1767089236 :=
  positive_midpoint (a:=41346785280) (b:=41346908160) (c:=41347031040) (lo:=1767084246) (mid:=1767089236) (hi:=1767094241) (u:=4990) (v:=5005) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347276800=1767104264 :=
  positive_midpoint (a:=41347031040) (b:=41347276800) (c:=41347522560) (lo:=1767094241) (mid:=1767104264) (hi:=1767114217) (u:=10023) (v:=9953) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347153920=1767099252 :=
  positive_midpoint (a:=41347031040) (b:=41347153920) (c:=41347276800) (lo:=1767094241) (mid:=1767099252) (hi:=1767104264) (u:=5011) (v:=5012) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347399680=1767109204 :=
  positive_midpoint (a:=41347276800) (b:=41347399680) (c:=41347522560) (lo:=1767104264) (mid:=1767109204) (hi:=1767114217) (u:=4940) (v:=5013) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349365760=1767189765 :=
  positive_midpoint (a:=41347522560) (b:=41349365760) (c:=41351331840) (lo:=1767114217) (mid:=1767189765) (hi:=1767270020) (u:=75548) (v:=80255) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348455842=1767152394 :=
  positive_midpoint (a:=41347522560) (b:=41348455842) (c:=41349365760) (lo:=1767114217) (mid:=1767152394) (hi:=1767189765) (u:=38177) (v:=37371) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348014080=1767134289 :=
  positive_midpoint (a:=41347522560) (b:=41348014080) (c:=41348455842) (lo:=1767114217) (mid:=1767134289) (hi:=1767152394) (u:=20072) (v:=18105) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347768320=1767124178 :=
  positive_midpoint (a:=41347522560) (b:=41347768320) (c:=41348014080) (lo:=1767114217) (mid:=1767124178) (hi:=1767134289) (u:=9961) (v:=10111) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347645440=1767119154 :=
  positive_midpoint (a:=41347522560) (b:=41347645440) (c:=41347768320) (lo:=1767114217) (mid:=1767119154) (hi:=1767124178) (u:=4937) (v:=5024) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41347891200=1767129169 :=
  positive_midpoint (a:=41347768320) (b:=41347891200) (c:=41348014080) (lo:=1767124178) (mid:=1767129169) (hi:=1767134289) (u:=4991) (v:=5120) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348259840=1767144446 :=
  positive_midpoint (a:=41348014080) (b:=41348259840) (c:=41348455842) (lo:=1767134289) (mid:=1767144446) (hi:=1767152394) (u:=10157) (v:=7948) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348136960=1767139304 :=
  positive_midpoint (a:=41348014080) (b:=41348136960) (c:=41348259840) (lo:=1767134289) (mid:=1767139304) (hi:=1767144446) (u:=5015) (v:=5142) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348382720=1767149432 :=
  positive_midpoint (a:=41348259840) (b:=41348382720) (c:=41348455842) (lo:=1767144446) (mid:=1767149432) (hi:=1767152394) (u:=4986) (v:=2962) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348874240=1767169673 :=
  positive_midpoint (a:=41348455842) (b:=41348874240) (c:=41349365760) (lo:=1767152394) (mid:=1767169673) (hi:=1767189765) (u:=17279) (v:=20092) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348628480=1767159517 :=
  positive_midpoint (a:=41348455842) (b:=41348628480) (c:=41348874240) (lo:=1767152394) (mid:=1767159517) (hi:=1767169673) (u:=7123) (v:=10156) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348505600=1767154465 :=
  positive_midpoint (a:=41348455842) (b:=41348505600) (c:=41348628480) (lo:=1767152394) (mid:=1767154465) (hi:=1767159517) (u:=2071) (v:=5052) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348751360=1767164589 :=
  positive_midpoint (a:=41348628480) (b:=41348751360) (c:=41348874240) (lo:=1767159517) (mid:=1767164589) (hi:=1767169673) (u:=5072) (v:=5084) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349120000=1767179652 :=
  positive_midpoint (a:=41348874240) (b:=41349120000) (c:=41349365760) (lo:=1767169673) (mid:=1767179652) (hi:=1767189765) (u:=9979) (v:=10113) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41348997120=1767174657 :=
  positive_midpoint (a:=41348874240) (b:=41348997120) (c:=41349120000) (lo:=1767169673) (mid:=1767174657) (hi:=1767179652) (u:=4984) (v:=4995) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349242880=1767184694 :=
  positive_midpoint (a:=41349120000) (b:=41349242880) (c:=41349365760) (lo:=1767179652) (mid:=1767184694) (hi:=1767189765) (u:=5042) (v:=5071) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350348800=1767229791 :=
  positive_midpoint (a:=41349365760) (b:=41350348800) (c:=41351331840) (lo:=1767189765) (mid:=1767229791) (hi:=1767270020) (u:=40026) (v:=40229) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349857280=1767209777 :=
  positive_midpoint (a:=41349365760) (b:=41349857280) (c:=41350348800) (lo:=1767189765) (mid:=1767209777) (hi:=1767229791) (u:=20012) (v:=20014) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349611520=1767199812 :=
  positive_midpoint (a:=41349365760) (b:=41349611520) (c:=41349857280) (lo:=1767189765) (mid:=1767199812) (hi:=1767209777) (u:=10047) (v:=9965) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349488640=1767194768 :=
  positive_midpoint (a:=41349365760) (b:=41349488640) (c:=41349611520) (lo:=1767189765) (mid:=1767194768) (hi:=1767199812) (u:=5003) (v:=5044) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349734400=1767204748 :=
  positive_midpoint (a:=41349611520) (b:=41349734400) (c:=41349857280) (lo:=1767199812) (mid:=1767204748) (hi:=1767209777) (u:=4936) (v:=5029) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350103040=1767219713 :=
  positive_midpoint (a:=41349857280) (b:=41350103040) (c:=41350348800) (lo:=1767209777) (mid:=1767219713) (hi:=1767229791) (u:=9936) (v:=10078) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41349980160=1767214791 :=
  positive_midpoint (a:=41349857280) (b:=41349980160) (c:=41350103040) (lo:=1767209777) (mid:=1767214791) (hi:=1767219713) (u:=5014) (v:=4922) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350225920=1767224793 :=
  positive_midpoint (a:=41350103040) (b:=41350225920) (c:=41350348800) (lo:=1767219713) (mid:=1767224793) (hi:=1767229791) (u:=5080) (v:=4998) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350840320=1767249856 :=
  positive_midpoint (a:=41350348800) (b:=41350840320) (c:=41351331840) (lo:=1767229791) (mid:=1767249856) (hi:=1767270020) (u:=20065) (v:=20164) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350594560=1767239763 :=
  positive_midpoint (a:=41350348800) (b:=41350594560) (c:=41350840320) (lo:=1767229791) (mid:=1767239763) (hi:=1767249856) (u:=9972) (v:=10093) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350471680=1767234802 :=
  positive_midpoint (a:=41350348800) (b:=41350471680) (c:=41350594560) (lo:=1767229791) (mid:=1767234802) (hi:=1767239763) (u:=5011) (v:=4961) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350717440=1767244818 :=
  positive_midpoint (a:=41350594560) (b:=41350717440) (c:=41350840320) (lo:=1767239763) (mid:=1767244818) (hi:=1767249856) (u:=5055) (v:=5038) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41351086080=1767259875 :=
  positive_midpoint (a:=41350840320) (b:=41351086080) (c:=41351331840) (lo:=1767249856) (mid:=1767259875) (hi:=1767270020) (u:=10019) (v:=10145) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41350963200=1767254834 :=
  positive_midpoint (a:=41350840320) (b:=41350963200) (c:=41351086080) (lo:=1767249856) (mid:=1767254834) (hi:=1767259875) (u:=4978) (v:=5041) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41351208960=1767264945 :=
  positive_midpoint (a:=41351086080) (b:=41351208960) (c:=41351331840) (lo:=1767259875) (mid:=1767264945) (hi:=1767270020) (u:=5070) (v:=5075) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank241873FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41344011113:ℕ).primeCounting=1766970497 := c385 h0 h1
theorem rank241867FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41345036735:ℕ).primeCounting=1767012527 := c394 h0 h1
theorem rank241861FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41346062407:ℕ).primeCounting=1767054520 := c404 h0 h1
theorem rank241847FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41348455841:ℕ).primeCounting=1767152394 := c424 h0 h1
end ConfirmedCensus41299599360To41802915840
