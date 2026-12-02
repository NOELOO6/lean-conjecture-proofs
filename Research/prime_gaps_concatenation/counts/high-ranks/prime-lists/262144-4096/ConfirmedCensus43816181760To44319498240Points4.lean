module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c288 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849850880=1869355882 :=
  positive_midpoint (a:=43846041600) (b:=43849850880) (c:=43853660160) (lo:=1869200504) (mid:=1869355882) (hi:=1869510757) (u:=155378) (v:=154875) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847917882=1869276963 :=
  positive_midpoint (a:=43846041600) (b:=43847917882) (c:=43849850880) (lo:=1869200504) (mid:=1869276963) (hi:=1869355882) (u:=76459) (v:=78919) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847024640=1869240648 :=
  positive_midpoint (a:=43846041600) (b:=43847024640) (c:=43847917882) (lo:=1869200504) (mid:=1869240648) (hi:=1869276963) (u:=40144) (v:=36315) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846533120=1869220495 :=
  positive_midpoint (a:=43846041600) (b:=43846533120) (c:=43847024640) (lo:=1869200504) (mid:=1869220495) (hi:=1869240648) (u:=19991) (v:=20153) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846287360=1869210591 :=
  positive_midpoint (a:=43846041600) (b:=43846287360) (c:=43846533120) (lo:=1869200504) (mid:=1869210591) (hi:=1869220495) (u:=10087) (v:=9904) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846164480=1869205550 :=
  positive_midpoint (a:=43846041600) (b:=43846164480) (c:=43846287360) (lo:=1869200504) (mid:=1869205550) (hi:=1869210591) (u:=5046) (v:=5041) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846410240=1869215517 :=
  positive_midpoint (a:=43846287360) (b:=43846410240) (c:=43846533120) (lo:=1869210591) (mid:=1869215517) (hi:=1869220495) (u:=4926) (v:=4978) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846778880=1869230509 :=
  positive_midpoint (a:=43846533120) (b:=43846778880) (c:=43847024640) (lo:=1869220495) (mid:=1869230509) (hi:=1869240648) (u:=10014) (v:=10139) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846656000=1869225486 :=
  positive_midpoint (a:=43846533120) (b:=43846656000) (c:=43846778880) (lo:=1869220495) (mid:=1869225486) (hi:=1869230509) (u:=4991) (v:=5023) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43846901760=1869235633 :=
  positive_midpoint (a:=43846778880) (b:=43846901760) (c:=43847024640) (lo:=1869230509) (mid:=1869235633) (hi:=1869240648) (u:=5124) (v:=5015) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847516160=1869260629 :=
  positive_midpoint (a:=43847024640) (b:=43847516160) (c:=43847917882) (lo:=1869240648) (mid:=1869260629) (hi:=1869276963) (u:=19981) (v:=16334) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847270400=1869250594 :=
  positive_midpoint (a:=43847024640) (b:=43847270400) (c:=43847516160) (lo:=1869240648) (mid:=1869250594) (hi:=1869260629) (u:=9946) (v:=10035) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847147520=1869245616 :=
  positive_midpoint (a:=43847024640) (b:=43847147520) (c:=43847270400) (lo:=1869240648) (mid:=1869245616) (hi:=1869250594) (u:=4968) (v:=4978) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847393280=1869255577 :=
  positive_midpoint (a:=43847270400) (b:=43847393280) (c:=43847516160) (lo:=1869250594) (mid:=1869255577) (hi:=1869260629) (u:=4983) (v:=5052) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847761920=1869270550 :=
  positive_midpoint (a:=43847516160) (b:=43847761920) (c:=43847917882) (lo:=1869260629) (mid:=1869270550) (hi:=1869276963) (u:=9921) (v:=6413) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847639040=1869265575 :=
  positive_midpoint (a:=43847516160) (b:=43847639040) (c:=43847761920) (lo:=1869260629) (mid:=1869265575) (hi:=1869270550) (u:=4946) (v:=4975) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43847884800=1869275548 :=
  positive_midpoint (a:=43847761920) (b:=43847884800) (c:=43847917882) (lo:=1869270550) (mid:=1869275548) (hi:=1869276963) (u:=4998) (v:=1415) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848867840=1869315702 :=
  positive_midpoint (a:=43847917882) (b:=43848867840) (c:=43849850880) (lo:=1869276963) (mid:=1869315702) (hi:=1869355882) (u:=38739) (v:=40180) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848376320=1869295585 :=
  positive_midpoint (a:=43847917882) (b:=43848376320) (c:=43848867840) (lo:=1869276963) (mid:=1869295585) (hi:=1869315702) (u:=18622) (v:=20117) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848130560=1869285646 :=
  positive_midpoint (a:=43847917882) (b:=43848130560) (c:=43848376320) (lo:=1869276963) (mid:=1869285646) (hi:=1869295585) (u:=8683) (v:=9939) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848007680=1869280666 :=
  positive_midpoint (a:=43847917882) (b:=43848007680) (c:=43848130560) (lo:=1869276963) (mid:=1869280666) (hi:=1869285646) (u:=3703) (v:=4980) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848253440=1869290561 :=
  positive_midpoint (a:=43848130560) (b:=43848253440) (c:=43848376320) (lo:=1869285646) (mid:=1869290561) (hi:=1869295585) (u:=4915) (v:=5024) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848622080=1869305663 :=
  positive_midpoint (a:=43848376320) (b:=43848622080) (c:=43848867840) (lo:=1869295585) (mid:=1869305663) (hi:=1869315702) (u:=10078) (v:=10039) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848499200=1869300661 :=
  positive_midpoint (a:=43848376320) (b:=43848499200) (c:=43848622080) (lo:=1869295585) (mid:=1869300661) (hi:=1869305663) (u:=5076) (v:=5002) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848744960=1869310736 :=
  positive_midpoint (a:=43848622080) (b:=43848744960) (c:=43848867840) (lo:=1869305663) (mid:=1869310736) (hi:=1869315702) (u:=5073) (v:=4966) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849359360=1869335772 :=
  positive_midpoint (a:=43848867840) (b:=43849359360) (c:=43849850880) (lo:=1869315702) (mid:=1869335772) (hi:=1869355882) (u:=20070) (v:=20110) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849113600=1869325725 :=
  positive_midpoint (a:=43848867840) (b:=43849113600) (c:=43849359360) (lo:=1869315702) (mid:=1869325725) (hi:=1869335772) (u:=10023) (v:=10047) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43848990720=1869320683 :=
  positive_midpoint (a:=43848867840) (b:=43848990720) (c:=43849113600) (lo:=1869315702) (mid:=1869320683) (hi:=1869325725) (u:=4981) (v:=5042) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849236480=1869330759 :=
  positive_midpoint (a:=43849113600) (b:=43849236480) (c:=43849359360) (lo:=1869325725) (mid:=1869330759) (hi:=1869335772) (u:=5034) (v:=5013) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849605120=1869345824 :=
  positive_midpoint (a:=43849359360) (b:=43849605120) (c:=43849850880) (lo:=1869335772) (mid:=1869345824) (hi:=1869355882) (u:=10052) (v:=10058) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849482240=1869340774 :=
  positive_midpoint (a:=43849359360) (b:=43849482240) (c:=43849605120) (lo:=1869335772) (mid:=1869340774) (hi:=1869345824) (u:=5002) (v:=5050) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849728000=1869350905 :=
  positive_midpoint (a:=43849605120) (b:=43849728000) (c:=43849850880) (lo:=1869345824) (mid:=1869350905) (hi:=1869355882) (u:=5081) (v:=4977) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851694080=1869430978 :=
  positive_midpoint (a:=43849850880) (b:=43851694080) (c:=43853660160) (lo:=1869355882) (mid:=1869430978) (hi:=1869510757) (u:=75096) (v:=79779) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850711040=1869390956 :=
  positive_midpoint (a:=43849850880) (b:=43850711040) (c:=43851694080) (lo:=1869355882) (mid:=1869390956) (hi:=1869430978) (u:=35074) (v:=40022) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850225171=1869371208 :=
  positive_midpoint (a:=43849850880) (b:=43850225171) (c:=43850711040) (lo:=1869355882) (mid:=1869371208) (hi:=1869390956) (u:=15326) (v:=19748) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850096640=1869365985 :=
  positive_midpoint (a:=43849850880) (b:=43850096640) (c:=43850225171) (lo:=1869355882) (mid:=1869365985) (hi:=1869371208) (u:=10103) (v:=5223) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43849973760=1869360962 :=
  positive_midpoint (a:=43849850880) (b:=43849973760) (c:=43850096640) (lo:=1869355882) (mid:=1869360962) (hi:=1869365985) (u:=5080) (v:=5023) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850219520=1869370977 :=
  positive_midpoint (a:=43850096640) (b:=43850219520) (c:=43850225171) (lo:=1869365985) (mid:=1869370977) (hi:=1869371208) (u:=4992) (v:=231) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850465280=1869380958 :=
  positive_midpoint (a:=43850225171) (b:=43850465280) (c:=43850711040) (lo:=1869371208) (mid:=1869380958) (hi:=1869390956) (u:=9750) (v:=9998) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850342400=1869375972 :=
  positive_midpoint (a:=43850225171) (b:=43850342400) (c:=43850465280) (lo:=1869371208) (mid:=1869375972) (hi:=1869380958) (u:=4764) (v:=4986) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850588160=1869385901 :=
  positive_midpoint (a:=43850465280) (b:=43850588160) (c:=43850711040) (lo:=1869380958) (mid:=1869385901) (hi:=1869390956) (u:=4943) (v:=5055) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851202560=1869410933 :=
  positive_midpoint (a:=43850711040) (b:=43851202560) (c:=43851694080) (lo:=1869390956) (mid:=1869410933) (hi:=1869430978) (u:=19977) (v:=20045) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850956800=1869400911 :=
  positive_midpoint (a:=43850711040) (b:=43850956800) (c:=43851202560) (lo:=1869390956) (mid:=1869400911) (hi:=1869410933) (u:=9955) (v:=10022) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43850833920=1869395962 :=
  positive_midpoint (a:=43850711040) (b:=43850833920) (c:=43850956800) (lo:=1869390956) (mid:=1869395962) (hi:=1869400911) (u:=5006) (v:=4949) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851079680=1869405901 :=
  positive_midpoint (a:=43850956800) (b:=43851079680) (c:=43851202560) (lo:=1869400911) (mid:=1869405901) (hi:=1869410933) (u:=4990) (v:=5032) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851448320=1869420969 :=
  positive_midpoint (a:=43851202560) (b:=43851448320) (c:=43851694080) (lo:=1869410933) (mid:=1869420969) (hi:=1869430978) (u:=10036) (v:=10009) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851325440=1869415949 :=
  positive_midpoint (a:=43851202560) (b:=43851325440) (c:=43851448320) (lo:=1869410933) (mid:=1869415949) (hi:=1869420969) (u:=5016) (v:=5020) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851571200=1869426010 :=
  positive_midpoint (a:=43851448320) (b:=43851571200) (c:=43851694080) (lo:=1869420969) (mid:=1869426010) (hi:=1869430978) (u:=5041) (v:=4968) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852677120=1869470764 :=
  positive_midpoint (a:=43851694080) (b:=43852677120) (c:=43853660160) (lo:=1869430978) (mid:=1869470764) (hi:=1869510757) (u:=39786) (v:=39993) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852185600=1869450981 :=
  positive_midpoint (a:=43851694080) (b:=43852185600) (c:=43852677120) (lo:=1869430978) (mid:=1869450981) (hi:=1869470764) (u:=20003) (v:=19783) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851939840=1869440919 :=
  positive_midpoint (a:=43851694080) (b:=43851939840) (c:=43852185600) (lo:=1869430978) (mid:=1869440919) (hi:=1869450981) (u:=9941) (v:=10062) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43851816960=1869435981 :=
  positive_midpoint (a:=43851694080) (b:=43851816960) (c:=43851939840) (lo:=1869430978) (mid:=1869435981) (hi:=1869440919) (u:=5003) (v:=4938) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852062720=1869445975 :=
  positive_midpoint (a:=43851939840) (b:=43852062720) (c:=43852185600) (lo:=1869440919) (mid:=1869445975) (hi:=1869450981) (u:=5056) (v:=5006) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852431360=1869460775 :=
  positive_midpoint (a:=43852185600) (b:=43852431360) (c:=43852677120) (lo:=1869450981) (mid:=1869460775) (hi:=1869470764) (u:=9794) (v:=9989) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852308480=1869455875 :=
  positive_midpoint (a:=43852185600) (b:=43852308480) (c:=43852431360) (lo:=1869450981) (mid:=1869455875) (hi:=1869460775) (u:=4894) (v:=4900) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852554240=1869465763 :=
  positive_midpoint (a:=43852431360) (b:=43852554240) (c:=43852677120) (lo:=1869460775) (mid:=1869465763) (hi:=1869470764) (u:=4988) (v:=5001) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43853168640=1869490766 :=
  positive_midpoint (a:=43852677120) (b:=43853168640) (c:=43853660160) (lo:=1869470764) (mid:=1869490766) (hi:=1869510757) (u:=20002) (v:=19991) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852922880=1869480789 :=
  positive_midpoint (a:=43852677120) (b:=43852922880) (c:=43853168640) (lo:=1869470764) (mid:=1869480789) (hi:=1869490766) (u:=10025) (v:=9977) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43852800000=1869475735 :=
  positive_midpoint (a:=43852677120) (b:=43852800000) (c:=43852922880) (lo:=1869470764) (mid:=1869475735) (hi:=1869480789) (u:=4971) (v:=5054) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43853045760=1869485744 :=
  positive_midpoint (a:=43852922880) (b:=43853045760) (c:=43853168640) (lo:=1869480789) (mid:=1869485744) (hi:=1869490766) (u:=4955) (v:=5022) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43853414400=1869500797 :=
  positive_midpoint (a:=43853168640) (b:=43853414400) (c:=43853660160) (lo:=1869490766) (mid:=1869500797) (hi:=1869510757) (u:=10031) (v:=9960) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43853291520=1869495689 :=
  positive_midpoint (a:=43853168640) (b:=43853291520) (c:=43853414400) (lo:=1869490766) (mid:=1869495689) (hi:=1869500797) (u:=4923) (v:=5108) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43853537280=1869505769 :=
  positive_midpoint (a:=43853414400) (b:=43853537280) (c:=43853660160) (lo:=1869500797) (mid:=1869505769) (hi:=1869510757) (u:=4972) (v:=4988) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank228061FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43847917881:ℕ).primeCounting=1869276963 := c272 h0 h1
theorem rank228049FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43850225170:ℕ).primeCounting=1869371208 := c292 h0 h1
end ConfirmedCensus43816181760To44319498240
