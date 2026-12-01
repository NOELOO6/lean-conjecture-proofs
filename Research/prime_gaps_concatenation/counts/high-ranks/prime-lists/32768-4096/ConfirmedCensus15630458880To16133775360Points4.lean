module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c288 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656632320=698180223 :=
  positive_midpoint (a:=15653396240) (b:=15656632320) (c:=15659581440) (lo:=698042597) (mid:=698180223) (hi:=698305868) (u:=137626) (v:=125645) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655034880=698112201 :=
  positive_midpoint (a:=15653396240) (b:=15655034880) (c:=15656632320) (lo:=698042597) (mid:=698112201) (hi:=698180223) (u:=69604) (v:=68022) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654174720=698075595 :=
  positive_midpoint (a:=15653396240) (b:=15654174720) (c:=15655034880) (lo:=698042597) (mid:=698075595) (hi:=698112201) (u:=32998) (v:=36606) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653806080=698060026 :=
  positive_midpoint (a:=15653396240) (b:=15653806080) (c:=15654174720) (lo:=698042597) (mid:=698060026) (hi:=698075595) (u:=17429) (v:=15569) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653560320=698049651 :=
  positive_midpoint (a:=15653396240) (b:=15653560320) (c:=15653806080) (lo:=698042597) (mid:=698049651) (hi:=698060026) (u:=7054) (v:=10375) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653437440=698044370 :=
  positive_midpoint (a:=15653396240) (b:=15653437440) (c:=15653560320) (lo:=698042597) (mid:=698044370) (hi:=698049651) (u:=1773) (v:=5281) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653683200=698054868 :=
  positive_midpoint (a:=15653560320) (b:=15653683200) (c:=15653806080) (lo:=698049651) (mid:=698054868) (hi:=698060026) (u:=5217) (v:=5158) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653928960=698065240 :=
  positive_midpoint (a:=15653806080) (b:=15653928960) (c:=15654174720) (lo:=698060026) (mid:=698065240) (hi:=698075595) (u:=5214) (v:=10355) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653886313=698063393 :=
  positive_midpoint (a:=15653806080) (b:=15653886313) (c:=15653928960) (lo:=698060026) (mid:=698063393) (hi:=698065240) (u:=3367) (v:=1847) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654051840=698070455 :=
  positive_midpoint (a:=15653928960) (b:=15654051840) (c:=15654174720) (lo:=698065240) (mid:=698070455) (hi:=698075595) (u:=5215) (v:=5140) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654543360=698091306 :=
  positive_midpoint (a:=15654174720) (b:=15654543360) (c:=15655034880) (lo:=698075595) (mid:=698091306) (hi:=698112201) (u:=15711) (v:=20895) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654327404=698082124 :=
  positive_midpoint (a:=15654174720) (b:=15654327404) (c:=15654543360) (lo:=698075595) (mid:=698082124) (hi:=698091306) (u:=6529) (v:=9182) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654297600=698080855 :=
  positive_midpoint (a:=15654174720) (b:=15654297600) (c:=15654327404) (lo:=698075595) (mid:=698080855) (hi:=698082124) (u:=5260) (v:=1269) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654420480=698086077 :=
  positive_midpoint (a:=15654327404) (b:=15654420480) (c:=15654543360) (lo:=698082124) (mid:=698086077) (hi:=698091306) (u:=3953) (v:=5229) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654789120=698101749 :=
  positive_midpoint (a:=15654543360) (b:=15654789120) (c:=15655034880) (lo:=698091306) (mid:=698101749) (hi:=698112201) (u:=10443) (v:=10452) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654666240=698096532 :=
  positive_midpoint (a:=15654543360) (b:=15654666240) (c:=15654789120) (lo:=698091306) (mid:=698096532) (hi:=698101749) (u:=5226) (v:=5217) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15654912000=698107002 :=
  positive_midpoint (a:=15654789120) (b:=15654912000) (c:=15655034880) (lo:=698101749) (mid:=698107002) (hi:=698112201) (u:=5253) (v:=5199) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655895040=698148928 :=
  positive_midpoint (a:=15655034880) (b:=15655895040) (c:=15656632320) (lo:=698112201) (mid:=698148928) (hi:=698180223) (u:=36727) (v:=31295) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655403520=698127957 :=
  positive_midpoint (a:=15655034880) (b:=15655403520) (c:=15655895040) (lo:=698112201) (mid:=698127957) (hi:=698148928) (u:=15756) (v:=20971) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655160646=698117608 :=
  positive_midpoint (a:=15655034880) (b:=15655160646) (c:=15655403520) (lo:=698112201) (mid:=698117608) (hi:=698127957) (u:=5407) (v:=10349) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655157760=698117479 :=
  positive_midpoint (a:=15655034880) (b:=15655157760) (c:=15655160646) (lo:=698112201) (mid:=698117479) (hi:=698117608) (u:=5278) (v:=129) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655280640=698122697 :=
  positive_midpoint (a:=15655160646) (b:=15655280640) (c:=15655403520) (lo:=698117608) (mid:=698122697) (hi:=698127957) (u:=5089) (v:=5260) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655649280=698138383 :=
  positive_midpoint (a:=15655403520) (b:=15655649280) (c:=15655895040) (lo:=698127957) (mid:=698138383) (hi:=698148928) (u:=10426) (v:=10545) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655526400=698133167 :=
  positive_midpoint (a:=15655403520) (b:=15655526400) (c:=15655649280) (lo:=698127957) (mid:=698133167) (hi:=698138383) (u:=5210) (v:=5216) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15655772160=698143635 :=
  positive_midpoint (a:=15655649280) (b:=15655772160) (c:=15655895040) (lo:=698138383) (mid:=698143635) (hi:=698148928) (u:=5252) (v:=5293) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656337138=698167642 :=
  positive_midpoint (a:=15655895040) (b:=15656337138) (c:=15656632320) (lo:=698148928) (mid:=698167642) (hi:=698180223) (u:=18714) (v:=12581) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656140800=698159354 :=
  positive_midpoint (a:=15655895040) (b:=15656140800) (c:=15656337138) (lo:=698148928) (mid:=698159354) (hi:=698167642) (u:=10426) (v:=8288) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656017920=698154111 :=
  positive_midpoint (a:=15655895040) (b:=15656017920) (c:=15656140800) (lo:=698148928) (mid:=698154111) (hi:=698159354) (u:=5183) (v:=5243) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656263680=698164546 :=
  positive_midpoint (a:=15656140800) (b:=15656263680) (c:=15656337138) (lo:=698159354) (mid:=698164546) (hi:=698167642) (u:=5192) (v:=3096) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656386560=698169734 :=
  positive_midpoint (a:=15656337138) (b:=15656386560) (c:=15656632320) (lo:=698167642) (mid:=698169734) (hi:=698180223) (u:=2092) (v:=10489) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656386162=698169720 :=
  positive_midpoint (a:=15656337138) (b:=15656386162) (c:=15656386560) (lo:=698167642) (mid:=698169720) (hi:=698169734) (u:=2078) (v:=14) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656509440=698174992 :=
  positive_midpoint (a:=15656386560) (b:=15656509440) (c:=15656632320) (lo:=698169734) (mid:=698174992) (hi:=698180223) (u:=5258) (v:=5231) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658106880=698242828 :=
  positive_midpoint (a:=15656632320) (b:=15658106880) (c:=15659581440) (lo:=698180223) (mid:=698242828) (hi:=698305868) (u:=62605) (v:=63040) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657369600=698211646 :=
  positive_midpoint (a:=15656632320) (b:=15657369600) (c:=15658106880) (lo:=698180223) (mid:=698211646) (hi:=698242828) (u:=31423) (v:=31182) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657000960=698195906 :=
  positive_midpoint (a:=15656632320) (b:=15657000960) (c:=15657369600) (lo:=698180223) (mid:=698195906) (hi:=698211646) (u:=15683) (v:=15740) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656827395=698188514 :=
  positive_midpoint (a:=15656632320) (b:=15656827395) (c:=15657000960) (lo:=698180223) (mid:=698188514) (hi:=698195906) (u:=8291) (v:=7392) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656755200=698185473 :=
  positive_midpoint (a:=15656632320) (b:=15656755200) (c:=15656827395) (lo:=698180223) (mid:=698185473) (hi:=698188514) (u:=5250) (v:=3041) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15656878080=698190648 :=
  positive_midpoint (a:=15656827395) (b:=15656878080) (c:=15657000960) (lo:=698188514) (mid:=698190648) (hi:=698195906) (u:=2134) (v:=5258) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657123840=698201181 :=
  positive_midpoint (a:=15657000960) (b:=15657123840) (c:=15657369600) (lo:=698195906) (mid:=698201181) (hi:=698211646) (u:=5275) (v:=10465) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657072535=698198981 :=
  positive_midpoint (a:=15657000960) (b:=15657072535) (c:=15657123840) (lo:=698195906) (mid:=698198981) (hi:=698201181) (u:=3075) (v:=2200) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657246720=698206437 :=
  positive_midpoint (a:=15657123840) (b:=15657246720) (c:=15657369600) (lo:=698201181) (mid:=698206437) (hi:=698211646) (u:=5256) (v:=5209) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657709935=698226077 :=
  positive_midpoint (a:=15657369600) (b:=15657709935) (c:=15658106880) (lo:=698211646) (mid:=698226077) (hi:=698242828) (u:=14431) (v:=16751) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657562838=698219862 :=
  positive_midpoint (a:=15657369600) (b:=15657562838) (c:=15657709935) (lo:=698211646) (mid:=698219862) (hi:=698226077) (u:=8216) (v:=6215) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657492480=698216857 :=
  positive_midpoint (a:=15657369600) (b:=15657492480) (c:=15657562838) (lo:=698211646) (mid:=698216857) (hi:=698219862) (u:=5211) (v:=3005) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657615360=698222059 :=
  positive_midpoint (a:=15657562838) (b:=15657615360) (c:=15657709935) (lo:=698219862) (mid:=698222059) (hi:=698226077) (u:=2197) (v:=4018) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657861120=698232474 :=
  positive_midpoint (a:=15657709935) (b:=15657861120) (c:=15658106880) (lo:=698226077) (mid:=698232474) (hi:=698242828) (u:=6397) (v:=10354) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657738240=698227282 :=
  positive_midpoint (a:=15657709935) (b:=15657738240) (c:=15657861120) (lo:=698226077) (mid:=698227282) (hi:=698232474) (u:=1205) (v:=5192) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15657984000=698237698 :=
  positive_midpoint (a:=15657861120) (b:=15657984000) (c:=15658106880) (lo:=698232474) (mid:=698237698) (hi:=698242828) (u:=5224) (v:=5130) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658739691=698269760 :=
  positive_midpoint (a:=15658106880) (b:=15658739691) (c:=15659581440) (lo:=698242828) (mid:=698269760) (hi:=698305868) (u:=26932) (v:=36108) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658475520=698258485 :=
  positive_midpoint (a:=15658106880) (b:=15658475520) (c:=15658739691) (lo:=698242828) (mid:=698258485) (hi:=698269760) (u:=15657) (v:=11275) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658352640=698253324 :=
  positive_midpoint (a:=15658106880) (b:=15658352640) (c:=15658475520) (lo:=698242828) (mid:=698253324) (hi:=698258485) (u:=10496) (v:=5161) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658229760=698248027 :=
  positive_midpoint (a:=15658106880) (b:=15658229760) (c:=15658352640) (lo:=698242828) (mid:=698248027) (hi:=698253324) (u:=5199) (v:=5297) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658445461=698257148 :=
  positive_midpoint (a:=15658352640) (b:=15658445461) (c:=15658475520) (lo:=698253324) (mid:=698257148) (hi:=698258485) (u:=3824) (v:=1337) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658598400=698263699 :=
  positive_midpoint (a:=15658475520) (b:=15658598400) (c:=15658739691) (lo:=698258485) (mid:=698263699) (hi:=698269760) (u:=5214) (v:=6061) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658543537=698261360 :=
  positive_midpoint (a:=15658475520) (b:=15658543537) (c:=15658598400) (lo:=698258485) (mid:=698261360) (hi:=698263699) (u:=2875) (v:=2339) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658721280=698268935 :=
  positive_midpoint (a:=15658598400) (b:=15658721280) (c:=15658739691) (lo:=698263699) (mid:=698268935) (hi:=698269760) (u:=5236) (v:=825) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15659212800=698290082 :=
  positive_midpoint (a:=15658739691) (b:=15659212800) (c:=15659581440) (lo:=698269760) (mid:=698290082) (hi:=698305868) (u:=20322) (v:=15786) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658967040=698279471 :=
  positive_midpoint (a:=15658739691) (b:=15658967040) (c:=15659212800) (lo:=698269760) (mid:=698279471) (hi:=698290082) (u:=9711) (v:=10611) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15658844160=698274245 :=
  positive_midpoint (a:=15658739691) (b:=15658844160) (c:=15658967040) (lo:=698269760) (mid:=698274245) (hi:=698279471) (u:=4485) (v:=5226) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15659089920=698284788 :=
  positive_midpoint (a:=15658967040) (b:=15659089920) (c:=15659212800) (lo:=698279471) (mid:=698284788) (hi:=698290082) (u:=5317) (v:=5294) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15659458560=698300554 :=
  positive_midpoint (a:=15659212800) (b:=15659458560) (c:=15659581440) (lo:=698290082) (mid:=698300554) (hi:=698305868) (u:=10472) (v:=5314) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15659335680=698295353 :=
  positive_midpoint (a:=15659212800) (b:=15659335680) (c:=15659458560) (lo:=698290082) (mid:=698295353) (hi:=698300554) (u:=5271) (v:=5201) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15659573402=698305514 :=
  positive_midpoint (a:=15659458560) (b:=15659573402) (c:=15659581440) (lo:=698300554) (mid:=698305514) (hi:=698305868) (u:=4960) (v:=354) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank638839FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15653396239:ℕ).primeCounting=698042597 := c256 h0 h1
