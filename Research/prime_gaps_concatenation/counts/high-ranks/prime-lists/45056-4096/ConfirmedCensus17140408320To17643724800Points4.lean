module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c288 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167116732=762397783 :=
  positive_midpoint (a:=17164001280) (b:=17167116732) (c:=17170064337) (lo:=762265446) (mid:=762397783) (hi:=762522785) (u:=132337) (v:=125002) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165598720=762333399 :=
  positive_midpoint (a:=17164001280) (b:=17165598720) (c:=17167116732) (lo:=762265446) (mid:=762333399) (hi:=762397783) (u:=67953) (v:=64384) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164818302=762300123 :=
  positive_midpoint (a:=17164001280) (b:=17164818302) (c:=17165598720) (lo:=762265446) (mid:=762300123) (hi:=762333399) (u:=34677) (v:=33276) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164405829=762282721 :=
  positive_midpoint (a:=17164001280) (b:=17164405829) (c:=17164818302) (lo:=762265446) (mid:=762282721) (hi:=762300123) (u:=17275) (v:=17402) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164247040=762275952 :=
  positive_midpoint (a:=17164001280) (b:=17164247040) (c:=17164405829) (lo:=762265446) (mid:=762275952) (hi:=762282721) (u:=10506) (v:=6769) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164124160=762270673 :=
  positive_midpoint (a:=17164001280) (b:=17164124160) (c:=17164247040) (lo:=762265446) (mid:=762270673) (hi:=762275952) (u:=5227) (v:=5279) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164369920=762281167 :=
  positive_midpoint (a:=17164247040) (b:=17164369920) (c:=17164405829) (lo:=762275952) (mid:=762281167) (hi:=762282721) (u:=5215) (v:=1554) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164615680=762291551 :=
  positive_midpoint (a:=17164405829) (b:=17164615680) (c:=17164818302) (lo:=762282721) (mid:=762291551) (hi:=762300123) (u:=8830) (v:=8572) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164492800=762286379 :=
  positive_midpoint (a:=17164405829) (b:=17164492800) (c:=17164615680) (lo:=762282721) (mid:=762286379) (hi:=762291551) (u:=3658) (v:=5172) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164738560=762296784 :=
  positive_midpoint (a:=17164615680) (b:=17164738560) (c:=17164818302) (lo:=762291551) (mid:=762296784) (hi:=762300123) (u:=5233) (v:=3339) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165230080=762317681 :=
  positive_midpoint (a:=17164818302) (b:=17165230080) (c:=17165598720) (lo:=762300123) (mid:=762317681) (hi:=762333399) (u:=17558) (v:=15718) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164984320=762307188 :=
  positive_midpoint (a:=17164818302) (b:=17164984320) (c:=17165230080) (lo:=762300123) (mid:=762307188) (hi:=762317681) (u:=7065) (v:=10493) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17164861440=762301964 :=
  positive_midpoint (a:=17164818302) (b:=17164861440) (c:=17164984320) (lo:=762300123) (mid:=762301964) (hi:=762307188) (u:=1841) (v:=5224) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165107200=762312392 :=
  positive_midpoint (a:=17164984320) (b:=17165107200) (c:=17165230080) (lo:=762307188) (mid:=762312392) (hi:=762317681) (u:=5204) (v:=5289) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165475840=762328145 :=
  positive_midpoint (a:=17165230080) (b:=17165475840) (c:=17165598720) (lo:=762317681) (mid:=762328145) (hi:=762333399) (u:=10464) (v:=5254) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165352960=762322918 :=
  positive_midpoint (a:=17165230080) (b:=17165352960) (c:=17165475840) (lo:=762317681) (mid:=762322918) (hi:=762328145) (u:=5237) (v:=5227) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165525446=762330284 :=
  positive_midpoint (a:=17165475840) (b:=17165525446) (c:=17165598720) (lo:=762328145) (mid:=762330284) (hi:=762333399) (u:=2139) (v:=3115) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166336000=762364798 :=
  positive_midpoint (a:=17165598720) (b:=17166336000) (c:=17167116732) (lo:=762333399) (mid:=762364798) (hi:=762397783) (u:=31399) (v:=32985) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165967360=762349161 :=
  positive_midpoint (a:=17165598720) (b:=17165967360) (c:=17166336000) (lo:=762333399) (mid:=762349161) (hi:=762364798) (u:=15762) (v:=15637) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165844480=762343827 :=
  positive_midpoint (a:=17165598720) (b:=17165844480) (c:=17165967360) (lo:=762333399) (mid:=762343827) (hi:=762349161) (u:=10428) (v:=5334) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165721600=762338599 :=
  positive_midpoint (a:=17165598720) (b:=17165721600) (c:=17165844480) (lo:=762333399) (mid:=762338599) (hi:=762343827) (u:=5200) (v:=5228) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17165879039=762345278 :=
  positive_midpoint (a:=17165844480) (b:=17165879039) (c:=17165967360) (lo:=762343827) (mid:=762345278) (hi:=762349161) (u:=1451) (v:=3883) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166173712=762357953 :=
  positive_midpoint (a:=17165967360) (b:=17166173712) (c:=17166336000) (lo:=762349161) (mid:=762357953) (hi:=762364798) (u:=8792) (v:=6845) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166090240=762354412 :=
  positive_midpoint (a:=17165967360) (b:=17166090240) (c:=17166173712) (lo:=762349161) (mid:=762354412) (hi:=762357953) (u:=5251) (v:=3541) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166213120=762359627 :=
  positive_midpoint (a:=17166173712) (b:=17166213120) (c:=17166336000) (lo:=762357953) (mid:=762359627) (hi:=762364798) (u:=1674) (v:=5171) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166827520=762385404 :=
  positive_midpoint (a:=17166336000) (b:=17166827520) (c:=17167116732) (lo:=762364798) (mid:=762385404) (hi:=762397783) (u:=20606) (v:=12379) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166581760=762375102 :=
  positive_midpoint (a:=17166336000) (b:=17166581760) (c:=17166827520) (lo:=762364798) (mid:=762375102) (hi:=762385404) (u:=10304) (v:=10302) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166458880=762369924 :=
  positive_midpoint (a:=17166336000) (b:=17166458880) (c:=17166581760) (lo:=762364798) (mid:=762369924) (hi:=762375102) (u:=5126) (v:=5178) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166704640=762380235 :=
  positive_midpoint (a:=17166581760) (b:=17166704640) (c:=17166827520) (lo:=762375102) (mid:=762380235) (hi:=762385404) (u:=5133) (v:=5169) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167057790=762395262 :=
  positive_midpoint (a:=17166827520) (b:=17167057790) (c:=17167116732) (lo:=762385404) (mid:=762395262) (hi:=762397783) (u:=9858) (v:=2521) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17166950400=762390634 :=
  positive_midpoint (a:=17166827520) (b:=17166950400) (c:=17167057790) (lo:=762385404) (mid:=762390634) (hi:=762395262) (u:=5230) (v:=4628) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167073280=762395961 :=
  positive_midpoint (a:=17167057790) (b:=17167073280) (c:=17167116732) (lo:=762395262) (mid:=762395961) (hi:=762397783) (u:=699) (v:=1822) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168670720=762463689 :=
  positive_midpoint (a:=17167116732) (b:=17168670720) (c:=17170064337) (lo:=762397783) (mid:=762463689) (hi:=762522785) (u:=65906) (v:=59096) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167933440=762432488 :=
  positive_midpoint (a:=17167116732) (b:=17167933440) (c:=17168670720) (lo:=762397783) (mid:=762432488) (hi:=762463689) (u:=34705) (v:=31201) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167441920=762411603 :=
  positive_midpoint (a:=17167116732) (b:=17167441920) (c:=17167933440) (lo:=762397783) (mid:=762411603) (hi:=762432488) (u:=13820) (v:=20885) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167319040=762406430 :=
  positive_midpoint (a:=17167116732) (b:=17167319040) (c:=17167441920) (lo:=762397783) (mid:=762406430) (hi:=762411603) (u:=8647) (v:=5173) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167196160=762401213 :=
  positive_midpoint (a:=17167116732) (b:=17167196160) (c:=17167319040) (lo:=762397783) (mid:=762401213) (hi:=762406430) (u:=3430) (v:=5217) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167411447=762410337 :=
  positive_midpoint (a:=17167319040) (b:=17167411447) (c:=17167441920) (lo:=762406430) (mid:=762410337) (hi:=762411603) (u:=3907) (v:=1266) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167687680=762422073 :=
  positive_midpoint (a:=17167441920) (b:=17167687680) (c:=17167933440) (lo:=762411603) (mid:=762422073) (hi:=762432488) (u:=10470) (v:=10415) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167564800=762416774 :=
  positive_midpoint (a:=17167441920) (b:=17167564800) (c:=17167687680) (lo:=762411603) (mid:=762416774) (hi:=762422073) (u:=5171) (v:=5299) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17167810560=762427299 :=
  positive_midpoint (a:=17167687680) (b:=17167810560) (c:=17167933440) (lo:=762422073) (mid:=762427299) (hi:=762432488) (u:=5226) (v:=5189) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168302080=762448128 :=
  positive_midpoint (a:=17167933440) (b:=17168302080) (c:=17168670720) (lo:=762432488) (mid:=762448128) (hi:=762463689) (u:=15640) (v:=15561) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168179200=762442816 :=
  positive_midpoint (a:=17167933440) (b:=17168179200) (c:=17168302080) (lo:=762432488) (mid:=762442816) (hi:=762448128) (u:=10328) (v:=5312) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168056320=762437709 :=
  positive_midpoint (a:=17167933440) (b:=17168056320) (c:=17168179200) (lo:=762432488) (mid:=762437709) (hi:=762442816) (u:=5221) (v:=5107) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168295652=762447866 :=
  positive_midpoint (a:=17168179200) (b:=17168295652) (c:=17168302080) (lo:=762442816) (mid:=762447866) (hi:=762448128) (u:=5050) (v:=262) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168547840=762458469 :=
  positive_midpoint (a:=17168302080) (b:=17168547840) (c:=17168670720) (lo:=762448128) (mid:=762458469) (hi:=762463689) (u:=10341) (v:=5220) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168424960=762453283 :=
  positive_midpoint (a:=17168302080) (b:=17168424960) (c:=17168547840) (lo:=762448128) (mid:=762453283) (hi:=762458469) (u:=5155) (v:=5186) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168649360=762462805 :=
  positive_midpoint (a:=17168547840) (b:=17168649360) (c:=17168670720) (lo:=762458469) (mid:=762462805) (hi:=762463689) (u:=4336) (v:=884) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169408000=762494952 :=
  positive_midpoint (a:=17168670720) (b:=17169408000) (c:=17170064337) (lo:=762463689) (mid:=762494952) (hi:=762522785) (u:=31263) (v:=27833) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169039360=762479346 :=
  positive_midpoint (a:=17168670720) (b:=17169039360) (c:=17169408000) (lo:=762463689) (mid:=762479346) (hi:=762494952) (u:=15657) (v:=15606) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168826219=762470342 :=
  positive_midpoint (a:=17168670720) (b:=17168826219) (c:=17169039360) (lo:=762463689) (mid:=762470342) (hi:=762479346) (u:=6653) (v:=9004) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168793600=762468940 :=
  positive_midpoint (a:=17168670720) (b:=17168793600) (c:=17168826219) (lo:=762463689) (mid:=762468940) (hi:=762470342) (u:=5251) (v:=1402) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17168916480=762474150 :=
  positive_midpoint (a:=17168826219) (b:=17168916480) (c:=17169039360) (lo:=762470342) (mid:=762474150) (hi:=762479346) (u:=3808) (v:=5196) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169285120=762489693 :=
  positive_midpoint (a:=17169039360) (b:=17169285120) (c:=17169408000) (lo:=762479346) (mid:=762489693) (hi:=762494952) (u:=10347) (v:=5259) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169162240=762484505 :=
  positive_midpoint (a:=17169039360) (b:=17169162240) (c:=17169285120) (lo:=762479346) (mid:=762484505) (hi:=762489693) (u:=5159) (v:=5188) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169356819=762492737 :=
  positive_midpoint (a:=17169285120) (b:=17169356819) (c:=17169408000) (lo:=762489693) (mid:=762492737) (hi:=762494952) (u:=3044) (v:=2215) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169769531=762510299 :=
  positive_midpoint (a:=17169408000) (b:=17169769531) (c:=17170064337) (lo:=762494952) (mid:=762510299) (hi:=762522785) (u:=15347) (v:=12486) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169533693=762500271 :=
  positive_midpoint (a:=17169408000) (b:=17169533693) (c:=17169769531) (lo:=762494952) (mid:=762500271) (hi:=762510299) (u:=5319) (v:=10028) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169530880=762500162 :=
  positive_midpoint (a:=17169408000) (b:=17169530880) (c:=17169533693) (lo:=762494952) (mid:=762500162) (hi:=762500271) (u:=5210) (v:=109) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169653760=762505355 :=
  positive_midpoint (a:=17169533693) (b:=17169653760) (c:=17169769531) (lo:=762500271) (mid:=762505355) (hi:=762510299) (u:=5084) (v:=4944) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169899520=762515819 :=
  positive_midpoint (a:=17169769531) (b:=17169899520) (c:=17170064337) (lo:=762510299) (mid:=762515819) (hi:=762522785) (u:=5520) (v:=6966) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17169776640=762510595 :=
  positive_midpoint (a:=17169769531) (b:=17169776640) (c:=17169899520) (lo:=762510299) (mid:=762510595) (hi:=762515819) (u:=296) (v:=5224) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17170022400=762521030 :=
  positive_midpoint (a:=17169899520) (b:=17170022400) (c:=17170064337) (lo:=762515819) (mid:=762521030) (hi:=762522785) (u:=5211) (v:=1755) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank582601FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17164405828:ℕ).primeCounting=762282721 := c260 h0 h1
