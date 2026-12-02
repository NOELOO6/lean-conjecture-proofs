module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33749852160To34253168640Boundaries
import ConfirmedCensus33749852160To34253168640Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem c288 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782415360=1456399781 :=
  positive_midpoint (a:=33778851840) (b:=33782415360) (c:=33786101760) (lo:=1456253069) (mid:=1456399781) (hi:=1456551923) (u:=146712) (v:=152142) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780695040=1456329165 :=
  positive_midpoint (a:=33778851840) (b:=33780695040) (c:=33782415360) (lo:=1456253069) (mid:=1456329165) (hi:=1456399781) (u:=76096) (v:=70616) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779712000=1456288703 :=
  positive_midpoint (a:=33778851840) (b:=33779712000) (c:=33780695040) (lo:=1456253069) (mid:=1456288703) (hi:=1456329165) (u:=35634) (v:=40462) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779220480=1456268248 :=
  positive_midpoint (a:=33778851840) (b:=33779220480) (c:=33779712000) (lo:=1456253069) (mid:=1456268248) (hi:=1456288703) (u:=15179) (v:=20455) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779097600=1456263214 :=
  positive_midpoint (a:=33778851840) (b:=33779097600) (c:=33779220480) (lo:=1456253069) (mid:=1456263214) (hi:=1456268248) (u:=10145) (v:=5034) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33778974720=1456258079 :=
  positive_midpoint (a:=33778851840) (b:=33778974720) (c:=33779097600) (lo:=1456253069) (mid:=1456258079) (hi:=1456263214) (u:=5010) (v:=5135) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779104922=1456263520 :=
  positive_midpoint (a:=33779097600) (b:=33779104922) (c:=33779220480) (lo:=1456263214) (mid:=1456263520) (hi:=1456268248) (u:=306) (v:=4728) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779466240=1456278532 :=
  positive_midpoint (a:=33779220480) (b:=33779466240) (c:=33779712000) (lo:=1456268248) (mid:=1456278532) (hi:=1456288703) (u:=10284) (v:=10171) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779343360=1456273419 :=
  positive_midpoint (a:=33779220480) (b:=33779343360) (c:=33779466240) (lo:=1456268248) (mid:=1456273419) (hi:=1456278532) (u:=5171) (v:=5113) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779589120=1456283625 :=
  positive_midpoint (a:=33779466240) (b:=33779589120) (c:=33779712000) (lo:=1456278532) (mid:=1456283625) (hi:=1456288703) (u:=5093) (v:=5078) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780203520=1456308868 :=
  positive_midpoint (a:=33779712000) (b:=33780203520) (c:=33780695040) (lo:=1456288703) (mid:=1456308868) (hi:=1456329165) (u:=20165) (v:=20297) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779957760=1456298727 :=
  positive_midpoint (a:=33779712000) (b:=33779957760) (c:=33780203520) (lo:=1456288703) (mid:=1456298727) (hi:=1456308868) (u:=10024) (v:=10141) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33779834880=1456293816 :=
  positive_midpoint (a:=33779712000) (b:=33779834880) (c:=33779957760) (lo:=1456288703) (mid:=1456293816) (hi:=1456298727) (u:=5113) (v:=4911) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780080640=1456303771 :=
  positive_midpoint (a:=33779957760) (b:=33780080640) (c:=33780203520) (lo:=1456298727) (mid:=1456303771) (hi:=1456308868) (u:=5044) (v:=5097) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780449280=1456318980 :=
  positive_midpoint (a:=33780203520) (b:=33780449280) (c:=33780695040) (lo:=1456308868) (mid:=1456318980) (hi:=1456329165) (u:=10112) (v:=10185) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780326400=1456313927 :=
  positive_midpoint (a:=33780203520) (b:=33780326400) (c:=33780449280) (lo:=1456308868) (mid:=1456313927) (hi:=1456318980) (u:=5059) (v:=5053) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780572160=1456324085 :=
  positive_midpoint (a:=33780449280) (b:=33780572160) (c:=33780695040) (lo:=1456318980) (mid:=1456324085) (hi:=1456329165) (u:=5105) (v:=5080) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781555200=1456364380 :=
  positive_midpoint (a:=33780695040) (b:=33781555200) (c:=33782415360) (lo:=1456329165) (mid:=1456364380) (hi:=1456399781) (u:=35215) (v:=35401) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781063680=1456344252 :=
  positive_midpoint (a:=33780695040) (b:=33781063680) (c:=33781555200) (lo:=1456329165) (mid:=1456344252) (hi:=1456364380) (u:=15087) (v:=20128) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780817920=1456334181 :=
  positive_midpoint (a:=33780695040) (b:=33780817920) (c:=33781063680) (lo:=1456329165) (mid:=1456334181) (hi:=1456344252) (u:=5016) (v:=10071) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780702436=1456329470 :=
  positive_midpoint (a:=33780695040) (b:=33780702436) (c:=33780817920) (lo:=1456329165) (mid:=1456329470) (hi:=1456334181) (u:=305) (v:=4711) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33780940800=1456339201 :=
  positive_midpoint (a:=33780817920) (b:=33780940800) (c:=33781063680) (lo:=1456334181) (mid:=1456339201) (hi:=1456344252) (u:=5020) (v:=5051) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781309440=1456354369 :=
  positive_midpoint (a:=33781063680) (b:=33781309440) (c:=33781555200) (lo:=1456344252) (mid:=1456354369) (hi:=1456364380) (u:=10117) (v:=10011) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781186560=1456349355 :=
  positive_midpoint (a:=33781063680) (b:=33781186560) (c:=33781309440) (lo:=1456344252) (mid:=1456349355) (hi:=1456354369) (u:=5103) (v:=5014) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781432320=1456359394 :=
  positive_midpoint (a:=33781309440) (b:=33781432320) (c:=33781555200) (lo:=1456354369) (mid:=1456359394) (hi:=1456364380) (u:=5025) (v:=4986) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781923840=1456379529 :=
  positive_midpoint (a:=33781555200) (b:=33781923840) (c:=33782415360) (lo:=1456364380) (mid:=1456379529) (hi:=1456399781) (u:=15149) (v:=20252) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781800960=1456374473 :=
  positive_midpoint (a:=33781555200) (b:=33781800960) (c:=33781923840) (lo:=1456364380) (mid:=1456374473) (hi:=1456379529) (u:=10093) (v:=5056) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781678080=1456369377 :=
  positive_midpoint (a:=33781555200) (b:=33781678080) (c:=33781800960) (lo:=1456364380) (mid:=1456369377) (hi:=1456374473) (u:=4997) (v:=5096) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33781843611=1456376269 :=
  positive_midpoint (a:=33781800960) (b:=33781843611) (c:=33781923840) (lo:=1456374473) (mid:=1456376269) (hi:=1456379529) (u:=1796) (v:=3260) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782169600=1456389647 :=
  positive_midpoint (a:=33781923840) (b:=33782169600) (c:=33782415360) (lo:=1456379529) (mid:=1456389647) (hi:=1456399781) (u:=10118) (v:=10134) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782046720=1456384612 :=
  positive_midpoint (a:=33781923840) (b:=33782046720) (c:=33782169600) (lo:=1456379529) (mid:=1456384612) (hi:=1456389647) (u:=5083) (v:=5035) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782292480=1456394689 :=
  positive_midpoint (a:=33782169600) (b:=33782292480) (c:=33782415360) (lo:=1456389647) (mid:=1456394689) (hi:=1456399781) (u:=5042) (v:=5092) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784258560=1456475797 :=
  positive_midpoint (a:=33782415360) (b:=33784258560) (c:=33786101760) (lo:=1456399781) (mid:=1456475797) (hi:=1456551923) (u:=76016) (v:=76126) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783275520=1456435260 :=
  positive_midpoint (a:=33782415360) (b:=33783275520) (c:=33784258560) (lo:=1456399781) (mid:=1456435260) (hi:=1456475797) (u:=35479) (v:=40537) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782784000=1456414991 :=
  positive_midpoint (a:=33782415360) (b:=33782784000) (c:=33783275520) (lo:=1456399781) (mid:=1456414991) (hi:=1456435260) (u:=15210) (v:=20269) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782538240=1456404821 :=
  positive_midpoint (a:=33782415360) (b:=33782538240) (c:=33782784000) (lo:=1456399781) (mid:=1456404821) (hi:=1456414991) (u:=5040) (v:=10170) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782528352=1456404410 :=
  positive_midpoint (a:=33782415360) (b:=33782528352) (c:=33782538240) (lo:=1456399781) (mid:=1456404410) (hi:=1456404821) (u:=4629) (v:=411) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782661120=1456409878 :=
  positive_midpoint (a:=33782538240) (b:=33782661120) (c:=33782784000) (lo:=1456404821) (mid:=1456409878) (hi:=1456414991) (u:=5057) (v:=5113) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783029760=1456425171 :=
  positive_midpoint (a:=33782784000) (b:=33783029760) (c:=33783275520) (lo:=1456414991) (mid:=1456425171) (hi:=1456435260) (u:=10180) (v:=10089) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33782906880=1456420111 :=
  positive_midpoint (a:=33782784000) (b:=33782906880) (c:=33783029760) (lo:=1456414991) (mid:=1456420111) (hi:=1456425171) (u:=5120) (v:=5060) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783152640=1456430266 :=
  positive_midpoint (a:=33783029760) (b:=33783152640) (c:=33783275520) (lo:=1456425171) (mid:=1456430266) (hi:=1456435260) (u:=5095) (v:=4994) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783767040=1456455561 :=
  positive_midpoint (a:=33783275520) (b:=33783767040) (c:=33784258560) (lo:=1456435260) (mid:=1456455561) (hi:=1456475797) (u:=20301) (v:=20236) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783521280=1456445405 :=
  positive_midpoint (a:=33783275520) (b:=33783521280) (c:=33783767040) (lo:=1456435260) (mid:=1456445405) (hi:=1456455561) (u:=10145) (v:=10156) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783398400=1456440312 :=
  positive_midpoint (a:=33783275520) (b:=33783398400) (c:=33783521280) (lo:=1456435260) (mid:=1456440312) (hi:=1456445405) (u:=5052) (v:=5093) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783644160=1456450464 :=
  positive_midpoint (a:=33783521280) (b:=33783644160) (c:=33783767040) (lo:=1456445405) (mid:=1456450464) (hi:=1456455561) (u:=5059) (v:=5097) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784012800=1456465718 :=
  positive_midpoint (a:=33783767040) (b:=33784012800) (c:=33784258560) (lo:=1456455561) (mid:=1456465718) (hi:=1456475797) (u:=10157) (v:=10079) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33783889920=1456460666 :=
  positive_midpoint (a:=33783767040) (b:=33783889920) (c:=33784012800) (lo:=1456455561) (mid:=1456460666) (hi:=1456465718) (u:=5105) (v:=5052) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784135680=1456470811 :=
  positive_midpoint (a:=33784012800) (b:=33784135680) (c:=33784258560) (lo:=1456465718) (mid:=1456470811) (hi:=1456475797) (u:=5093) (v:=4986) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785118720=1456511475 :=
  positive_midpoint (a:=33784258560) (b:=33785118720) (c:=33786101760) (lo:=1456475797) (mid:=1456511475) (hi:=1456551923) (u:=35678) (v:=40448) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784627200=1456491065 :=
  positive_midpoint (a:=33784258560) (b:=33784627200) (c:=33785118720) (lo:=1456475797) (mid:=1456491065) (hi:=1456511475) (u:=15268) (v:=20410) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784504320=1456485997 :=
  positive_midpoint (a:=33784258560) (b:=33784504320) (c:=33784627200) (lo:=1456475797) (mid:=1456485997) (hi:=1456491065) (u:=10200) (v:=5068) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784381440=1456480884 :=
  positive_midpoint (a:=33784258560) (b:=33784381440) (c:=33784504320) (lo:=1456475797) (mid:=1456480884) (hi:=1456485997) (u:=5087) (v:=5113) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784582744=1456489222 :=
  positive_midpoint (a:=33784504320) (b:=33784582744) (c:=33784627200) (lo:=1456485997) (mid:=1456489222) (hi:=1456491065) (u:=3225) (v:=1843) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784872960=1456501206 :=
  positive_midpoint (a:=33784627200) (b:=33784872960) (c:=33785118720) (lo:=1456491065) (mid:=1456501206) (hi:=1456511475) (u:=10141) (v:=10269) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784750080=1456496102 :=
  positive_midpoint (a:=33784627200) (b:=33784750080) (c:=33784872960) (lo:=1456491065) (mid:=1456496102) (hi:=1456501206) (u:=5037) (v:=5104) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33784995840=1456506322 :=
  positive_midpoint (a:=33784872960) (b:=33784995840) (c:=33785118720) (lo:=1456501206) (mid:=1456506322) (hi:=1456511475) (u:=5116) (v:=5153) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785610240=1456531702 :=
  positive_midpoint (a:=33785118720) (b:=33785610240) (c:=33786101760) (lo:=1456511475) (mid:=1456531702) (hi:=1456551923) (u:=20227) (v:=20221) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785364480=1456521601 :=
  positive_midpoint (a:=33785118720) (b:=33785364480) (c:=33785610240) (lo:=1456511475) (mid:=1456521601) (hi:=1456531702) (u:=10126) (v:=10101) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785241600=1456516509 :=
  positive_midpoint (a:=33785118720) (b:=33785241600) (c:=33785364480) (lo:=1456511475) (mid:=1456516509) (hi:=1456521601) (u:=5034) (v:=5092) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785487360=1456526599 :=
  positive_midpoint (a:=33785364480) (b:=33785487360) (c:=33785610240) (lo:=1456521601) (mid:=1456526599) (hi:=1456531702) (u:=4998) (v:=5103) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785856000=1456541806 :=
  positive_midpoint (a:=33785610240) (b:=33785856000) (c:=33786101760) (lo:=1456531702) (mid:=1456541806) (hi:=1456551923) (u:=10104) (v:=10117) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785733120=1456536772 :=
  positive_midpoint (a:=33785610240) (b:=33785733120) (c:=33785856000) (lo:=1456531702) (mid:=1456536772) (hi:=1456541806) (u:=5070) (v:=5034) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33785978880=1456546871 :=
  positive_midpoint (a:=33785856000) (b:=33785978880) (c:=33786101760) (lo:=1456541806) (mid:=1456546871) (hi:=1456551923) (u:=5065) (v:=5052) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank296041FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33779104921:ℕ).primeCounting=1456263520 := c259 h0 h1
theorem rank296027FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33780702435:ℕ).primeCounting=1456329470 := c273 h0 h1
theorem rank296017FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33781843610:ℕ).primeCounting=1456376269 := c283 h0 h1
theorem rank296011FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33782528351:ℕ).primeCounting=1456404410 := c289 h0 h1
theorem rank295993FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33784582743:ℕ).primeCounting=1456489222 := c307 h0 h1
end ConfirmedCensus33749852160To34253168640
