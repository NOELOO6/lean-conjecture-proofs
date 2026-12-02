module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44319498240To44822814720Boundaries
import ConfirmedCensus44319498240To44822814720Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44319498240To44822814720
theorem c288 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352921600=1889880488 :=
  positive_midpoint (a:=44349112320) (b:=44352921600) (c:=44356608000) (lo:=1889725071) (mid:=1889880488) (hi:=1890030444) (u:=155417) (v:=149956) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350955520=1889800002 :=
  positive_midpoint (a:=44349112320) (b:=44350955520) (c:=44352921600) (lo:=1889725071) (mid:=1889800002) (hi:=1889880488) (u:=74931) (v:=80486) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350028163=1889762346 :=
  positive_midpoint (a:=44349112320) (b:=44350028163) (c:=44350955520) (lo:=1889725071) (mid:=1889762346) (hi:=1889800002) (u:=37275) (v:=37656) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349603840=1889745111 :=
  positive_midpoint (a:=44349112320) (b:=44349603840) (c:=44350028163) (lo:=1889725071) (mid:=1889745111) (hi:=1889762346) (u:=20040) (v:=17235) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349358080=1889735094 :=
  positive_midpoint (a:=44349112320) (b:=44349358080) (c:=44349603840) (lo:=1889725071) (mid:=1889735094) (hi:=1889745111) (u:=10023) (v:=10017) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349235200=1889729989 :=
  positive_midpoint (a:=44349112320) (b:=44349235200) (c:=44349358080) (lo:=1889725071) (mid:=1889729989) (hi:=1889735094) (u:=4918) (v:=5105) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349480960=1889740107 :=
  positive_midpoint (a:=44349358080) (b:=44349480960) (c:=44349603840) (lo:=1889735094) (mid:=1889740107) (hi:=1889745111) (u:=5013) (v:=5004) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349849600=1889755085 :=
  positive_midpoint (a:=44349603840) (b:=44349849600) (c:=44350028163) (lo:=1889745111) (mid:=1889755085) (hi:=1889762346) (u:=9974) (v:=7261) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349726720=1889750093 :=
  positive_midpoint (a:=44349603840) (b:=44349726720) (c:=44349849600) (lo:=1889745111) (mid:=1889750093) (hi:=1889755085) (u:=4982) (v:=4992) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44349972480=1889760094 :=
  positive_midpoint (a:=44349849600) (b:=44349972480) (c:=44350028163) (lo:=1889755085) (mid:=1889760094) (hi:=1889762346) (u:=5009) (v:=2252) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350464000=1889779989 :=
  positive_midpoint (a:=44350028163) (b:=44350464000) (c:=44350955520) (lo:=1889762346) (mid:=1889779989) (hi:=1889800002) (u:=17643) (v:=20013) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350218240=1889769939 :=
  positive_midpoint (a:=44350028163) (b:=44350218240) (c:=44350464000) (lo:=1889762346) (mid:=1889769939) (hi:=1889779989) (u:=7593) (v:=10050) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350095360=1889765001 :=
  positive_midpoint (a:=44350028163) (b:=44350095360) (c:=44350218240) (lo:=1889762346) (mid:=1889765001) (hi:=1889769939) (u:=2655) (v:=4938) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350341120=1889775008 :=
  positive_midpoint (a:=44350218240) (b:=44350341120) (c:=44350464000) (lo:=1889769939) (mid:=1889775008) (hi:=1889779989) (u:=5069) (v:=4981) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350709760=1889789991 :=
  positive_midpoint (a:=44350464000) (b:=44350709760) (c:=44350955520) (lo:=1889779989) (mid:=1889789991) (hi:=1889800002) (u:=10002) (v:=10011) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350586880=1889784948 :=
  positive_midpoint (a:=44350464000) (b:=44350586880) (c:=44350709760) (lo:=1889779989) (mid:=1889784948) (hi:=1889789991) (u:=4959) (v:=5043) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44350832640=1889794959 :=
  positive_midpoint (a:=44350709760) (b:=44350832640) (c:=44350955520) (lo:=1889789991) (mid:=1889794959) (hi:=1889800002) (u:=4968) (v:=5043) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351938560=1889840209 :=
  positive_midpoint (a:=44350955520) (b:=44351938560) (c:=44352921600) (lo:=1889800002) (mid:=1889840209) (hi:=1889880488) (u:=40207) (v:=40279) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351447040=1889820170 :=
  positive_midpoint (a:=44350955520) (b:=44351447040) (c:=44351938560) (lo:=1889800002) (mid:=1889820170) (hi:=1889840209) (u:=20168) (v:=20039) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351201280=1889810066 :=
  positive_midpoint (a:=44350955520) (b:=44351201280) (c:=44351447040) (lo:=1889800002) (mid:=1889810066) (hi:=1889820170) (u:=10064) (v:=10104) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351078400=1889805023 :=
  positive_midpoint (a:=44350955520) (b:=44351078400) (c:=44351201280) (lo:=1889800002) (mid:=1889805023) (hi:=1889810066) (u:=5021) (v:=5043) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351324160=1889815082 :=
  positive_midpoint (a:=44351201280) (b:=44351324160) (c:=44351447040) (lo:=1889810066) (mid:=1889815082) (hi:=1889820170) (u:=5016) (v:=5088) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351692800=1889830154 :=
  positive_midpoint (a:=44351447040) (b:=44351692800) (c:=44351938560) (lo:=1889820170) (mid:=1889830154) (hi:=1889840209) (u:=9984) (v:=10055) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351569920=1889825155 :=
  positive_midpoint (a:=44351447040) (b:=44351569920) (c:=44351692800) (lo:=1889820170) (mid:=1889825155) (hi:=1889830154) (u:=4985) (v:=4999) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44351815680=1889835159 :=
  positive_midpoint (a:=44351692800) (b:=44351815680) (c:=44351938560) (lo:=1889830154) (mid:=1889835159) (hi:=1889840209) (u:=5005) (v:=5050) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352430080=1889860453 :=
  positive_midpoint (a:=44351938560) (b:=44352430080) (c:=44352921600) (lo:=1889840209) (mid:=1889860453) (hi:=1889880488) (u:=20244) (v:=20035) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352184320=1889850313 :=
  positive_midpoint (a:=44351938560) (b:=44352184320) (c:=44352430080) (lo:=1889840209) (mid:=1889850313) (hi:=1889860453) (u:=10104) (v:=10140) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352061440=1889845262 :=
  positive_midpoint (a:=44351938560) (b:=44352061440) (c:=44352184320) (lo:=1889840209) (mid:=1889845262) (hi:=1889850313) (u:=5053) (v:=5051) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352307200=1889855338 :=
  positive_midpoint (a:=44352184320) (b:=44352307200) (c:=44352430080) (lo:=1889850313) (mid:=1889855338) (hi:=1889860453) (u:=5025) (v:=5115) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352675840=1889870506 :=
  positive_midpoint (a:=44352430080) (b:=44352675840) (c:=44352921600) (lo:=1889860453) (mid:=1889870506) (hi:=1889880488) (u:=10053) (v:=9982) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352552960=1889865465 :=
  positive_midpoint (a:=44352430080) (b:=44352552960) (c:=44352675840) (lo:=1889860453) (mid:=1889865465) (hi:=1889870506) (u:=5012) (v:=5041) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44352798720=1889875504 :=
  positive_midpoint (a:=44352675840) (b:=44352798720) (c:=44352921600) (lo:=1889870506) (mid:=1889875504) (hi:=1889880488) (u:=4998) (v:=4984) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354641920=1889950479 :=
  positive_midpoint (a:=44352921600) (b:=44354641920) (c:=44356608000) (lo:=1889880488) (mid:=1889950479) (hi:=1890030444) (u:=69991) (v:=79965) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353781760=1889915439 :=
  positive_midpoint (a:=44352921600) (b:=44353781760) (c:=44354641920) (lo:=1889880488) (mid:=1889915439) (hi:=1889950479) (u:=34951) (v:=35040) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353413120=1889900360 :=
  positive_midpoint (a:=44352921600) (b:=44353413120) (c:=44353781760) (lo:=1889880488) (mid:=1889900360) (hi:=1889915439) (u:=19872) (v:=15079) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353167360=1889890340 :=
  positive_midpoint (a:=44352921600) (b:=44353167360) (c:=44353413120) (lo:=1889880488) (mid:=1889890340) (hi:=1889900360) (u:=9852) (v:=10020) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353044480=1889885420 :=
  positive_midpoint (a:=44352921600) (b:=44353044480) (c:=44353167360) (lo:=1889880488) (mid:=1889885420) (hi:=1889890340) (u:=4932) (v:=4920) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353290240=1889895267 :=
  positive_midpoint (a:=44353167360) (b:=44353290240) (c:=44353413120) (lo:=1889890340) (mid:=1889895267) (hi:=1889900360) (u:=4927) (v:=5093) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353568910=1889906647 :=
  positive_midpoint (a:=44353413120) (b:=44353568910) (c:=44353781760) (lo:=1889900360) (mid:=1889906647) (hi:=1889915439) (u:=6287) (v:=8792) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353536000=1889905330 :=
  positive_midpoint (a:=44353413120) (b:=44353536000) (c:=44353568910) (lo:=1889900360) (mid:=1889905330) (hi:=1889906647) (u:=4970) (v:=1317) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353658880=1889910400 :=
  positive_midpoint (a:=44353568910) (b:=44353658880) (c:=44353781760) (lo:=1889906647) (mid:=1889910400) (hi:=1889915439) (u:=3753) (v:=5039) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354273280=1889935499 :=
  positive_midpoint (a:=44353781760) (b:=44354273280) (c:=44354641920) (lo:=1889915439) (mid:=1889935499) (hi:=1889950479) (u:=20060) (v:=14980) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354027520=1889925457 :=
  positive_midpoint (a:=44353781760) (b:=44354027520) (c:=44354273280) (lo:=1889915439) (mid:=1889925457) (hi:=1889935499) (u:=10018) (v:=10042) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44353904640=1889920480 :=
  positive_midpoint (a:=44353781760) (b:=44353904640) (c:=44354027520) (lo:=1889915439) (mid:=1889920480) (hi:=1889925457) (u:=5041) (v:=4977) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354150400=1889930426 :=
  positive_midpoint (a:=44354027520) (b:=44354150400) (c:=44354273280) (lo:=1889925457) (mid:=1889930426) (hi:=1889935499) (u:=4969) (v:=5073) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354396160=1889940560 :=
  positive_midpoint (a:=44354273280) (b:=44354396160) (c:=44354641920) (lo:=1889935499) (mid:=1889940560) (hi:=1889950479) (u:=5061) (v:=9919) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354355820=1889938907 :=
  positive_midpoint (a:=44354273280) (b:=44354355820) (c:=44354396160) (lo:=1889935499) (mid:=1889938907) (hi:=1889940560) (u:=3408) (v:=1653) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354519040=1889945541 :=
  positive_midpoint (a:=44354396160) (b:=44354519040) (c:=44354641920) (lo:=1889940560) (mid:=1889945541) (hi:=1889950479) (u:=4981) (v:=4938) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355624960=1889990469 :=
  positive_midpoint (a:=44354641920) (b:=44355624960) (c:=44356608000) (lo:=1889950479) (mid:=1889990469) (hi:=1890030444) (u:=39990) (v:=39975) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355133440=1889970455 :=
  positive_midpoint (a:=44354641920) (b:=44355133440) (c:=44355624960) (lo:=1889950479) (mid:=1889970455) (hi:=1889990469) (u:=19976) (v:=20014) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354887680=1889960569 :=
  positive_midpoint (a:=44354641920) (b:=44354887680) (c:=44355133440) (lo:=1889950479) (mid:=1889960569) (hi:=1889970455) (u:=10090) (v:=9886) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44354764800=1889955535 :=
  positive_midpoint (a:=44354641920) (b:=44354764800) (c:=44354887680) (lo:=1889950479) (mid:=1889955535) (hi:=1889960569) (u:=5056) (v:=5034) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355010560=1889965556 :=
  positive_midpoint (a:=44354887680) (b:=44355010560) (c:=44355133440) (lo:=1889960569) (mid:=1889965556) (hi:=1889970455) (u:=4987) (v:=4899) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355379200=1889980423 :=
  positive_midpoint (a:=44355133440) (b:=44355379200) (c:=44355624960) (lo:=1889970455) (mid:=1889980423) (hi:=1889990469) (u:=9968) (v:=10046) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355256320=1889975407 :=
  positive_midpoint (a:=44355133440) (b:=44355256320) (c:=44355379200) (lo:=1889970455) (mid:=1889975407) (hi:=1889980423) (u:=4952) (v:=5016) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355502080=1889985401 :=
  positive_midpoint (a:=44355379200) (b:=44355502080) (c:=44355624960) (lo:=1889980423) (mid:=1889985401) (hi:=1889990469) (u:=4978) (v:=5068) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44356116480=1890010536 :=
  positive_midpoint (a:=44355624960) (b:=44356116480) (c:=44356608000) (lo:=1889990469) (mid:=1890010536) (hi:=1890030444) (u:=20067) (v:=19908) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355870720=1890000527 :=
  positive_midpoint (a:=44355624960) (b:=44355870720) (c:=44356116480) (lo:=1889990469) (mid:=1890000527) (hi:=1890010536) (u:=10058) (v:=10009) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355747840=1889995512 :=
  positive_midpoint (a:=44355624960) (b:=44355747840) (c:=44355870720) (lo:=1889990469) (mid:=1889995512) (hi:=1890000527) (u:=5043) (v:=5015) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44355993600=1890005536 :=
  positive_midpoint (a:=44355870720) (b:=44355993600) (c:=44356116480) (lo:=1890000527) (mid:=1890005536) (hi:=1890010536) (u:=5009) (v:=5000) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44356362240=1890020580 :=
  positive_midpoint (a:=44356116480) (b:=44356362240) (c:=44356608000) (lo:=1890010536) (mid:=1890020580) (hi:=1890030444) (u:=10044) (v:=9864) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44356239360=1890015511 :=
  positive_midpoint (a:=44356116480) (b:=44356239360) (c:=44356362240) (lo:=1890010536) (mid:=1890015511) (hi:=1890020580) (u:=4975) (v:=5069) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44356485120=1890025473 :=
  positive_midpoint (a:=44356362240) (b:=44356485120) (c:=44356608000) (lo:=1890020580) (mid:=1890025473) (hi:=1890030444) (u:=4893) (v:=4971) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank225479FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44350028162:ℕ).primeCounting=1889762346 := c264 h0 h1
theorem rank225461FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44353568909:ℕ).primeCounting=1889906647 := c294 h0 h1
theorem rank225457FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44354355819:ℕ).primeCounting=1889938907 := c301 h0 h1
end ConfirmedCensus44319498240To44822814720
