module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c416 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208596480=933099634 :=
  positive_midpoint (a:=21205401600) (b:=21208596480) (c:=21211791360) (lo:=932965472) (mid:=933099634) (hi:=933233956) (u:=134162) (v:=134322) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207121920=933037731 :=
  positive_midpoint (a:=21205401600) (b:=21207121920) (c:=21208596480) (lo:=932965472) (mid:=933037731) (hi:=933099634) (u:=72259) (v:=61903) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206261760=933001703 :=
  positive_midpoint (a:=21205401600) (b:=21206261760) (c:=21207121920) (lo:=932965472) (mid:=933001703) (hi:=933037731) (u:=36231) (v:=36028) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21205770240=932981047 :=
  positive_midpoint (a:=21205401600) (b:=21205770240) (c:=21206261760) (lo:=932965472) (mid:=932981047) (hi:=933001703) (u:=15575) (v:=20656) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21205647360=932975913 :=
  positive_midpoint (a:=21205401600) (b:=21205647360) (c:=21205770240) (lo:=932965472) (mid:=932975913) (hi:=932981047) (u:=10441) (v:=5134) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21205524480=932970721 :=
  positive_midpoint (a:=21205401600) (b:=21205524480) (c:=21205647360) (lo:=932965472) (mid:=932970721) (hi:=932975913) (u:=5249) (v:=5192) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21205714516=932978710 :=
  positive_midpoint (a:=21205647360) (b:=21205714516) (c:=21205770240) (lo:=932975913) (mid:=932978710) (hi:=932981047) (u:=2797) (v:=2337) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206016000=932991430 :=
  positive_midpoint (a:=21205770240) (b:=21206016000) (c:=21206261760) (lo:=932981047) (mid:=932991430) (hi:=933001703) (u:=10383) (v:=10273) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21205893120=932986233 :=
  positive_midpoint (a:=21205770240) (b:=21205893120) (c:=21206016000) (lo:=932981047) (mid:=932986233) (hi:=932991430) (u:=5186) (v:=5197) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206138880=932996586 :=
  positive_midpoint (a:=21206016000) (b:=21206138880) (c:=21206261760) (lo:=932991430) (mid:=932996586) (hi:=933001703) (u:=5156) (v:=5117) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206630400=933017163 :=
  positive_midpoint (a:=21206261760) (b:=21206630400) (c:=21207121920) (lo:=933001703) (mid:=933017163) (hi:=933037731) (u:=15460) (v:=20568) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206507520=933011937 :=
  positive_midpoint (a:=21206261760) (b:=21206507520) (c:=21206630400) (lo:=933001703) (mid:=933011937) (hi:=933017163) (u:=10234) (v:=5226) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206384640=933006792 :=
  positive_midpoint (a:=21206261760) (b:=21206384640) (c:=21206507520) (lo:=933001703) (mid:=933006792) (hi:=933011937) (u:=5089) (v:=5145) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206523976=933012645 :=
  positive_midpoint (a:=21206507520) (b:=21206523976) (c:=21206630400) (lo:=933011937) (mid:=933012645) (hi:=933017163) (u:=708) (v:=4518) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206876160=933027391 :=
  positive_midpoint (a:=21206630400) (b:=21206876160) (c:=21207121920) (lo:=933017163) (mid:=933027391) (hi:=933037731) (u:=10228) (v:=10340) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206753280=933022272 :=
  positive_midpoint (a:=21206630400) (b:=21206753280) (c:=21206876160) (lo:=933017163) (mid:=933022272) (hi:=933027391) (u:=5109) (v:=5119) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21206999040=933032544 :=
  positive_midpoint (a:=21206876160) (b:=21206999040) (c:=21207121920) (lo:=933027391) (mid:=933032544) (hi:=933037731) (u:=5153) (v:=5187) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207859200=933068647 :=
  positive_midpoint (a:=21207121920) (b:=21207859200) (c:=21208596480) (lo:=933037731) (mid:=933068647) (hi:=933099634) (u:=30916) (v:=30987) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207423447=933050382 :=
  positive_midpoint (a:=21207121920) (b:=21207423447) (c:=21207859200) (lo:=933037731) (mid:=933050382) (hi:=933068647) (u:=12651) (v:=18265) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207244800=933042923 :=
  positive_midpoint (a:=21207121920) (b:=21207244800) (c:=21207423447) (lo:=933037731) (mid:=933042923) (hi:=933050382) (u:=5192) (v:=7459) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207153598=933039026 :=
  positive_midpoint (a:=21207121920) (b:=21207153598) (c:=21207244800) (lo:=933037731) (mid:=933039026) (hi:=933042923) (u:=1295) (v:=3897) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207367680=933048039 :=
  positive_midpoint (a:=21207244800) (b:=21207367680) (c:=21207423447) (lo:=933042923) (mid:=933048039) (hi:=933050382) (u:=5116) (v:=2343) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207613440=933058312 :=
  positive_midpoint (a:=21207423447) (b:=21207613440) (c:=21207859200) (lo:=933050382) (mid:=933058312) (hi:=933068647) (u:=7930) (v:=10335) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207490560=933053173 :=
  positive_midpoint (a:=21207423447) (b:=21207490560) (c:=21207613440) (lo:=933050382) (mid:=933053173) (hi:=933058312) (u:=2791) (v:=5139) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207736320=933063465 :=
  positive_midpoint (a:=21207613440) (b:=21207736320) (c:=21207859200) (lo:=933058312) (mid:=933063465) (hi:=933068647) (u:=5153) (v:=5182) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208227840=933084076 :=
  positive_midpoint (a:=21207859200) (b:=21208227840) (c:=21208596480) (lo:=933068647) (mid:=933084076) (hi:=933099634) (u:=15429) (v:=15558) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207982080=933073836 :=
  positive_midpoint (a:=21207859200) (b:=21207982080) (c:=21208227840) (lo:=933068647) (mid:=933073836) (hi:=933084076) (u:=5189) (v:=10240) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21207963167=933073059 :=
  positive_midpoint (a:=21207859200) (b:=21207963167) (c:=21207982080) (lo:=933068647) (mid:=933073059) (hi:=933073836) (u:=4412) (v:=777) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208104960=933078953 :=
  positive_midpoint (a:=21207982080) (b:=21208104960) (c:=21208227840) (lo:=933073836) (mid:=933078953) (hi:=933084076) (u:=5117) (v:=5123) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208473600=933094416 :=
  positive_midpoint (a:=21208227840) (b:=21208473600) (c:=21208596480) (lo:=933084076) (mid:=933094416) (hi:=933099634) (u:=10340) (v:=5218) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208350720=933089242 :=
  positive_midpoint (a:=21208227840) (b:=21208350720) (c:=21208473600) (lo:=933084076) (mid:=933089242) (hi:=933094416) (u:=5166) (v:=5174) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208502913=933095654 :=
  positive_midpoint (a:=21208473600) (b:=21208502913) (c:=21208596480) (lo:=933094416) (mid:=933095654) (hi:=933099634) (u:=1238) (v:=3980) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210193920=933166734 :=
  positive_midpoint (a:=21208596480) (b:=21210193920) (c:=21211791360) (lo:=933099634) (mid:=933166734) (hi:=933233956) (u:=67100) (v:=67222) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209456640=933135871 :=
  positive_midpoint (a:=21208596480) (b:=21209456640) (c:=21210193920) (lo:=933099634) (mid:=933135871) (hi:=933166734) (u:=36237) (v:=30863) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208965120=933115113 :=
  positive_midpoint (a:=21208596480) (b:=21208965120) (c:=21209456640) (lo:=933099634) (mid:=933115113) (hi:=933135871) (u:=15479) (v:=20758) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208772797=933107006 :=
  positive_midpoint (a:=21208596480) (b:=21208772797) (c:=21208965120) (lo:=933099634) (mid:=933107006) (hi:=933115113) (u:=7372) (v:=8107) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208719360=933104771 :=
  positive_midpoint (a:=21208596480) (b:=21208719360) (c:=21208772797) (lo:=933099634) (mid:=933104771) (hi:=933107006) (u:=5137) (v:=2235) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21208842240=933109903 :=
  positive_midpoint (a:=21208772797) (b:=21208842240) (c:=21208965120) (lo:=933107006) (mid:=933109903) (hi:=933115113) (u:=2897) (v:=5210) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209210880=933125445 :=
  positive_midpoint (a:=21208965120) (b:=21209210880) (c:=21209456640) (lo:=933115113) (mid:=933125445) (hi:=933135871) (u:=10332) (v:=10426) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209088000=933120201 :=
  positive_midpoint (a:=21208965120) (b:=21209088000) (c:=21209210880) (lo:=933115113) (mid:=933120201) (hi:=933125445) (u:=5088) (v:=5244) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209333760=933130674 :=
  positive_midpoint (a:=21209210880) (b:=21209333760) (c:=21209456640) (lo:=933125445) (mid:=933130674) (hi:=933135871) (u:=5229) (v:=5197) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209762430=933148671 :=
  positive_midpoint (a:=21209456640) (b:=21209762430) (c:=21210193920) (lo:=933135871) (mid:=933148671) (hi:=933166734) (u:=12800) (v:=18063) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209579520=933141018 :=
  positive_midpoint (a:=21209456640) (b:=21209579520) (c:=21209762430) (lo:=933135871) (mid:=933141018) (hi:=933148671) (u:=5147) (v:=7653) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209492521=933137347 :=
  positive_midpoint (a:=21209456640) (b:=21209492521) (c:=21209579520) (lo:=933135871) (mid:=933137347) (hi:=933141018) (u:=1476) (v:=3671) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209702400=933146180 :=
  positive_midpoint (a:=21209579520) (b:=21209702400) (c:=21209762430) (lo:=933141018) (mid:=933146180) (hi:=933148671) (u:=5162) (v:=2491) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209948160=933156508 :=
  positive_midpoint (a:=21209762430) (b:=21209948160) (c:=21210193920) (lo:=933148671) (mid:=933156508) (hi:=933166734) (u:=7837) (v:=10226) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21209825280=933151402 :=
  positive_midpoint (a:=21209762430) (b:=21209825280) (c:=21209948160) (lo:=933148671) (mid:=933151402) (hi:=933156508) (u:=2731) (v:=5106) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210071040=933161623 :=
  positive_midpoint (a:=21209948160) (b:=21210071040) (c:=21210193920) (lo:=933156508) (mid:=933161623) (hi:=933166734) (u:=5115) (v:=5111) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211054080=933203062 :=
  positive_midpoint (a:=21210193920) (b:=21211054080) (c:=21211791360) (lo:=933166734) (mid:=933203062) (hi:=933233956) (u:=36328) (v:=30894) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210562560=933182321 :=
  positive_midpoint (a:=21210193920) (b:=21210562560) (c:=21211054080) (lo:=933166734) (mid:=933182321) (hi:=933203062) (u:=15587) (v:=20741) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210392244=933175132 :=
  positive_midpoint (a:=21210193920) (b:=21210392244) (c:=21210562560) (lo:=933166734) (mid:=933175132) (hi:=933182321) (u:=8398) (v:=7189) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210316800=933171944 :=
  positive_midpoint (a:=21210193920) (b:=21210316800) (c:=21210392244) (lo:=933166734) (mid:=933171944) (hi:=933175132) (u:=5210) (v:=3188) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210439680=933177172 :=
  positive_midpoint (a:=21210392244) (b:=21210439680) (c:=21210562560) (lo:=933175132) (mid:=933177172) (hi:=933182321) (u:=2040) (v:=5149) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210808320=933192666 :=
  positive_midpoint (a:=21210562560) (b:=21210808320) (c:=21211054080) (lo:=933182321) (mid:=933192666) (hi:=933203062) (u:=10345) (v:=10396) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210685440=933187487 :=
  positive_midpoint (a:=21210562560) (b:=21210685440) (c:=21210808320) (lo:=933182321) (mid:=933187487) (hi:=933192666) (u:=5166) (v:=5179) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21210931200=933197851 :=
  positive_midpoint (a:=21210808320) (b:=21210931200) (c:=21211054080) (lo:=933192666) (mid:=933197851) (hi:=933203062) (u:=5185) (v:=5211) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211422720=933218530 :=
  positive_midpoint (a:=21211054080) (b:=21211422720) (c:=21211791360) (lo:=933203062) (mid:=933218530) (hi:=933233956) (u:=15468) (v:=15426) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211176960=933208285 :=
  positive_midpoint (a:=21211054080) (b:=21211176960) (c:=21211422720) (lo:=933203062) (mid:=933208285) (hi:=933218530) (u:=5223) (v:=10245) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211112078=933205541 :=
  positive_midpoint (a:=21211054080) (b:=21211112078) (c:=21211176960) (lo:=933203062) (mid:=933205541) (hi:=933208285) (u:=2479) (v:=2744) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211299840=933213397 :=
  positive_midpoint (a:=21211176960) (b:=21211299840) (c:=21211422720) (lo:=933208285) (mid:=933213397) (hi:=933218530) (u:=5112) (v:=5133) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211651985=933228107 :=
  positive_midpoint (a:=21211422720) (b:=21211651985) (c:=21211791360) (lo:=933218530) (mid:=933228107) (hi:=933233956) (u:=9577) (v:=5849) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211545600=933223702 :=
  positive_midpoint (a:=21211422720) (b:=21211545600) (c:=21211651985) (lo:=933218530) (mid:=933223702) (hi:=933228107) (u:=5172) (v:=4405) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21211668480=933228783 :=
  positive_midpoint (a:=21211651985) (b:=21211668480) (c:=21211791360) (lo:=933228107) (mid:=933228783) (hi:=933233956) (u:=676) (v:=5173) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank471571FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21205714515:ℕ).primeCounting=932978710 := c387 h0 h1
theorem rank471553FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21206523975:ℕ).primeCounting=933012645 := c395 h0 h1
theorem rank471539FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21207153597:ℕ).primeCounting=933039026 := c401 h0 h1
theorem rank471533FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21207423446:ℕ).primeCounting=933050382 := c404 h0 h1
theorem rank471521FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21207963166:ℕ).primeCounting=933073059 := c409 h0 h1
theorem rank471509FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21208502912:ℕ).primeCounting=933095654 := c415 h0 h1
theorem rank471503FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21208772796:ℕ).primeCounting=933107006 := c418 h0 h1
theorem rank471487FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21209492520:ℕ).primeCounting=933137347 := c425 h0 h1
theorem rank471481FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21209762429:ℕ).primeCounting=933148671 := c428 h0 h1
theorem rank471467FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21210392243:ℕ).primeCounting=933175132 := c434 h0 h1
theorem rank471451FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21211112077:ℕ).primeCounting=933205541 := c441 h0 h1
theorem rank471439FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21211651984:ℕ).primeCounting=933228107 := c446 h0 h1
end ConfirmedCensus21166940160To21670256640
