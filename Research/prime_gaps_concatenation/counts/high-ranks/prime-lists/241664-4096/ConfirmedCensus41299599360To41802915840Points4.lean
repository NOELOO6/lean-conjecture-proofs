module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Boundaries
import ConfirmedCensus41299599360To41802915840Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem c288 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333022720=1766520808 :=
  positive_midpoint (a:=41329336320) (b:=41333022720) (c:=41336586240) (lo:=1766370104) (mid:=1766520808) (hi:=1766666349) (u:=150704) (v:=145541) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331179520=1766445416 :=
  positive_midpoint (a:=41329336320) (b:=41331179520) (c:=41333022720) (lo:=1766370104) (mid:=1766445416) (hi:=1766520808) (u:=75312) (v:=75392) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330319360=1766410242 :=
  positive_midpoint (a:=41329336320) (b:=41330319360) (c:=41331179520) (lo:=1766370104) (mid:=1766410242) (hi:=1766445416) (u:=40138) (v:=35174) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329827840=1766390128 :=
  positive_midpoint (a:=41329336320) (b:=41329827840) (c:=41330319360) (lo:=1766370104) (mid:=1766390128) (hi:=1766410242) (u:=20024) (v:=20114) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329582080=1766380186 :=
  positive_midpoint (a:=41329336320) (b:=41329582080) (c:=41329827840) (lo:=1766370104) (mid:=1766380186) (hi:=1766390128) (u:=10082) (v:=9942) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329459200=1766375180 :=
  positive_midpoint (a:=41329336320) (b:=41329459200) (c:=41329582080) (lo:=1766370104) (mid:=1766375180) (hi:=1766380186) (u:=5076) (v:=5006) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329704960=1766385159 :=
  positive_midpoint (a:=41329582080) (b:=41329704960) (c:=41329827840) (lo:=1766380186) (mid:=1766385159) (hi:=1766390128) (u:=4973) (v:=4969) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330073600=1766400199 :=
  positive_midpoint (a:=41329827840) (b:=41330073600) (c:=41330319360) (lo:=1766390128) (mid:=1766400199) (hi:=1766410242) (u:=10071) (v:=10043) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329950720=1766395152 :=
  positive_midpoint (a:=41329827840) (b:=41329950720) (c:=41330073600) (lo:=1766390128) (mid:=1766395152) (hi:=1766400199) (u:=5024) (v:=5047) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330196480=1766405231 :=
  positive_midpoint (a:=41330073600) (b:=41330196480) (c:=41330319360) (lo:=1766400199) (mid:=1766405231) (hi:=1766410242) (u:=5032) (v:=5011) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330688000=1766425320 :=
  positive_midpoint (a:=41330319360) (b:=41330688000) (c:=41331179520) (lo:=1766410242) (mid:=1766425320) (hi:=1766445416) (u:=15078) (v:=20096) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330565120=1766420302 :=
  positive_midpoint (a:=41330319360) (b:=41330565120) (c:=41330688000) (lo:=1766410242) (mid:=1766420302) (hi:=1766425320) (u:=10060) (v:=5018) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330442240=1766415303 :=
  positive_midpoint (a:=41330319360) (b:=41330442240) (c:=41330565120) (lo:=1766410242) (mid:=1766415303) (hi:=1766420302) (u:=5061) (v:=4999) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330682659=1766425097 :=
  positive_midpoint (a:=41330565120) (b:=41330682659) (c:=41330688000) (lo:=1766420302) (mid:=1766425097) (hi:=1766425320) (u:=4795) (v:=223) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330933760=1766435440 :=
  positive_midpoint (a:=41330688000) (b:=41330933760) (c:=41331179520) (lo:=1766425320) (mid:=1766435440) (hi:=1766445416) (u:=10120) (v:=9976) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41330810880=1766430367 :=
  positive_midpoint (a:=41330688000) (b:=41330810880) (c:=41330933760) (lo:=1766425320) (mid:=1766430367) (hi:=1766435440) (u:=5047) (v:=5073) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331056640=1766440450 :=
  positive_midpoint (a:=41330933760) (b:=41331056640) (c:=41331179520) (lo:=1766435440) (mid:=1766440450) (hi:=1766445416) (u:=5010) (v:=4966) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332162560=1766485661 :=
  positive_midpoint (a:=41331179520) (b:=41332162560) (c:=41333022720) (lo:=1766445416) (mid:=1766485661) (hi:=1766520808) (u:=40245) (v:=35147) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331671040=1766465496 :=
  positive_midpoint (a:=41331179520) (b:=41331671040) (c:=41332162560) (lo:=1766445416) (mid:=1766465496) (hi:=1766485661) (u:=20080) (v:=20165) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331425280=1766455422 :=
  positive_midpoint (a:=41331179520) (b:=41331425280) (c:=41331671040) (lo:=1766445416) (mid:=1766455422) (hi:=1766465496) (u:=10006) (v:=10074) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331302400=1766450438 :=
  positive_midpoint (a:=41331179520) (b:=41331302400) (c:=41331425280) (lo:=1766445416) (mid:=1766450438) (hi:=1766455422) (u:=5022) (v:=4984) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331548160=1766460460 :=
  positive_midpoint (a:=41331425280) (b:=41331548160) (c:=41331671040) (lo:=1766455422) (mid:=1766460460) (hi:=1766465496) (u:=5038) (v:=5036) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331916800=1766475588 :=
  positive_midpoint (a:=41331671040) (b:=41331916800) (c:=41332162560) (lo:=1766465496) (mid:=1766475588) (hi:=1766485661) (u:=10092) (v:=10073) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41331793920=1766470549 :=
  positive_midpoint (a:=41331671040) (b:=41331793920) (c:=41331916800) (lo:=1766465496) (mid:=1766470549) (hi:=1766475588) (u:=5053) (v:=5039) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332039680=1766480612 :=
  positive_midpoint (a:=41331916800) (b:=41332039680) (c:=41332162560) (lo:=1766475588) (mid:=1766480612) (hi:=1766485661) (u:=5024) (v:=5049) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332654080=1766505766 :=
  positive_midpoint (a:=41332162560) (b:=41332654080) (c:=41333022720) (lo:=1766485661) (mid:=1766505766) (hi:=1766520808) (u:=20105) (v:=15042) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332408320=1766495662 :=
  positive_midpoint (a:=41332162560) (b:=41332408320) (c:=41332654080) (lo:=1766485661) (mid:=1766495662) (hi:=1766505766) (u:=10001) (v:=10104) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332285440=1766490614 :=
  positive_midpoint (a:=41332162560) (b:=41332285440) (c:=41332408320) (lo:=1766485661) (mid:=1766490614) (hi:=1766495662) (u:=4953) (v:=5048) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332531200=1766500707 :=
  positive_midpoint (a:=41332408320) (b:=41332531200) (c:=41332654080) (lo:=1766495662) (mid:=1766500707) (hi:=1766505766) (u:=5045) (v:=5059) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332776960=1766510817 :=
  positive_midpoint (a:=41332654080) (b:=41332776960) (c:=41333022720) (lo:=1766505766) (mid:=1766510817) (hi:=1766520808) (u:=5051) (v:=9991) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332732631=1766508967 :=
  positive_midpoint (a:=41332654080) (b:=41332732631) (c:=41332776960) (lo:=1766505766) (mid:=1766508967) (hi:=1766510817) (u:=3201) (v:=1850) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41332899840=1766515855 :=
  positive_midpoint (a:=41332776960) (b:=41332899840) (c:=41333022720) (lo:=1766510817) (mid:=1766515855) (hi:=1766520808) (u:=5038) (v:=4953) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334865920=1766596268 :=
  positive_midpoint (a:=41333022720) (b:=41334865920) (c:=41336586240) (lo:=1766520808) (mid:=1766596268) (hi:=1766666349) (u:=75460) (v:=70081) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334005760=1766560903 :=
  positive_midpoint (a:=41333022720) (b:=41334005760) (c:=41334865920) (lo:=1766520808) (mid:=1766560903) (hi:=1766596268) (u:=40095) (v:=35365) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333514240=1766540927 :=
  positive_midpoint (a:=41333022720) (b:=41333514240) (c:=41334005760) (lo:=1766520808) (mid:=1766540927) (hi:=1766560903) (u:=20119) (v:=19976) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333268480=1766530852 :=
  positive_midpoint (a:=41333022720) (b:=41333268480) (c:=41333514240) (lo:=1766520808) (mid:=1766530852) (hi:=1766540927) (u:=10044) (v:=10075) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333145600=1766525748 :=
  positive_midpoint (a:=41333022720) (b:=41333145600) (c:=41333268480) (lo:=1766520808) (mid:=1766525748) (hi:=1766530852) (u:=4940) (v:=5104) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333391360=1766535864 :=
  positive_midpoint (a:=41333268480) (b:=41333391360) (c:=41333514240) (lo:=1766530852) (mid:=1766535864) (hi:=1766540927) (u:=5012) (v:=5063) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333760000=1766550919 :=
  positive_midpoint (a:=41333514240) (b:=41333760000) (c:=41334005760) (lo:=1766540927) (mid:=1766550919) (hi:=1766560903) (u:=9992) (v:=9984) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333637120=1766545939 :=
  positive_midpoint (a:=41333514240) (b:=41333637120) (c:=41333760000) (lo:=1766540927) (mid:=1766545939) (hi:=1766550919) (u:=5012) (v:=4980) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41333882880=1766555899 :=
  positive_midpoint (a:=41333760000) (b:=41333882880) (c:=41334005760) (lo:=1766550919) (mid:=1766555899) (hi:=1766560903) (u:=4980) (v:=5004) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334374400=1766576053 :=
  positive_midpoint (a:=41334005760) (b:=41334374400) (c:=41334865920) (lo:=1766560903) (mid:=1766576053) (hi:=1766596268) (u:=15150) (v:=20215) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334128640=1766566066 :=
  positive_midpoint (a:=41334005760) (b:=41334128640) (c:=41334374400) (lo:=1766560903) (mid:=1766566066) (hi:=1766576053) (u:=5163) (v:=9987) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334099392=1766564823 :=
  positive_midpoint (a:=41334005760) (b:=41334099392) (c:=41334128640) (lo:=1766560903) (mid:=1766564823) (hi:=1766566066) (u:=3920) (v:=1243) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334251520=1766571001 :=
  positive_midpoint (a:=41334128640) (b:=41334251520) (c:=41334374400) (lo:=1766566066) (mid:=1766571001) (hi:=1766576053) (u:=4935) (v:=5052) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334620160=1766586173 :=
  positive_midpoint (a:=41334374400) (b:=41334620160) (c:=41334865920) (lo:=1766576053) (mid:=1766586173) (hi:=1766596268) (u:=10120) (v:=10095) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334497280=1766581093 :=
  positive_midpoint (a:=41334374400) (b:=41334497280) (c:=41334620160) (lo:=1766576053) (mid:=1766581093) (hi:=1766586173) (u:=5040) (v:=5080) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334743040=1766591245 :=
  positive_midpoint (a:=41334620160) (b:=41334743040) (c:=41334865920) (lo:=1766586173) (mid:=1766591245) (hi:=1766596268) (u:=5072) (v:=5023) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335807971=1766634734 :=
  positive_midpoint (a:=41334865920) (b:=41335807971) (c:=41336586240) (lo:=1766596268) (mid:=1766634734) (hi:=1766666349) (u:=38466) (v:=31615) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335357440=1766616435 :=
  positive_midpoint (a:=41334865920) (b:=41335357440) (c:=41335807971) (lo:=1766596268) (mid:=1766616435) (hi:=1766634734) (u:=20167) (v:=18299) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335111680=1766606329 :=
  positive_midpoint (a:=41334865920) (b:=41335111680) (c:=41335357440) (lo:=1766596268) (mid:=1766606329) (hi:=1766616435) (u:=10061) (v:=10106) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41334988800=1766601263 :=
  positive_midpoint (a:=41334865920) (b:=41334988800) (c:=41335111680) (lo:=1766596268) (mid:=1766601263) (hi:=1766606329) (u:=4995) (v:=5066) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335234560=1766611365 :=
  positive_midpoint (a:=41335111680) (b:=41335234560) (c:=41335357440) (lo:=1766606329) (mid:=1766611365) (hi:=1766616435) (u:=5036) (v:=5070) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335603200=1766626436 :=
  positive_midpoint (a:=41335357440) (b:=41335603200) (c:=41335807971) (lo:=1766616435) (mid:=1766626436) (hi:=1766634734) (u:=10001) (v:=8298) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335480320=1766621391 :=
  positive_midpoint (a:=41335357440) (b:=41335480320) (c:=41335603200) (lo:=1766616435) (mid:=1766621391) (hi:=1766626436) (u:=4956) (v:=5045) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335726080=1766631416 :=
  positive_midpoint (a:=41335603200) (b:=41335726080) (c:=41335807971) (lo:=1766626436) (mid:=1766631416) (hi:=1766634734) (u:=4980) (v:=3318) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41336149703=1766648616 :=
  positive_midpoint (a:=41335807971) (b:=41336149703) (c:=41336586240) (lo:=1766634734) (mid:=1766648616) (hi:=1766666349) (u:=13882) (v:=17733) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335971840=1766641326 :=
  positive_midpoint (a:=41335807971) (b:=41335971840) (c:=41336149703) (lo:=1766634734) (mid:=1766641326) (hi:=1766648616) (u:=6592) (v:=7290) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41335848960=1766636404 :=
  positive_midpoint (a:=41335807971) (b:=41335848960) (c:=41335971840) (lo:=1766634734) (mid:=1766636404) (hi:=1766641326) (u:=1670) (v:=4922) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41336094720=1766646370 :=
  positive_midpoint (a:=41335971840) (b:=41336094720) (c:=41336149703) (lo:=1766641326) (mid:=1766646370) (hi:=1766648616) (u:=5044) (v:=2246) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41336340480=1766656321 :=
  positive_midpoint (a:=41336149703) (b:=41336340480) (c:=41336586240) (lo:=1766648616) (mid:=1766656321) (hi:=1766666349) (u:=7705) (v:=10028) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41336217600=1766651386 :=
  positive_midpoint (a:=41336149703) (b:=41336217600) (c:=41336340480) (lo:=1766648616) (mid:=1766651386) (hi:=1766656321) (u:=2770) (v:=4935) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41336463360=1766661387 :=
  positive_midpoint (a:=41336340480) (b:=41336463360) (c:=41336586240) (lo:=1766656321) (mid:=1766661387) (hi:=1766666349) (u:=5066) (v:=4962) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank241951FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41330682658:ℕ).primeCounting=1766425097 := c267 h0 h1
theorem rank241939FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41332732630:ℕ).primeCounting=1766508967 := c285 h0 h1
theorem rank241931FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41334099391:ℕ).primeCounting=1766564823 := c297 h0 h1
theorem rank241921FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41335807970:ℕ).primeCounting=1766634734 := c312 h0 h1
theorem rank241919FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41336149702:ℕ).primeCounting=1766648616 := c316 h0 h1
end ConfirmedCensus41299599360To41802915840
