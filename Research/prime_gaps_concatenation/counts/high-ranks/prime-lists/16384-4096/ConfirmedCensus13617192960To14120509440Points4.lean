module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c288 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640759682=612056034 :=
  positive_midpoint (a:=13638205440) (b:=13640759682) (c:=13643625767) (lo:=611946562) (mid:=612056034) (hi:=612178925) (u:=109472) (v:=122891) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639680000=612009816 :=
  positive_midpoint (a:=13638205440) (b:=13639680000) (c:=13640759682) (lo:=611946562) (mid:=612009816) (hi:=612056034) (u:=63254) (v:=46218) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639065600=611983434 :=
  positive_midpoint (a:=13638205440) (b:=13639065600) (c:=13639680000) (lo:=611946562) (mid:=611983434) (hi:=612009816) (u:=36872) (v:=26382) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638696960=611967653 :=
  positive_midpoint (a:=13638205440) (b:=13638696960) (c:=13639065600) (lo:=611946562) (mid:=611967653) (hi:=611983434) (u:=21091) (v:=15781) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638451200=611957163 :=
  positive_midpoint (a:=13638205440) (b:=13638451200) (c:=13638696960) (lo:=611946562) (mid:=611957163) (hi:=611967653) (u:=10601) (v:=10490) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638328320=611951875 :=
  positive_midpoint (a:=13638205440) (b:=13638328320) (c:=13638451200) (lo:=611946562) (mid:=611951875) (hi:=611957163) (u:=5313) (v:=5288) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638574080=611962473 :=
  positive_midpoint (a:=13638451200) (b:=13638574080) (c:=13638696960) (lo:=611957163) (mid:=611962473) (hi:=611967653) (u:=5310) (v:=5180) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638942720=611978233 :=
  positive_midpoint (a:=13638696960) (b:=13638942720) (c:=13639065600) (lo:=611967653) (mid:=611978233) (hi:=611983434) (u:=10580) (v:=5201) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638819840=611972943 :=
  positive_midpoint (a:=13638696960) (b:=13638819840) (c:=13638942720) (lo:=611967653) (mid:=611972943) (hi:=611978233) (u:=5290) (v:=5290) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639048050=611982695 :=
  positive_midpoint (a:=13638942720) (b:=13639048050) (c:=13639065600) (lo:=611978233) (mid:=611982695) (hi:=611983434) (u:=4462) (v:=739) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639420107=611998555 :=
  positive_midpoint (a:=13639065600) (b:=13639420107) (c:=13639680000) (lo:=611983434) (mid:=611998555) (hi:=612009816) (u:=15121) (v:=11261) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639271282=611992278 :=
  positive_midpoint (a:=13639065600) (b:=13639271282) (c:=13639420107) (lo:=611983434) (mid:=611992278) (hi:=611998555) (u:=8844) (v:=6277) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639188480=611988752 :=
  positive_midpoint (a:=13639065600) (b:=13639188480) (c:=13639271282) (lo:=611983434) (mid:=611988752) (hi:=611992278) (u:=5318) (v:=3526) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639311360=611993917 :=
  positive_midpoint (a:=13639271282) (b:=13639311360) (c:=13639420107) (lo:=611992278) (mid:=611993917) (hi:=611998555) (u:=1639) (v:=4638) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639557120=612004501 :=
  positive_midpoint (a:=13639420107) (b:=13639557120) (c:=13639680000) (lo:=611998555) (mid:=612004501) (hi:=612009816) (u:=5946) (v:=5315) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639434240=611999162 :=
  positive_midpoint (a:=13639420107) (b:=13639434240) (c:=13639557120) (lo:=611998555) (mid:=611999162) (hi:=612004501) (u:=607) (v:=5339) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639643351=612008251 :=
  positive_midpoint (a:=13639557120) (b:=13639643351) (c:=13639680000) (lo:=612004501) (mid:=612008251) (hi:=612009816) (u:=3750) (v:=1565) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640201494=612032070 :=
  positive_midpoint (a:=13639680000) (b:=13640201494) (c:=13640759682) (lo:=612009816) (mid:=612032070) (hi:=612056034) (u:=22254) (v:=23964) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639941021=612020972 :=
  positive_midpoint (a:=13639680000) (b:=13639941021) (c:=13640201494) (lo:=612009816) (mid:=612020972) (hi:=612032070) (u:=11156) (v:=11098) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639829394=612016246 :=
  positive_midpoint (a:=13639680000) (b:=13639829394) (c:=13639941021) (lo:=612009816) (mid:=612016246) (hi:=612020972) (u:=6430) (v:=4726) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639802880=612015081 :=
  positive_midpoint (a:=13639680000) (b:=13639802880) (c:=13639829394) (lo:=612009816) (mid:=612015081) (hi:=612016246) (u:=5265) (v:=1165) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13639925760=612020317 :=
  positive_midpoint (a:=13639829394) (b:=13639925760) (c:=13639941021) (lo:=612016246) (mid:=612020317) (hi:=612020972) (u:=4071) (v:=655) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640089861=612027332 :=
  positive_midpoint (a:=13639941021) (b:=13640089861) (c:=13640201494) (lo:=612020972) (mid:=612027332) (hi:=612032070) (u:=6360) (v:=4738) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640048640=612025592 :=
  positive_midpoint (a:=13639941021) (b:=13640048640) (c:=13640089861) (lo:=612020972) (mid:=612025592) (hi:=612027332) (u:=4620) (v:=1740) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640171520=612030761 :=
  positive_midpoint (a:=13640089861) (b:=13640171520) (c:=13640201494) (lo:=612027332) (mid:=612030761) (hi:=612032070) (u:=3429) (v:=1309) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640499188=612044850 :=
  positive_midpoint (a:=13640201494) (b:=13640499188) (c:=13640759682) (lo:=612032070) (mid:=612044850) (hi:=612056034) (u:=12780) (v:=11184) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640294400=612036028 :=
  positive_midpoint (a:=13640201494) (b:=13640294400) (c:=13640499188) (lo:=612032070) (mid:=612036028) (hi:=612044850) (u:=3958) (v:=8822) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640275916=612035250 :=
  positive_midpoint (a:=13640201494) (b:=13640275916) (c:=13640294400) (lo:=612032070) (mid:=612035250) (hi:=612036028) (u:=3180) (v:=778) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640417280=612041253 :=
  positive_midpoint (a:=13640294400) (b:=13640417280) (c:=13640499188) (lo:=612036028) (mid:=612041253) (hi:=612044850) (u:=5225) (v:=3597) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640663040=612051951 :=
  positive_midpoint (a:=13640499188) (b:=13640663040) (c:=13640759682) (lo:=612044850) (mid:=612051951) (hi:=612056034) (u:=7101) (v:=4083) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640540160=612046612 :=
  positive_midpoint (a:=13640499188) (b:=13640540160) (c:=13640663040) (lo:=612044850) (mid:=612046612) (hi:=612051951) (u:=1762) (v:=5339) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640722468=612054485 :=
  positive_midpoint (a:=13640663040) (b:=13640722468) (c:=13640759682) (lo:=612051951) (mid:=612054485) (hi:=612056034) (u:=2534) (v:=1549) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642397297=612126275 :=
  positive_midpoint (a:=13640759682) (b:=13642397297) (c:=13643625767) (lo:=612056034) (mid:=612126275) (hi:=612178925) (u:=70241) (v:=52650) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641523200=612088827 :=
  positive_midpoint (a:=13640759682) (b:=13641523200) (c:=13642397297) (lo:=612056034) (mid:=612088827) (hi:=612126275) (u:=32793) (v:=37448) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641154560=612072972 :=
  positive_midpoint (a:=13640759682) (b:=13641154560) (c:=13641523200) (lo:=612056034) (mid:=612072972) (hi:=612088827) (u:=16938) (v:=15855) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640908800=612062385 :=
  positive_midpoint (a:=13640759682) (b:=13640908800) (c:=13641154560) (lo:=612056034) (mid:=612062385) (hi:=612072972) (u:=6351) (v:=10587) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13640785920=612057154 :=
  positive_midpoint (a:=13640759682) (b:=13640785920) (c:=13640908800) (lo:=612056034) (mid:=612057154) (hi:=612062385) (u:=1120) (v:=5231) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641031680=612067670 :=
  positive_midpoint (a:=13640908800) (b:=13641031680) (c:=13641154560) (lo:=612062385) (mid:=612067670) (hi:=612072972) (u:=5285) (v:=5302) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641317916=612079925 :=
  positive_midpoint (a:=13641154560) (b:=13641317916) (c:=13641523200) (lo:=612072972) (mid:=612079925) (hi:=612088827) (u:=6953) (v:=8902) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641277440=612078196 :=
  positive_midpoint (a:=13641154560) (b:=13641277440) (c:=13641317916) (lo:=612072972) (mid:=612078196) (hi:=612079925) (u:=5224) (v:=1729) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641400320=612083466 :=
  positive_midpoint (a:=13641317916) (b:=13641400320) (c:=13641523200) (lo:=612079925) (mid:=612083466) (hi:=612088827) (u:=3541) (v:=5361) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642014720=612109897 :=
  positive_midpoint (a:=13641523200) (b:=13642014720) (c:=13642397297) (lo:=612088827) (mid:=612109897) (hi:=612126275) (u:=21070) (v:=16378) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641768960=612099363 :=
  positive_midpoint (a:=13641523200) (b:=13641768960) (c:=13642014720) (lo:=612088827) (mid:=612099363) (hi:=612109897) (u:=10536) (v:=10534) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641646080=612094040 :=
  positive_midpoint (a:=13641523200) (b:=13641646080) (c:=13641768960) (lo:=612088827) (mid:=612094040) (hi:=612099363) (u:=5213) (v:=5323) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13641891840=612104576 :=
  positive_midpoint (a:=13641768960) (b:=13641891840) (c:=13642014720) (lo:=612099363) (mid:=612104576) (hi:=612109897) (u:=5213) (v:=5321) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642260480=612120368 :=
  positive_midpoint (a:=13642014720) (b:=13642260480) (c:=13642397297) (lo:=612109897) (mid:=612120368) (hi:=612126275) (u:=10471) (v:=5907) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642137600=612115125 :=
  positive_midpoint (a:=13642014720) (b:=13642137600) (c:=13642260480) (lo:=612109897) (mid:=612115125) (hi:=612120368) (u:=5228) (v:=5243) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642383360=612125671 :=
  positive_midpoint (a:=13642260480) (b:=13642383360) (c:=13642397297) (lo:=612120368) (mid:=612125671) (hi:=612126275) (u:=5303) (v:=604) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643104571=612156612 :=
  positive_midpoint (a:=13642397297) (b:=13643104571) (c:=13643625767) (lo:=612126275) (mid:=612156612) (hi:=612178925) (u:=30337) (v:=22313) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642629120=612136090 :=
  positive_midpoint (a:=13642397297) (b:=13642629120) (c:=13643104571) (lo:=612126275) (mid:=612136090) (hi:=612156612) (u:=9815) (v:=20522) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642508967=612131051 :=
  positive_midpoint (a:=13642397297) (b:=13642508967) (c:=13642629120) (lo:=612126275) (mid:=612131051) (hi:=612136090) (u:=4776) (v:=5039) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642506240=612130934 :=
  positive_midpoint (a:=13642397297) (b:=13642506240) (c:=13642508967) (lo:=612126275) (mid:=612130934) (hi:=612131051) (u:=4659) (v:=117) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642620639=612135730 :=
  positive_midpoint (a:=13642508967) (b:=13642620639) (c:=13642629120) (lo:=612131051) (mid:=612135730) (hi:=612136090) (u:=4679) (v:=360) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642874880=612146658 :=
  positive_midpoint (a:=13642629120) (b:=13642874880) (c:=13643104571) (lo:=612136090) (mid:=612146658) (hi:=612156612) (u:=10568) (v:=9954) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642752000=612141372 :=
  positive_midpoint (a:=13642629120) (b:=13642752000) (c:=13642874880) (lo:=612136090) (mid:=612141372) (hi:=612146658) (u:=5282) (v:=5286) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13642997760=612151996 :=
  positive_midpoint (a:=13642874880) (b:=13642997760) (c:=13643104571) (lo:=612146658) (mid:=612151996) (hi:=612156612) (u:=5338) (v:=4616) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643327936=612166095 :=
  positive_midpoint (a:=13643104571) (b:=13643327936) (c:=13643625767) (lo:=612156612) (mid:=612166095) (hi:=612178925) (u:=9483) (v:=12830) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643179025=612159816 :=
  positive_midpoint (a:=13643104571) (b:=13643179025) (c:=13643327936) (lo:=612156612) (mid:=612159816) (hi:=612166095) (u:=3204) (v:=6279) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643120640=612157318 :=
  positive_midpoint (a:=13643104571) (b:=13643120640) (c:=13643179025) (lo:=612156612) (mid:=612157318) (hi:=612159816) (u:=706) (v:=2498) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643243520=612162543 :=
  positive_midpoint (a:=13643179025) (b:=13643243520) (c:=13643327936) (lo:=612159816) (mid:=612162543) (hi:=612166095) (u:=2727) (v:=3552) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643489280=612173023 :=
  positive_midpoint (a:=13643327936) (b:=13643489280) (c:=13643625767) (lo:=612166095) (mid:=612173023) (hi:=612178925) (u:=6928) (v:=5902) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643366400=612167756 :=
  positive_midpoint (a:=13643327936) (b:=13643366400) (c:=13643489280) (lo:=612166095) (mid:=612167756) (hi:=612173023) (u:=1661) (v:=5267) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13643612160=612178344 :=
  positive_midpoint (a:=13643489280) (b:=13643612160) (c:=13643625767) (lo:=612173023) (mid:=612178344) (hi:=612178925) (u:=5321) (v:=581) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank733189FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13639048049:ℕ).primeCounting=611982695 := c263 h0 h1
