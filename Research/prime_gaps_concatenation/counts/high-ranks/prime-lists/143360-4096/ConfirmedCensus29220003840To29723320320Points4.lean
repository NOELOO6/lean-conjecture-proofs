module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c288 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251829760=1268978049 :=
  positive_midpoint (a:=29248143360) (b:=29251829760) (c:=29255270400) (lo:=1268825016) (mid:=1268978049) (hi:=1269120780) (u:=153033) (v:=142731) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250109440=1268906814 :=
  positive_midpoint (a:=29248143360) (b:=29250109440) (c:=29251829760) (lo:=1268825016) (mid:=1268906814) (hi:=1268978049) (u:=81798) (v:=71235) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249126400=1268865960 :=
  positive_midpoint (a:=29248143360) (b:=29249126400) (c:=29250109440) (lo:=1268825016) (mid:=1268865960) (hi:=1268906814) (u:=40944) (v:=40854) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248634880=1268845551 :=
  positive_midpoint (a:=29248143360) (b:=29248634880) (c:=29249126400) (lo:=1268825016) (mid:=1268845551) (hi:=1268865960) (u:=20535) (v:=20409) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248389120=1268835283 :=
  positive_midpoint (a:=29248143360) (b:=29248389120) (c:=29248634880) (lo:=1268825016) (mid:=1268835283) (hi:=1268845551) (u:=10267) (v:=10268) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248266240=1268830207 :=
  positive_midpoint (a:=29248143360) (b:=29248266240) (c:=29248389120) (lo:=1268825016) (mid:=1268830207) (hi:=1268835283) (u:=5191) (v:=5076) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248512000=1268840409 :=
  positive_midpoint (a:=29248389120) (b:=29248512000) (c:=29248634880) (lo:=1268835283) (mid:=1268840409) (hi:=1268845551) (u:=5126) (v:=5142) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248880640=1268855739 :=
  positive_midpoint (a:=29248634880) (b:=29248880640) (c:=29249126400) (lo:=1268845551) (mid:=1268855739) (hi:=1268865960) (u:=10188) (v:=10221) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29248757760=1268850697 :=
  positive_midpoint (a:=29248634880) (b:=29248757760) (c:=29248880640) (lo:=1268845551) (mid:=1268850697) (hi:=1268855739) (u:=5146) (v:=5042) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249003520=1268860864 :=
  positive_midpoint (a:=29248880640) (b:=29249003520) (c:=29249126400) (lo:=1268855739) (mid:=1268860864) (hi:=1268865960) (u:=5125) (v:=5096) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249617920=1268886398 :=
  positive_midpoint (a:=29249126400) (b:=29249617920) (c:=29250109440) (lo:=1268865960) (mid:=1268886398) (hi:=1268906814) (u:=20438) (v:=20416) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249372160=1268876161 :=
  positive_midpoint (a:=29249126400) (b:=29249372160) (c:=29249617920) (lo:=1268865960) (mid:=1268876161) (hi:=1268886398) (u:=10201) (v:=10237) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249249280=1268871129 :=
  positive_midpoint (a:=29249126400) (b:=29249249280) (c:=29249372160) (lo:=1268865960) (mid:=1268871129) (hi:=1268876161) (u:=5169) (v:=5032) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249495040=1268881290 :=
  positive_midpoint (a:=29249372160) (b:=29249495040) (c:=29249617920) (lo:=1268876161) (mid:=1268881290) (hi:=1268886398) (u:=5129) (v:=5108) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249863680=1268896608 :=
  positive_midpoint (a:=29249617920) (b:=29249863680) (c:=29250109440) (lo:=1268886398) (mid:=1268896608) (hi:=1268906814) (u:=10210) (v:=10206) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249740800=1268891547 :=
  positive_midpoint (a:=29249617920) (b:=29249740800) (c:=29249863680) (lo:=1268886398) (mid:=1268891547) (hi:=1268896608) (u:=5149) (v:=5061) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29249986560=1268901704 :=
  positive_midpoint (a:=29249863680) (b:=29249986560) (c:=29250109440) (lo:=1268896608) (mid:=1268901704) (hi:=1268906814) (u:=5096) (v:=5110) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250969600=1268942438 :=
  positive_midpoint (a:=29250109440) (b:=29250969600) (c:=29251829760) (lo:=1268906814) (mid:=1268942438) (hi:=1268978049) (u:=35624) (v:=35611) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250478080=1268922111 :=
  positive_midpoint (a:=29250109440) (b:=29250478080) (c:=29250969600) (lo:=1268906814) (mid:=1268922111) (hi:=1268942438) (u:=15297) (v:=20327) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250232320=1268911892 :=
  positive_midpoint (a:=29250109440) (b:=29250232320) (c:=29250478080) (lo:=1268906814) (mid:=1268911892) (hi:=1268922111) (u:=5078) (v:=10219) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250114807=1268907037 :=
  positive_midpoint (a:=29250109440) (b:=29250114807) (c:=29250232320) (lo:=1268906814) (mid:=1268907037) (hi:=1268911892) (u:=223) (v:=4855) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250355200=1268917066 :=
  positive_midpoint (a:=29250232320) (b:=29250355200) (c:=29250478080) (lo:=1268911892) (mid:=1268917066) (hi:=1268922111) (u:=5174) (v:=5045) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250723840=1268932339 :=
  positive_midpoint (a:=29250478080) (b:=29250723840) (c:=29250969600) (lo:=1268922111) (mid:=1268932339) (hi:=1268942438) (u:=10228) (v:=10099) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250600960=1268927288 :=
  positive_midpoint (a:=29250478080) (b:=29250600960) (c:=29250723840) (lo:=1268922111) (mid:=1268927288) (hi:=1268932339) (u:=5177) (v:=5051) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29250846720=1268937402 :=
  positive_midpoint (a:=29250723840) (b:=29250846720) (c:=29250969600) (lo:=1268932339) (mid:=1268937402) (hi:=1268942438) (u:=5063) (v:=5036) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251461120=1268962825 :=
  positive_midpoint (a:=29250969600) (b:=29251461120) (c:=29251829760) (lo:=1268942438) (mid:=1268962825) (hi:=1268978049) (u:=20387) (v:=15224) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251215360=1268952661 :=
  positive_midpoint (a:=29250969600) (b:=29251215360) (c:=29251461120) (lo:=1268942438) (mid:=1268952661) (hi:=1268962825) (u:=10223) (v:=10164) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251092480=1268947541 :=
  positive_midpoint (a:=29250969600) (b:=29251092480) (c:=29251215360) (lo:=1268942438) (mid:=1268947541) (hi:=1268952661) (u:=5103) (v:=5120) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251338240=1268957737 :=
  positive_midpoint (a:=29251215360) (b:=29251338240) (c:=29251461120) (lo:=1268952661) (mid:=1268957737) (hi:=1268962825) (u:=5076) (v:=5088) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251584000=1268967897 :=
  positive_midpoint (a:=29251461120) (b:=29251584000) (c:=29251829760) (lo:=1268962825) (mid:=1268967897) (hi:=1268978049) (u:=5072) (v:=10152) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251483782=1268963765 :=
  positive_midpoint (a:=29251461120) (b:=29251483782) (c:=29251584000) (lo:=1268962825) (mid:=1268963765) (hi:=1268967897) (u:=940) (v:=4132) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251706880=1268972953 :=
  positive_midpoint (a:=29251584000) (b:=29251706880) (c:=29251829760) (lo:=1268967897) (mid:=1268972953) (hi:=1268978049) (u:=5056) (v:=5096) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253550080=1269049399 :=
  positive_midpoint (a:=29251829760) (b:=29253550080) (c:=29255270400) (lo:=1268978049) (mid:=1269049399) (hi:=1269120780) (u:=71350) (v:=71381) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252689920=1269013895 :=
  positive_midpoint (a:=29251829760) (b:=29252689920) (c:=29253550080) (lo:=1268978049) (mid:=1269013895) (hi:=1269049399) (u:=35846) (v:=35504) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252321280=1268998508 :=
  positive_midpoint (a:=29251829760) (b:=29252321280) (c:=29252689920) (lo:=1268978049) (mid:=1268998508) (hi:=1269013895) (u:=20459) (v:=15387) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252075520=1268988220 :=
  positive_midpoint (a:=29251829760) (b:=29252075520) (c:=29252321280) (lo:=1268978049) (mid:=1268988220) (hi:=1268998508) (u:=10171) (v:=10288) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29251952640=1268983095 :=
  positive_midpoint (a:=29251829760) (b:=29251952640) (c:=29252075520) (lo:=1268978049) (mid:=1268983095) (hi:=1268988220) (u:=5046) (v:=5125) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252198400=1268993428 :=
  positive_midpoint (a:=29252075520) (b:=29252198400) (c:=29252321280) (lo:=1268988220) (mid:=1268993428) (hi:=1268998508) (u:=5208) (v:=5080) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252510597=1269006418 :=
  positive_midpoint (a:=29252321280) (b:=29252510597) (c:=29252689920) (lo:=1268998508) (mid:=1269006418) (hi:=1269013895) (u:=7910) (v:=7477) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252444160=1269003637 :=
  positive_midpoint (a:=29252321280) (b:=29252444160) (c:=29252510597) (lo:=1268998508) (mid:=1269003637) (hi:=1269006418) (u:=5129) (v:=2781) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252567040=1269008762 :=
  positive_midpoint (a:=29252510597) (b:=29252567040) (c:=29252689920) (lo:=1269006418) (mid:=1269008762) (hi:=1269013895) (u:=2344) (v:=5133) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253181440=1269034162 :=
  positive_midpoint (a:=29252689920) (b:=29253181440) (c:=29253550080) (lo:=1269013895) (mid:=1269034162) (hi:=1269049399) (u:=20267) (v:=15237) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252935680=1269024038 :=
  positive_midpoint (a:=29252689920) (b:=29252935680) (c:=29253181440) (lo:=1269013895) (mid:=1269024038) (hi:=1269034162) (u:=10143) (v:=10124) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29252812800=1269018906 :=
  positive_midpoint (a:=29252689920) (b:=29252812800) (c:=29252935680) (lo:=1269013895) (mid:=1269018906) (hi:=1269024038) (u:=5011) (v:=5132) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253058560=1269029114 :=
  positive_midpoint (a:=29252935680) (b:=29253058560) (c:=29253181440) (lo:=1269024038) (mid:=1269029114) (hi:=1269034162) (u:=5076) (v:=5048) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253427200=1269044288 :=
  positive_midpoint (a:=29253181440) (b:=29253427200) (c:=29253550080) (lo:=1269034162) (mid:=1269044288) (hi:=1269049399) (u:=10126) (v:=5111) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253304320=1269039211 :=
  positive_midpoint (a:=29253181440) (b:=29253304320) (c:=29253427200) (lo:=1269034162) (mid:=1269039211) (hi:=1269044288) (u:=5049) (v:=5077) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253537485=1269048863 :=
  positive_midpoint (a:=29253427200) (b:=29253537485) (c:=29253550080) (lo:=1269044288) (mid:=1269048863) (hi:=1269049399) (u:=4575) (v:=536) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254533120=1269090167 :=
  positive_midpoint (a:=29253550080) (b:=29254533120) (c:=29255270400) (lo:=1269049399) (mid:=1269090167) (hi:=1269120780) (u:=40768) (v:=30613) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254041600=1269069747 :=
  positive_midpoint (a:=29253550080) (b:=29254041600) (c:=29254533120) (lo:=1269049399) (mid:=1269069747) (hi:=1269090167) (u:=20348) (v:=20420) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253795840=1269059545 :=
  positive_midpoint (a:=29253550080) (b:=29253795840) (c:=29254041600) (lo:=1269049399) (mid:=1269059545) (hi:=1269069747) (u:=10146) (v:=10202) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253672960=1269054495 :=
  positive_midpoint (a:=29253550080) (b:=29253672960) (c:=29253795840) (lo:=1269049399) (mid:=1269054495) (hi:=1269059545) (u:=5096) (v:=5050) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29253918720=1269064585 :=
  positive_midpoint (a:=29253795840) (b:=29253918720) (c:=29254041600) (lo:=1269059545) (mid:=1269064585) (hi:=1269069747) (u:=5040) (v:=5162) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254287360=1269079992 :=
  positive_midpoint (a:=29254041600) (b:=29254287360) (c:=29254533120) (lo:=1269069747) (mid:=1269079992) (hi:=1269090167) (u:=10245) (v:=10175) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254164480=1269074895 :=
  positive_midpoint (a:=29254041600) (b:=29254164480) (c:=29254287360) (lo:=1269069747) (mid:=1269074895) (hi:=1269079992) (u:=5148) (v:=5097) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254410240=1269085010 :=
  positive_midpoint (a:=29254287360) (b:=29254410240) (c:=29254533120) (lo:=1269079992) (mid:=1269085010) (hi:=1269090167) (u:=5018) (v:=5157) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254901760=1269105484 :=
  positive_midpoint (a:=29254533120) (b:=29254901760) (c:=29255270400) (lo:=1269090167) (mid:=1269105484) (hi:=1269120780) (u:=15317) (v:=15296) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254656000=1269095256 :=
  positive_midpoint (a:=29254533120) (b:=29254656000) (c:=29254901760) (lo:=1269090167) (mid:=1269095256) (hi:=1269105484) (u:=5089) (v:=10228) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254564444=1269091481 :=
  positive_midpoint (a:=29254533120) (b:=29254564444) (c:=29254656000) (lo:=1269090167) (mid:=1269091481) (hi:=1269095256) (u:=1314) (v:=3775) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29254778880=1269100393 :=
  positive_midpoint (a:=29254656000) (b:=29254778880) (c:=29254901760) (lo:=1269095256) (mid:=1269100393) (hi:=1269105484) (u:=5137) (v:=5091) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29255077951=1269112757 :=
  positive_midpoint (a:=29254901760) (b:=29255077951) (c:=29255270400) (lo:=1269105484) (mid:=1269112757) (hi:=1269120780) (u:=7273) (v:=8023) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29255024640=1269110515 :=
  positive_midpoint (a:=29254901760) (b:=29255024640) (c:=29255077951) (lo:=1269105484) (mid:=1269110515) (hi:=1269112757) (u:=5031) (v:=2242) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29255147520=1269115635 :=
  positive_midpoint (a:=29255077951) (b:=29255147520) (c:=29255270400) (lo:=1269112757) (mid:=1269115635) (hi:=1269120780) (u:=2878) (v:=5145) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank341879FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29250114806:ℕ).primeCounting=1268907037 := c273 h0 h1
theorem rank341863FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29251483781:ℕ).primeCounting=1268963765 := c285 h0 h1
theorem rank341851FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29252510596:ℕ).primeCounting=1269006418 := c294 h0 h1
theorem rank341839FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29253537484:ℕ).primeCounting=1269048863 := c303 h0 h1
theorem rank341827FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29254564443:ℕ).primeCounting=1269091481 := c313 h0 h1
theorem rank341821FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29255077950:ℕ).primeCounting=1269112757 := c318 h0 h1
end ConfirmedCensus29220003840To29723320320
