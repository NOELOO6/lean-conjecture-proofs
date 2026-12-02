module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c416 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222845440=1017647002 :=
  positive_midpoint (a:=23219159040) (b:=23222845440) (c:=23226040320) (lo:=1017492479) (mid:=1017647002) (hi:=1017780557) (u:=154523) (v:=133555) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220879360=1017564564 :=
  positive_midpoint (a:=23219159040) (b:=23220879360) (c:=23222845440) (lo:=1017492479) (mid:=1017564564) (hi:=1017647002) (u:=72085) (v:=82438) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220019200=1017528412 :=
  positive_midpoint (a:=23219159040) (b:=23220019200) (c:=23220879360) (lo:=1017492479) (mid:=1017528412) (hi:=1017564564) (u:=35933) (v:=36152) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219650560=1017512961 :=
  positive_midpoint (a:=23219159040) (b:=23219650560) (c:=23220019200) (lo:=1017492479) (mid:=1017512961) (hi:=1017528412) (u:=20482) (v:=15451) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219404800=1017502609 :=
  positive_midpoint (a:=23219159040) (b:=23219404800) (c:=23219650560) (lo:=1017492479) (mid:=1017502609) (hi:=1017512961) (u:=10130) (v:=10352) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219281920=1017497583 :=
  positive_midpoint (a:=23219159040) (b:=23219281920) (c:=23219404800) (lo:=1017492479) (mid:=1017497583) (hi:=1017502609) (u:=5104) (v:=5026) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219527680=1017507786 :=
  positive_midpoint (a:=23219404800) (b:=23219527680) (c:=23219650560) (lo:=1017502609) (mid:=1017507786) (hi:=1017512961) (u:=5177) (v:=5175) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219896320=1017523331 :=
  positive_midpoint (a:=23219650560) (b:=23219896320) (c:=23220019200) (lo:=1017512961) (mid:=1017523331) (hi:=1017528412) (u:=10370) (v:=5081) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23219773440=1017518142 :=
  positive_midpoint (a:=23219650560) (b:=23219773440) (c:=23219896320) (lo:=1017512961) (mid:=1017518142) (hi:=1017523331) (u:=5181) (v:=5189) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220011936=1017528106 :=
  positive_midpoint (a:=23219896320) (b:=23220011936) (c:=23220019200) (lo:=1017523331) (mid:=1017528106) (hi:=1017528412) (u:=4775) (v:=306) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220510720=1017549096 :=
  positive_midpoint (a:=23220019200) (b:=23220510720) (c:=23220879360) (lo:=1017528412) (mid:=1017549096) (hi:=1017564564) (u:=20684) (v:=15468) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220264960=1017538819 :=
  positive_midpoint (a:=23220019200) (b:=23220264960) (c:=23220510720) (lo:=1017528412) (mid:=1017538819) (hi:=1017549096) (u:=10407) (v:=10277) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220142080=1017533579 :=
  positive_midpoint (a:=23220019200) (b:=23220142080) (c:=23220264960) (lo:=1017528412) (mid:=1017533579) (hi:=1017538819) (u:=5167) (v:=5240) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220387840=1017543999 :=
  positive_midpoint (a:=23220264960) (b:=23220387840) (c:=23220510720) (lo:=1017538819) (mid:=1017543999) (hi:=1017549096) (u:=5180) (v:=5097) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220756480=1017559382 :=
  positive_midpoint (a:=23220510720) (b:=23220756480) (c:=23220879360) (lo:=1017549096) (mid:=1017559382) (hi:=1017564564) (u:=10286) (v:=5182) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220633600=1017554213 :=
  positive_midpoint (a:=23220510720) (b:=23220633600) (c:=23220756480) (lo:=1017549096) (mid:=1017554213) (hi:=1017559382) (u:=5117) (v:=5169) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23220766797=1017559815 :=
  positive_midpoint (a:=23220756480) (b:=23220766797) (c:=23220879360) (lo:=1017559382) (mid:=1017559815) (hi:=1017564564) (u:=433) (v:=4749) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221862400=1017605627 :=
  positive_midpoint (a:=23220879360) (b:=23221862400) (c:=23222845440) (lo:=1017564564) (mid:=1017605627) (hi:=1017647002) (u:=41063) (v:=41375) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221370880=1017585151 :=
  positive_midpoint (a:=23220879360) (b:=23221370880) (c:=23221862400) (lo:=1017564564) (mid:=1017585151) (hi:=1017605627) (u:=20587) (v:=20476) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221125120=1017574863 :=
  positive_midpoint (a:=23220879360) (b:=23221125120) (c:=23221370880) (lo:=1017564564) (mid:=1017574863) (hi:=1017585151) (u:=10299) (v:=10288) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221002240=1017569686 :=
  positive_midpoint (a:=23220879360) (b:=23221002240) (c:=23221125120) (lo:=1017564564) (mid:=1017569686) (hi:=1017574863) (u:=5122) (v:=5177) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221248000=1017580018 :=
  positive_midpoint (a:=23221125120) (b:=23221248000) (c:=23221370880) (lo:=1017574863) (mid:=1017580018) (hi:=1017585151) (u:=5155) (v:=5133) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221616640=1017595298 :=
  positive_midpoint (a:=23221370880) (b:=23221616640) (c:=23221862400) (lo:=1017585151) (mid:=1017595298) (hi:=1017605627) (u:=10147) (v:=10329) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221493760=1017590261 :=
  positive_midpoint (a:=23221370880) (b:=23221493760) (c:=23221616640) (lo:=1017585151) (mid:=1017590261) (hi:=1017595298) (u:=5110) (v:=5037) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221739520=1017600479 :=
  positive_midpoint (a:=23221616640) (b:=23221739520) (c:=23221862400) (lo:=1017595298) (mid:=1017600479) (hi:=1017605627) (u:=5181) (v:=5148) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222353920=1017626237 :=
  positive_midpoint (a:=23221862400) (b:=23222353920) (c:=23222845440) (lo:=1017605627) (mid:=1017626237) (hi:=1017647002) (u:=20610) (v:=20765) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222108160=1017615970 :=
  positive_midpoint (a:=23221862400) (b:=23222108160) (c:=23222353920) (lo:=1017605627) (mid:=1017615970) (hi:=1017626237) (u:=10343) (v:=10267) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23221985280=1017610811 :=
  positive_midpoint (a:=23221862400) (b:=23221985280) (c:=23222108160) (lo:=1017605627) (mid:=1017610811) (hi:=1017615970) (u:=5184) (v:=5159) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222231040=1017621134 :=
  positive_midpoint (a:=23222108160) (b:=23222231040) (c:=23222353920) (lo:=1017615970) (mid:=1017621134) (hi:=1017626237) (u:=5164) (v:=5103) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222599680=1017636607 :=
  positive_midpoint (a:=23222353920) (b:=23222599680) (c:=23222845440) (lo:=1017626237) (mid:=1017636607) (hi:=1017647002) (u:=10370) (v:=10395) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222476800=1017631416 :=
  positive_midpoint (a:=23222353920) (b:=23222476800) (c:=23222599680) (lo:=1017626237) (mid:=1017631416) (hi:=1017636607) (u:=5179) (v:=5191) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222722560=1017641744 :=
  positive_midpoint (a:=23222599680) (b:=23222722560) (c:=23222845440) (lo:=1017636607) (mid:=1017641744) (hi:=1017647002) (u:=5137) (v:=5258) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224442880=1017713970 :=
  positive_midpoint (a:=23222845440) (b:=23224442880) (c:=23226040320) (lo:=1017647002) (mid:=1017713970) (hi:=1017780557) (u:=66968) (v:=66587) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223582720=1017677900 :=
  positive_midpoint (a:=23222845440) (b:=23223582720) (c:=23224442880) (lo:=1017647002) (mid:=1017677900) (hi:=1017713970) (u:=30898) (v:=36070) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223247400=1017663841 :=
  positive_midpoint (a:=23222845440) (b:=23223247400) (c:=23223582720) (lo:=1017647002) (mid:=1017663841) (hi:=1017677900) (u:=16839) (v:=14059) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223091200=1017657299 :=
  positive_midpoint (a:=23222845440) (b:=23223091200) (c:=23223247400) (lo:=1017647002) (mid:=1017657299) (hi:=1017663841) (u:=10297) (v:=6542) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23222968320=1017652134 :=
  positive_midpoint (a:=23222845440) (b:=23222968320) (c:=23223091200) (lo:=1017647002) (mid:=1017652134) (hi:=1017657299) (u:=5132) (v:=5165) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223214080=1017662441 :=
  positive_midpoint (a:=23223091200) (b:=23223214080) (c:=23223247400) (lo:=1017657299) (mid:=1017662441) (hi:=1017663841) (u:=5142) (v:=1400) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223355264=1017668407 :=
  positive_midpoint (a:=23223247400) (b:=23223355264) (c:=23223582720) (lo:=1017663841) (mid:=1017668407) (hi:=1017677900) (u:=4566) (v:=9493) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223336960=1017667662 :=
  positive_midpoint (a:=23223247400) (b:=23223336960) (c:=23223355264) (lo:=1017663841) (mid:=1017667662) (hi:=1017668407) (u:=3821) (v:=745) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223459840=1017672825 :=
  positive_midpoint (a:=23223355264) (b:=23223459840) (c:=23223582720) (lo:=1017668407) (mid:=1017672825) (hi:=1017677900) (u:=4418) (v:=5075) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224002472=1017695465 :=
  positive_midpoint (a:=23223582720) (b:=23224002472) (c:=23224442880) (lo:=1017677900) (mid:=1017695465) (hi:=1017713970) (u:=17565) (v:=18505) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223828480=1017688136 :=
  positive_midpoint (a:=23223582720) (b:=23223828480) (c:=23224002472) (lo:=1017677900) (mid:=1017688136) (hi:=1017695465) (u:=10236) (v:=7329) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223705600=1017682992 :=
  positive_midpoint (a:=23223582720) (b:=23223705600) (c:=23223828480) (lo:=1017677900) (mid:=1017682992) (hi:=1017688136) (u:=5092) (v:=5144) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23223951360=1017693296 :=
  positive_midpoint (a:=23223828480) (b:=23223951360) (c:=23224002472) (lo:=1017688136) (mid:=1017693296) (hi:=1017695465) (u:=5160) (v:=2169) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224197120=1017703661 :=
  positive_midpoint (a:=23224002472) (b:=23224197120) (c:=23224442880) (lo:=1017695465) (mid:=1017703661) (hi:=1017713970) (u:=8196) (v:=10309) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224074240=1017698542 :=
  positive_midpoint (a:=23224002472) (b:=23224074240) (c:=23224197120) (lo:=1017695465) (mid:=1017698542) (hi:=1017703661) (u:=3077) (v:=5119) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224320000=1017708807 :=
  positive_midpoint (a:=23224197120) (b:=23224320000) (c:=23224442880) (lo:=1017703661) (mid:=1017708807) (hi:=1017713970) (u:=5146) (v:=5163) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225180160=1017744727 :=
  positive_midpoint (a:=23224442880) (b:=23225180160) (c:=23226040320) (lo:=1017713970) (mid:=1017744727) (hi:=1017780557) (u:=30757) (v:=35830) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224811520=1017729436 :=
  positive_midpoint (a:=23224442880) (b:=23224811520) (c:=23225180160) (lo:=1017713970) (mid:=1017729436) (hi:=1017744727) (u:=15466) (v:=15291) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224565760=1017719144 :=
  positive_midpoint (a:=23224442880) (b:=23224565760) (c:=23224811520) (lo:=1017713970) (mid:=1017719144) (hi:=1017729436) (u:=5174) (v:=10292) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224541838=1017718097 :=
  positive_midpoint (a:=23224442880) (b:=23224541838) (c:=23224565760) (lo:=1017713970) (mid:=1017718097) (hi:=1017719144) (u:=4127) (v:=1047) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224688640=1017724304 :=
  positive_midpoint (a:=23224565760) (b:=23224688640) (c:=23224811520) (lo:=1017719144) (mid:=1017724304) (hi:=1017729436) (u:=5160) (v:=5132) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224973350=1017736206 :=
  positive_midpoint (a:=23224811520) (b:=23224973350) (c:=23225180160) (lo:=1017729436) (mid:=1017736206) (hi:=1017744727) (u:=6770) (v:=8521) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23224934400=1017734566 :=
  positive_midpoint (a:=23224811520) (b:=23224934400) (c:=23224973350) (lo:=1017729436) (mid:=1017734566) (hi:=1017736206) (u:=5130) (v:=1640) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225057280=1017739631 :=
  positive_midpoint (a:=23224973350) (b:=23225057280) (c:=23225180160) (lo:=1017736206) (mid:=1017739631) (hi:=1017744727) (u:=3425) (v:=5096) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225671680=1017765218 :=
  positive_midpoint (a:=23225180160) (b:=23225671680) (c:=23226040320) (lo:=1017744727) (mid:=1017765218) (hi:=1017780557) (u:=20491) (v:=15339) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225425920=1017755026 :=
  positive_midpoint (a:=23225180160) (b:=23225425920) (c:=23225671680) (lo:=1017744727) (mid:=1017755026) (hi:=1017765218) (u:=10299) (v:=10192) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225303040=1017749887 :=
  positive_midpoint (a:=23225180160) (b:=23225303040) (c:=23225425920) (lo:=1017744727) (mid:=1017749887) (hi:=1017755026) (u:=5160) (v:=5139) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225548800=1017760124 :=
  positive_midpoint (a:=23225425920) (b:=23225548800) (c:=23225671680) (lo:=1017755026) (mid:=1017760124) (hi:=1017765218) (u:=5098) (v:=5094) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225917440=1017775394 :=
  positive_midpoint (a:=23225671680) (b:=23225917440) (c:=23226040320) (lo:=1017765218) (mid:=1017775394) (hi:=1017780557) (u:=10176) (v:=5163) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225794560=1017770289 :=
  positive_midpoint (a:=23225671680) (b:=23225794560) (c:=23225917440) (lo:=1017765218) (mid:=1017770289) (hi:=1017775394) (u:=5071) (v:=5105) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23225944309=1017776525 :=
  positive_midpoint (a:=23225917440) (b:=23225944309) (c:=23226040320) (lo:=1017775394) (mid:=1017776525) (hi:=1017780557) (u:=1131) (v:=4032) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank430663FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23220011935:ℕ).primeCounting=1017528106 := c391 h0 h1
theorem rank430649FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23220766796:ℕ).primeCounting=1017559815 := c399 h0 h1
theorem rank430603FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23223247399:ℕ).primeCounting=1017663841 := c420 h0 h1
theorem rank430601FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23223355263:ℕ).primeCounting=1017668407 := c422 h0 h1
theorem rank430589FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23224002471:ℕ).primeCounting=1017695465 := c428 h0 h1
theorem rank430579FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23224541837:ℕ).primeCounting=1017718097 := c433 h0 h1
theorem rank430571FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23224973349:ℕ).primeCounting=1017736206 := c438 h0 h1
theorem rank430553FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23225944308:ℕ).primeCounting=1017776525 := c447 h0 h1
end ConfirmedCensus23180206080To23683522560
