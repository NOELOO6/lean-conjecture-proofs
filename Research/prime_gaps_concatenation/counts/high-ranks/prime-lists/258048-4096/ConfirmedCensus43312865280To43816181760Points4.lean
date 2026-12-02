module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Boundaries
import ConfirmedCensus43312865280To43816181760Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem c288 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346288640=1848798226 :=
  positive_midpoint (a:=43342479360) (b:=43346288640) (c:=43349975040) (lo:=1848642666) (mid:=1848798226) (hi:=1848949029) (u:=155560) (v:=150803) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344322560=1848718045 :=
  positive_midpoint (a:=43342479360) (b:=43344322560) (c:=43346288640) (lo:=1848642666) (mid:=1848718045) (hi:=1848798226) (u:=75379) (v:=80181) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343339520=1848677806 :=
  positive_midpoint (a:=43342479360) (b:=43343339520) (c:=43344322560) (lo:=1848642666) (mid:=1848677806) (hi:=1848718045) (u:=35140) (v:=40239) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342848000=1848657703 :=
  positive_midpoint (a:=43342479360) (b:=43342848000) (c:=43343339520) (lo:=1848642666) (mid:=1848657703) (hi:=1848677806) (u:=15037) (v:=20103) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342725120=1848652672 :=
  positive_midpoint (a:=43342479360) (b:=43342725120) (c:=43342848000) (lo:=1848642666) (mid:=1848652672) (hi:=1848657703) (u:=10006) (v:=5031) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342602240=1848647649 :=
  positive_midpoint (a:=43342479360) (b:=43342602240) (c:=43342725120) (lo:=1848642666) (mid:=1848647649) (hi:=1848652672) (u:=4983) (v:=5023) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342767610=1848654412 :=
  positive_midpoint (a:=43342725120) (b:=43342767610) (c:=43342848000) (lo:=1848652672) (mid:=1848654412) (hi:=1848657703) (u:=1740) (v:=3291) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343093760=1848667686 :=
  positive_midpoint (a:=43342848000) (b:=43343093760) (c:=43343339520) (lo:=1848657703) (mid:=1848667686) (hi:=1848677806) (u:=9983) (v:=10120) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342970880=1848662668 :=
  positive_midpoint (a:=43342848000) (b:=43342970880) (c:=43343093760) (lo:=1848657703) (mid:=1848662668) (hi:=1848667686) (u:=4965) (v:=5018) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343216640=1848672723 :=
  positive_midpoint (a:=43343093760) (b:=43343216640) (c:=43343339520) (lo:=1848667686) (mid:=1848672723) (hi:=1848677806) (u:=5037) (v:=5083) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343831040=1848697955 :=
  positive_midpoint (a:=43343339520) (b:=43343831040) (c:=43344322560) (lo:=1848677806) (mid:=1848697955) (hi:=1848718045) (u:=20149) (v:=20090) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343585280=1848687864 :=
  positive_midpoint (a:=43343339520) (b:=43343585280) (c:=43343831040) (lo:=1848677806) (mid:=1848687864) (hi:=1848697955) (u:=10058) (v:=10091) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343462400=1848682852 :=
  positive_midpoint (a:=43343339520) (b:=43343462400) (c:=43343585280) (lo:=1848677806) (mid:=1848682852) (hi:=1848687864) (u:=5046) (v:=5012) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343708160=1848692896 :=
  positive_midpoint (a:=43343585280) (b:=43343708160) (c:=43343831040) (lo:=1848687864) (mid:=1848692896) (hi:=1848697955) (u:=5032) (v:=5059) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344076800=1848707999 :=
  positive_midpoint (a:=43343831040) (b:=43344076800) (c:=43344322560) (lo:=1848697955) (mid:=1848707999) (hi:=1848718045) (u:=10044) (v:=10046) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43343953920=1848702946 :=
  positive_midpoint (a:=43343831040) (b:=43343953920) (c:=43344076800) (lo:=1848697955) (mid:=1848702946) (hi:=1848707999) (u:=4991) (v:=5053) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344199680=1848713027 :=
  positive_midpoint (a:=43344076800) (b:=43344199680) (c:=43344322560) (lo:=1848707999) (mid:=1848713027) (hi:=1848718045) (u:=5028) (v:=5018) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345305600=1848758245 :=
  positive_midpoint (a:=43344322560) (b:=43345305600) (c:=43346288640) (lo:=1848718045) (mid:=1848758245) (hi:=1848798226) (u:=40200) (v:=39981) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344814080=1848738246 :=
  positive_midpoint (a:=43344322560) (b:=43344814080) (c:=43345305600) (lo:=1848718045) (mid:=1848738246) (hi:=1848758245) (u:=20201) (v:=19999) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344568320=1848728137 :=
  positive_midpoint (a:=43344322560) (b:=43344568320) (c:=43344814080) (lo:=1848718045) (mid:=1848728137) (hi:=1848738246) (u:=10092) (v:=10109) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344445440=1848723119 :=
  positive_midpoint (a:=43344322560) (b:=43344445440) (c:=43344568320) (lo:=1848718045) (mid:=1848723119) (hi:=1848728137) (u:=5074) (v:=5018) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344691200=1848733217 :=
  positive_midpoint (a:=43344568320) (b:=43344691200) (c:=43344814080) (lo:=1848728137) (mid:=1848733217) (hi:=1848738246) (u:=5080) (v:=5029) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345059840=1848748189 :=
  positive_midpoint (a:=43344814080) (b:=43345059840) (c:=43345305600) (lo:=1848738246) (mid:=1848748189) (hi:=1848758245) (u:=9943) (v:=10056) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43344936960=1848743241 :=
  positive_midpoint (a:=43344814080) (b:=43344936960) (c:=43345059840) (lo:=1848738246) (mid:=1848743241) (hi:=1848748189) (u:=4995) (v:=4948) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345182720=1848753218 :=
  positive_midpoint (a:=43345059840) (b:=43345182720) (c:=43345305600) (lo:=1848748189) (mid:=1848753218) (hi:=1848758245) (u:=5029) (v:=5027) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345797120=1848778140 :=
  positive_midpoint (a:=43345305600) (b:=43345797120) (c:=43346288640) (lo:=1848758245) (mid:=1848778140) (hi:=1848798226) (u:=19895) (v:=20086) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345551360=1848768069 :=
  positive_midpoint (a:=43345305600) (b:=43345551360) (c:=43345797120) (lo:=1848758245) (mid:=1848768069) (hi:=1848778140) (u:=9824) (v:=10071) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345428480=1848763128 :=
  positive_midpoint (a:=43345305600) (b:=43345428480) (c:=43345551360) (lo:=1848758245) (mid:=1848763128) (hi:=1848768069) (u:=4883) (v:=4941) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345674240=1848773098 :=
  positive_midpoint (a:=43345551360) (b:=43345674240) (c:=43345797120) (lo:=1848768069) (mid:=1848773098) (hi:=1848778140) (u:=5029) (v:=5042) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346042880=1848788245 :=
  positive_midpoint (a:=43345797120) (b:=43346042880) (c:=43346288640) (lo:=1848778140) (mid:=1848788245) (hi:=1848798226) (u:=10105) (v:=9981) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43345920000=1848783136 :=
  positive_midpoint (a:=43345797120) (b:=43345920000) (c:=43346042880) (lo:=1848778140) (mid:=1848783136) (hi:=1848788245) (u:=4996) (v:=5109) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346165760=1848793260 :=
  positive_midpoint (a:=43346042880) (b:=43346165760) (c:=43346288640) (lo:=1848788245) (mid:=1848793260) (hi:=1848798226) (u:=5015) (v:=4966) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348131840=1848873747 :=
  positive_midpoint (a:=43346288640) (b:=43348131840) (c:=43349975040) (lo:=1848798226) (mid:=1848873747) (hi:=1848949029) (u:=75521) (v:=75282) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347271680=1848838686 :=
  positive_midpoint (a:=43346288640) (b:=43347271680) (c:=43348131840) (lo:=1848798226) (mid:=1848838686) (hi:=1848873747) (u:=40460) (v:=35061) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346780160=1848818424 :=
  positive_midpoint (a:=43346288640) (b:=43346780160) (c:=43347271680) (lo:=1848798226) (mid:=1848818424) (hi:=1848838686) (u:=20198) (v:=20262) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346534400=1848808336 :=
  positive_midpoint (a:=43346288640) (b:=43346534400) (c:=43346780160) (lo:=1848798226) (mid:=1848808336) (hi:=1848818424) (u:=10110) (v:=10088) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346411520=1848803267 :=
  positive_midpoint (a:=43346288640) (b:=43346411520) (c:=43346534400) (lo:=1848798226) (mid:=1848803267) (hi:=1848808336) (u:=5041) (v:=5069) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346657280=1848813341 :=
  positive_midpoint (a:=43346534400) (b:=43346657280) (c:=43346780160) (lo:=1848808336) (mid:=1848813341) (hi:=1848818424) (u:=5005) (v:=5083) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347025920=1848828477 :=
  positive_midpoint (a:=43346780160) (b:=43347025920) (c:=43347271680) (lo:=1848818424) (mid:=1848828477) (hi:=1848838686) (u:=10053) (v:=10209) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43346903040=1848823391 :=
  positive_midpoint (a:=43346780160) (b:=43346903040) (c:=43347025920) (lo:=1848818424) (mid:=1848823391) (hi:=1848828477) (u:=4967) (v:=5086) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347148800=1848833589 :=
  positive_midpoint (a:=43347025920) (b:=43347148800) (c:=43347271680) (lo:=1848828477) (mid:=1848833589) (hi:=1848838686) (u:=5112) (v:=5097) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347652508=1848854191 :=
  positive_midpoint (a:=43347271680) (b:=43347652508) (c:=43348131840) (lo:=1848838686) (mid:=1848854191) (hi:=1848873747) (u:=15505) (v:=19556) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347517440=1848848657 :=
  positive_midpoint (a:=43347271680) (b:=43347517440) (c:=43347652508) (lo:=1848838686) (mid:=1848848657) (hi:=1848854191) (u:=9971) (v:=5534) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347394560=1848843726 :=
  positive_midpoint (a:=43347271680) (b:=43347394560) (c:=43347517440) (lo:=1848838686) (mid:=1848843726) (hi:=1848848657) (u:=5040) (v:=4931) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347640320=1848853681 :=
  positive_midpoint (a:=43347517440) (b:=43347640320) (c:=43347652508) (lo:=1848848657) (mid:=1848853681) (hi:=1848854191) (u:=5024) (v:=510) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347886080=1848863812 :=
  positive_midpoint (a:=43347652508) (b:=43347886080) (c:=43348131840) (lo:=1848854191) (mid:=1848863812) (hi:=1848873747) (u:=9621) (v:=9935) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43347763200=1848858743 :=
  positive_midpoint (a:=43347652508) (b:=43347763200) (c:=43347886080) (lo:=1848854191) (mid:=1848858743) (hi:=1848863812) (u:=4552) (v:=5069) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348008960=1848868772 :=
  positive_midpoint (a:=43347886080) (b:=43348008960) (c:=43348131840) (lo:=1848863812) (mid:=1848868772) (hi:=1848873747) (u:=4960) (v:=4975) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349114880=1848913947 :=
  positive_midpoint (a:=43348131840) (b:=43349114880) (c:=43349975040) (lo:=1848873747) (mid:=1848913947) (hi:=1848949029) (u:=40200) (v:=35082) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348623360=1848893866 :=
  positive_midpoint (a:=43348131840) (b:=43348623360) (c:=43349114880) (lo:=1848873747) (mid:=1848893866) (hi:=1848913947) (u:=20119) (v:=20081) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348377600=1848883766 :=
  positive_midpoint (a:=43348131840) (b:=43348377600) (c:=43348623360) (lo:=1848873747) (mid:=1848883766) (hi:=1848893866) (u:=10019) (v:=10100) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348254720=1848878729 :=
  positive_midpoint (a:=43348131840) (b:=43348254720) (c:=43348377600) (lo:=1848873747) (mid:=1848878729) (hi:=1848883766) (u:=4982) (v:=5037) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348500480=1848888742 :=
  positive_midpoint (a:=43348377600) (b:=43348500480) (c:=43348623360) (lo:=1848883766) (mid:=1848888742) (hi:=1848893866) (u:=4976) (v:=5124) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348869120=1848903861 :=
  positive_midpoint (a:=43348623360) (b:=43348869120) (c:=43349114880) (lo:=1848893866) (mid:=1848903861) (hi:=1848913947) (u:=9995) (v:=10086) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348746240=1848898866 :=
  positive_midpoint (a:=43348623360) (b:=43348746240) (c:=43348869120) (lo:=1848893866) (mid:=1848898866) (hi:=1848903861) (u:=5000) (v:=4995) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43348992000=1848908928 :=
  positive_midpoint (a:=43348869120) (b:=43348992000) (c:=43349114880) (lo:=1848903861) (mid:=1848908928) (hi:=1848913947) (u:=5067) (v:=5019) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349531609=1848930934 :=
  positive_midpoint (a:=43349114880) (b:=43349531609) (c:=43349975040) (lo:=1848913947) (mid:=1848930934) (hi:=1848949029) (u:=16987) (v:=18095) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349360640=1848923976 :=
  positive_midpoint (a:=43349114880) (b:=43349360640) (c:=43349531609) (lo:=1848913947) (mid:=1848923976) (hi:=1848930934) (u:=10029) (v:=6958) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349237760=1848918965 :=
  positive_midpoint (a:=43349114880) (b:=43349237760) (c:=43349360640) (lo:=1848913947) (mid:=1848918965) (hi:=1848923976) (u:=5018) (v:=5011) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349483520=1848928949 :=
  positive_midpoint (a:=43349360640) (b:=43349483520) (c:=43349531609) (lo:=1848923976) (mid:=1848928949) (hi:=1848930934) (u:=4973) (v:=1985) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349729280=1848938992 :=
  positive_midpoint (a:=43349531609) (b:=43349729280) (c:=43349975040) (lo:=1848930934) (mid:=1848938992) (hi:=1848949029) (u:=8058) (v:=10037) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349606400=1848933966 :=
  positive_midpoint (a:=43349531609) (b:=43349606400) (c:=43349729280) (lo:=1848930934) (mid:=1848933966) (hi:=1848938992) (u:=3032) (v:=5026) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43349852160=1848944022 :=
  positive_midpoint (a:=43349729280) (b:=43349852160) (c:=43349975040) (lo:=1848938992) (mid:=1848944022) (hi:=1848949029) (u:=5030) (v:=5007) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank230719FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43342767609:ℕ).primeCounting=1848654412 := c259 h0 h1
theorem rank230693FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43347652507:ℕ).primeCounting=1848854191 := c300 h0 h1
theorem rank230683FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43349531608:ℕ).primeCounting=1848930934 := c316 h0 h1
end ConfirmedCensus43312865280To43816181760