theorem rank733177FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13639271281:ℕ).primeCounting=611992278 := c266 h0 h1
theorem rank733169FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13639420106:ℕ).primeCounting=611998555 := c268 h0 h1
theorem rank733157FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13639643350:ℕ).primeCounting=612008251 := c271 h0 h1
theorem rank733147FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13639829393:ℕ).primeCounting=612016246 := c274 h0 h1
theorem rank733141FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13639941020:ℕ).primeCounting=612020972 := c276 h0 h1
theorem rank733133FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13640089860:ℕ).primeCounting=612027332 := c278 h0 h1
theorem rank733127FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13640201493:ℕ).primeCounting=612032070 := c280 h0 h1
theorem rank733123FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13640275915:ℕ).primeCounting=612035250 := c281 h0 h1
theorem rank733111FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13640499187:ℕ).primeCounting=612044850 := c284 h0 h1
theorem rank733099FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13640722467:ℕ).primeCounting=612054485 := c287 h0 h1
theorem rank733097FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13640759681:ℕ).primeCounting=612056034 := c288 h0 h1
theorem rank733067FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13641317915:ℕ).primeCounting=612079925 := c294 h0 h1
theorem rank733009FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13642397296:ℕ).primeCounting=612126275 := c304 h0 h1
theorem rank733003FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13642508966:ℕ).primeCounting=612131051 := c306 h0 h1
theorem rank732997FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13642620638:ℕ).primeCounting=612135730 := c307 h0 h1
theorem rank732971FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13643104570:ℕ).primeCounting=612156612 := c312 h0 h1
theorem rank732967FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13643179024:ℕ).primeCounting=612159816 := c314 h0 h1
theorem rank732959FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13643327935:ℕ).primeCounting=612166095 := c316 h0 h1
end ConfirmedCensus13617192960To14120509440
