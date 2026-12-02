module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c288 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671004160=783765005 :=
  positive_midpoint (a:=17667938170) (b:=17671004160) (c:=17674308449) (lo:=783635249) (mid:=783765005) (hi:=783904816) (u:=129756) (v:=139811) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669652480=783707617 :=
  positive_midpoint (a:=17667938170) (b:=17669652480) (c:=17671004160) (lo:=783635249) (mid:=783707617) (hi:=783765005) (u:=72368) (v:=57388) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668687376=783666942 :=
  positive_midpoint (a:=17667938170) (b:=17668687376) (c:=17669652480) (lo:=783635249) (mid:=783666942) (hi:=783707617) (u:=31693) (v:=40675) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668423680=783655803 :=
  positive_midpoint (a:=17667938170) (b:=17668423680) (c:=17668687376) (lo:=783635249) (mid:=783655803) (hi:=783666942) (u:=20554) (v:=11139) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668177920=783645377 :=
  positive_midpoint (a:=17667938170) (b:=17668177920) (c:=17668423680) (lo:=783635249) (mid:=783645377) (hi:=783655803) (u:=10128) (v:=10426) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668055040=783640157 :=
  positive_midpoint (a:=17667938170) (b:=17668055040) (c:=17668177920) (lo:=783635249) (mid:=783640157) (hi:=783645377) (u:=4908) (v:=5220) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668300800=783650600 :=
  positive_midpoint (a:=17668177920) (b:=17668300800) (c:=17668423680) (lo:=783645377) (mid:=783650600) (hi:=783655803) (u:=5223) (v:=5203) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668546560=783660997 :=
  positive_midpoint (a:=17668423680) (b:=17668546560) (c:=17668687376) (lo:=783655803) (mid:=783660997) (hi:=783666942) (u:=5194) (v:=5945) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668500069=783659037 :=
  positive_midpoint (a:=17668423680) (b:=17668500069) (c:=17668546560) (lo:=783655803) (mid:=783659037) (hi:=783660997) (u:=3234) (v:=1960) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668669440=783666188 :=
  positive_midpoint (a:=17668546560) (b:=17668669440) (c:=17668687376) (lo:=783660997) (mid:=783666188) (hi:=783666942) (u:=5191) (v:=754) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669160960=783686952 :=
  positive_midpoint (a:=17668687376) (b:=17669160960) (c:=17669652480) (lo:=783666942) (mid:=783686952) (hi:=783707617) (u:=20010) (v:=20665) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668915200=783676519 :=
  positive_midpoint (a:=17668687376) (b:=17668915200) (c:=17669160960) (lo:=783666942) (mid:=783676519) (hi:=783686952) (u:=9577) (v:=10433) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17668792320=783671323 :=
  positive_midpoint (a:=17668687376) (b:=17668792320) (c:=17668915200) (lo:=783666942) (mid:=783671323) (hi:=783676519) (u:=4381) (v:=5196) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669038080=783681747 :=
  positive_midpoint (a:=17668915200) (b:=17669038080) (c:=17669160960) (lo:=783676519) (mid:=783681747) (hi:=783686952) (u:=5228) (v:=5205) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669406720=783697307 :=
  positive_midpoint (a:=17669160960) (b:=17669406720) (c:=17669652480) (lo:=783686952) (mid:=783697307) (hi:=783707617) (u:=10355) (v:=10310) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669283840=783692161 :=
  positive_midpoint (a:=17669160960) (b:=17669283840) (c:=17669406720) (lo:=783686952) (mid:=783692161) (hi:=783697307) (u:=5209) (v:=5146) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669529600=783702468 :=
  positive_midpoint (a:=17669406720) (b:=17669529600) (c:=17669652480) (lo:=783697307) (mid:=783702468) (hi:=783707617) (u:=5161) (v:=5149) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670373322=783738102 :=
  positive_midpoint (a:=17669652480) (b:=17670373322) (c:=17671004160) (lo:=783707617) (mid:=783738102) (hi:=783765005) (u:=30485) (v:=26903) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670021120=783723201 :=
  positive_midpoint (a:=17669652480) (b:=17670021120) (c:=17670373322) (lo:=783707617) (mid:=783723201) (hi:=783738102) (u:=15584) (v:=14901) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669811305=783714314 :=
  positive_midpoint (a:=17669652480) (b:=17669811305) (c:=17670021120) (lo:=783707617) (mid:=783714314) (hi:=783723201) (u:=6697) (v:=8887) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669775360=783712775 :=
  positive_midpoint (a:=17669652480) (b:=17669775360) (c:=17669811305) (lo:=783707617) (mid:=783712775) (hi:=783714314) (u:=5158) (v:=1539) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17669898240=783717999 :=
  positive_midpoint (a:=17669811305) (b:=17669898240) (c:=17670021120) (lo:=783714314) (mid:=783717999) (hi:=783723201) (u:=3685) (v:=5202) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670266880=783733517 :=
  positive_midpoint (a:=17670021120) (b:=17670266880) (c:=17670373322) (lo:=783723201) (mid:=783733517) (hi:=783738102) (u:=10316) (v:=4585) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670144000=783728352 :=
  positive_midpoint (a:=17670021120) (b:=17670144000) (c:=17670266880) (lo:=783723201) (mid:=783728352) (hi:=783733517) (u:=5151) (v:=5165) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670310874=783735385 :=
  positive_midpoint (a:=17670266880) (b:=17670310874) (c:=17670373322) (lo:=783733517) (mid:=783735385) (hi:=783738102) (u:=1868) (v:=2717) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670685570=783751452 :=
  positive_midpoint (a:=17670373322) (b:=17670685570) (c:=17671004160) (lo:=783738102) (mid:=783751452) (hi:=783765005) (u:=13350) (v:=13553) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670512640=783744020 :=
  positive_midpoint (a:=17670373322) (b:=17670512640) (c:=17670685570) (lo:=783738102) (mid:=783744020) (hi:=783751452) (u:=5918) (v:=7432) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670389760=783738798 :=
  positive_midpoint (a:=17670373322) (b:=17670389760) (c:=17670512640) (lo:=783738102) (mid:=783738798) (hi:=783744020) (u:=696) (v:=5222) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670635520=783749248 :=
  positive_midpoint (a:=17670512640) (b:=17670635520) (c:=17670685570) (lo:=783744020) (mid:=783749248) (hi:=783751452) (u:=5228) (v:=2204) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670758400=783754599 :=
  positive_midpoint (a:=17670685570) (b:=17670758400) (c:=17671004160) (lo:=783751452) (mid:=783754599) (hi:=783765005) (u:=3147) (v:=10406) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670748021=783754164 :=
  positive_midpoint (a:=17670685570) (b:=17670748021) (c:=17670758400) (lo:=783751452) (mid:=783754164) (hi:=783754599) (u:=2712) (v:=435) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17670881280=783759898 :=
  positive_midpoint (a:=17670758400) (b:=17670881280) (c:=17671004160) (lo:=783754599) (mid:=783759898) (hi:=783765005) (u:=5299) (v:=5107) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672559288=783830681 :=
  positive_midpoint (a:=17671004160) (b:=17672559288) (c:=17674308449) (lo:=783765005) (mid:=783830681) (hi:=783904816) (u:=65676) (v:=74135) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671741440=783796234 :=
  positive_midpoint (a:=17671004160) (b:=17671741440) (c:=17672559288) (lo:=783765005) (mid:=783796234) (hi:=783830681) (u:=31229) (v:=34447) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671310098=783777906 :=
  positive_midpoint (a:=17671004160) (b:=17671310098) (c:=17671741440) (lo:=783765005) (mid:=783777906) (hi:=783796234) (u:=12901) (v:=18328) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671247644=783775230 :=
  positive_midpoint (a:=17671004160) (b:=17671247644) (c:=17671310098) (lo:=783765005) (mid:=783775230) (hi:=783777906) (u:=10225) (v:=2676) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671127040=783770147 :=
  positive_midpoint (a:=17671004160) (b:=17671127040) (c:=17671247644) (lo:=783765005) (mid:=783770147) (hi:=783775230) (u:=5142) (v:=5083) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671249920=783775314 :=
  positive_midpoint (a:=17671247644) (b:=17671249920) (c:=17671310098) (lo:=783775230) (mid:=783775314) (hi:=783777906) (u:=84) (v:=2592) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671495680=783785788 :=
  positive_midpoint (a:=17671310098) (b:=17671495680) (c:=17671741440) (lo:=783777906) (mid:=783785788) (hi:=783796234) (u:=7882) (v:=10446) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671372800=783780547 :=
  positive_midpoint (a:=17671310098) (b:=17671372800) (c:=17671495680) (lo:=783777906) (mid:=783780547) (hi:=783785788) (u:=2641) (v:=5241) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671618560=783791003 :=
  positive_midpoint (a:=17671495680) (b:=17671618560) (c:=17671741440) (lo:=783785788) (mid:=783791003) (hi:=783796234) (u:=5215) (v:=5231) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672110080=783811700 :=
  positive_midpoint (a:=17671741440) (b:=17672110080) (c:=17672559288) (lo:=783796234) (mid:=783811700) (hi:=783830681) (u:=15466) (v:=18981) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671987200=783806502 :=
  positive_midpoint (a:=17671741440) (b:=17671987200) (c:=17672110080) (lo:=783796234) (mid:=783806502) (hi:=783811700) (u:=10268) (v:=5198) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671864320=783801421 :=
  positive_midpoint (a:=17671741440) (b:=17671864320) (c:=17671987200) (lo:=783796234) (mid:=783801421) (hi:=783806502) (u:=5187) (v:=5081) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17671997131=783806934 :=
  positive_midpoint (a:=17671987200) (b:=17671997131) (c:=17672110080) (lo:=783806502) (mid:=783806934) (hi:=783811700) (u:=432) (v:=4766) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672355840=783822129 :=
  positive_midpoint (a:=17672110080) (b:=17672355840) (c:=17672559288) (lo:=783811700) (mid:=783822129) (hi:=783830681) (u:=10429) (v:=8552) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672232960=783816918 :=
  positive_midpoint (a:=17672110080) (b:=17672232960) (c:=17672355840) (lo:=783811700) (mid:=783816918) (hi:=783822129) (u:=5218) (v:=5211) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672478720=783827302 :=
  positive_midpoint (a:=17672355840) (b:=17672478720) (c:=17672559288) (lo:=783822129) (mid:=783827302) (hi:=783830681) (u:=5173) (v:=3379) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673461760=783868976 :=
  positive_midpoint (a:=17672559288) (b:=17673461760) (c:=17674308449) (lo:=783830681) (mid:=783868976) (hi:=783904816) (u:=38295) (v:=35840) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672970240=783848140 :=
  positive_midpoint (a:=17672559288) (b:=17672970240) (c:=17673461760) (lo:=783830681) (mid:=783848140) (hi:=783868976) (u:=17459) (v:=20836) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672724480=783837669 :=
  positive_midpoint (a:=17672559288) (b:=17672724480) (c:=17672970240) (lo:=783830681) (mid:=783837669) (hi:=783848140) (u:=6988) (v:=10471) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672601600=783832379 :=
  positive_midpoint (a:=17672559288) (b:=17672601600) (c:=17672724480) (lo:=783830681) (mid:=783832379) (hi:=783837669) (u:=1698) (v:=5290) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17672847360=783842929 :=
  positive_midpoint (a:=17672724480) (b:=17672847360) (c:=17672970240) (lo:=783837669) (mid:=783842929) (hi:=783848140) (u:=5260) (v:=5211) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673216000=783858531 :=
  positive_midpoint (a:=17672970240) (b:=17673216000) (c:=17673461760) (lo:=783848140) (mid:=783858531) (hi:=783868976) (u:=10391) (v:=10445) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673093120=783853316 :=
  positive_midpoint (a:=17672970240) (b:=17673093120) (c:=17673216000) (lo:=783848140) (mid:=783853316) (hi:=783858531) (u:=5176) (v:=5215) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673338880=783863794 :=
  positive_midpoint (a:=17673216000) (b:=17673338880) (c:=17673461760) (lo:=783858531) (mid:=783863794) (hi:=783868976) (u:=5263) (v:=5182) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673830400=783884680 :=
  positive_midpoint (a:=17673461760) (b:=17673830400) (c:=17674308449) (lo:=783868976) (mid:=783884680) (hi:=783904816) (u:=15704) (v:=20136) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673683709=783878415 :=
  positive_midpoint (a:=17673461760) (b:=17673683709) (c:=17673830400) (lo:=783868976) (mid:=783878415) (hi:=783884680) (u:=9439) (v:=6265) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673584640=783874260 :=
  positive_midpoint (a:=17673461760) (b:=17673584640) (c:=17673683709) (lo:=783868976) (mid:=783874260) (hi:=783878415) (u:=5284) (v:=4155) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673707520=783879491 :=
  positive_midpoint (a:=17673683709) (b:=17673707520) (c:=17673830400) (lo:=783878415) (mid:=783879491) (hi:=783884680) (u:=1076) (v:=5189) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17674076160=783894991 :=
  positive_midpoint (a:=17673830400) (b:=17674076160) (c:=17674308449) (lo:=783884680) (mid:=783894991) (hi:=783904816) (u:=10311) (v:=9825) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17673953280=783889777 :=
  positive_midpoint (a:=17673830400) (b:=17673953280) (c:=17674076160) (lo:=783884680) (mid:=783889777) (hi:=783894991) (u:=5097) (v:=5214) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17674199040=783900194 :=
  positive_midpoint (a:=17674076160) (b:=17674199040) (c:=17674308449) (lo:=783894991) (mid:=783900194) (hi:=783904816) (u:=5203) (v:=4622) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank565997FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17667938169:ℕ).primeCounting=783635249 := c256 h0 h1
theorem rank565979FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17668500068:ℕ).primeCounting=783659037 := c261 h0 h1
theorem rank565973FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17668687375:ℕ).primeCounting=783666942 := c264 h0 h1
theorem rank565937FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17669811304:ℕ).primeCounting=783714314 := c274 h0 h1
theorem rank565921FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17670310873:ℕ).primeCounting=783735385 := c279 h0 h1
theorem rank565919FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17670373321:ℕ).primeCounting=783738102 := c280 h0 h1
theorem rank565909FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17670685569:ℕ).primeCounting=783751452 := c284 h0 h1
theorem rank565907FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17670748020:ℕ).primeCounting=783754164 := c285 h0 h1
theorem rank565891FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17671247643:ℕ).primeCounting=783775230 := c290 h0 h1
theorem rank565889FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17671310097:ℕ).primeCounting=783777906 := c292 h0 h1
theorem rank565867FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17671997130:ℕ).primeCounting=783806934 := c299 h0 h1
theorem rank565849FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17672559287:ℕ).primeCounting=783830681 := c304 h0 h1
theorem rank565813FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17673683708:ℕ).primeCounting=783878415 := c314 h0 h1
end ConfirmedCensus17643724800To18147041280
