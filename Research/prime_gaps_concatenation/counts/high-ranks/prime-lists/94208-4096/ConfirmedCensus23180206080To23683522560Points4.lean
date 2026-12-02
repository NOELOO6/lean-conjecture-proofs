module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c288 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209697280=1017096290 :=
  positive_midpoint (a:=23206748160) (b:=23209697280) (c:=23212892160) (lo:=1016973153) (mid:=1017096290) (hi:=1017229756) (u:=123137) (v:=133466) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208156275=1017032089 :=
  positive_midpoint (a:=23206748160) (b:=23208156275) (c:=23209697280) (lo:=1016973153) (mid:=1017032089) (hi:=1017096290) (u:=58936) (v:=64201) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207402234=1017000541 :=
  positive_midpoint (a:=23206748160) (b:=23207402234) (c:=23208156275) (lo:=1016973153) (mid:=1017000541) (hi:=1017032089) (u:=27388) (v:=31548) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206993920=1016983468 :=
  positive_midpoint (a:=23206748160) (b:=23206993920) (c:=23207402234) (lo:=1016973153) (mid:=1016983468) (hi:=1017000541) (u:=10315) (v:=17073) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206863662=1016978012 :=
  positive_midpoint (a:=23206748160) (b:=23206863662) (c:=23206993920) (lo:=1016973153) (mid:=1016978012) (hi:=1016983468) (u:=4859) (v:=5456) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206755951=1016973489 :=
  positive_midpoint (a:=23206748160) (b:=23206755951) (c:=23206863662) (lo:=1016973153) (mid:=1016973489) (hi:=1016978012) (u:=336) (v:=4523) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206871040=1016978325 :=
  positive_midpoint (a:=23206863662) (b:=23206871040) (c:=23206993920) (lo:=1016978012) (mid:=1016978325) (hi:=1016983468) (u:=313) (v:=5143) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207239680=1016993796 :=
  positive_midpoint (a:=23206993920) (b:=23207239680) (c:=23207402234) (lo:=1016983468) (mid:=1016993796) (hi:=1017000541) (u:=10328) (v:=6745) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207116800=1016988636 :=
  positive_midpoint (a:=23206993920) (b:=23207116800) (c:=23207239680) (lo:=1016983468) (mid:=1016988636) (hi:=1016993796) (u:=5168) (v:=5160) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207362560=1016998873 :=
  positive_midpoint (a:=23207239680) (b:=23207362560) (c:=23207402234) (lo:=1016993796) (mid:=1016998873) (hi:=1017000541) (u:=5077) (v:=1668) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207731200=1017014366 :=
  positive_midpoint (a:=23207402234) (b:=23207731200) (c:=23208156275) (lo:=1017000541) (mid:=1017014366) (hi:=1017032089) (u:=13825) (v:=17723) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207608320=1017009159 :=
  positive_midpoint (a:=23207402234) (b:=23207608320) (c:=23207731200) (lo:=1017000541) (mid:=1017009159) (hi:=1017014366) (u:=8618) (v:=5207) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207485440=1017003971 :=
  positive_midpoint (a:=23207402234) (b:=23207485440) (c:=23207608320) (lo:=1017000541) (mid:=1017003971) (hi:=1017009159) (u:=3430) (v:=5188) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207725388=1017014122 :=
  positive_midpoint (a:=23207608320) (b:=23207725388) (c:=23207731200) (lo:=1017009159) (mid:=1017014122) (hi:=1017014366) (u:=4963) (v:=244) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207976960=1017024572 :=
  positive_midpoint (a:=23207731200) (b:=23207976960) (c:=23208156275) (lo:=1017014366) (mid:=1017024572) (hi:=1017032089) (u:=10206) (v:=7517) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23207854080=1017019448 :=
  positive_midpoint (a:=23207731200) (b:=23207854080) (c:=23207976960) (lo:=1017014366) (mid:=1017019448) (hi:=1017024572) (u:=5082) (v:=5124) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208099840=1017029719 :=
  positive_midpoint (a:=23207976960) (b:=23208099840) (c:=23208156275) (lo:=1017024572) (mid:=1017029719) (hi:=1017032089) (u:=5147) (v:=2370) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208837120=1017060458 :=
  positive_midpoint (a:=23208156275) (b:=23208837120) (c:=23209697280) (lo:=1017032089) (mid:=1017060458) (hi:=1017096290) (u:=28369) (v:=35832) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208468480=1017045166 :=
  positive_midpoint (a:=23208156275) (b:=23208468480) (c:=23208837120) (lo:=1017032089) (mid:=1017045166) (hi:=1017060458) (u:=13077) (v:=15292) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208345600=1017039965 :=
  positive_midpoint (a:=23208156275) (b:=23208345600) (c:=23208468480) (lo:=1017032089) (mid:=1017039965) (hi:=1017045166) (u:=7876) (v:=5201) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208222720=1017034846 :=
  positive_midpoint (a:=23208156275) (b:=23208222720) (c:=23208345600) (lo:=1017032089) (mid:=1017034846) (hi:=1017039965) (u:=2757) (v:=5119) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208371724=1017041069 :=
  positive_midpoint (a:=23208345600) (b:=23208371724) (c:=23208468480) (lo:=1017039965) (mid:=1017041069) (hi:=1017045166) (u:=1104) (v:=4097) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208694906=1017054609 :=
  positive_midpoint (a:=23208468480) (b:=23208694906) (c:=23208837120) (lo:=1017045166) (mid:=1017054609) (hi:=1017060458) (u:=9443) (v:=5849) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208591360=1017050290 :=
  positive_midpoint (a:=23208468480) (b:=23208591360) (c:=23208694906) (lo:=1017045166) (mid:=1017050290) (hi:=1017054609) (u:=5124) (v:=4319) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208714240=1017055382 :=
  positive_midpoint (a:=23208694906) (b:=23208714240) (c:=23208837120) (lo:=1017054609) (mid:=1017055382) (hi:=1017060458) (u:=773) (v:=5076) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209328640=1017080930 :=
  positive_midpoint (a:=23208837120) (b:=23209328640) (c:=23209697280) (lo:=1017060458) (mid:=1017080930) (hi:=1017096290) (u:=20472) (v:=15360) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209082880=1017070707 :=
  positive_midpoint (a:=23208837120) (b:=23209082880) (c:=23209328640) (lo:=1017060458) (mid:=1017070707) (hi:=1017080930) (u:=10249) (v:=10223) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23208960000=1017065555 :=
  positive_midpoint (a:=23208837120) (b:=23208960000) (c:=23209082880) (lo:=1017060458) (mid:=1017065555) (hi:=1017070707) (u:=5097) (v:=5152) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209205760=1017075827 :=
  positive_midpoint (a:=23209082880) (b:=23209205760) (c:=23209328640) (lo:=1017070707) (mid:=1017075827) (hi:=1017080930) (u:=5120) (v:=5103) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209451520=1017086074 :=
  positive_midpoint (a:=23209328640) (b:=23209451520) (c:=23209697280) (lo:=1017080930) (mid:=1017086074) (hi:=1017096290) (u:=5144) (v:=10216) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209341296=1017081492 :=
  positive_midpoint (a:=23209328640) (b:=23209341296) (c:=23209451520) (lo:=1017080930) (mid:=1017081492) (hi:=1017086074) (u:=562) (v:=4582) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209574400=1017091187 :=
  positive_midpoint (a:=23209451520) (b:=23209574400) (c:=23209697280) (lo:=1017086074) (mid:=1017091187) (hi:=1017096290) (u:=5113) (v:=5103) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211388436=1017167044 :=
  positive_midpoint (a:=23209697280) (b:=23211388436) (c:=23212892160) (lo:=1017096290) (mid:=1017167044) (hi:=1017229756) (u:=70754) (v:=62712) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210434560=1017127220 :=
  positive_midpoint (a:=23209697280) (b:=23210434560) (c:=23211388436) (lo:=1017096290) (mid:=1017127220) (hi:=1017167044) (u:=30930) (v:=39824) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210095464=1017112989 :=
  positive_midpoint (a:=23209697280) (b:=23210095464) (c:=23210434560) (lo:=1017096290) (mid:=1017112989) (hi:=1017127220) (u:=16699) (v:=14231) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209943040=1017106500 :=
  positive_midpoint (a:=23209697280) (b:=23209943040) (c:=23210095464) (lo:=1017096290) (mid:=1017106500) (hi:=1017112989) (u:=10210) (v:=6489) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23209820160=1017101370 :=
  positive_midpoint (a:=23209697280) (b:=23209820160) (c:=23209943040) (lo:=1017096290) (mid:=1017101370) (hi:=1017106500) (u:=5080) (v:=5130) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210065920=1017111733 :=
  positive_midpoint (a:=23209943040) (b:=23210065920) (c:=23210095464) (lo:=1017106500) (mid:=1017111733) (hi:=1017112989) (u:=5233) (v:=1256) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210311680=1017122012 :=
  positive_midpoint (a:=23210095464) (b:=23210311680) (c:=23210434560) (lo:=1017112989) (mid:=1017122012) (hi:=1017127220) (u:=9023) (v:=5208) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210188800=1017116845 :=
  positive_midpoint (a:=23210095464) (b:=23210188800) (c:=23210311680) (lo:=1017112989) (mid:=1017116845) (hi:=1017122012) (u:=3856) (v:=5167) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210418693=1017126589 :=
  positive_midpoint (a:=23210311680) (b:=23210418693) (c:=23210434560) (lo:=1017122012) (mid:=1017126589) (hi:=1017127220) (u:=4577) (v:=631) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210926080=1017147702 :=
  positive_midpoint (a:=23210434560) (b:=23210926080) (c:=23211388436) (lo:=1017127220) (mid:=1017147702) (hi:=1017167044) (u:=20482) (v:=19342) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210680320=1017137589 :=
  positive_midpoint (a:=23210434560) (b:=23210680320) (c:=23210926080) (lo:=1017127220) (mid:=1017137589) (hi:=1017147702) (u:=10369) (v:=10113) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210557440=1017132393 :=
  positive_midpoint (a:=23210434560) (b:=23210557440) (c:=23210680320) (lo:=1017127220) (mid:=1017132393) (hi:=1017137589) (u:=5173) (v:=5196) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23210803200=1017142602 :=
  positive_midpoint (a:=23210680320) (b:=23210803200) (c:=23210926080) (lo:=1017137589) (mid:=1017142602) (hi:=1017147702) (u:=5013) (v:=5100) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211171840=1017157977 :=
  positive_midpoint (a:=23210926080) (b:=23211171840) (c:=23211388436) (lo:=1017147702) (mid:=1017157977) (hi:=1017167044) (u:=10275) (v:=9067) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211048960=1017152816 :=
  positive_midpoint (a:=23210926080) (b:=23211048960) (c:=23211171840) (lo:=1017147702) (mid:=1017152816) (hi:=1017157977) (u:=5114) (v:=5161) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211294720=1017163126 :=
  positive_midpoint (a:=23211171840) (b:=23211294720) (c:=23211388436) (lo:=1017157977) (mid:=1017163126) (hi:=1017167044) (u:=5149) (v:=3918) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212034976=1017194059 :=
  positive_midpoint (a:=23211388436) (b:=23212034976) (c:=23212892160) (lo:=1017167044) (mid:=1017194059) (hi:=1017229756) (u:=27015) (v:=35697) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211663360=1017178525 :=
  positive_midpoint (a:=23211388436) (b:=23211663360) (c:=23212034976) (lo:=1017167044) (mid:=1017178525) (hi:=1017194059) (u:=11481) (v:=15534) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211540480=1017173420 :=
  positive_midpoint (a:=23211388436) (b:=23211540480) (c:=23211663360) (lo:=1017167044) (mid:=1017173420) (hi:=1017178525) (u:=6376) (v:=5105) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211417600=1017168263 :=
  positive_midpoint (a:=23211388436) (b:=23211417600) (c:=23211540480) (lo:=1017167044) (mid:=1017168263) (hi:=1017173420) (u:=1219) (v:=5157) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211603946=1017176091 :=
  positive_midpoint (a:=23211540480) (b:=23211603946) (c:=23211663360) (lo:=1017173420) (mid:=1017176091) (hi:=1017178525) (u:=2671) (v:=2434) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211909120=1017188773 :=
  positive_midpoint (a:=23211663360) (b:=23211909120) (c:=23212034976) (lo:=1017178525) (mid:=1017188773) (hi:=1017194059) (u:=10248) (v:=5286) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23211786240=1017183635 :=
  positive_midpoint (a:=23211663360) (b:=23211786240) (c:=23211909120) (lo:=1017178525) (mid:=1017183635) (hi:=1017188773) (u:=5110) (v:=5138) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212032000=1017193953 :=
  positive_midpoint (a:=23211909120) (b:=23212032000) (c:=23212034976) (lo:=1017188773) (mid:=1017193953) (hi:=1017194059) (u:=5180) (v:=106) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212523520=1017214485 :=
  positive_midpoint (a:=23212034976) (b:=23212523520) (c:=23212892160) (lo:=1017194059) (mid:=1017214485) (hi:=1017229756) (u:=20426) (v:=15271) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212277760=1017204202 :=
  positive_midpoint (a:=23212034976) (b:=23212277760) (c:=23212523520) (lo:=1017194059) (mid:=1017204202) (hi:=1017214485) (u:=10143) (v:=10283) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212154880=1017199079 :=
  positive_midpoint (a:=23212034976) (b:=23212154880) (c:=23212277760) (lo:=1017194059) (mid:=1017199079) (hi:=1017204202) (u:=5020) (v:=5123) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212400640=1017209379 :=
  positive_midpoint (a:=23212277760) (b:=23212400640) (c:=23212523520) (lo:=1017204202) (mid:=1017209379) (hi:=1017214485) (u:=5177) (v:=5106) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212681553=1017221046 :=
  positive_midpoint (a:=23212523520) (b:=23212681553) (c:=23212892160) (lo:=1017214485) (mid:=1017221046) (hi:=1017229756) (u:=6561) (v:=8710) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212646400=1017219601 :=
  positive_midpoint (a:=23212523520) (b:=23212646400) (c:=23212681553) (lo:=1017214485) (mid:=1017219601) (hi:=1017221046) (u:=5116) (v:=1445) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23212769280=1017224604 :=
  positive_midpoint (a:=23212681553) (b:=23212769280) (c:=23212892160) (lo:=1017221046) (mid:=1017224604) (hi:=1017229756) (u:=3558) (v:=5152) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank430909FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23206755950:ℕ).primeCounting=1016973489 := c257 h0 h1
