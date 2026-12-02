module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c288 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678620160=826416989 :=
  positive_midpoint (a:=18675056640) (b:=18678620160) (c:=18681815040) (lo:=826266118) (mid:=826416989) (hi:=826551918) (u:=150871) (v:=134929) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677022720=826349487 :=
  positive_midpoint (a:=18675056640) (b:=18677022720) (c:=18678620160) (lo:=826266118) (mid:=826349487) (hi:=826416989) (u:=83369) (v:=67502) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676039680=826307840 :=
  positive_midpoint (a:=18675056640) (b:=18676039680) (c:=18677022720) (lo:=826266118) (mid:=826307840) (hi:=826349487) (u:=41722) (v:=41647) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675548160=826286962 :=
  positive_midpoint (a:=18675056640) (b:=18675548160) (c:=18676039680) (lo:=826266118) (mid:=826286962) (hi:=826307840) (u:=20844) (v:=20878) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675302400=826276568 :=
  positive_midpoint (a:=18675056640) (b:=18675302400) (c:=18675548160) (lo:=826266118) (mid:=826276568) (hi:=826286962) (u:=10450) (v:=10394) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675179520=826271335 :=
  positive_midpoint (a:=18675056640) (b:=18675179520) (c:=18675302400) (lo:=826266118) (mid:=826271335) (hi:=826276568) (u:=5217) (v:=5233) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675425280=826281720 :=
  positive_midpoint (a:=18675302400) (b:=18675425280) (c:=18675548160) (lo:=826276568) (mid:=826281720) (hi:=826286962) (u:=5152) (v:=5242) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675793920=826297312 :=
  positive_midpoint (a:=18675548160) (b:=18675793920) (c:=18676039680) (lo:=826286962) (mid:=826297312) (hi:=826307840) (u:=10350) (v:=10528) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675671040=826292150 :=
  positive_midpoint (a:=18675548160) (b:=18675671040) (c:=18675793920) (lo:=826286962) (mid:=826292150) (hi:=826297312) (u:=5188) (v:=5162) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18675916800=826302577 :=
  positive_midpoint (a:=18675793920) (b:=18675916800) (c:=18676039680) (lo:=826297312) (mid:=826302577) (hi:=826307840) (u:=5265) (v:=5263) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676531200=826328650 :=
  positive_midpoint (a:=18676039680) (b:=18676531200) (c:=18677022720) (lo:=826307840) (mid:=826328650) (hi:=826349487) (u:=20810) (v:=20837) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676285440=826318323 :=
  positive_midpoint (a:=18676039680) (b:=18676285440) (c:=18676531200) (lo:=826307840) (mid:=826318323) (hi:=826328650) (u:=10483) (v:=10327) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676162560=826313074 :=
  positive_midpoint (a:=18676039680) (b:=18676162560) (c:=18676285440) (lo:=826307840) (mid:=826313074) (hi:=826318323) (u:=5234) (v:=5249) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676408320=826323493 :=
  positive_midpoint (a:=18676285440) (b:=18676408320) (c:=18676531200) (lo:=826318323) (mid:=826323493) (hi:=826328650) (u:=5170) (v:=5157) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676776960=826339108 :=
  positive_midpoint (a:=18676531200) (b:=18676776960) (c:=18677022720) (lo:=826328650) (mid:=826339108) (hi:=826349487) (u:=10458) (v:=10379) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676654080=826333878 :=
  positive_midpoint (a:=18676531200) (b:=18676654080) (c:=18676776960) (lo:=826328650) (mid:=826333878) (hi:=826339108) (u:=5228) (v:=5230) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18676899840=826344320 :=
  positive_midpoint (a:=18676776960) (b:=18676899840) (c:=18677022720) (lo:=826339108) (mid:=826344320) (hi:=826349487) (u:=5212) (v:=5167) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677882880=826385899 :=
  positive_midpoint (a:=18677022720) (b:=18677882880) (c:=18678620160) (lo:=826349487) (mid:=826385899) (hi:=826416989) (u:=36412) (v:=31090) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677514240=826370353 :=
  positive_midpoint (a:=18677022720) (b:=18677514240) (c:=18677882880) (lo:=826349487) (mid:=826370353) (hi:=826385899) (u:=20866) (v:=15546) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677268480=826359984 :=
  positive_midpoint (a:=18677022720) (b:=18677268480) (c:=18677514240) (lo:=826349487) (mid:=826359984) (hi:=826370353) (u:=10497) (v:=10369) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677145600=826354708 :=
  positive_midpoint (a:=18677022720) (b:=18677145600) (c:=18677268480) (lo:=826349487) (mid:=826354708) (hi:=826359984) (u:=5221) (v:=5276) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677391360=826365148 :=
  positive_midpoint (a:=18677268480) (b:=18677391360) (c:=18677514240) (lo:=826359984) (mid:=826365148) (hi:=826370353) (u:=5164) (v:=5205) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677659092=826376539 :=
  positive_midpoint (a:=18677514240) (b:=18677659092) (c:=18677882880) (lo:=826370353) (mid:=826376539) (hi:=826385899) (u:=6186) (v:=9360) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677637120=826375596 :=
  positive_midpoint (a:=18677514240) (b:=18677637120) (c:=18677659092) (lo:=826370353) (mid:=826375596) (hi:=826376539) (u:=5243) (v:=943) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677760000=826380833 :=
  positive_midpoint (a:=18677659092) (b:=18677760000) (c:=18677882880) (lo:=826376539) (mid:=826380833) (hi:=826385899) (u:=4294) (v:=5066) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678128640=826396312 :=
  positive_midpoint (a:=18677882880) (b:=18678128640) (c:=18678620160) (lo:=826385899) (mid:=826396312) (hi:=826416989) (u:=10413) (v:=20677) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678005760=826391141 :=
  positive_midpoint (a:=18677882880) (b:=18678005760) (c:=18678128640) (lo:=826385899) (mid:=826391141) (hi:=826396312) (u:=5242) (v:=5171) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18677938180=826388250 :=
  positive_midpoint (a:=18677882880) (b:=18677938180) (c:=18678005760) (lo:=826385899) (mid:=826388250) (hi:=826391141) (u:=2351) (v:=2891) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678077727=826394165 :=
  positive_midpoint (a:=18678005760) (b:=18678077727) (c:=18678128640) (lo:=826391141) (mid:=826394165) (hi:=826396312) (u:=3024) (v:=2147) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678374400=826406652 :=
  positive_midpoint (a:=18678128640) (b:=18678374400) (c:=18678620160) (lo:=826396312) (mid:=826406652) (hi:=826416989) (u:=10340) (v:=10337) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678251520=826401520 :=
  positive_midpoint (a:=18678128640) (b:=18678251520) (c:=18678374400) (lo:=826396312) (mid:=826401520) (hi:=826406652) (u:=5208) (v:=5132) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678497280=826411789 :=
  positive_midpoint (a:=18678374400) (b:=18678497280) (c:=18678620160) (lo:=826406652) (mid:=826411789) (hi:=826416989) (u:=5137) (v:=5200) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680094720=826479323 :=
  positive_midpoint (a:=18678620160) (b:=18680094720) (c:=18681815040) (lo:=826416989) (mid:=826479323) (hi:=826551918) (u:=62334) (v:=72595) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679357440=826448095 :=
  positive_midpoint (a:=18678620160) (b:=18679357440) (c:=18680094720) (lo:=826416989) (mid:=826448095) (hi:=826479323) (u:=31106) (v:=31228) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678988800=826432494 :=
  positive_midpoint (a:=18678620160) (b:=18678988800) (c:=18679357440) (lo:=826416989) (mid:=826432494) (hi:=826448095) (u:=15505) (v:=15601) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678865920=826427237 :=
  positive_midpoint (a:=18678620160) (b:=18678865920) (c:=18678988800) (lo:=826416989) (mid:=826427237) (hi:=826432494) (u:=10248) (v:=5257) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678743040=826422082 :=
  positive_midpoint (a:=18678620160) (b:=18678743040) (c:=18678865920) (lo:=826416989) (mid:=826422082) (hi:=826427237) (u:=5093) (v:=5155) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18678984835=826432334 :=
  positive_midpoint (a:=18678865920) (b:=18678984835) (c:=18678988800) (lo:=826427237) (mid:=826432334) (hi:=826432494) (u:=5097) (v:=160) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679234560=826442885 :=
  positive_midpoint (a:=18678988800) (b:=18679234560) (c:=18679357440) (lo:=826432494) (mid:=826442885) (hi:=826448095) (u:=10391) (v:=5210) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679111680=826437666 :=
  positive_midpoint (a:=18678988800) (b:=18679111680) (c:=18679234560) (lo:=826432494) (mid:=826437666) (hi:=826442885) (u:=5172) (v:=5219) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679333746=826447093 :=
  positive_midpoint (a:=18679234560) (b:=18679333746) (c:=18679357440) (lo:=826442885) (mid:=826447093) (hi:=826448095) (u:=4208) (v:=1002) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679726080=826463704 :=
  positive_midpoint (a:=18679357440) (b:=18679726080) (c:=18680094720) (lo:=826448095) (mid:=826463704) (hi:=826479323) (u:=15609) (v:=15619) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679480320=826453238 :=
  positive_midpoint (a:=18679357440) (b:=18679480320) (c:=18679726080) (lo:=826448095) (mid:=826453238) (hi:=826463704) (u:=5143) (v:=10466) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679403530=826450031 :=
  positive_midpoint (a:=18679357440) (b:=18679403530) (c:=18679480320) (lo:=826448095) (mid:=826450031) (hi:=826453238) (u:=1936) (v:=3207) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679603200=826458527 :=
  positive_midpoint (a:=18679480320) (b:=18679603200) (c:=18679726080) (lo:=826453238) (mid:=826458527) (hi:=826463704) (u:=5289) (v:=5177) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679961819=826473698 :=
  positive_midpoint (a:=18679726080) (b:=18679961819) (c:=18680094720) (lo:=826463704) (mid:=826473698) (hi:=826479323) (u:=9994) (v:=5625) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679848960=826468918 :=
  positive_midpoint (a:=18679726080) (b:=18679848960) (c:=18679961819) (lo:=826463704) (mid:=826468918) (hi:=826473698) (u:=5214) (v:=4780) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18679971840=826474113 :=
  positive_midpoint (a:=18679961819) (b:=18679971840) (c:=18680094720) (lo:=826473698) (mid:=826474113) (hi:=826479323) (u:=415) (v:=5210) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680954880=826515495 :=
  positive_midpoint (a:=18680094720) (b:=18680954880) (c:=18681815040) (lo:=826479323) (mid:=826515495) (hi:=826551918) (u:=36172) (v:=36423) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680463360=826494889 :=
  positive_midpoint (a:=18680094720) (b:=18680463360) (c:=18680954880) (lo:=826479323) (mid:=826494889) (hi:=826515495) (u:=15566) (v:=20606) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680340480=826489742 :=
  positive_midpoint (a:=18680094720) (b:=18680340480) (c:=18680463360) (lo:=826479323) (mid:=826489742) (hi:=826494889) (u:=10419) (v:=5147) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680217600=826484496 :=
  positive_midpoint (a:=18680094720) (b:=18680217600) (c:=18680340480) (lo:=826479323) (mid:=826484496) (hi:=826489742) (u:=5173) (v:=5246) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680450349=826494361 :=
  positive_midpoint (a:=18680340480) (b:=18680450349) (c:=18680463360) (lo:=826489742) (mid:=826494361) (hi:=826494889) (u:=4619) (v:=528) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680709120=826505213 :=
  positive_midpoint (a:=18680463360) (b:=18680709120) (c:=18680954880) (lo:=826494889) (mid:=826505213) (hi:=826515495) (u:=10324) (v:=10282) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680586240=826500058 :=
  positive_midpoint (a:=18680463360) (b:=18680586240) (c:=18680709120) (lo:=826494889) (mid:=826500058) (hi:=826505213) (u:=5169) (v:=5155) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18680832000=826510325 :=
  positive_midpoint (a:=18680709120) (b:=18680832000) (c:=18680954880) (lo:=826505213) (mid:=826510325) (hi:=826515495) (u:=5112) (v:=5170) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681323520=826531167 :=
  positive_midpoint (a:=18680954880) (b:=18681323520) (c:=18681815040) (lo:=826515495) (mid:=826531167) (hi:=826551918) (u:=15672) (v:=20751) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681077760=826520782 :=
  positive_midpoint (a:=18680954880) (b:=18681077760) (c:=18681323520) (lo:=826515495) (mid:=826520782) (hi:=826531167) (u:=5287) (v:=10385) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681008700=826517818 :=
  positive_midpoint (a:=18680954880) (b:=18681008700) (c:=18681077760) (lo:=826515495) (mid:=826517818) (hi:=826520782) (u:=2323) (v:=2964) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681200640=826526023 :=
  positive_midpoint (a:=18681077760) (b:=18681200640) (c:=18681323520) (lo:=826520782) (mid:=826526023) (hi:=826531167) (u:=5241) (v:=5144) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681569280=826541541 :=
  positive_midpoint (a:=18681323520) (b:=18681569280) (c:=18681815040) (lo:=826531167) (mid:=826541541) (hi:=826551918) (u:=10374) (v:=10377) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681446400=826536383 :=
  positive_midpoint (a:=18681323520) (b:=18681446400) (c:=18681569280) (lo:=826531167) (mid:=826536383) (hi:=826541541) (u:=5216) (v:=5158) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18681692160=826546736 :=
  positive_midpoint (a:=18681569280) (b:=18681692160) (c:=18681815040) (lo:=826541541) (mid:=826546736) (hi:=826551918) (u:=5195) (v:=5182) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank535399FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18677659091:ℕ).primeCounting=826376539 := c278 h0 h1
theorem rank535391FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18677938179:ℕ).primeCounting=826388250 := c281 h0 h1
theorem rank535387FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18678077726:ℕ).primeCounting=826394165 := c283 h0 h1
theorem rank535361FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18678984834:ℕ).primeCounting=826432334 := c291 h0 h1
theorem rank535351FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18679333745:ℕ).primeCounting=826447093 := c295 h0 h1
theorem rank535349FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18679403529:ℕ).primeCounting=826450031 := c297 h0 h1
theorem rank535333FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18679961818:ℕ).primeCounting=826473698 := c302 h0 h1
theorem rank535319FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18680450348:ℕ).primeCounting=826494361 := c307 h0 h1
theorem rank535303FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18681008699:ℕ).primeCounting=826517818 := c313 h0 h1
end ConfirmedCensus18650357760To19153674240
