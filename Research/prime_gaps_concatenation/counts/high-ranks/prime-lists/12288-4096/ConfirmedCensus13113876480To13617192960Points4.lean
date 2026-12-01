module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c288 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136977920=590449745 :=
  positive_midpoint (a:=13134397440) (b:=13136977920) (c:=13139435520) (lo:=590339220) (mid:=590449745) (hi:=590555332) (u:=110525) (v:=105587) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135749120=590397051 :=
  positive_midpoint (a:=13134397440) (b:=13135749120) (c:=13136977920) (lo:=590339220) (mid:=590397051) (hi:=590449745) (u:=57831) (v:=52694) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135011840=590365522 :=
  positive_midpoint (a:=13134397440) (b:=13135011840) (c:=13135749120) (lo:=590339220) (mid:=590365522) (hi:=590397051) (u:=26302) (v:=31529) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134615360=590348555 :=
  positive_midpoint (a:=13134397440) (b:=13134615360) (c:=13135011840) (lo:=590339220) (mid:=590348555) (hi:=590365522) (u:=9335) (v:=16967) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134520320=590344575 :=
  positive_midpoint (a:=13134397440) (b:=13134520320) (c:=13134615360) (lo:=590339220) (mid:=590344575) (hi:=590348555) (u:=5355) (v:=3980) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134442844=590341185 :=
  positive_midpoint (a:=13134397440) (b:=13134442844) (c:=13134520320) (lo:=590339220) (mid:=590341185) (hi:=590344575) (u:=1965) (v:=3390) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134546353=590345679 :=
  positive_midpoint (a:=13134520320) (b:=13134546353) (c:=13134615360) (lo:=590344575) (mid:=590345679) (hi:=590348555) (u:=1104) (v:=2876) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134766080=590355039 :=
  positive_midpoint (a:=13134615360) (b:=13134766080) (c:=13135011840) (lo:=590348555) (mid:=590355039) (hi:=590365522) (u:=6484) (v:=10483) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134643200=590349757 :=
  positive_midpoint (a:=13134615360) (b:=13134643200) (c:=13134766080) (lo:=590348555) (mid:=590349757) (hi:=590355039) (u:=1202) (v:=5282) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134888960=590360256 :=
  positive_midpoint (a:=13134766080) (b:=13134888960) (c:=13135011840) (lo:=590355039) (mid:=590360256) (hi:=590365522) (u:=5217) (v:=5266) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135478007=590385464 :=
  positive_midpoint (a:=13135011840) (b:=13135478007) (c:=13135749120) (lo:=590365522) (mid:=590385464) (hi:=590397051) (u:=19942) (v:=11587) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135257600=590375949 :=
  positive_midpoint (a:=13135011840) (b:=13135257600) (c:=13135478007) (lo:=590365522) (mid:=590375949) (hi:=590385464) (u:=10427) (v:=9515) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135134720=590370695 :=
  positive_midpoint (a:=13135011840) (b:=13135134720) (c:=13135257600) (lo:=590365522) (mid:=590370695) (hi:=590375949) (u:=5173) (v:=5254) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135380480=590381315 :=
  positive_midpoint (a:=13135257600) (b:=13135380480) (c:=13135478007) (lo:=590375949) (mid:=590381315) (hi:=590385464) (u:=5366) (v:=4149) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135581532=590389908 :=
  positive_midpoint (a:=13135478007) (b:=13135581532) (c:=13135749120) (lo:=590385464) (mid:=590389908) (hi:=590397051) (u:=4444) (v:=7143) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135503360=590386594 :=
  positive_midpoint (a:=13135478007) (b:=13135503360) (c:=13135581532) (lo:=590385464) (mid:=590386594) (hi:=590389908) (u:=1130) (v:=3314) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135626240=590391841 :=
  positive_midpoint (a:=13135581532) (b:=13135626240) (c:=13135749120) (lo:=590389908) (mid:=590391841) (hi:=590397051) (u:=1933) (v:=5210) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136306255=590420825 :=
  positive_midpoint (a:=13135749120) (b:=13136306255) (c:=13136977920) (lo:=590397051) (mid:=590420825) (hi:=590449745) (u:=23774) (v:=28920) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136099183=590411942 :=
  positive_midpoint (a:=13135749120) (b:=13136099183) (c:=13136306255) (lo:=590397051) (mid:=590411942) (hi:=590420825) (u:=14891) (v:=8883) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135994880=590407502 :=
  positive_midpoint (a:=13135749120) (b:=13135994880) (c:=13136099183) (lo:=590397051) (mid:=590407502) (hi:=590411942) (u:=10451) (v:=4440) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13135872000=590402304 :=
  positive_midpoint (a:=13135749120) (b:=13135872000) (c:=13135994880) (lo:=590397051) (mid:=590402304) (hi:=590407502) (u:=5253) (v:=5198) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136064672=590410452 :=
  positive_midpoint (a:=13135994880) (b:=13136064672) (c:=13136099183) (lo:=590407502) (mid:=590410452) (hi:=590411942) (u:=2950) (v:=1490) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136240640=590418031 :=
  positive_midpoint (a:=13136099183) (b:=13136240640) (c:=13136306255) (lo:=590411942) (mid:=590418031) (hi:=590420825) (u:=6089) (v:=2794) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136117760=590412741 :=
  positive_midpoint (a:=13136099183) (b:=13136117760) (c:=13136240640) (lo:=590411942) (mid:=590412741) (hi:=590418031) (u:=799) (v:=5290) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136271743=590419346 :=
  positive_midpoint (a:=13136240640) (b:=13136271743) (c:=13136306255) (lo:=590418031) (mid:=590419346) (hi:=590420825) (u:=1315) (v:=1479) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136685904=590437245 :=
  positive_midpoint (a:=13136306255) (b:=13136685904) (c:=13136977920) (lo:=590420825) (mid:=590437245) (hi:=590449745) (u:=16420) (v:=12500) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136486400=590428546 :=
  positive_midpoint (a:=13136306255) (b:=13136486400) (c:=13136685904) (lo:=590420825) (mid:=590428546) (hi:=590437245) (u:=7721) (v:=8699) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136363520=590423275 :=
  positive_midpoint (a:=13136306255) (b:=13136363520) (c:=13136486400) (lo:=590420825) (mid:=590423275) (hi:=590428546) (u:=2450) (v:=5271) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136609280=590433878 :=
  positive_midpoint (a:=13136486400) (b:=13136609280) (c:=13136685904) (lo:=590428546) (mid:=590433878) (hi:=590437245) (u:=5332) (v:=3367) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136855040=590444487 :=
  positive_midpoint (a:=13136685904) (b:=13136855040) (c:=13136977920) (lo:=590437245) (mid:=590444487) (hi:=590449745) (u:=7242) (v:=5258) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136732160=590439262 :=
  positive_midpoint (a:=13136685904) (b:=13136732160) (c:=13136855040) (lo:=590437245) (mid:=590439262) (hi:=590444487) (u:=2017) (v:=5225) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13136927510=590447564 :=
  positive_midpoint (a:=13136855040) (b:=13136927510) (c:=13136977920) (lo:=590444487) (mid:=590447564) (hi:=590449745) (u:=3077) (v:=2181) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138083840=590497067 :=
  positive_midpoint (a:=13136977920) (b:=13138083840) (c:=13139435520) (lo:=590449745) (mid:=590497067) (hi:=590555332) (u:=47322) (v:=58265) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137514304=590472702 :=
  positive_midpoint (a:=13136977920) (b:=13137514304) (c:=13138083840) (lo:=590449745) (mid:=590472702) (hi:=590497067) (u:=22957) (v:=24365) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137223680=590460248 :=
  positive_midpoint (a:=13136977920) (b:=13137223680) (c:=13137514304) (lo:=590449745) (mid:=590460248) (hi:=590472702) (u:=10503) (v:=12454) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137100091=590454982 :=
  positive_midpoint (a:=13136977920) (b:=13137100091) (c:=13137223680) (lo:=590449745) (mid:=590454982) (hi:=590460248) (u:=5237) (v:=5266) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137031058=590452034 :=
  positive_midpoint (a:=13136977920) (b:=13137031058) (c:=13137100091) (lo:=590449745) (mid:=590452034) (hi:=590454982) (u:=2289) (v:=2948) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137100800=590455019 :=
  positive_midpoint (a:=13137100091) (b:=13137100800) (c:=13137223680) (lo:=590454982) (mid:=590455019) (hi:=590460248) (u:=37) (v:=5229) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137445267=590469730 :=
  positive_midpoint (a:=13137223680) (b:=13137445267) (c:=13137514304) (lo:=590460248) (mid:=590469730) (hi:=590472702) (u:=9482) (v:=2972) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137346560=590465490 :=
  positive_midpoint (a:=13137223680) (b:=13137346560) (c:=13137445267) (lo:=590460248) (mid:=590465490) (hi:=590469730) (u:=5242) (v:=4240) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137469440=590470802 :=
  positive_midpoint (a:=13137445267) (b:=13137469440) (c:=13137514304) (lo:=590469730) (mid:=590470802) (hi:=590472702) (u:=1072) (v:=1900) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137824981=590486028 :=
  positive_midpoint (a:=13137514304) (b:=13137824981) (c:=13138083840) (lo:=590472702) (mid:=590486028) (hi:=590497067) (u:=13326) (v:=11039) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137592320=590475979 :=
  positive_midpoint (a:=13137514304) (b:=13137592320) (c:=13137824981) (lo:=590472702) (mid:=590475979) (hi:=590486028) (u:=3277) (v:=10049) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137548823=590474142 :=
  positive_midpoint (a:=13137514304) (b:=13137548823) (c:=13137592320) (lo:=590472702) (mid:=590474142) (hi:=590475979) (u:=1440) (v:=1837) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137715200=590481336 :=
  positive_midpoint (a:=13137592320) (b:=13137715200) (c:=13137824981) (lo:=590475979) (mid:=590481336) (hi:=590486028) (u:=5357) (v:=4692) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137960960=590491796 :=
  positive_midpoint (a:=13137824981) (b:=13137960960) (c:=13138083840) (lo:=590486028) (mid:=590491796) (hi:=590497067) (u:=5768) (v:=5271) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137838080=590486598 :=
  positive_midpoint (a:=13137824981) (b:=13137838080) (c:=13137960960) (lo:=590486028) (mid:=590486598) (hi:=590491796) (u:=570) (v:=5198) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13137963064=590491888 :=
  positive_midpoint (a:=13137960960) (b:=13137963064) (c:=13138083840) (lo:=590491796) (mid:=590491888) (hi:=590497067) (u:=92) (v:=5179) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138698240=590523664 :=
  positive_midpoint (a:=13138083840) (b:=13138698240) (c:=13139435520) (lo:=590497067) (mid:=590523664) (hi:=590555332) (u:=26597) (v:=31668) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138452480=590513028 :=
  positive_midpoint (a:=13138083840) (b:=13138452480) (c:=13138698240) (lo:=590497067) (mid:=590513028) (hi:=590523664) (u:=15961) (v:=10636) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138329600=590507697 :=
  positive_midpoint (a:=13138083840) (b:=13138329600) (c:=13138452480) (lo:=590497067) (mid:=590507697) (hi:=590513028) (u:=10630) (v:=5331) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138206720=590502403 :=
  positive_midpoint (a:=13138083840) (b:=13138206720) (c:=13138329600) (lo:=590497067) (mid:=590502403) (hi:=590507697) (u:=5336) (v:=5294) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138377332=590509781 :=
  positive_midpoint (a:=13138329600) (b:=13138377332) (c:=13138452480) (lo:=590507697) (mid:=590509781) (hi:=590513028) (u:=2084) (v:=3247) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138575360=590518319 :=
  positive_midpoint (a:=13138452480) (b:=13138575360) (c:=13138698240) (lo:=590513028) (mid:=590518319) (hi:=590523664) (u:=5291) (v:=5345) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138549951=590517193 :=
  positive_midpoint (a:=13138452480) (b:=13138549951) (c:=13138575360) (lo:=590513028) (mid:=590517193) (hi:=590518319) (u:=4165) (v:=1126) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138653525=590521745 :=
  positive_midpoint (a:=13138575360) (b:=13138653525) (c:=13138698240) (lo:=590518319) (mid:=590521745) (hi:=590523664) (u:=3426) (v:=1919) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13139102363=590541082 :=
  positive_midpoint (a:=13138698240) (b:=13139102363) (c:=13139435520) (lo:=590523664) (mid:=590541082) (hi:=590555332) (u:=17418) (v:=14250) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138944000=590534256 :=
  positive_midpoint (a:=13138698240) (b:=13138944000) (c:=13139102363) (lo:=590523664) (mid:=590534256) (hi:=590541082) (u:=10592) (v:=6826) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13138821120=590528976 :=
  positive_midpoint (a:=13138698240) (b:=13138821120) (c:=13138944000) (lo:=590523664) (mid:=590528976) (hi:=590534256) (u:=5312) (v:=5280) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13139066880=590539566 :=
  positive_midpoint (a:=13138944000) (b:=13139066880) (c:=13139102363) (lo:=590534256) (mid:=590539566) (hi:=590541082) (u:=5310) (v:=1516) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13139312640=590550072 :=
  positive_midpoint (a:=13139102363) (b:=13139312640) (c:=13139435520) (lo:=590541082) (mid:=590550072) (hi:=590555332) (u:=8990) (v:=5260) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13139189760=590544826 :=
  positive_midpoint (a:=13139102363) (b:=13139189760) (c:=13139312640) (lo:=590541082) (mid:=590544826) (hi:=590550072) (u:=3744) (v:=5246) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13139413115=590554387 :=
  positive_midpoint (a:=13139312640) (b:=13139413115) (c:=13139435520) (lo:=590550072) (mid:=590554387) (hi:=590555332) (u:=4315) (v:=945) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank761357FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13134442843:ℕ).primeCounting=590341185 := c257 h0 h1