theorem rank582587FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17164818301:ℕ).primeCounting=762300123 := c264 h0 h1
theorem rank582563FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17165525445:ℕ).primeCounting=762330284 := c271 h0 h1
theorem rank582551FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17165879038:ℕ).primeCounting=762345278 := c275 h0 h1
theorem rank582541FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17166173711:ℕ).primeCounting=762357953 := c278 h0 h1
theorem rank582511FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17167057789:ℕ).primeCounting=762395262 := c286 h0 h1
theorem rank582509FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17167116731:ℕ).primeCounting=762397783 := c288 h0 h1
theorem rank582499FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17167411446:ℕ).primeCounting=762410337 := c291 h0 h1
theorem rank582469FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17168295651:ℕ).primeCounting=762447866 := c299 h0 h1
theorem rank582457FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17168649359:ℕ).primeCounting=762462805 := c303 h0 h1
theorem rank582451FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17168826218:ℕ).primeCounting=762470342 := c306 h0 h1
theorem rank582433FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17169356818:ℕ).primeCounting=762492737 := c311 h0 h1
theorem rank582427FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17169533692:ℕ).primeCounting=762500271 := c314 h0 h1
theorem rank582419FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17169769530:ℕ).primeCounting=762510299 := c316 h0 h1
end ConfirmedCensus17140408320To17643724800
