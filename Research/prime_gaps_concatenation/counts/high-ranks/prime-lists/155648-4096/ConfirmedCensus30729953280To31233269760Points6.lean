module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c416 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775910400=1332154617 :=
  positive_midpoint (a:=30772469760) (b:=30775910400) (c:=30779596800) (lo:=1332012111) (mid:=1332154617) (hi:=1332307394) (u:=142506) (v:=152777) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774190080=1332083408 :=
  positive_midpoint (a:=30772469760) (b:=30774190080) (c:=30775910400) (lo:=1332012111) (mid:=1332083408) (hi:=1332154617) (u:=71297) (v:=71209) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773452800=1332052998 :=
  positive_midpoint (a:=30772469760) (b:=30773452800) (c:=30774190080) (lo:=1332012111) (mid:=1332052998) (hi:=1332083408) (u:=40887) (v:=30410) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30772961280=1332032579 :=
  positive_midpoint (a:=30772469760) (b:=30772961280) (c:=30773452800) (lo:=1332012111) (mid:=1332032579) (hi:=1332052998) (u:=20468) (v:=20419) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30772715520=1332022371 :=
  positive_midpoint (a:=30772469760) (b:=30772715520) (c:=30772961280) (lo:=1332012111) (mid:=1332022371) (hi:=1332032579) (u:=10260) (v:=10208) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30772592640=1332017224 :=
  positive_midpoint (a:=30772469760) (b:=30772592640) (c:=30772715520) (lo:=1332012111) (mid:=1332017224) (hi:=1332022371) (u:=5113) (v:=5147) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30772838400=1332027414 :=
  positive_midpoint (a:=30772715520) (b:=30772838400) (c:=30772961280) (lo:=1332022371) (mid:=1332027414) (hi:=1332032579) (u:=5043) (v:=5165) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773207040=1332042796 :=
  positive_midpoint (a:=30772961280) (b:=30773207040) (c:=30773452800) (lo:=1332032579) (mid:=1332042796) (hi:=1332052998) (u:=10217) (v:=10202) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773084160=1332037658 :=
  positive_midpoint (a:=30772961280) (b:=30773084160) (c:=30773207040) (lo:=1332032579) (mid:=1332037658) (hi:=1332042796) (u:=5079) (v:=5138) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773329920=1332047913 :=
  positive_midpoint (a:=30773207040) (b:=30773329920) (c:=30773452800) (lo:=1332042796) (mid:=1332047913) (hi:=1332052998) (u:=5117) (v:=5085) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773821440=1332068211 :=
  positive_midpoint (a:=30773452800) (b:=30773821440) (c:=30774190080) (lo:=1332052998) (mid:=1332068211) (hi:=1332083408) (u:=15213) (v:=15197) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773681117=1332062456 :=
  positive_midpoint (a:=30773452800) (b:=30773681117) (c:=30773821440) (lo:=1332052998) (mid:=1332062456) (hi:=1332068211) (u:=9458) (v:=5755) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773575680=1332058112 :=
  positive_midpoint (a:=30773452800) (b:=30773575680) (c:=30773681117) (lo:=1332052998) (mid:=1332058112) (hi:=1332062456) (u:=5114) (v:=4344) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773698560=1332063182 :=
  positive_midpoint (a:=30773681117) (b:=30773698560) (c:=30773821440) (lo:=1332062456) (mid:=1332063182) (hi:=1332068211) (u:=726) (v:=5029) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774059930=1332078034 :=
  positive_midpoint (a:=30773821440) (b:=30774059930) (c:=30774190080) (lo:=1332068211) (mid:=1332078034) (hi:=1332083408) (u:=9823) (v:=5374) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30773944320=1332073349 :=
  positive_midpoint (a:=30773821440) (b:=30773944320) (c:=30774059930) (lo:=1332068211) (mid:=1332073349) (hi:=1332078034) (u:=5138) (v:=4685) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774067200=1332078344 :=
  positive_midpoint (a:=30774059930) (b:=30774067200) (c:=30774190080) (lo:=1332078034) (mid:=1332078344) (hi:=1332083408) (u:=310) (v:=5064) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775050240=1332119020 :=
  positive_midpoint (a:=30774190080) (b:=30775050240) (c:=30775910400) (lo:=1332083408) (mid:=1332119020) (hi:=1332154617) (u:=35612) (v:=35597) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774681600=1332103791 :=
  positive_midpoint (a:=30774190080) (b:=30774681600) (c:=30775050240) (lo:=1332083408) (mid:=1332103791) (hi:=1332119020) (u:=20383) (v:=15229) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774435840=1332093601 :=
  positive_midpoint (a:=30774190080) (b:=30774435840) (c:=30774681600) (lo:=1332083408) (mid:=1332093601) (hi:=1332103791) (u:=10193) (v:=10190) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774312960=1332088538 :=
  positive_midpoint (a:=30774190080) (b:=30774312960) (c:=30774435840) (lo:=1332083408) (mid:=1332088538) (hi:=1332093601) (u:=5130) (v:=5063) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774558720=1332098708 :=
  positive_midpoint (a:=30774435840) (b:=30774558720) (c:=30774681600) (lo:=1332093601) (mid:=1332098708) (hi:=1332103791) (u:=5107) (v:=5083) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774817583=1332109392 :=
  positive_midpoint (a:=30774681600) (b:=30774817583) (c:=30775050240) (lo:=1332103791) (mid:=1332109392) (hi:=1332119020) (u:=5601) (v:=9628) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774804480=1332108827 :=
  positive_midpoint (a:=30774681600) (b:=30774804480) (c:=30774817583) (lo:=1332103791) (mid:=1332108827) (hi:=1332109392) (u:=5036) (v:=565) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30774927360=1332113905 :=
  positive_midpoint (a:=30774817583) (b:=30774927360) (c:=30775050240) (lo:=1332109392) (mid:=1332113905) (hi:=1332119020) (u:=4513) (v:=5115) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775541760=1332139453 :=
  positive_midpoint (a:=30775050240) (b:=30775541760) (c:=30775910400) (lo:=1332119020) (mid:=1332139453) (hi:=1332154617) (u:=20433) (v:=15164) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775296000=1332129208 :=
  positive_midpoint (a:=30775050240) (b:=30775296000) (c:=30775541760) (lo:=1332119020) (mid:=1332129208) (hi:=1332139453) (u:=10188) (v:=10245) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775173120=1332124095 :=
  positive_midpoint (a:=30775050240) (b:=30775173120) (c:=30775296000) (lo:=1332119020) (mid:=1332124095) (hi:=1332129208) (u:=5075) (v:=5113) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775418880=1332134317 :=
  positive_midpoint (a:=30775296000) (b:=30775418880) (c:=30775541760) (lo:=1332129208) (mid:=1332134317) (hi:=1332139453) (u:=5109) (v:=5136) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775764701=1332148656 :=
  positive_midpoint (a:=30775541760) (b:=30775764701) (c:=30775910400) (lo:=1332139453) (mid:=1332148656) (hi:=1332154617) (u:=9203) (v:=5961) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775664640=1332144508 :=
  positive_midpoint (a:=30775541760) (b:=30775664640) (c:=30775764701) (lo:=1332139453) (mid:=1332144508) (hi:=1332148656) (u:=5055) (v:=4148) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30775787520=1332149587 :=
  positive_midpoint (a:=30775764701) (b:=30775787520) (c:=30775910400) (lo:=1332148656) (mid:=1332149587) (hi:=1332154617) (u:=931) (v:=5030) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777876480=1332236210 :=
  positive_midpoint (a:=30775910400) (b:=30777876480) (c:=30779596800) (lo:=1332154617) (mid:=1332236210) (hi:=1332307394) (u:=81593) (v:=71184) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776893440=1332195460 :=
  positive_midpoint (a:=30775910400) (b:=30776893440) (c:=30777876480) (lo:=1332154617) (mid:=1332195460) (hi:=1332236210) (u:=40843) (v:=40750) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776401920=1332175066 :=
  positive_midpoint (a:=30775910400) (b:=30776401920) (c:=30776893440) (lo:=1332154617) (mid:=1332175066) (hi:=1332195460) (u:=20449) (v:=20394) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776156160=1332164861 :=
  positive_midpoint (a:=30775910400) (b:=30776156160) (c:=30776401920) (lo:=1332154617) (mid:=1332164861) (hi:=1332175066) (u:=10244) (v:=10205) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776033280=1332159769 :=
  positive_midpoint (a:=30775910400) (b:=30776033280) (c:=30776156160) (lo:=1332154617) (mid:=1332159769) (hi:=1332164861) (u:=5152) (v:=5092) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776279040=1332170041 :=
  positive_midpoint (a:=30776156160) (b:=30776279040) (c:=30776401920) (lo:=1332164861) (mid:=1332170041) (hi:=1332175066) (u:=5180) (v:=5025) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776647680=1332185212 :=
  positive_midpoint (a:=30776401920) (b:=30776647680) (c:=30776893440) (lo:=1332175066) (mid:=1332185212) (hi:=1332195460) (u:=10146) (v:=10248) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776524800=1332180093 :=
  positive_midpoint (a:=30776401920) (b:=30776524800) (c:=30776647680) (lo:=1332175066) (mid:=1332180093) (hi:=1332185212) (u:=5027) (v:=5119) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30776770560=1332190331 :=
  positive_midpoint (a:=30776647680) (b:=30776770560) (c:=30776893440) (lo:=1332185212) (mid:=1332190331) (hi:=1332195460) (u:=5119) (v:=5129) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777384960=1332215826 :=
  positive_midpoint (a:=30776893440) (b:=30777384960) (c:=30777876480) (lo:=1332195460) (mid:=1332215826) (hi:=1332236210) (u:=20366) (v:=20384) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777139200=1332205706 :=
  positive_midpoint (a:=30776893440) (b:=30777139200) (c:=30777384960) (lo:=1332195460) (mid:=1332205706) (hi:=1332215826) (u:=10246) (v:=10120) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777016320=1332200546 :=
  positive_midpoint (a:=30776893440) (b:=30777016320) (c:=30777139200) (lo:=1332195460) (mid:=1332200546) (hi:=1332205706) (u:=5086) (v:=5160) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777262080=1332210716 :=
  positive_midpoint (a:=30777139200) (b:=30777262080) (c:=30777384960) (lo:=1332205706) (mid:=1332210716) (hi:=1332215826) (u:=5010) (v:=5110) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777630720=1332225997 :=
  positive_midpoint (a:=30777384960) (b:=30777630720) (c:=30777876480) (lo:=1332215826) (mid:=1332225997) (hi:=1332236210) (u:=10171) (v:=10213) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777507840=1332220865 :=
  positive_midpoint (a:=30777384960) (b:=30777507840) (c:=30777630720) (lo:=1332215826) (mid:=1332220865) (hi:=1332225997) (u:=5039) (v:=5132) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777753600=1332231083 :=
  positive_midpoint (a:=30777630720) (b:=30777753600) (c:=30777876480) (lo:=1332225997) (mid:=1332231083) (hi:=1332236210) (u:=5086) (v:=5127) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778736640=1332271973 :=
  positive_midpoint (a:=30777876480) (b:=30778736640) (c:=30779596800) (lo:=1332236210) (mid:=1332271973) (hi:=1332307394) (u:=35763) (v:=35421) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778368000=1332256620 :=
  positive_midpoint (a:=30777876480) (b:=30778368000) (c:=30778736640) (lo:=1332236210) (mid:=1332256620) (hi:=1332271973) (u:=20410) (v:=15353) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778122240=1332246448 :=
  positive_midpoint (a:=30777876480) (b:=30778122240) (c:=30778368000) (lo:=1332236210) (mid:=1332246448) (hi:=1332256620) (u:=10238) (v:=10172) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30777999360=1332241299 :=
  positive_midpoint (a:=30777876480) (b:=30777999360) (c:=30778122240) (lo:=1332236210) (mid:=1332241299) (hi:=1332246448) (u:=5089) (v:=5149) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778245120=1332251536 :=
  positive_midpoint (a:=30778122240) (b:=30778245120) (c:=30778368000) (lo:=1332246448) (mid:=1332251536) (hi:=1332256620) (u:=5088) (v:=5084) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778606407=1332266507 :=
  positive_midpoint (a:=30778368000) (b:=30778606407) (c:=30778736640) (lo:=1332256620) (mid:=1332266507) (hi:=1332271973) (u:=9887) (v:=5466) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778490880=1332261761 :=
  positive_midpoint (a:=30778368000) (b:=30778490880) (c:=30778606407) (lo:=1332256620) (mid:=1332261761) (hi:=1332266507) (u:=5141) (v:=4746) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778613760=1332266817 :=
  positive_midpoint (a:=30778606407) (b:=30778613760) (c:=30778736640) (lo:=1332266507) (mid:=1332266817) (hi:=1332271973) (u:=310) (v:=5156) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779228160=1332292194 :=
  positive_midpoint (a:=30778736640) (b:=30779228160) (c:=30779596800) (lo:=1332271973) (mid:=1332292194) (hi:=1332307394) (u:=20221) (v:=15200) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778982400=1332282106 :=
  positive_midpoint (a:=30778736640) (b:=30778982400) (c:=30779228160) (lo:=1332271973) (mid:=1332282106) (hi:=1332292194) (u:=10133) (v:=10088) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30778859520=1332277007 :=
  positive_midpoint (a:=30778736640) (b:=30778859520) (c:=30778982400) (lo:=1332271973) (mid:=1332277007) (hi:=1332282106) (u:=5034) (v:=5099) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779105280=1332287190 :=
  positive_midpoint (a:=30778982400) (b:=30779105280) (c:=30779228160) (lo:=1332282106) (mid:=1332287190) (hi:=1332292194) (u:=5084) (v:=5004) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779364284=1332297862 :=
  positive_midpoint (a:=30779228160) (b:=30779364284) (c:=30779596800) (lo:=1332292194) (mid:=1332297862) (hi:=1332307394) (u:=5668) (v:=9532) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779351040=1332297307 :=
  positive_midpoint (a:=30779228160) (b:=30779351040) (c:=30779364284) (lo:=1332292194) (mid:=1332297307) (hi:=1332297862) (u:=5113) (v:=555) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30779473920=1332302275 :=
  positive_midpoint (a:=30779364284) (b:=30779473920) (c:=30779596800) (lo:=1332297862) (mid:=1332302275) (hi:=1332307394) (u:=4413) (v:=5119) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank324953FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30773681116:ℕ).primeCounting=1332062456 := c394 h0 h1
theorem rank324949FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30774059929:ℕ).primeCounting=1332078034 := c398 h0 h1
theorem rank324941FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30774817582:ℕ).primeCounting=1332109392 := c406 h0 h1
theorem rank324931FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30775764700:ℕ).primeCounting=1332148656 := c414 h0 h1
theorem rank324901FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30778606406:ℕ).primeCounting=1332266507 := c438 h0 h1
theorem rank324893FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30779364283:ℕ).primeCounting=1332297862 := c446 h0 h1
end ConfirmedCensus30729953280To31233269760