theorem rank430907FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23206863661:ℕ).primeCounting=1016978012 := c258 h0 h1
theorem rank430897FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23207402233:ℕ).primeCounting=1017000541 := c264 h0 h1
theorem rank430891FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23207725387:ℕ).primeCounting=1017014122 := c267 h0 h1
theorem rank430883FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23208156274:ℕ).primeCounting=1017032089 := c272 h0 h1
theorem rank430879FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23208371723:ℕ).primeCounting=1017041069 := c275 h0 h1
theorem rank430873FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23208694905:ℕ).primeCounting=1017054609 := c278 h0 h1
theorem rank430861FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23209341295:ℕ).primeCounting=1017081492 := c285 h0 h1
theorem rank430847FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23210095463:ℕ).primeCounting=1017112989 := c292 h0 h1
theorem rank430841FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23210418692:ℕ).primeCounting=1017126589 := c295 h0 h1
theorem rank430823FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23211388435:ℕ).primeCounting=1017167044 := c304 h0 h1
theorem rank430819FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23211603945:ℕ).primeCounting=1017176091 := c307 h0 h1
theorem rank430811FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23212034975:ℕ).primeCounting=1017194059 := c312 h0 h1
theorem rank430799FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23212681552:ℕ).primeCounting=1017221046 := c318 h0 h1
end ConfirmedCensus23180206080To23683522560
