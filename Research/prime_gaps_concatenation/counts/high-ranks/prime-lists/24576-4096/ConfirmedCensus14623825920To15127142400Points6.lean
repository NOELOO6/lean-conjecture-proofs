module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14623825920To15127142400Boundaries
import ConfirmedCensus14623825920To15127142400Bounds6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem c416 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660321280=655676683 :=
  positive_midpoint (a:=14657495040) (b:=14660321280) (c:=14663147520) (lo:=655555996) (mid:=655676683) (hi:=655797483) (u:=120687) (v:=120800) b384_416 b416_448 (c384 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c400 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658846720=655613946 :=
  positive_midpoint (a:=14657495040) (b:=14658846720) (c:=14660321280) (lo:=655555996) (mid:=655613946) (hi:=655676683) (u:=57950) (v:=62737) b384_400 b400_416 (c384 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c392 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658109440=655582373 :=
  positive_midpoint (a:=14657495040) (b:=14658109440) (c:=14658846720) (lo:=655555996) (mid:=655582373) (hi:=655613946) (u:=26377) (v:=31573) b384_392 b392_400 (c384 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c388 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14657834833=655570617 :=
  positive_midpoint (a:=14657495040) (b:=14657834833) (c:=14658109440) (lo:=655555996) (mid:=655570617) (hi:=655582373) (u:=14621) (v:=11756) b384_388 b388_392 (c384 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c386 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14657662953=655563227 :=
  positive_midpoint (a:=14657495040) (b:=14657662953) (c:=14657834833) (lo:=655555996) (mid:=655563227) (hi:=655570617) (u:=7231) (v:=7390) b384_386 b386_388 (c384 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c385 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14657617920=655561302 :=
  positive_midpoint (a:=14657495040) (b:=14657617920) (c:=14657662953) (lo:=655555996) (mid:=655561302) (hi:=655563227) (u:=5306) (v:=1925) delta384 delta385 (c384 h0 h1) (c386 h0 h1) (by decide) (by decide)
theorem c387 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14657740800=655566588 :=
  positive_midpoint (a:=14657662953) (b:=14657740800) (c:=14657834833) (lo:=655563227) (mid:=655566588) (hi:=655570617) (u:=3361) (v:=4029) delta386 delta387 (c386 h0 h1) (c388 h0 h1) (by decide) (by decide)
theorem c390 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14657986560=655577132 :=
  positive_midpoint (a:=14657834833) (b:=14657986560) (c:=14658109440) (lo:=655570617) (mid:=655577132) (hi:=655582373) (u:=6515) (v:=5241) b388_390 b390_392 (c388 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c389 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14657863680=655571860 :=
  positive_midpoint (a:=14657834833) (b:=14657863680) (c:=14657986560) (lo:=655570617) (mid:=655571860) (hi:=655577132) (u:=1243) (v:=5272) delta388 delta389 (c388 h0 h1) (c390 h0 h1) (by decide) (by decide)
theorem c391 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658049688=655579821 :=
  positive_midpoint (a:=14657986560) (b:=14658049688) (c:=14658109440) (lo:=655577132) (mid:=655579821) (hi:=655582373) (u:=2689) (v:=2552) delta390 delta391 (c390 h0 h1) (c392 h0 h1) (by decide) (by decide)
theorem c396 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658478080=655598179 :=
  positive_midpoint (a:=14658109440) (b:=14658478080) (c:=14658846720) (lo:=655582373) (mid:=655598179) (hi:=655613946) (u:=15806) (v:=15767) b392_396 b396_400 (c392 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c394 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658307523=655590894 :=
  positive_midpoint (a:=14658109440) (b:=14658307523) (c:=14658478080) (lo:=655582373) (mid:=655590894) (hi:=655598179) (u:=8521) (v:=7285) b392_394 b394_396 (c392 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c393 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658232320=655587696 :=
  positive_midpoint (a:=14658109440) (b:=14658232320) (c:=14658307523) (lo:=655582373) (mid:=655587696) (hi:=655590894) (u:=5323) (v:=3198) delta392 delta393 (c392 h0 h1) (c394 h0 h1) (by decide) (by decide)
theorem c395 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658355200=655592899 :=
  positive_midpoint (a:=14658307523) (b:=14658355200) (c:=14658478080) (lo:=655590894) (mid:=655592899) (hi:=655598179) (u:=2005) (v:=5280) delta394 delta395 (c394 h0 h1) (c396 h0 h1) (by decide) (by decide)
theorem c398 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658723840=655608641 :=
  positive_midpoint (a:=14658478080) (b:=14658723840) (c:=14658846720) (lo:=655598179) (mid:=655608641) (hi:=655613946) (u:=10462) (v:=5305) b396_398 b398_400 (c396 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c397 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658600960=655603450 :=
  positive_midpoint (a:=14658478080) (b:=14658600960) (c:=14658723840) (lo:=655598179) (mid:=655603450) (hi:=655608641) (u:=5271) (v:=5191) delta396 delta397 (c396 h0 h1) (c398 h0 h1) (by decide) (by decide)
theorem c399 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658823219=655612933 :=
  positive_midpoint (a:=14658723840) (b:=14658823219) (c:=14658846720) (lo:=655608641) (mid:=655612933) (hi:=655613946) (u:=4292) (v:=1013) delta398 delta399 (c398 h0 h1) (c400 h0 h1) (by decide) (by decide)
theorem c408 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659584000=655645267 :=
  positive_midpoint (a:=14658846720) (b:=14659584000) (c:=14660321280) (lo:=655613946) (mid:=655645267) (hi:=655676683) (u:=31321) (v:=31416) b400_408 b408_416 (c400 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c404 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659338240=655634837 :=
  positive_midpoint (a:=14658846720) (b:=14659338240) (c:=14659584000) (lo:=655613946) (mid:=655634837) (hi:=655645267) (u:=20891) (v:=10430) b400_404 b404_408 (c400 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c402 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659092480=655624400 :=
  positive_midpoint (a:=14658846720) (b:=14659092480) (c:=14659338240) (lo:=655613946) (mid:=655624400) (hi:=655634837) (u:=10454) (v:=10437) b400_402 b402_404 (c400 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c401 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14658969600=655619126 :=
  positive_midpoint (a:=14658846720) (b:=14658969600) (c:=14659092480) (lo:=655613946) (mid:=655619126) (hi:=655624400) (u:=5180) (v:=5274) delta400 delta401 (c400 h0 h1) (c402 h0 h1) (by decide) (by decide)
theorem c403 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659215360=655629622 :=
  positive_midpoint (a:=14659092480) (b:=14659215360) (c:=14659338240) (lo:=655624400) (mid:=655629622) (hi:=655634837) (u:=5222) (v:=5215) delta402 delta403 (c402 h0 h1) (c404 h0 h1) (by decide) (by decide)
theorem c406 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659467891=655640349 :=
  positive_midpoint (a:=14659338240) (b:=14659467891) (c:=14659584000) (lo:=655634837) (mid:=655640349) (hi:=655645267) (u:=5512) (v:=4918) b404_406 b406_408 (c404 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c405 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659461120=655640057 :=
  positive_midpoint (a:=14659338240) (b:=14659461120) (c:=14659467891) (lo:=655634837) (mid:=655640057) (hi:=655640349) (u:=5220) (v:=292) delta404 delta405 (c404 h0 h1) (c406 h0 h1) (by decide) (by decide)
theorem c407 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659510871=655642178 :=
  positive_midpoint (a:=14659467891) (b:=14659510871) (c:=14659584000) (lo:=655640349) (mid:=655642178) (hi:=655645267) (u:=1829) (v:=3089) delta406 delta407 (c406 h0 h1) (c408 h0 h1) (by decide) (by decide)
theorem c412 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659829760=655655749 :=
  positive_midpoint (a:=14659584000) (b:=14659829760) (c:=14660321280) (lo:=655645267) (mid:=655655749) (hi:=655676683) (u:=10482) (v:=20934) b408_412 b412_416 (c408 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c410 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659706880=655650495 :=
  positive_midpoint (a:=14659584000) (b:=14659706880) (c:=14659829760) (lo:=655645267) (mid:=655650495) (hi:=655655749) (u:=5228) (v:=5254) b408_410 b410_412 (c408 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c409 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659596832=655645850 :=
  positive_midpoint (a:=14659584000) (b:=14659596832) (c:=14659706880) (lo:=655645267) (mid:=655645850) (hi:=655650495) (u:=583) (v:=4645) delta408 delta409 (c408 h0 h1) (c410 h0 h1) (by decide) (by decide)
theorem c411 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659725776=655651341 :=
  positive_midpoint (a:=14659706880) (b:=14659725776) (c:=14659829760) (lo:=655650495) (mid:=655651341) (hi:=655655749) (u:=846) (v:=4408) delta410 delta411 (c410 h0 h1) (c412 h0 h1) (by decide) (by decide)
theorem c414 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660075520=655666168 :=
  positive_midpoint (a:=14659829760) (b:=14660075520) (c:=14660321280) (lo:=655655749) (mid:=655666168) (hi:=655676683) (u:=10419) (v:=10515) b412_414 b414_416 (c412 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c413 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14659952640=655660937 :=
  positive_midpoint (a:=14659829760) (b:=14659952640) (c:=14660075520) (lo:=655655749) (mid:=655660937) (hi:=655666168) (u:=5188) (v:=5231) delta412 delta413 (c412 h0 h1) (c414 h0 h1) (by decide) (by decide)
theorem c415 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660198400=655671408 :=
  positive_midpoint (a:=14660075520) (b:=14660198400) (c:=14660321280) (lo:=655666168) (mid:=655671408) (hi:=655676683) (u:=5240) (v:=5275) delta414 delta415 (c414 h0 h1) (c416 h0 h1) (by decide) (by decide)
theorem c432 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661795840=655739723 :=
  positive_midpoint (a:=14660321280) (b:=14661795840) (c:=14663147520) (lo:=655676683) (mid:=655739723) (hi:=655797483) (u:=63040) (v:=57760) b416_432 b432_448 (c416 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c424 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661181440=655713408 :=
  positive_midpoint (a:=14660321280) (b:=14661181440) (c:=14661795840) (lo:=655676683) (mid:=655713408) (hi:=655739723) (u:=36725) (v:=26315) b416_424 b424_432 (c416 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c420 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660812800=655697720 :=
  positive_midpoint (a:=14660321280) (b:=14660812800) (c:=14661181440) (lo:=655676683) (mid:=655697720) (hi:=655713408) (u:=21037) (v:=15688) b416_420 b420_424 (c416 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c418 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660567040=655687098 :=
  positive_midpoint (a:=14660321280) (b:=14660567040) (c:=14660812800) (lo:=655676683) (mid:=655687098) (hi:=655697720) (u:=10415) (v:=10622) b416_418 b418_420 (c416 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c417 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660444160=655681877 :=
  positive_midpoint (a:=14660321280) (b:=14660444160) (c:=14660567040) (lo:=655676683) (mid:=655681877) (hi:=655687098) (u:=5194) (v:=5221) delta416 delta417 (c416 h0 h1) (c418 h0 h1) (by decide) (by decide)
theorem c419 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660689920=655692412 :=
  positive_midpoint (a:=14660567040) (b:=14660689920) (c:=14660812800) (lo:=655687098) (mid:=655692412) (hi:=655697720) (u:=5314) (v:=5308) delta418 delta419 (c418 h0 h1) (c420 h0 h1) (by decide) (by decide)
theorem c422 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661058324=655708186 :=
  positive_midpoint (a:=14660812800) (b:=14661058324) (c:=14661181440) (lo:=655697720) (mid:=655708186) (hi:=655713408) (u:=10466) (v:=5222) b420_422 b422_424 (c420 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c421 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14660935680=655702961 :=
  positive_midpoint (a:=14660812800) (b:=14660935680) (c:=14661058324) (lo:=655697720) (mid:=655702961) (hi:=655708186) (u:=5241) (v:=5225) delta420 delta421 (c420 h0 h1) (c422 h0 h1) (by decide) (by decide)
theorem c423 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661058560=655708195 :=
  positive_midpoint (a:=14661058324) (b:=14661058560) (c:=14661181440) (lo:=655708186) (mid:=655708195) (hi:=655713408) (u:=9) (v:=5213) delta422 delta423 (c422 h0 h1) (c424 h0 h1) (by decide) (by decide)
theorem c428 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661427200=655723947 :=
  positive_midpoint (a:=14661181440) (b:=14661427200) (c:=14661795840) (lo:=655713408) (mid:=655723947) (hi:=655739723) (u:=10539) (v:=15776) b424_428 b428_432 (c424 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c426 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661304320=655718644 :=
  positive_midpoint (a:=14661181440) (b:=14661304320) (c:=14661427200) (lo:=655713408) (mid:=655718644) (hi:=655723947) (u:=5236) (v:=5303) b424_426 b426_428 (c424 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c425 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661273273=655717326 :=
  positive_midpoint (a:=14661181440) (b:=14661273273) (c:=14661304320) (lo:=655713408) (mid:=655717326) (hi:=655718644) (u:=3918) (v:=1318) delta424 delta425 (c424 h0 h1) (c426 h0 h1) (by decide) (by decide)
theorem c427 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661402246=655722846 :=
  positive_midpoint (a:=14661304320) (b:=14661402246) (c:=14661427200) (lo:=655718644) (mid:=655722846) (hi:=655723947) (u:=4202) (v:=1101) delta426 delta427 (c426 h0 h1) (c428 h0 h1) (by decide) (by decide)
theorem c430 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661672960=655734496 :=
  positive_midpoint (a:=14661427200) (b:=14661672960) (c:=14661795840) (lo:=655723947) (mid:=655734496) (hi:=655739723) (u:=10549) (v:=5227) b428_430 b430_432 (c428 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c429 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661550080=655729243 :=
  positive_midpoint (a:=14661427200) (b:=14661550080) (c:=14661672960) (lo:=655723947) (mid:=655729243) (hi:=655734496) (u:=5296) (v:=5253) delta428 delta429 (c428 h0 h1) (c430 h0 h1) (by decide) (by decide)
theorem c431 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661703192=655735803 :=
  positive_midpoint (a:=14661672960) (b:=14661703192) (c:=14661795840) (lo:=655734496) (mid:=655735803) (hi:=655739723) (u:=1307) (v:=3920) delta430 delta431 (c430 h0 h1) (c432 h0 h1) (by decide) (by decide)
theorem c440 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662563105=655772512 :=
  positive_midpoint (a:=14661795840) (b:=14662563105) (c:=14663147520) (lo:=655739723) (mid:=655772512) (hi:=655797483) (u:=32789) (v:=24971) b432_440 b440_448 (c432 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c436 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662164480=655755580 :=
  positive_midpoint (a:=14661795840) (b:=14662164480) (c:=14662563105) (lo:=655739723) (mid:=655755580) (hi:=655772512) (u:=15857) (v:=16932) b432_436 b436_440 (c432 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c434 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661961155=655746850 :=
  positive_midpoint (a:=14661795840) (b:=14661961155) (c:=14662164480) (lo:=655739723) (mid:=655746850) (hi:=655755580) (u:=7127) (v:=8730) b432_434 b434_436 (c432 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c433 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14661918720=655745028 :=
  positive_midpoint (a:=14661795840) (b:=14661918720) (c:=14661961155) (lo:=655739723) (mid:=655745028) (hi:=655746850) (u:=5305) (v:=1822) delta432 delta433 (c432 h0 h1) (c434 h0 h1) (by decide) (by decide)
theorem c435 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662041600=655750293 :=
  positive_midpoint (a:=14661961155) (b:=14662041600) (c:=14662164480) (lo:=655746850) (mid:=655750293) (hi:=655755580) (u:=3443) (v:=5287) delta434 delta435 (c434 h0 h1) (c436 h0 h1) (by decide) (by decide)
theorem c438 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662410240=655766064 :=
  positive_midpoint (a:=14662164480) (b:=14662410240) (c:=14662563105) (lo:=655755580) (mid:=655766064) (hi:=655772512) (u:=10484) (v:=6448) b436_438 b438_440 (c436 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c437 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662287360=655760794 :=
  positive_midpoint (a:=14662164480) (b:=14662287360) (c:=14662410240) (lo:=655755580) (mid:=655760794) (hi:=655766064) (u:=5214) (v:=5270) delta436 delta437 (c436 h0 h1) (c438 h0 h1) (by decide) (by decide)
theorem c439 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662533120=655771262 :=
  positive_midpoint (a:=14662410240) (b:=14662533120) (c:=14662563105) (lo:=655766064) (mid:=655771262) (hi:=655772512) (u:=5198) (v:=1250) delta438 delta439 (c438 h0 h1) (c440 h0 h1) (by decide) (by decide)
theorem c444 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662821098=655783481 :=
  positive_midpoint (a:=14662563105) (b:=14662821098) (c:=14663147520) (lo:=655772512) (mid:=655783481) (hi:=655797483) (u:=10969) (v:=14002) b440_444 b444_448 (c440 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c442 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662735099=655779853 :=
  positive_midpoint (a:=14662563105) (b:=14662735099) (c:=14662821098) (lo:=655772512) (mid:=655779853) (hi:=655783481) (u:=7341) (v:=3628) b440_442 b442_444 (c440 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c441 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662656000=655776492 :=
  positive_midpoint (a:=14662563105) (b:=14662656000) (c:=14662735099) (lo:=655772512) (mid:=655776492) (hi:=655779853) (u:=3980) (v:=3361) delta440 delta441 (c440 h0 h1) (c442 h0 h1) (by decide) (by decide)
theorem c443 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662778880=655781704 :=
  positive_midpoint (a:=14662735099) (b:=14662778880) (c:=14662821098) (lo:=655779853) (mid:=655781704) (hi:=655783481) (u:=1851) (v:=1777) delta442 delta443 (c442 h0 h1) (c444 h0 h1) (by decide) (by decide)
theorem c446 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14663024640=655792238 :=
  positive_midpoint (a:=14662821098) (b:=14663024640) (c:=14663147520) (lo:=655783481) (mid:=655792238) (hi:=655797483) (u:=8757) (v:=5245) b444_446 b446_448 (c444 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem c445 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14662901760=655786947 :=
  positive_midpoint (a:=14662821098) (b:=14662901760) (c:=14663024640) (lo:=655783481) (mid:=655786947) (hi:=655792238) (u:=3466) (v:=5291) delta444 delta445 (c444 h0 h1) (c446 h0 h1) (by decide) (by decide)
theorem c447 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14663122102=655796428 :=
  positive_midpoint (a:=14663024640) (b:=14663122102) (c:=14663147520) (lo:=655792238) (mid:=655796428) (hi:=655797483) (u:=4190) (v:=1055) delta446 delta447 (c446 h0 h1) (c448 h0 h1) (by decide) (by decide)
theorem rank682237FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14657662952:ℕ).primeCounting=655563227 := c386 h0 h1
theorem rank682229FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14657834832:ℕ).primeCounting=655570617 := c388 h0 h1
theorem rank682219FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14658049687:ℕ).primeCounting=655579821 := c391 h0 h1
theorem rank682207FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14658307522:ℕ).primeCounting=655590894 := c394 h0 h1
theorem rank682183FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14658823218:ℕ).primeCounting=655612933 := c399 h0 h1
theorem rank682153FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14659467890:ℕ).primeCounting=655640349 := c406 h0 h1
theorem rank682151FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14659510870:ℕ).primeCounting=655642178 := c407 h0 h1
theorem rank682147FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14659596831:ℕ).primeCounting=655645850 := c409 h0 h1
theorem rank682141FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14659725775:ℕ).primeCounting=655651341 := c411 h0 h1
theorem rank682079FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14661058323:ℕ).primeCounting=655708186 := c422 h0 h1
theorem rank682069FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14661273272:ℕ).primeCounting=655717326 := c425 h0 h1
theorem rank682063FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14661402245:ℕ).primeCounting=655722846 := c427 h0 h1
theorem rank682049FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14661703191:ℕ).primeCounting=655735803 := c431 h0 h1
theorem rank682037FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14661961154:ℕ).primeCounting=655746850 := c434 h0 h1
theorem rank682009FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14662563104:ℕ).primeCounting=655772512 := c440 h0 h1
theorem rank682001FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14662735098:ℕ).primeCounting=655779853 := c442 h0 h1
theorem rank681997FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14662821097:ℕ).primeCounting=655783481 := c444 h0 h1
theorem rank681983FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14663122101:ℕ).primeCounting=655796428 := c447 h0 h1
end ConfirmedCensus14623825920To15127142400
