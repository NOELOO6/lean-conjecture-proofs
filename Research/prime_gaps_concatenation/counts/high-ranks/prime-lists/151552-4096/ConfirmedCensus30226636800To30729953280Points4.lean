module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c288 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258708480=1310729617 :=
  positive_midpoint (a:=30254899200) (b:=30258708480) (c:=30262517760) (lo:=1310571966) (mid:=1310729617) (hi:=1310887673) (u:=157651) (v:=158056) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256742400=1310648168 :=
  positive_midpoint (a:=30254899200) (b:=30256742400) (c:=30258708480) (lo:=1310571966) (mid:=1310648168) (hi:=1310729617) (u:=76202) (v:=81449) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255882240=1310612591 :=
  positive_midpoint (a:=30254899200) (b:=30255882240) (c:=30256742400) (lo:=1310571966) (mid:=1310612591) (hi:=1310648168) (u:=40625) (v:=35577) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255390720=1310592237 :=
  positive_midpoint (a:=30254899200) (b:=30255390720) (c:=30255882240) (lo:=1310571966) (mid:=1310592237) (hi:=1310612591) (u:=20271) (v:=20354) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255144960=1310582024 :=
  positive_midpoint (a:=30254899200) (b:=30255144960) (c:=30255390720) (lo:=1310571966) (mid:=1310582024) (hi:=1310592237) (u:=10058) (v:=10213) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255022080=1310577050 :=
  positive_midpoint (a:=30254899200) (b:=30255022080) (c:=30255144960) (lo:=1310571966) (mid:=1310577050) (hi:=1310582024) (u:=5084) (v:=4974) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255267840=1310587088 :=
  positive_midpoint (a:=30255144960) (b:=30255267840) (c:=30255390720) (lo:=1310582024) (mid:=1310587088) (hi:=1310592237) (u:=5064) (v:=5149) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255636480=1310602461 :=
  positive_midpoint (a:=30255390720) (b:=30255636480) (c:=30255882240) (lo:=1310592237) (mid:=1310602461) (hi:=1310612591) (u:=10224) (v:=10130) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255513600=1310597417 :=
  positive_midpoint (a:=30255390720) (b:=30255513600) (c:=30255636480) (lo:=1310592237) (mid:=1310597417) (hi:=1310602461) (u:=5180) (v:=5044) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30255759360=1310607570 :=
  positive_midpoint (a:=30255636480) (b:=30255759360) (c:=30255882240) (lo:=1310602461) (mid:=1310607570) (hi:=1310612591) (u:=5109) (v:=5021) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256362157=1310632438 :=
  positive_midpoint (a:=30255882240) (b:=30256362157) (c:=30256742400) (lo:=1310612591) (mid:=1310632438) (hi:=1310648168) (u:=19847) (v:=15730) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256128000=1310622728 :=
  positive_midpoint (a:=30255882240) (b:=30256128000) (c:=30256362157) (lo:=1310612591) (mid:=1310622728) (hi:=1310632438) (u:=10137) (v:=9710) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256005120=1310617617 :=
  positive_midpoint (a:=30255882240) (b:=30256005120) (c:=30256128000) (lo:=1310612591) (mid:=1310617617) (hi:=1310622728) (u:=5026) (v:=5111) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256250880=1310627780 :=
  positive_midpoint (a:=30256128000) (b:=30256250880) (c:=30256362157) (lo:=1310622728) (mid:=1310627780) (hi:=1310632438) (u:=5052) (v:=4658) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256496640=1310638032 :=
  positive_midpoint (a:=30256362157) (b:=30256496640) (c:=30256742400) (lo:=1310632438) (mid:=1310638032) (hi:=1310648168) (u:=5594) (v:=10136) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256373760=1310632925 :=
  positive_midpoint (a:=30256362157) (b:=30256373760) (c:=30256496640) (lo:=1310632438) (mid:=1310632925) (hi:=1310638032) (u:=487) (v:=5107) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256619520=1310643128 :=
  positive_midpoint (a:=30256496640) (b:=30256619520) (c:=30256742400) (lo:=1310638032) (mid:=1310643128) (hi:=1310648168) (u:=5096) (v:=5040) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257725440=1310689026 :=
  positive_midpoint (a:=30256742400) (b:=30257725440) (c:=30258708480) (lo:=1310648168) (mid:=1310689026) (hi:=1310729617) (u:=40858) (v:=40591) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257233920=1310668610 :=
  positive_midpoint (a:=30256742400) (b:=30257233920) (c:=30257725440) (lo:=1310648168) (mid:=1310668610) (hi:=1310689026) (u:=20442) (v:=20416) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256988160=1310658443 :=
  positive_midpoint (a:=30256742400) (b:=30256988160) (c:=30257233920) (lo:=1310648168) (mid:=1310658443) (hi:=1310668610) (u:=10275) (v:=10167) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30256865280=1310653300 :=
  positive_midpoint (a:=30256742400) (b:=30256865280) (c:=30256988160) (lo:=1310648168) (mid:=1310653300) (hi:=1310658443) (u:=5132) (v:=5143) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257111040=1310663584 :=
  positive_midpoint (a:=30256988160) (b:=30257111040) (c:=30257233920) (lo:=1310658443) (mid:=1310663584) (hi:=1310668610) (u:=5141) (v:=5026) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257479680=1310678853 :=
  positive_midpoint (a:=30257233920) (b:=30257479680) (c:=30257725440) (lo:=1310668610) (mid:=1310678853) (hi:=1310689026) (u:=10243) (v:=10173) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257356800=1310673705 :=
  positive_midpoint (a:=30257233920) (b:=30257356800) (c:=30257479680) (lo:=1310668610) (mid:=1310673705) (hi:=1310678853) (u:=5095) (v:=5148) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257602560=1310683952 :=
  positive_midpoint (a:=30257479680) (b:=30257602560) (c:=30257725440) (lo:=1310678853) (mid:=1310683952) (hi:=1310689026) (u:=5099) (v:=5074) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258216960=1310709190 :=
  positive_midpoint (a:=30257725440) (b:=30258216960) (c:=30258708480) (lo:=1310689026) (mid:=1310709190) (hi:=1310729617) (u:=20164) (v:=20427) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257971200=1310699152 :=
  positive_midpoint (a:=30257725440) (b:=30257971200) (c:=30258216960) (lo:=1310689026) (mid:=1310699152) (hi:=1310709190) (u:=10126) (v:=10038) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30257848320=1310694140 :=
  positive_midpoint (a:=30257725440) (b:=30257848320) (c:=30257971200) (lo:=1310689026) (mid:=1310694140) (hi:=1310699152) (u:=5114) (v:=5012) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258094080=1310704154 :=
  positive_midpoint (a:=30257971200) (b:=30258094080) (c:=30258216960) (lo:=1310699152) (mid:=1310704154) (hi:=1310709190) (u:=5002) (v:=5036) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258462720=1310719460 :=
  positive_midpoint (a:=30258216960) (b:=30258462720) (c:=30258708480) (lo:=1310709190) (mid:=1310719460) (hi:=1310729617) (u:=10270) (v:=10157) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258339840=1310714359 :=
  positive_midpoint (a:=30258216960) (b:=30258339840) (c:=30258462720) (lo:=1310709190) (mid:=1310714359) (hi:=1310719460) (u:=5169) (v:=5101) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258585600=1310724505 :=
  positive_midpoint (a:=30258462720) (b:=30258585600) (c:=30258708480) (lo:=1310719460) (mid:=1310724505) (hi:=1310729617) (u:=5045) (v:=5112) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260551680=1310805846 :=
  positive_midpoint (a:=30258708480) (b:=30260551680) (c:=30262517760) (lo:=1310729617) (mid:=1310805846) (hi:=1310887673) (u:=76229) (v:=81827) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259691520=1310770155 :=
  positive_midpoint (a:=30258708480) (b:=30259691520) (c:=30260551680) (lo:=1310729617) (mid:=1310770155) (hi:=1310805846) (u:=40538) (v:=35691) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259200000=1310749846 :=
  positive_midpoint (a:=30258708480) (b:=30259200000) (c:=30259691520) (lo:=1310729617) (mid:=1310749846) (hi:=1310770155) (u:=20229) (v:=20309) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258954240=1310739709 :=
  positive_midpoint (a:=30258708480) (b:=30258954240) (c:=30259200000) (lo:=1310729617) (mid:=1310739709) (hi:=1310749846) (u:=10092) (v:=10137) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30258831360=1310734616 :=
  positive_midpoint (a:=30258708480) (b:=30258831360) (c:=30258954240) (lo:=1310729617) (mid:=1310734616) (hi:=1310739709) (u:=4999) (v:=5093) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259077120=1310744784 :=
  positive_midpoint (a:=30258954240) (b:=30259077120) (c:=30259200000) (lo:=1310739709) (mid:=1310744784) (hi:=1310749846) (u:=5075) (v:=5062) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259445760=1310760000 :=
  positive_midpoint (a:=30259200000) (b:=30259445760) (c:=30259691520) (lo:=1310749846) (mid:=1310760000) (hi:=1310770155) (u:=10154) (v:=10155) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259322880=1310754914 :=
  positive_midpoint (a:=30259200000) (b:=30259322880) (c:=30259445760) (lo:=1310749846) (mid:=1310754914) (hi:=1310760000) (u:=5068) (v:=5086) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259568640=1310765148 :=
  positive_midpoint (a:=30259445760) (b:=30259568640) (c:=30259691520) (lo:=1310760000) (mid:=1310765148) (hi:=1310770155) (u:=5148) (v:=5007) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260060160=1310785443 :=
  positive_midpoint (a:=30259691520) (b:=30260060160) (c:=30260551680) (lo:=1310770155) (mid:=1310785443) (hi:=1310805846) (u:=15288) (v:=20403) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259937280=1310780346 :=
  positive_midpoint (a:=30259691520) (b:=30259937280) (c:=30260060160) (lo:=1310770155) (mid:=1310780346) (hi:=1310785443) (u:=10191) (v:=5097) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30259814400=1310775217 :=
  positive_midpoint (a:=30259691520) (b:=30259814400) (c:=30259937280) (lo:=1310770155) (mid:=1310775217) (hi:=1310780346) (u:=5062) (v:=5129) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260024390=1310783953 :=
  positive_midpoint (a:=30259937280) (b:=30260024390) (c:=30260060160) (lo:=1310780346) (mid:=1310783953) (hi:=1310785443) (u:=3607) (v:=1490) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260305920=1310795607 :=
  positive_midpoint (a:=30260060160) (b:=30260305920) (c:=30260551680) (lo:=1310785443) (mid:=1310795607) (hi:=1310805846) (u:=10164) (v:=10239) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260183040=1310790568 :=
  positive_midpoint (a:=30260060160) (b:=30260183040) (c:=30260305920) (lo:=1310785443) (mid:=1310790568) (hi:=1310795607) (u:=5125) (v:=5039) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260428800=1310800729 :=
  positive_midpoint (a:=30260305920) (b:=30260428800) (c:=30260551680) (lo:=1310795607) (mid:=1310800729) (hi:=1310805846) (u:=5122) (v:=5117) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261534720=1310846782 :=
  positive_midpoint (a:=30260551680) (b:=30261534720) (c:=30262517760) (lo:=1310805846) (mid:=1310846782) (hi:=1310887673) (u:=40936) (v:=40891) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261043200=1310826356 :=
  positive_midpoint (a:=30260551680) (b:=30261043200) (c:=30261534720) (lo:=1310805846) (mid:=1310826356) (hi:=1310846782) (u:=20510) (v:=20426) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260797440=1310816030 :=
  positive_midpoint (a:=30260551680) (b:=30260797440) (c:=30261043200) (lo:=1310805846) (mid:=1310816030) (hi:=1310826356) (u:=10184) (v:=10326) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260674560=1310810953 :=
  positive_midpoint (a:=30260551680) (b:=30260674560) (c:=30260797440) (lo:=1310805846) (mid:=1310810953) (hi:=1310816030) (u:=5107) (v:=5077) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30260920320=1310821229 :=
  positive_midpoint (a:=30260797440) (b:=30260920320) (c:=30261043200) (lo:=1310816030) (mid:=1310821229) (hi:=1310826356) (u:=5199) (v:=5127) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261288960=1310836549 :=
  positive_midpoint (a:=30261043200) (b:=30261288960) (c:=30261534720) (lo:=1310826356) (mid:=1310836549) (hi:=1310846782) (u:=10193) (v:=10233) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261166080=1310831426 :=
  positive_midpoint (a:=30261043200) (b:=30261166080) (c:=30261288960) (lo:=1310826356) (mid:=1310831426) (hi:=1310836549) (u:=5070) (v:=5123) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261411840=1310841666 :=
  positive_midpoint (a:=30261288960) (b:=30261411840) (c:=30261534720) (lo:=1310836549) (mid:=1310841666) (hi:=1310846782) (u:=5117) (v:=5116) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30262026240=1310867162 :=
  positive_midpoint (a:=30261534720) (b:=30262026240) (c:=30262517760) (lo:=1310846782) (mid:=1310867162) (hi:=1310887673) (u:=20380) (v:=20511) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261780480=1310856962 :=
  positive_midpoint (a:=30261534720) (b:=30261780480) (c:=30262026240) (lo:=1310846782) (mid:=1310856962) (hi:=1310867162) (u:=10180) (v:=10200) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261657600=1310851908 :=
  positive_midpoint (a:=30261534720) (b:=30261657600) (c:=30261780480) (lo:=1310846782) (mid:=1310851908) (hi:=1310856962) (u:=5126) (v:=5054) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30261903360=1310862030 :=
  positive_midpoint (a:=30261780480) (b:=30261903360) (c:=30262026240) (lo:=1310856962) (mid:=1310862030) (hi:=1310867162) (u:=5068) (v:=5132) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30262272000=1310877360 :=
  positive_midpoint (a:=30262026240) (b:=30262272000) (c:=30262517760) (lo:=1310867162) (mid:=1310877360) (hi:=1310887673) (u:=10198) (v:=10313) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30262149120=1310872339 :=
  positive_midpoint (a:=30262026240) (b:=30262149120) (c:=30262272000) (lo:=1310867162) (mid:=1310872339) (hi:=1310877360) (u:=5177) (v:=5021) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30262394880=1310882533 :=
  positive_midpoint (a:=30262272000) (b:=30262394880) (c:=30262517760) (lo:=1310877360) (mid:=1310882533) (hi:=1310887673) (u:=5173) (v:=5140) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank330509FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30256362156:ℕ).primeCounting=1310632438 := c268 h0 h1
theorem rank330469FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30260024389:ℕ).primeCounting=1310783953 := c299 h0 h1
end ConfirmedCensus30226636800To30729953280