theorem rank761351FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13134546352:ℕ).primeCounting=590345679 := c259 h0 h1
theorem rank761347FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13134615359:ℕ).primeCounting=590348555 := c260 h0 h1
theorem rank761297FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13135478006:ℕ).primeCounting=590385464 := c268 h0 h1
theorem rank761291FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13135581531:ℕ).primeCounting=590389908 := c270 h0 h1
theorem rank761263FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13136064671:ℕ).primeCounting=590410452 := c275 h0 h1
theorem rank761261FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13136099182:ℕ).primeCounting=590411942 := c276 h0 h1
theorem rank761251FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13136271742:ℕ).primeCounting=590419346 := c279 h0 h1
theorem rank761249FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13136306254:ℕ).primeCounting=590420825 := c280 h0 h1
theorem rank761227FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13136685903:ℕ).primeCounting=590437245 := c284 h0 h1
theorem rank761213FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13136927509:ℕ).primeCounting=590447564 := c287 h0 h1
theorem rank761207FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137031057:ℕ).primeCounting=590452034 := c289 h0 h1
theorem rank761203FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137100090:ℕ).primeCounting=590454982 := c290 h0 h1
theorem rank761183FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137445266:ℕ).primeCounting=590469730 := c294 h0 h1
theorem rank761179FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137514303:ℕ).primeCounting=590472702 := c296 h0 h1
theorem rank761177FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137548822:ℕ).primeCounting=590474142 := c297 h0 h1
theorem rank761161FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137824980:ℕ).primeCounting=590486028 := c300 h0 h1
theorem rank761153FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13137963063:ℕ).primeCounting=590491888 := c303 h0 h1
theorem rank761129FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13138377331:ℕ).primeCounting=590509781 := c307 h0 h1
theorem rank761119FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13138549950:ℕ).primeCounting=590517193 := c309 h0 h1
theorem rank761113FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13138653524:ℕ).primeCounting=590521745 := c311 h0 h1
theorem rank761087FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13139102362:ℕ).primeCounting=590541082 := c316 h0 h1
theorem rank761069FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13139413114:ℕ).primeCounting=590554387 := c319 h0 h1
end ConfirmedCensus13113876480To13617192960