theorem rank638819FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15653886312:ℕ).primeCounting=698063393 := c261 h0 h1
theorem rank638801FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15654327403:ℕ).primeCounting=698082124 := c266 h0 h1
theorem rank638767FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15655160645:ℕ).primeCounting=698117608 := c274 h0 h1
theorem rank638719FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15656337137:ℕ).primeCounting=698167642 := c284 h0 h1
theorem rank638717FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15656386161:ℕ).primeCounting=698169720 := c285 h0 h1
theorem rank638699FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15656827394:ℕ).primeCounting=698188514 := c290 h0 h1
theorem rank638689FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15657072534:ℕ).primeCounting=698198981 := c293 h0 h1
theorem rank638669FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15657562837:ℕ).primeCounting=698219862 := c298 h0 h1
theorem rank638663FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15657709934:ℕ).primeCounting=698226077 := c300 h0 h1
theorem rank638633FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15658445460:ℕ).primeCounting=698257148 := c307 h0 h1
theorem rank638629FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15658543536:ℕ).primeCounting=698261360 := c309 h0 h1
theorem rank638621FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15658739690:ℕ).primeCounting=698269760 := c312 h0 h1
theorem rank638587FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15659573401:ℕ).primeCounting=698305514 := c319 h0 h1
end ConfirmedCensus15630458880To16133775360
