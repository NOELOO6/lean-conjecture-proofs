module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25193472000To25696788480Boundaries
import ConfirmedCensus25193472000To25696788480Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25193472000To25696788480
theorem c288 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224806400=1101375242 :=
  positive_midpoint (a:=25221365760) (b:=25224806400) (c:=25228379910) (lo:=1101231767) (mid:=1101375242) (hi:=1101524669) (u:=143475) (v:=149427) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223208960=1101308523 :=
  positive_midpoint (a:=25221365760) (b:=25223208960) (c:=25224806400) (lo:=1101231767) (mid:=1101308523) (hi:=1101375242) (u:=76756) (v:=66719) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222225920=1101267621 :=
  positive_midpoint (a:=25221365760) (b:=25222225920) (c:=25223208960) (lo:=1101231767) (mid:=1101267621) (hi:=1101308523) (u:=35854) (v:=40902) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221857280=1101252260 :=
  positive_midpoint (a:=25221365760) (b:=25221857280) (c:=25222225920) (lo:=1101231767) (mid:=1101252260) (hi:=1101267621) (u:=20493) (v:=15361) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221611520=1101241953 :=
  positive_midpoint (a:=25221365760) (b:=25221611520) (c:=25221857280) (lo:=1101231767) (mid:=1101241953) (hi:=1101252260) (u:=10186) (v:=10307) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221488640=1101236901 :=
  positive_midpoint (a:=25221365760) (b:=25221488640) (c:=25221611520) (lo:=1101231767) (mid:=1101236901) (hi:=1101241953) (u:=5134) (v:=5052) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221734400=1101247087 :=
  positive_midpoint (a:=25221611520) (b:=25221734400) (c:=25221857280) (lo:=1101241953) (mid:=1101247087) (hi:=1101252260) (u:=5134) (v:=5173) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222016803=1101258999 :=
  positive_midpoint (a:=25221857280) (b:=25222016803) (c:=25222225920) (lo:=1101252260) (mid:=1101258999) (hi:=1101267621) (u:=6739) (v:=8622) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25221980160=1101257440 :=
  positive_midpoint (a:=25221857280) (b:=25221980160) (c:=25222016803) (lo:=1101252260) (mid:=1101257440) (hi:=1101258999) (u:=5180) (v:=1559) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222103040=1101262580 :=
  positive_midpoint (a:=25222016803) (b:=25222103040) (c:=25222225920) (lo:=1101258999) (mid:=1101262580) (hi:=1101267621) (u:=3581) (v:=5041) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222717440=1101288216 :=
  positive_midpoint (a:=25222225920) (b:=25222717440) (c:=25223208960) (lo:=1101267621) (mid:=1101288216) (hi:=1101308523) (u:=20595) (v:=20307) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222471680=1101277989 :=
  positive_midpoint (a:=25222225920) (b:=25222471680) (c:=25222717440) (lo:=1101267621) (mid:=1101277989) (hi:=1101288216) (u:=10368) (v:=10227) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222348800=1101272777 :=
  positive_midpoint (a:=25222225920) (b:=25222348800) (c:=25222471680) (lo:=1101267621) (mid:=1101272777) (hi:=1101277989) (u:=5156) (v:=5212) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222594560=1101283115 :=
  positive_midpoint (a:=25222471680) (b:=25222594560) (c:=25222717440) (lo:=1101277989) (mid:=1101283115) (hi:=1101288216) (u:=5126) (v:=5101) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222963200=1101298393 :=
  positive_midpoint (a:=25222717440) (b:=25222963200) (c:=25223208960) (lo:=1101288216) (mid:=1101298393) (hi:=1101308523) (u:=10177) (v:=10130) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25222840320=1101293305 :=
  positive_midpoint (a:=25222717440) (b:=25222840320) (c:=25222963200) (lo:=1101288216) (mid:=1101293305) (hi:=1101298393) (u:=5089) (v:=5088) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223086080=1101303515 :=
  positive_midpoint (a:=25222963200) (b:=25223086080) (c:=25223208960) (lo:=1101298393) (mid:=1101303515) (hi:=1101308523) (u:=5122) (v:=5008) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224069120=1101344403 :=
  positive_midpoint (a:=25223208960) (b:=25224069120) (c:=25224806400) (lo:=1101308523) (mid:=1101344403) (hi:=1101375242) (u:=35880) (v:=30839) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223700480=1101329138 :=
  positive_midpoint (a:=25223208960) (b:=25223700480) (c:=25224069120) (lo:=1101308523) (mid:=1101329138) (hi:=1101344403) (u:=20615) (v:=15265) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223454720=1101318837 :=
  positive_midpoint (a:=25223208960) (b:=25223454720) (c:=25223700480) (lo:=1101308523) (mid:=1101318837) (hi:=1101329138) (u:=10314) (v:=10301) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223331840=1101313693 :=
  positive_midpoint (a:=25223208960) (b:=25223331840) (c:=25223454720) (lo:=1101308523) (mid:=1101313693) (hi:=1101318837) (u:=5170) (v:=5144) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223577600=1101324000 :=
  positive_midpoint (a:=25223454720) (b:=25223577600) (c:=25223700480) (lo:=1101318837) (mid:=1101324000) (hi:=1101329138) (u:=5163) (v:=5138) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223925398=1101338432 :=
  positive_midpoint (a:=25223700480) (b:=25223925398) (c:=25224069120) (lo:=1101329138) (mid:=1101338432) (hi:=1101344403) (u:=9294) (v:=5971) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223823360=1101334250 :=
  positive_midpoint (a:=25223700480) (b:=25223823360) (c:=25223925398) (lo:=1101329138) (mid:=1101334250) (hi:=1101338432) (u:=5112) (v:=4182) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25223946240=1101339319 :=
  positive_midpoint (a:=25223925398) (b:=25223946240) (c:=25224069120) (lo:=1101338432) (mid:=1101339319) (hi:=1101344403) (u:=887) (v:=5084) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224437760=1101359799 :=
  positive_midpoint (a:=25224069120) (b:=25224437760) (c:=25224806400) (lo:=1101344403) (mid:=1101359799) (hi:=1101375242) (u:=15396) (v:=15443) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224307152=1101354283 :=
  positive_midpoint (a:=25224069120) (b:=25224307152) (c:=25224437760) (lo:=1101344403) (mid:=1101354283) (hi:=1101359799) (u:=9880) (v:=5516) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224192000=1101349443 :=
  positive_midpoint (a:=25224069120) (b:=25224192000) (c:=25224307152) (lo:=1101344403) (mid:=1101349443) (hi:=1101354283) (u:=5040) (v:=4840) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224314880=1101354610 :=
  positive_midpoint (a:=25224307152) (b:=25224314880) (c:=25224437760) (lo:=1101354283) (mid:=1101354610) (hi:=1101359799) (u:=327) (v:=5189) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224683520=1101370104 :=
  positive_midpoint (a:=25224437760) (b:=25224683520) (c:=25224806400) (lo:=1101359799) (mid:=1101370104) (hi:=1101375242) (u:=10305) (v:=5138) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224560640=1101364949 :=
  positive_midpoint (a:=25224437760) (b:=25224560640) (c:=25224683520) (lo:=1101359799) (mid:=1101364949) (hi:=1101370104) (u:=5150) (v:=5155) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224688917=1101370317 :=
  positive_midpoint (a:=25224683520) (b:=25224688917) (c:=25224806400) (lo:=1101370104) (mid:=1101370317) (hi:=1101375242) (u:=213) (v:=4925) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226526720=1101447142 :=
  positive_midpoint (a:=25224806400) (b:=25226526720) (c:=25228379910) (lo:=1101375242) (mid:=1101447142) (hi:=1101524669) (u:=71900) (v:=77527) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225666560=1101411204 :=
  positive_midpoint (a:=25224806400) (b:=25225666560) (c:=25226526720) (lo:=1101375242) (mid:=1101411204) (hi:=1101447142) (u:=35962) (v:=35938) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225297920=1101395793 :=
  positive_midpoint (a:=25224806400) (b:=25225297920) (c:=25225666560) (lo:=1101375242) (mid:=1101395793) (hi:=1101411204) (u:=20551) (v:=15411) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225052160=1101385582 :=
  positive_midpoint (a:=25224806400) (b:=25225052160) (c:=25225297920) (lo:=1101375242) (mid:=1101385582) (hi:=1101395793) (u:=10340) (v:=10211) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25224929280=1101380397 :=
  positive_midpoint (a:=25224806400) (b:=25224929280) (c:=25225052160) (lo:=1101375242) (mid:=1101380397) (hi:=1101385582) (u:=5155) (v:=5185) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225175040=1101390741 :=
  positive_midpoint (a:=25225052160) (b:=25225175040) (c:=25225297920) (lo:=1101385582) (mid:=1101390741) (hi:=1101395793) (u:=5159) (v:=5052) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225420800=1101400966 :=
  positive_midpoint (a:=25225297920) (b:=25225420800) (c:=25225666560) (lo:=1101395793) (mid:=1101400966) (hi:=1101411204) (u:=5173) (v:=10238) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225325218=1101396925 :=
  positive_midpoint (a:=25225297920) (b:=25225325218) (c:=25225420800) (lo:=1101395793) (mid:=1101396925) (hi:=1101400966) (u:=1132) (v:=4041) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225543680=1101406085 :=
  positive_midpoint (a:=25225420800) (b:=25225543680) (c:=25225666560) (lo:=1101400966) (mid:=1101406085) (hi:=1101411204) (u:=5119) (v:=5119) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226158080=1101431625 :=
  positive_midpoint (a:=25225666560) (b:=25226158080) (c:=25226526720) (lo:=1101411204) (mid:=1101431625) (hi:=1101447142) (u:=20421) (v:=15517) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225912320=1101421362 :=
  positive_midpoint (a:=25225666560) (b:=25225912320) (c:=25226158080) (lo:=1101411204) (mid:=1101421362) (hi:=1101431625) (u:=10158) (v:=10263) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25225789440=1101416255 :=
  positive_midpoint (a:=25225666560) (b:=25225789440) (c:=25225912320) (lo:=1101411204) (mid:=1101416255) (hi:=1101421362) (u:=5051) (v:=5107) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226035200=1101426472 :=
  positive_midpoint (a:=25225912320) (b:=25226035200) (c:=25226158080) (lo:=1101421362) (mid:=1101426472) (hi:=1101431625) (u:=5110) (v:=5153) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226280960=1101436799 :=
  positive_midpoint (a:=25226158080) (b:=25226280960) (c:=25226526720) (lo:=1101431625) (mid:=1101436799) (hi:=1101447142) (u:=5174) (v:=10343) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226216093=1101434027 :=
  positive_midpoint (a:=25226158080) (b:=25226216093) (c:=25226280960) (lo:=1101431625) (mid:=1101434027) (hi:=1101436799) (u:=2402) (v:=2772) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226403840=1101441985 :=
  positive_midpoint (a:=25226280960) (b:=25226403840) (c:=25226526720) (lo:=1101436799) (mid:=1101441985) (hi:=1101447142) (u:=5186) (v:=5157) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227509760=1101488149 :=
  positive_midpoint (a:=25226526720) (b:=25227509760) (c:=25228379910) (lo:=1101447142) (mid:=1101488149) (hi:=1101524669) (u:=41007) (v:=36520) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227018240=1101467613 :=
  positive_midpoint (a:=25226526720) (b:=25227018240) (c:=25227509760) (lo:=1101447142) (mid:=1101467613) (hi:=1101488149) (u:=20471) (v:=20536) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226772480=1101457322 :=
  positive_midpoint (a:=25226526720) (b:=25226772480) (c:=25227018240) (lo:=1101447142) (mid:=1101457322) (hi:=1101467613) (u:=10180) (v:=10291) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226649600=1101452196 :=
  positive_midpoint (a:=25226526720) (b:=25226649600) (c:=25226772480) (lo:=1101447142) (mid:=1101452196) (hi:=1101457322) (u:=5054) (v:=5126) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25226895360=1101462407 :=
  positive_midpoint (a:=25226772480) (b:=25226895360) (c:=25227018240) (lo:=1101457322) (mid:=1101462407) (hi:=1101467613) (u:=5085) (v:=5206) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227264000=1101477923 :=
  positive_midpoint (a:=25227018240) (b:=25227264000) (c:=25227509760) (lo:=1101467613) (mid:=1101477923) (hi:=1101488149) (u:=10310) (v:=10226) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227141120=1101472839 :=
  positive_midpoint (a:=25227018240) (b:=25227141120) (c:=25227264000) (lo:=1101467613) (mid:=1101472839) (hi:=1101477923) (u:=5226) (v:=5084) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227386880=1101483022 :=
  positive_midpoint (a:=25227264000) (b:=25227386880) (c:=25227509760) (lo:=1101477923) (mid:=1101483022) (hi:=1101488149) (u:=5099) (v:=5127) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25228001280=1101508703 :=
  positive_midpoint (a:=25227509760) (b:=25228001280) (c:=25228379910) (lo:=1101488149) (mid:=1101508703) (hi:=1101524669) (u:=20554) (v:=15966) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227755520=1101498372 :=
  positive_midpoint (a:=25227509760) (b:=25227755520) (c:=25228001280) (lo:=1101488149) (mid:=1101498372) (hi:=1101508703) (u:=10223) (v:=10331) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227632640=1101493320 :=
  positive_midpoint (a:=25227509760) (b:=25227632640) (c:=25227755520) (lo:=1101488149) (mid:=1101493320) (hi:=1101498372) (u:=5171) (v:=5052) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25227878400=1101503549 :=
  positive_midpoint (a:=25227755520) (b:=25227878400) (c:=25228001280) (lo:=1101498372) (mid:=1101503549) (hi:=1101508703) (u:=5177) (v:=5154) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25228247040=1101519048 :=
  positive_midpoint (a:=25228001280) (b:=25228247040) (c:=25228379910) (lo:=1101508703) (mid:=1101519048) (hi:=1101524669) (u:=10345) (v:=5621) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25228124160=1101513875 :=
  positive_midpoint (a:=25228001280) (b:=25228124160) (c:=25228247040) (lo:=1101508703) (mid:=1101513875) (hi:=1101519048) (u:=5172) (v:=5173) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : Nat.count Nat.Prime 25228369920=1101524229 :=
  positive_midpoint (a:=25228247040) (b:=25228369920) (c:=25228379910) (lo:=1101519048) (mid:=1101524229) (hi:=1101524669) (u:=5181) (v:=440) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank396479FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25222016802:ℕ).primeCounting=1101258999 := c262 h0 h1
theorem rank396449FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25223925397:ℕ).primeCounting=1101338432 := c278 h0 h1
theorem rank396443FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25224307151:ℕ).primeCounting=1101354283 := c282 h0 h1
theorem rank396437FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25224688916:ℕ).primeCounting=1101370317 := c287 h0 h1
theorem rank396427FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25225325217:ℕ).primeCounting=1101396925 := c293 h0 h1
theorem rank396413FromCounts (h0 : Nat.count Nat.Prime 25193472000=1100066935) (h1 : Nat.count Nat.Prime 25696788480=1121071496) : (25226216092:ℕ).primeCounting=1101434027 := c301 h0 h1
end ConfirmedCensus25193472000To25696788480
