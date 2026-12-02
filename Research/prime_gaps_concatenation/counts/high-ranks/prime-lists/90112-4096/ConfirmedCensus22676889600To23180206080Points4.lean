module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus22676889600To23180206080Boundaries
import ConfirmedCensus22676889600To23180206080Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus22676889600To23180206080
theorem c288 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706749440=996016180 :=
  positive_midpoint (a:=22703308800) (b:=22706749440) (c:=22709944320) (lo:=995871577) (mid:=996016180) (hi:=996150315) (u:=144603) (v:=134135) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705029120=995944034 :=
  positive_midpoint (a:=22703308800) (b:=22705029120) (c:=22706749440) (lo:=995871577) (mid:=995944034) (hi:=996016180) (u:=72457) (v:=72146) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704291840=995912971 :=
  positive_midpoint (a:=22703308800) (b:=22704291840) (c:=22705029120) (lo:=995871577) (mid:=995912971) (hi:=995944034) (u:=41394) (v:=31063) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22703800320=995892081 :=
  positive_midpoint (a:=22703308800) (b:=22703800320) (c:=22704291840) (lo:=995871577) (mid:=995892081) (hi:=995912971) (u:=20504) (v:=20890) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22703554560=995881913 :=
  positive_midpoint (a:=22703308800) (b:=22703554560) (c:=22703800320) (lo:=995871577) (mid:=995881913) (hi:=995892081) (u:=10336) (v:=10168) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22703431680=995876739 :=
  positive_midpoint (a:=22703308800) (b:=22703431680) (c:=22703554560) (lo:=995871577) (mid:=995876739) (hi:=995881913) (u:=5162) (v:=5174) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22703677440=995887001 :=
  positive_midpoint (a:=22703554560) (b:=22703677440) (c:=22703800320) (lo:=995881913) (mid:=995887001) (hi:=995892081) (u:=5088) (v:=5080) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704046080=995902600 :=
  positive_midpoint (a:=22703800320) (b:=22704046080) (c:=22704291840) (lo:=995892081) (mid:=995902600) (hi:=995912971) (u:=10519) (v:=10371) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22703923200=995897384 :=
  positive_midpoint (a:=22703800320) (b:=22703923200) (c:=22704046080) (lo:=995892081) (mid:=995897384) (hi:=995902600) (u:=5303) (v:=5216) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704168960=995907716 :=
  positive_midpoint (a:=22704046080) (b:=22704168960) (c:=22704291840) (lo:=995902600) (mid:=995907716) (hi:=995912971) (u:=5116) (v:=5255) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704537600=995923240 :=
  positive_midpoint (a:=22704291840) (b:=22704537600) (c:=22705029120) (lo:=995912971) (mid:=995923240) (hi:=995944034) (u:=10269) (v:=20794) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704414720=995918051 :=
  positive_midpoint (a:=22704291840) (b:=22704414720) (c:=22704537600) (lo:=995912971) (mid:=995918051) (hi:=995923240) (u:=5080) (v:=5189) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704413511=995918000 :=
  positive_midpoint (a:=22704291840) (b:=22704413511) (c:=22704414720) (lo:=995912971) (mid:=995918000) (hi:=995918051) (u:=5029) (v:=51) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704516610=995922352 :=
  positive_midpoint (a:=22704414720) (b:=22704516610) (c:=22704537600) (lo:=995918051) (mid:=995922352) (hi:=995923240) (u:=4301) (v:=888) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704783360=995933598 :=
  positive_midpoint (a:=22704537600) (b:=22704783360) (c:=22705029120) (lo:=995923240) (mid:=995933598) (hi:=995944034) (u:=10358) (v:=10436) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704660480=995928421 :=
  positive_midpoint (a:=22704537600) (b:=22704660480) (c:=22704783360) (lo:=995923240) (mid:=995928421) (hi:=995933598) (u:=5181) (v:=5177) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22704906240=995938806 :=
  positive_midpoint (a:=22704783360) (b:=22704906240) (c:=22705029120) (lo:=995933598) (mid:=995938806) (hi:=995944034) (u:=5208) (v:=5228) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705889280=995980059 :=
  positive_midpoint (a:=22705029120) (b:=22705889280) (c:=22706749440) (lo:=995944034) (mid:=995980059) (hi:=996016180) (u:=36025) (v:=36121) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705397760=995959493 :=
  positive_midpoint (a:=22705029120) (b:=22705397760) (c:=22705889280) (lo:=995944034) (mid:=995959493) (hi:=995980059) (u:=15459) (v:=20566) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705152000=995949160 :=
  positive_midpoint (a:=22705029120) (b:=22705152000) (c:=22705397760) (lo:=995944034) (mid:=995949160) (hi:=995959493) (u:=5126) (v:=10333) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705032117=995944160 :=
  positive_midpoint (a:=22705029120) (b:=22705032117) (c:=22705152000) (lo:=995944034) (mid:=995944160) (hi:=995949160) (u:=126) (v:=5000) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705274880=995954319 :=
  positive_midpoint (a:=22705152000) (b:=22705274880) (c:=22705397760) (lo:=995949160) (mid:=995954319) (hi:=995959493) (u:=5159) (v:=5174) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705643520=995969830 :=
  positive_midpoint (a:=22705397760) (b:=22705643520) (c:=22705889280) (lo:=995959493) (mid:=995969830) (hi:=995980059) (u:=10337) (v:=10229) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705520640=995964620 :=
  positive_midpoint (a:=22705397760) (b:=22705520640) (c:=22705643520) (lo:=995959493) (mid:=995964620) (hi:=995969830) (u:=5127) (v:=5210) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22705766400=995974929 :=
  positive_midpoint (a:=22705643520) (b:=22705766400) (c:=22705889280) (lo:=995969830) (mid:=995974929) (hi:=995980059) (u:=5099) (v:=5130) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706380800=996000704 :=
  positive_midpoint (a:=22705889280) (b:=22706380800) (c:=22706749440) (lo:=995980059) (mid:=996000704) (hi:=996016180) (u:=20645) (v:=15476) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706135040=995990447 :=
  positive_midpoint (a:=22705889280) (b:=22706135040) (c:=22706380800) (lo:=995980059) (mid:=995990447) (hi:=996000704) (u:=10388) (v:=10257) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706012160=995985253 :=
  positive_midpoint (a:=22705889280) (b:=22706012160) (c:=22706135040) (lo:=995980059) (mid:=995985253) (hi:=995990447) (u:=5194) (v:=5194) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706257920=995995591 :=
  positive_midpoint (a:=22706135040) (b:=22706257920) (c:=22706380800) (lo:=995990447) (mid:=995995591) (hi:=996000704) (u:=5144) (v:=5113) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706626560=996010984 :=
  positive_midpoint (a:=22706380800) (b:=22706626560) (c:=22706749440) (lo:=996000704) (mid:=996010984) (hi:=996016180) (u:=10280) (v:=5196) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706503680=996005887 :=
  positive_midpoint (a:=22706380800) (b:=22706503680) (c:=22706626560) (lo:=996000704) (mid:=996005887) (hi:=996010984) (u:=5183) (v:=5097) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706681896=996013317 :=
  positive_midpoint (a:=22706626560) (b:=22706681896) (c:=22706749440) (lo:=996010984) (mid:=996013317) (hi:=996016180) (u:=2333) (v:=2863) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708224000=996078166 :=
  positive_midpoint (a:=22706749440) (b:=22708224000) (c:=22709944320) (lo:=996016180) (mid:=996078166) (hi:=996150315) (u:=61986) (v:=72149) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707486720=996047229 :=
  positive_midpoint (a:=22706749440) (b:=22707486720) (c:=22708224000) (lo:=996016180) (mid:=996047229) (hi:=996078166) (u:=31049) (v:=30937) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707118080=996031681 :=
  positive_midpoint (a:=22706749440) (b:=22707118080) (c:=22707486720) (lo:=996016180) (mid:=996031681) (hi:=996047229) (u:=15501) (v:=15548) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706991256=996026331 :=
  positive_midpoint (a:=22706749440) (b:=22706991256) (c:=22707118080) (lo:=996016180) (mid:=996026331) (hi:=996031681) (u:=10151) (v:=5350) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706872320=996021326 :=
  positive_midpoint (a:=22706749440) (b:=22706872320) (c:=22706991256) (lo:=996016180) (mid:=996021326) (hi:=996026331) (u:=5146) (v:=5005) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22706995200=996026488 :=
  positive_midpoint (a:=22706991256) (b:=22706995200) (c:=22707118080) (lo:=996026331) (mid:=996026488) (hi:=996031681) (u:=157) (v:=5193) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707240960=996036895 :=
  positive_midpoint (a:=22707118080) (b:=22707240960) (c:=22707486720) (lo:=996031681) (mid:=996036895) (hi:=996047229) (u:=5214) (v:=10334) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707197501=996035034 :=
  positive_midpoint (a:=22707118080) (b:=22707197501) (c:=22707240960) (lo:=996031681) (mid:=996035034) (hi:=996036895) (u:=3353) (v:=1861) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707363840=996042034 :=
  positive_midpoint (a:=22707240960) (b:=22707363840) (c:=22707486720) (lo:=996036895) (mid:=996042034) (hi:=996047229) (u:=5139) (v:=5195) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707855360=996062701 :=
  positive_midpoint (a:=22707486720) (b:=22707855360) (c:=22708224000) (lo:=996047229) (mid:=996062701) (hi:=996078166) (u:=15472) (v:=15465) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707609600=996052418 :=
  positive_midpoint (a:=22707486720) (b:=22707609600) (c:=22707855360) (lo:=996047229) (mid:=996052418) (hi:=996062701) (u:=5189) (v:=10283) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707506875=996048063 :=
  positive_midpoint (a:=22707486720) (b:=22707506875) (c:=22707609600) (lo:=996047229) (mid:=996048063) (hi:=996052418) (u:=834) (v:=4355) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707732480=996057604 :=
  positive_midpoint (a:=22707609600) (b:=22707732480) (c:=22707855360) (lo:=996052418) (mid:=996057604) (hi:=996062701) (u:=5186) (v:=5097) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708101120=996072990 :=
  positive_midpoint (a:=22707855360) (b:=22708101120) (c:=22708224000) (lo:=996062701) (mid:=996072990) (hi:=996078166) (u:=10289) (v:=5176) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22707978240=996067860 :=
  positive_midpoint (a:=22707855360) (b:=22707978240) (c:=22708101120) (lo:=996062701) (mid:=996067860) (hi:=996072990) (u:=5159) (v:=5130) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708125649=996074008 :=
  positive_midpoint (a:=22708101120) (b:=22708125649) (c:=22708224000) (lo:=996072990) (mid:=996074008) (hi:=996078166) (u:=1018) (v:=4158) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709207040=996119502 :=
  positive_midpoint (a:=22708224000) (b:=22709207040) (c:=22709944320) (lo:=996078166) (mid:=996119502) (hi:=996150315) (u:=41336) (v:=30813) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708715520=996098911 :=
  positive_midpoint (a:=22708224000) (b:=22708715520) (c:=22709207040) (lo:=996078166) (mid:=996098911) (hi:=996119502) (u:=20745) (v:=20591) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708469760=996088536 :=
  positive_midpoint (a:=22708224000) (b:=22708469760) (c:=22708715520) (lo:=996078166) (mid:=996088536) (hi:=996098911) (u:=10370) (v:=10375) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708346880=996083289 :=
  positive_midpoint (a:=22708224000) (b:=22708346880) (c:=22708469760) (lo:=996078166) (mid:=996083289) (hi:=996088536) (u:=5123) (v:=5247) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708592640=996093743 :=
  positive_midpoint (a:=22708469760) (b:=22708592640) (c:=22708715520) (lo:=996088536) (mid:=996093743) (hi:=996098911) (u:=5207) (v:=5168) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708961280=996109291 :=
  positive_midpoint (a:=22708715520) (b:=22708961280) (c:=22709207040) (lo:=996098911) (mid:=996109291) (hi:=996119502) (u:=10380) (v:=10211) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22708838400=996104096 :=
  positive_midpoint (a:=22708715520) (b:=22708838400) (c:=22708961280) (lo:=996098911) (mid:=996104096) (hi:=996109291) (u:=5185) (v:=5195) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709084160=996114394 :=
  positive_midpoint (a:=22708961280) (b:=22709084160) (c:=22709207040) (lo:=996109291) (mid:=996114394) (hi:=996119502) (u:=5103) (v:=5108) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709575680=996134867 :=
  positive_midpoint (a:=22709207040) (b:=22709575680) (c:=22709944320) (lo:=996119502) (mid:=996134867) (hi:=996150315) (u:=15365) (v:=15448) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709363298=996126099 :=
  positive_midpoint (a:=22709207040) (b:=22709363298) (c:=22709575680) (lo:=996119502) (mid:=996126099) (hi:=996134867) (u:=6597) (v:=8768) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709329920=996124700 :=
  positive_midpoint (a:=22709207040) (b:=22709329920) (c:=22709363298) (lo:=996119502) (mid:=996124700) (hi:=996126099) (u:=5198) (v:=1399) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709452800=996129747 :=
  positive_midpoint (a:=22709363298) (b:=22709452800) (c:=22709575680) (lo:=996126099) (mid:=996129747) (hi:=996134867) (u:=3648) (v:=5120) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709775878=996143267 :=
  positive_midpoint (a:=22709575680) (b:=22709775878) (c:=22709944320) (lo:=996134867) (mid:=996143267) (hi:=996150315) (u:=8400) (v:=7048) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709698560=996140006 :=
  positive_midpoint (a:=22709575680) (b:=22709698560) (c:=22709775878) (lo:=996134867) (mid:=996140006) (hi:=996143267) (u:=5139) (v:=3261) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : Nat.count Nat.Prime 22709821440=996145206 :=
  positive_midpoint (a:=22709775878) (b:=22709821440) (c:=22709944320) (lo:=996143267) (mid:=996145206) (hi:=996150315) (u:=1939) (v:=5109) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank440443FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22704413510:ℕ).primeCounting=995918000 := c265 h0 h1
theorem rank440441FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22704516609:ℕ).primeCounting=995922352 := c267 h0 h1
theorem rank440431FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22705032116:ℕ).primeCounting=995944160 := c273 h0 h1
theorem rank440399FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22706681895:ℕ).primeCounting=996013317 := c287 h0 h1
theorem rank440393FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22706991255:ℕ).primeCounting=996026331 := c290 h0 h1
theorem rank440389FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22707197500:ℕ).primeCounting=996035034 := c293 h0 h1
theorem rank440383FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22707506874:ℕ).primeCounting=996048063 := c297 h0 h1
theorem rank440371FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22708125648:ℕ).primeCounting=996074008 := c303 h0 h1
theorem rank440347FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22709363297:ℕ).primeCounting=996126099 := c314 h0 h1
theorem rank440339FromCounts (h0 : Nat.count Nat.Prime 22676889600=994764226) (h1 : Nat.count Nat.Prime 23180206080=1015860226) : (22709775877:ℕ).primeCounting=996143267 := c318 h0 h1
end ConfirmedCensus22676889600To23180206080
