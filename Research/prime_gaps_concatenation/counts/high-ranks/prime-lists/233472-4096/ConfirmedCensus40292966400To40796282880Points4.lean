module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c288 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325652480=1725292005 :=
  positive_midpoint (a:=40322211840) (b:=40325652480) (c:=40329573273) (lo:=1725151021) (mid:=1725292005) (hi:=1725452711) (u:=140984) (v:=160706) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323809280=1725216437 :=
  positive_midpoint (a:=40322211840) (b:=40323809280) (c:=40325652480) (lo:=1725151021) (mid:=1725216437) (hi:=1725292005) (u:=65416) (v:=75568) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323068425=1725186111 :=
  positive_midpoint (a:=40322211840) (b:=40323068425) (c:=40323809280) (lo:=1725151021) (mid:=1725186111) (hi:=1725216437) (u:=35090) (v:=30326) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322703360=1725171153 :=
  positive_midpoint (a:=40322211840) (b:=40322703360) (c:=40323068425) (lo:=1725151021) (mid:=1725171153) (hi:=1725186111) (u:=20132) (v:=14958) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322457600=1725161096 :=
  positive_midpoint (a:=40322211840) (b:=40322457600) (c:=40322703360) (lo:=1725151021) (mid:=1725161096) (hi:=1725171153) (u:=10075) (v:=10057) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322334720=1725156055 :=
  positive_midpoint (a:=40322211840) (b:=40322334720) (c:=40322457600) (lo:=1725151021) (mid:=1725156055) (hi:=1725161096) (u:=5034) (v:=5041) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322580480=1725166102 :=
  positive_midpoint (a:=40322457600) (b:=40322580480) (c:=40322703360) (lo:=1725161096) (mid:=1725166102) (hi:=1725171153) (u:=5006) (v:=5051) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322826240=1725176237 :=
  positive_midpoint (a:=40322703360) (b:=40322826240) (c:=40323068425) (lo:=1725171153) (mid:=1725176237) (hi:=1725186111) (u:=5084) (v:=9874) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322743237=1725172880 :=
  positive_midpoint (a:=40322703360) (b:=40322743237) (c:=40322826240) (lo:=1725171153) (mid:=1725172880) (hi:=1725176237) (u:=1727) (v:=3357) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322949120=1725181234 :=
  positive_midpoint (a:=40322826240) (b:=40322949120) (c:=40323068425) (lo:=1725176237) (mid:=1725181234) (hi:=1725186111) (u:=4997) (v:=4877) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323440640=1725201322 :=
  positive_midpoint (a:=40323068425) (b:=40323440640) (c:=40323809280) (lo:=1725186111) (mid:=1725201322) (hi:=1725216437) (u:=15211) (v:=15115) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323194880=1725191286 :=
  positive_midpoint (a:=40323068425) (b:=40323194880) (c:=40323440640) (lo:=1725186111) (mid:=1725191286) (hi:=1725201322) (u:=5175) (v:=10036) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323072000=1725186257 :=
  positive_midpoint (a:=40323068425) (b:=40323072000) (c:=40323194880) (lo:=1725186111) (mid:=1725186257) (hi:=1725191286) (u:=146) (v:=5029) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323317760=1725196290 :=
  positive_midpoint (a:=40323194880) (b:=40323317760) (c:=40323440640) (lo:=1725191286) (mid:=1725196290) (hi:=1725201322) (u:=5004) (v:=5032) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323686400=1725211464 :=
  positive_midpoint (a:=40323440640) (b:=40323686400) (c:=40323809280) (lo:=1725201322) (mid:=1725211464) (hi:=1725216437) (u:=10142) (v:=4973) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323563520=1725206460 :=
  positive_midpoint (a:=40323440640) (b:=40323563520) (c:=40323686400) (lo:=1725201322) (mid:=1725206460) (hi:=1725211464) (u:=5138) (v:=5004) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323718815=1725212776 :=
  positive_midpoint (a:=40323686400) (b:=40323718815) (c:=40323809280) (lo:=1725211464) (mid:=1725212776) (hi:=1725216437) (u:=1312) (v:=3661) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324669440=1725251747 :=
  positive_midpoint (a:=40323809280) (b:=40324669440) (c:=40325652480) (lo:=1725216437) (mid:=1725251747) (hi:=1725292005) (u:=35310) (v:=40258) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324177920=1725231550 :=
  positive_midpoint (a:=40323809280) (b:=40324177920) (c:=40324669440) (lo:=1725216437) (mid:=1725231550) (hi:=1725251747) (u:=15113) (v:=20197) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324044018=1725226078 :=
  positive_midpoint (a:=40323809280) (b:=40324044018) (c:=40324177920) (lo:=1725216437) (mid:=1725226078) (hi:=1725231550) (u:=9641) (v:=5472) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40323932160=1725221474 :=
  positive_midpoint (a:=40323809280) (b:=40323932160) (c:=40324044018) (lo:=1725216437) (mid:=1725221474) (hi:=1725226078) (u:=5037) (v:=4604) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324055040=1725226525 :=
  positive_midpoint (a:=40324044018) (b:=40324055040) (c:=40324177920) (lo:=1725226078) (mid:=1725226525) (hi:=1725231550) (u:=447) (v:=5025) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324423680=1725241685 :=
  positive_midpoint (a:=40324177920) (b:=40324423680) (c:=40324669440) (lo:=1725231550) (mid:=1725241685) (hi:=1725251747) (u:=10135) (v:=10062) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324300800=1725236595 :=
  positive_midpoint (a:=40324177920) (b:=40324300800) (c:=40324423680) (lo:=1725231550) (mid:=1725236595) (hi:=1725241685) (u:=5045) (v:=5090) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324546560=1725246728 :=
  positive_midpoint (a:=40324423680) (b:=40324546560) (c:=40324669440) (lo:=1725241685) (mid:=1725246728) (hi:=1725251747) (u:=5043) (v:=5019) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325160960=1725271977 :=
  positive_midpoint (a:=40324669440) (b:=40325160960) (c:=40325652480) (lo:=1725251747) (mid:=1725271977) (hi:=1725292005) (u:=20230) (v:=20028) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324915200=1725261849 :=
  positive_midpoint (a:=40324669440) (b:=40324915200) (c:=40325160960) (lo:=1725251747) (mid:=1725261849) (hi:=1725271977) (u:=10102) (v:=10128) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40324792320=1725256817 :=
  positive_midpoint (a:=40324669440) (b:=40324792320) (c:=40324915200) (lo:=1725251747) (mid:=1725256817) (hi:=1725261849) (u:=5070) (v:=5032) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325038080=1725266899 :=
  positive_midpoint (a:=40324915200) (b:=40325038080) (c:=40325160960) (lo:=1725261849) (mid:=1725266899) (hi:=1725271977) (u:=5050) (v:=5078) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325406720=1725282075 :=
  positive_midpoint (a:=40325160960) (b:=40325406720) (c:=40325652480) (lo:=1725271977) (mid:=1725282075) (hi:=1725292005) (u:=10098) (v:=9930) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325283840=1725277017 :=
  positive_midpoint (a:=40325160960) (b:=40325283840) (c:=40325406720) (lo:=1725271977) (mid:=1725277017) (hi:=1725282075) (u:=5040) (v:=5058) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325529600=1725286958 :=
  positive_midpoint (a:=40325406720) (b:=40325529600) (c:=40325652480) (lo:=1725282075) (mid:=1725286958) (hi:=1725292005) (u:=4883) (v:=5047) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327618560=1725372587 :=
  positive_midpoint (a:=40325652480) (b:=40327618560) (c:=40329573273) (lo:=1725292005) (mid:=1725372587) (hi:=1725452711) (u:=80582) (v:=80124) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326635520=1725332370 :=
  positive_midpoint (a:=40325652480) (b:=40326635520) (c:=40327618560) (lo:=1725292005) (mid:=1725332370) (hi:=1725372587) (u:=40365) (v:=40217) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326144000=1725312077 :=
  positive_midpoint (a:=40325652480) (b:=40326144000) (c:=40326635520) (lo:=1725292005) (mid:=1725312077) (hi:=1725332370) (u:=20072) (v:=20293) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325898240=1725302004 :=
  positive_midpoint (a:=40325652480) (b:=40325898240) (c:=40326144000) (lo:=1725292005) (mid:=1725302004) (hi:=1725312077) (u:=9999) (v:=10073) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40325775360=1725297023 :=
  positive_midpoint (a:=40325652480) (b:=40325775360) (c:=40325898240) (lo:=1725292005) (mid:=1725297023) (hi:=1725302004) (u:=5018) (v:=4981) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326021120=1725307011 :=
  positive_midpoint (a:=40325898240) (b:=40326021120) (c:=40326144000) (lo:=1725302004) (mid:=1725307011) (hi:=1725312077) (u:=5007) (v:=5066) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326389760=1725322210 :=
  positive_midpoint (a:=40326144000) (b:=40326389760) (c:=40326635520) (lo:=1725312077) (mid:=1725322210) (hi:=1725332370) (u:=10133) (v:=10160) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326266880=1725317109 :=
  positive_midpoint (a:=40326144000) (b:=40326266880) (c:=40326389760) (lo:=1725312077) (mid:=1725317109) (hi:=1725322210) (u:=5032) (v:=5101) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326512640=1725327269 :=
  positive_midpoint (a:=40326389760) (b:=40326512640) (c:=40326635520) (lo:=1725322210) (mid:=1725327269) (hi:=1725332370) (u:=5059) (v:=5101) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327127040=1725352570 :=
  positive_midpoint (a:=40326635520) (b:=40327127040) (c:=40327618560) (lo:=1725332370) (mid:=1725352570) (hi:=1725372587) (u:=20200) (v:=20017) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326881280=1725342492 :=
  positive_midpoint (a:=40326635520) (b:=40326881280) (c:=40327127040) (lo:=1725332370) (mid:=1725342492) (hi:=1725352570) (u:=10122) (v:=10078) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40326758400=1725337406 :=
  positive_midpoint (a:=40326635520) (b:=40326758400) (c:=40326881280) (lo:=1725332370) (mid:=1725337406) (hi:=1725342492) (u:=5036) (v:=5086) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327004160=1725347504 :=
  positive_midpoint (a:=40326881280) (b:=40327004160) (c:=40327127040) (lo:=1725342492) (mid:=1725347504) (hi:=1725352570) (u:=5012) (v:=5066) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327372800=1725362558 :=
  positive_midpoint (a:=40327127040) (b:=40327372800) (c:=40327618560) (lo:=1725352570) (mid:=1725362558) (hi:=1725372587) (u:=9988) (v:=10029) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327249920=1725357582 :=
  positive_midpoint (a:=40327127040) (b:=40327249920) (c:=40327372800) (lo:=1725352570) (mid:=1725357582) (hi:=1725362558) (u:=5012) (v:=4976) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327495680=1725367583 :=
  positive_midpoint (a:=40327372800) (b:=40327495680) (c:=40327618560) (lo:=1725362558) (mid:=1725367583) (hi:=1725372587) (u:=5025) (v:=5004) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328601600=1725412792 :=
  positive_midpoint (a:=40327618560) (b:=40328601600) (c:=40329573273) (lo:=1725372587) (mid:=1725412792) (hi:=1725452711) (u:=40205) (v:=39919) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328110080=1725392696 :=
  positive_midpoint (a:=40327618560) (b:=40328110080) (c:=40328601600) (lo:=1725372587) (mid:=1725392696) (hi:=1725412792) (u:=20109) (v:=20096) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327864320=1725382664 :=
  positive_midpoint (a:=40327618560) (b:=40327864320) (c:=40328110080) (lo:=1725372587) (mid:=1725382664) (hi:=1725392696) (u:=10077) (v:=10032) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327741440=1725377644 :=
  positive_midpoint (a:=40327618560) (b:=40327741440) (c:=40327864320) (lo:=1725372587) (mid:=1725377644) (hi:=1725382664) (u:=5057) (v:=5020) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40327987200=1725387720 :=
  positive_midpoint (a:=40327864320) (b:=40327987200) (c:=40328110080) (lo:=1725382664) (mid:=1725387720) (hi:=1725392696) (u:=5056) (v:=4976) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328355840=1725402812 :=
  positive_midpoint (a:=40328110080) (b:=40328355840) (c:=40328601600) (lo:=1725392696) (mid:=1725402812) (hi:=1725412792) (u:=10116) (v:=9980) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328232960=1725397736 :=
  positive_midpoint (a:=40328110080) (b:=40328232960) (c:=40328355840) (lo:=1725392696) (mid:=1725397736) (hi:=1725402812) (u:=5040) (v:=5076) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328478720=1725407725 :=
  positive_midpoint (a:=40328355840) (b:=40328478720) (c:=40328601600) (lo:=1725402812) (mid:=1725407725) (hi:=1725412792) (u:=4913) (v:=5067) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40329093120=1725433037 :=
  positive_midpoint (a:=40328601600) (b:=40329093120) (c:=40329573273) (lo:=1725412792) (mid:=1725433037) (hi:=1725452711) (u:=20245) (v:=19674) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328847360=1725422856 :=
  positive_midpoint (a:=40328601600) (b:=40328847360) (c:=40329093120) (lo:=1725412792) (mid:=1725422856) (hi:=1725433037) (u:=10064) (v:=10181) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328724480=1725417792 :=
  positive_midpoint (a:=40328601600) (b:=40328724480) (c:=40328847360) (lo:=1725412792) (mid:=1725417792) (hi:=1725422856) (u:=5000) (v:=5064) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40328970240=1725427937 :=
  positive_midpoint (a:=40328847360) (b:=40328970240) (c:=40329093120) (lo:=1725422856) (mid:=1725427937) (hi:=1725433037) (u:=5081) (v:=5100) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40329338880=1725443116 :=
  positive_midpoint (a:=40329093120) (b:=40329338880) (c:=40329573273) (lo:=1725433037) (mid:=1725443116) (hi:=1725452711) (u:=10079) (v:=9595) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40329216000=1725438047 :=
  positive_midpoint (a:=40329093120) (b:=40329216000) (c:=40329338880) (lo:=1725433037) (mid:=1725438047) (hi:=1725443116) (u:=5010) (v:=5069) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40329461760=1725448209 :=
  positive_midpoint (a:=40329338880) (b:=40329461760) (c:=40329573273) (lo:=1725443116) (mid:=1725448209) (hi:=1725452711) (u:=5093) (v:=4502) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank247999FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40322743236:ℕ).primeCounting=1725172880 := c261 h0 h1
theorem rank247997FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40323068424:ℕ).primeCounting=1725186111 := c264 h0 h1
theorem rank247993FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40323718814:ℕ).primeCounting=1725212776 := c271 h0 h1
theorem rank247991FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40324044017:ℕ).primeCounting=1725226078 := c274 h0 h1
end ConfirmedCensus40292966400To40796282880
