module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28716687360To29220003840Boundaries
import ConfirmedCensus28716687360To29220003840Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28716687360To29220003840
theorem c288 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748144640=1248070991 :=
  positive_midpoint (a:=28744635533) (b:=28748144640) (c:=28751831040) (lo:=1247925366) (mid:=1248070991) (hi:=1248224176) (u:=145625) (v:=153185) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746301440=1247994580 :=
  positive_midpoint (a:=28744635533) (b:=28746301440) (c:=28748144640) (lo:=1247925366) (mid:=1247994580) (hi:=1248070991) (u:=69214) (v:=76411) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745441280=1247958861 :=
  positive_midpoint (a:=28744635533) (b:=28745441280) (c:=28746301440) (lo:=1247925366) (mid:=1247958861) (hi:=1247994580) (u:=33495) (v:=35719) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28744966038=1247939128 :=
  positive_midpoint (a:=28744635533) (b:=28744966038) (c:=28745441280) (lo:=1247925366) (mid:=1247939128) (hi:=1247958861) (u:=13762) (v:=19733) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28744826880=1247933346 :=
  positive_midpoint (a:=28744635533) (b:=28744826880) (c:=28744966038) (lo:=1247925366) (mid:=1247933346) (hi:=1247939128) (u:=7980) (v:=5782) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28744704000=1247928236 :=
  positive_midpoint (a:=28744635533) (b:=28744704000) (c:=28744826880) (lo:=1247925366) (mid:=1247928236) (hi:=1247933346) (u:=2870) (v:=5110) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28744949760=1247938436 :=
  positive_midpoint (a:=28744826880) (b:=28744949760) (c:=28744966038) (lo:=1247933346) (mid:=1247938436) (hi:=1247939128) (u:=5090) (v:=692) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745195520=1247948619 :=
  positive_midpoint (a:=28744966038) (b:=28745195520) (c:=28745441280) (lo:=1247939128) (mid:=1247948619) (hi:=1247958861) (u:=9491) (v:=10242) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745072640=1247943572 :=
  positive_midpoint (a:=28744966038) (b:=28745072640) (c:=28745195520) (lo:=1247939128) (mid:=1247943572) (hi:=1247948619) (u:=4444) (v:=5047) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745318400=1247953718 :=
  positive_midpoint (a:=28745195520) (b:=28745318400) (c:=28745441280) (lo:=1247948619) (mid:=1247953718) (hi:=1247958861) (u:=5099) (v:=5143) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745932800=1247979299 :=
  positive_midpoint (a:=28745441280) (b:=28745932800) (c:=28746301440) (lo:=1247958861) (mid:=1247979299) (hi:=1247994580) (u:=20438) (v:=15281) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745687040=1247969072 :=
  positive_midpoint (a:=28745441280) (b:=28745687040) (c:=28745932800) (lo:=1247958861) (mid:=1247969072) (hi:=1247979299) (u:=10211) (v:=10227) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745564160=1247963984 :=
  positive_midpoint (a:=28745441280) (b:=28745564160) (c:=28745687040) (lo:=1247958861) (mid:=1247963984) (hi:=1247969072) (u:=5123) (v:=5088) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28745809920=1247974176 :=
  positive_midpoint (a:=28745687040) (b:=28745809920) (c:=28745932800) (lo:=1247969072) (mid:=1247974176) (hi:=1247979299) (u:=5104) (v:=5123) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746122867=1247987254 :=
  positive_midpoint (a:=28745932800) (b:=28746122867) (c:=28746301440) (lo:=1247979299) (mid:=1247987254) (hi:=1247994580) (u:=7955) (v:=7326) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746055680=1247984481 :=
  positive_midpoint (a:=28745932800) (b:=28746055680) (c:=28746122867) (lo:=1247979299) (mid:=1247984481) (hi:=1247987254) (u:=5182) (v:=2773) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746178560=1247989530 :=
  positive_midpoint (a:=28746122867) (b:=28746178560) (c:=28746301440) (lo:=1247987254) (mid:=1247989530) (hi:=1247994580) (u:=2276) (v:=5050) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747284480=1248035251 :=
  positive_midpoint (a:=28746301440) (b:=28747284480) (c:=28748144640) (lo:=1247994580) (mid:=1248035251) (hi:=1248070991) (u:=40671) (v:=35740) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746792960=1248014916 :=
  positive_midpoint (a:=28746301440) (b:=28746792960) (c:=28747284480) (lo:=1247994580) (mid:=1248014916) (hi:=1248035251) (u:=20336) (v:=20335) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746547200=1248004753 :=
  positive_midpoint (a:=28746301440) (b:=28746547200) (c:=28746792960) (lo:=1247994580) (mid:=1248004753) (hi:=1248014916) (u:=10173) (v:=10163) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746424320=1247999655 :=
  positive_midpoint (a:=28746301440) (b:=28746424320) (c:=28746547200) (lo:=1247994580) (mid:=1247999655) (hi:=1248004753) (u:=5075) (v:=5098) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746670080=1248009901 :=
  positive_midpoint (a:=28746547200) (b:=28746670080) (c:=28746792960) (lo:=1248004753) (mid:=1248009901) (hi:=1248014916) (u:=5148) (v:=5015) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747038720=1248025091 :=
  positive_midpoint (a:=28746792960) (b:=28747038720) (c:=28747284480) (lo:=1248014916) (mid:=1248025091) (hi:=1248035251) (u:=10175) (v:=10160) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28746915840=1248020054 :=
  positive_midpoint (a:=28746792960) (b:=28746915840) (c:=28747038720) (lo:=1248014916) (mid:=1248020054) (hi:=1248025091) (u:=5138) (v:=5037) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747161600=1248030152 :=
  positive_midpoint (a:=28747038720) (b:=28747161600) (c:=28747284480) (lo:=1248025091) (mid:=1248030152) (hi:=1248035251) (u:=5061) (v:=5099) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747776000=1248055700 :=
  positive_midpoint (a:=28747284480) (b:=28747776000) (c:=28748144640) (lo:=1248035251) (mid:=1248055700) (hi:=1248070991) (u:=20449) (v:=15291) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747530240=1248045475 :=
  positive_midpoint (a:=28747284480) (b:=28747530240) (c:=28747776000) (lo:=1248035251) (mid:=1248045475) (hi:=1248055700) (u:=10224) (v:=10225) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747407360=1248040379 :=
  positive_midpoint (a:=28747284480) (b:=28747407360) (c:=28747530240) (lo:=1248035251) (mid:=1248040379) (hi:=1248045475) (u:=5128) (v:=5096) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747653120=1248050575 :=
  positive_midpoint (a:=28747530240) (b:=28747653120) (c:=28747776000) (lo:=1248045475) (mid:=1248050575) (hi:=1248055700) (u:=5100) (v:=5125) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748021760=1248065918 :=
  positive_midpoint (a:=28747776000) (b:=28748021760) (c:=28748144640) (lo:=1248055700) (mid:=1248065918) (hi:=1248070991) (u:=10218) (v:=5073) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28747898880=1248060799 :=
  positive_midpoint (a:=28747776000) (b:=28747898880) (c:=28748021760) (lo:=1248055700) (mid:=1248060799) (hi:=1248065918) (u:=5099) (v:=5119) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748106219=1248069383 :=
  positive_midpoint (a:=28748021760) (b:=28748106219) (c:=28748144640) (lo:=1248065918) (mid:=1248069383) (hi:=1248070991) (u:=3465) (v:=1608) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750110720=1248152653 :=
  positive_midpoint (a:=28748144640) (b:=28750110720) (c:=28751831040) (lo:=1248070991) (mid:=1248152653) (hi:=1248224176) (u:=81662) (v:=71523) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749127680=1248111674 :=
  positive_midpoint (a:=28748144640) (b:=28749127680) (c:=28750110720) (lo:=1248070991) (mid:=1248111674) (hi:=1248152653) (u:=40683) (v:=40979) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748636160=1248091567 :=
  positive_midpoint (a:=28748144640) (b:=28748636160) (c:=28749127680) (lo:=1248070991) (mid:=1248091567) (hi:=1248111674) (u:=20576) (v:=20107) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748390400=1248081261 :=
  positive_midpoint (a:=28748144640) (b:=28748390400) (c:=28748636160) (lo:=1248070991) (mid:=1248081261) (hi:=1248091567) (u:=10270) (v:=10306) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748267520=1248076136 :=
  positive_midpoint (a:=28748144640) (b:=28748267520) (c:=28748390400) (lo:=1248070991) (mid:=1248076136) (hi:=1248081261) (u:=5145) (v:=5125) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748513280=1248086385 :=
  positive_midpoint (a:=28748390400) (b:=28748513280) (c:=28748636160) (lo:=1248081261) (mid:=1248086385) (hi:=1248091567) (u:=5124) (v:=5182) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748881920=1248101662 :=
  positive_midpoint (a:=28748636160) (b:=28748881920) (c:=28749127680) (lo:=1248091567) (mid:=1248101662) (hi:=1248111674) (u:=10095) (v:=10012) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28748759040=1248096645 :=
  positive_midpoint (a:=28748636160) (b:=28748759040) (c:=28748881920) (lo:=1248091567) (mid:=1248096645) (hi:=1248101662) (u:=5078) (v:=5017) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749004800=1248106651 :=
  positive_midpoint (a:=28748881920) (b:=28749004800) (c:=28749127680) (lo:=1248101662) (mid:=1248106651) (hi:=1248111674) (u:=4989) (v:=5023) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749619200=1248132072 :=
  positive_midpoint (a:=28749127680) (b:=28749619200) (c:=28750110720) (lo:=1248111674) (mid:=1248132072) (hi:=1248152653) (u:=20398) (v:=20581) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749373440=1248121828 :=
  positive_midpoint (a:=28749127680) (b:=28749373440) (c:=28749619200) (lo:=1248111674) (mid:=1248121828) (hi:=1248132072) (u:=10154) (v:=10244) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749250560=1248116752 :=
  positive_midpoint (a:=28749127680) (b:=28749250560) (c:=28749373440) (lo:=1248111674) (mid:=1248116752) (hi:=1248121828) (u:=5078) (v:=5076) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749496320=1248126917 :=
  positive_midpoint (a:=28749373440) (b:=28749496320) (c:=28749619200) (lo:=1248121828) (mid:=1248126917) (hi:=1248132072) (u:=5089) (v:=5155) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749864960=1248142348 :=
  positive_midpoint (a:=28749619200) (b:=28749864960) (c:=28750110720) (lo:=1248132072) (mid:=1248142348) (hi:=1248152653) (u:=10276) (v:=10305) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749742080=1248137197 :=
  positive_midpoint (a:=28749619200) (b:=28749742080) (c:=28749864960) (lo:=1248132072) (mid:=1248137197) (hi:=1248142348) (u:=5125) (v:=5151) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28749987840=1248147509 :=
  positive_midpoint (a:=28749864960) (b:=28749987840) (c:=28750110720) (lo:=1248142348) (mid:=1248147509) (hi:=1248152653) (u:=5161) (v:=5144) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750970880=1248188413 :=
  positive_midpoint (a:=28750110720) (b:=28750970880) (c:=28751831040) (lo:=1248152653) (mid:=1248188413) (hi:=1248224176) (u:=35760) (v:=35763) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750479360=1248168011 :=
  positive_midpoint (a:=28750110720) (b:=28750479360) (c:=28750970880) (lo:=1248152653) (mid:=1248168011) (hi:=1248188413) (u:=15358) (v:=20402) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750356480=1248162898 :=
  positive_midpoint (a:=28750110720) (b:=28750356480) (c:=28750479360) (lo:=1248152653) (mid:=1248162898) (hi:=1248168011) (u:=10245) (v:=5113) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750233600=1248157828 :=
  positive_midpoint (a:=28750110720) (b:=28750233600) (c:=28750356480) (lo:=1248152653) (mid:=1248157828) (hi:=1248162898) (u:=5175) (v:=5070) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750420475=1248165592 :=
  positive_midpoint (a:=28750356480) (b:=28750420475) (c:=28750479360) (lo:=1248162898) (mid:=1248165592) (hi:=1248168011) (u:=2694) (v:=2419) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750725120=1248178182 :=
  positive_midpoint (a:=28750479360) (b:=28750725120) (c:=28750970880) (lo:=1248168011) (mid:=1248178182) (hi:=1248188413) (u:=10171) (v:=10231) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750602240=1248173072 :=
  positive_midpoint (a:=28750479360) (b:=28750602240) (c:=28750725120) (lo:=1248168011) (mid:=1248173072) (hi:=1248178182) (u:=5061) (v:=5110) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28750848000=1248183380 :=
  positive_midpoint (a:=28750725120) (b:=28750848000) (c:=28750970880) (lo:=1248178182) (mid:=1248183380) (hi:=1248188413) (u:=5198) (v:=5033) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751339520=1248203874 :=
  positive_midpoint (a:=28750970880) (b:=28751339520) (c:=28751831040) (lo:=1248188413) (mid:=1248203874) (hi:=1248224176) (u:=15461) (v:=20302) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751093760=1248193609 :=
  positive_midpoint (a:=28750970880) (b:=28751093760) (c:=28751339520) (lo:=1248188413) (mid:=1248193609) (hi:=1248203874) (u:=5196) (v:=10265) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751081760=1248193103 :=
  positive_midpoint (a:=28750970880) (b:=28751081760) (c:=28751093760) (lo:=1248188413) (mid:=1248193103) (hi:=1248193609) (u:=4690) (v:=506) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751216640=1248198786 :=
  positive_midpoint (a:=28751093760) (b:=28751216640) (c:=28751339520) (lo:=1248193609) (mid:=1248198786) (hi:=1248203874) (u:=5177) (v:=5088) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751585280=1248213973 :=
  positive_midpoint (a:=28751339520) (b:=28751585280) (c:=28751831040) (lo:=1248203874) (mid:=1248213973) (hi:=1248224176) (u:=10099) (v:=10203) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751462400=1248208926 :=
  positive_midpoint (a:=28751339520) (b:=28751462400) (c:=28751585280) (lo:=1248203874) (mid:=1248208926) (hi:=1248213973) (u:=5052) (v:=5047) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : Nat.count Nat.Prime 28751708160=1248219105 :=
  positive_midpoint (a:=28751585280) (b:=28751708160) (c:=28751831040) (lo:=1248213973) (mid:=1248219105) (hi:=1248224176) (u:=5132) (v:=5071) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank347891FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28744635532:ℕ).primeCounting=1247925366 := c256 h0 h1
theorem rank347887FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28744966037:ℕ).primeCounting=1247939128 := c260 h0 h1
theorem rank347873FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28746122866:ℕ).primeCounting=1247987254 := c270 h0 h1
theorem rank347849FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28748106218:ℕ).primeCounting=1248069383 := c287 h0 h1
theorem rank347821FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28750420474:ℕ).primeCounting=1248165592 := c307 h0 h1
theorem rank347813FromCounts (h0 : Nat.count Nat.Prime 28716687360=1246764152) (h1 : Nat.count Nat.Prime 29220003840=1267657562) : (28751081759:ℕ).primeCounting=1248193103 := c313 h0 h1
end ConfirmedCensus28716687360To29220003840
