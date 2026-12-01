module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14623825920To15127142400Boundaries
import ConfirmedCensus14623825920To15127142400Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem c224 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643410978=654954340 :=
  positive_midpoint (a:=14640409581) (b:=14643410978) (c:=14646628127) (lo:=654826076) (mid:=654954340) (hi:=655092004) (u:=128264) (v:=137664) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641995880=654894112 :=
  positive_midpoint (a:=14640409581) (b:=14641995880) (c:=14643410978) (lo:=654826076) (mid:=654894112) (hi:=654954340) (u:=68036) (v:=60228) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641152000=654858070 :=
  positive_midpoint (a:=14640409581) (b:=14641152000) (c:=14641995880) (lo:=654826076) (mid:=654858070) (hi:=654894112) (u:=31994) (v:=36042) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640783360=654842170 :=
  positive_midpoint (a:=14640409581) (b:=14640783360) (c:=14641152000) (lo:=654826076) (mid:=654842170) (hi:=654858070) (u:=16094) (v:=15900) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640537600=654831660 :=
  positive_midpoint (a:=14640409581) (b:=14640537600) (c:=14640783360) (lo:=654826076) (mid:=654831660) (hi:=654842170) (u:=5584) (v:=10510) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640414720=654826298 :=
  positive_midpoint (a:=14640409581) (b:=14640414720) (c:=14640537600) (lo:=654826076) (mid:=654826298) (hi:=654831660) (u:=222) (v:=5362) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640660480=654836968 :=
  positive_midpoint (a:=14640537600) (b:=14640660480) (c:=14640783360) (lo:=654831660) (mid:=654836968) (hi:=654842170) (u:=5308) (v:=5202) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640906240=654847423 :=
  positive_midpoint (a:=14640783360) (b:=14640906240) (c:=14641152000) (lo:=654842170) (mid:=654847423) (hi:=654858070) (u:=5253) (v:=10647) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640838276=654844523 :=
  positive_midpoint (a:=14640783360) (b:=14640838276) (c:=14640906240) (lo:=654842170) (mid:=654844523) (hi:=654847423) (u:=2353) (v:=2900) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641029120=654852773 :=
  positive_midpoint (a:=14640906240) (b:=14641029120) (c:=14641152000) (lo:=654847423) (mid:=654852773) (hi:=654858070) (u:=5350) (v:=5297) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641520640=654873746 :=
  positive_midpoint (a:=14641152000) (b:=14641520640) (c:=14641995880) (lo:=654858070) (mid:=654873746) (hi:=654894112) (u:=15676) (v:=20366) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641274880=654863317 :=
  positive_midpoint (a:=14641152000) (b:=14641274880) (c:=14641520640) (lo:=654858070) (mid:=654863317) (hi:=654873746) (u:=5247) (v:=10429) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641224124=654861129 :=
  positive_midpoint (a:=14641152000) (b:=14641224124) (c:=14641274880) (lo:=654858070) (mid:=654861129) (hi:=654863317) (u:=3059) (v:=2188) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641397760=654868536 :=
  positive_midpoint (a:=14641274880) (b:=14641397760) (c:=14641520640) (lo:=654863317) (mid:=654868536) (hi:=654873746) (u:=5219) (v:=5210) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641766400=654884243 :=
  positive_midpoint (a:=14641520640) (b:=14641766400) (c:=14641995880) (lo:=654873746) (mid:=654884243) (hi:=654894112) (u:=10497) (v:=9869) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641643520=654878963 :=
  positive_midpoint (a:=14641520640) (b:=14641643520) (c:=14641766400) (lo:=654873746) (mid:=654878963) (hi:=654884243) (u:=5217) (v:=5280) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14641889280=654889569 :=
  positive_midpoint (a:=14641766400) (b:=14641889280) (c:=14641995880) (lo:=654884243) (mid:=654889569) (hi:=654894112) (u:=5326) (v:=4543) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642626560=654921003 :=
  positive_midpoint (a:=14641995880) (b:=14642626560) (c:=14643410978) (lo:=654894112) (mid:=654921003) (hi:=654954340) (u:=26891) (v:=33337) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642338909=654908792 :=
  positive_midpoint (a:=14641995880) (b:=14642338909) (c:=14642626560) (lo:=654894112) (mid:=654908792) (hi:=654921003) (u:=14680) (v:=12211) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642135040=654899989 :=
  positive_midpoint (a:=14641995880) (b:=14642135040) (c:=14642338909) (lo:=654894112) (mid:=654899989) (hi:=654908792) (u:=5877) (v:=8803) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642012160=654894811 :=
  positive_midpoint (a:=14641995880) (b:=14642012160) (c:=14642135040) (lo:=654894112) (mid:=654894811) (hi:=654899989) (u:=699) (v:=5178) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642257920=654905266 :=
  positive_midpoint (a:=14642135040) (b:=14642257920) (c:=14642338909) (lo:=654899989) (mid:=654905266) (hi:=654908792) (u:=5277) (v:=3526) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642503680=654915782 :=
  positive_midpoint (a:=14642338909) (b:=14642503680) (c:=14642626560) (lo:=654908792) (mid:=654915782) (hi:=654921003) (u:=6990) (v:=5221) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642380800=654910550 :=
  positive_midpoint (a:=14642338909) (b:=14642380800) (c:=14642503680) (lo:=654908792) (mid:=654910550) (hi:=654915782) (u:=1758) (v:=5232) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642510430=654916074 :=
  positive_midpoint (a:=14642503680) (b:=14642510430) (c:=14642626560) (lo:=654915782) (mid:=654916074) (hi:=654921003) (u:=292) (v:=4929) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642995200=654936607 :=
  positive_midpoint (a:=14642626560) (b:=14642995200) (c:=14643410978) (lo:=654921003) (mid:=654936607) (hi:=654954340) (u:=15604) (v:=17733) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642749440=654926258 :=
  positive_midpoint (a:=14642626560) (b:=14642749440) (c:=14642995200) (lo:=654921003) (mid:=654926258) (hi:=654936607) (u:=5255) (v:=10349) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642724836=654925178 :=
  positive_midpoint (a:=14642626560) (b:=14642724836) (c:=14642749440) (lo:=654921003) (mid:=654925178) (hi:=654926258) (u:=4175) (v:=1080) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14642872320=654931422 :=
  positive_midpoint (a:=14642749440) (b:=14642872320) (c:=14642995200) (lo:=654926258) (mid:=654931422) (hi:=654936607) (u:=5164) (v:=5185) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643240960=654947121 :=
  positive_midpoint (a:=14642995200) (b:=14643240960) (c:=14643410978) (lo:=654936607) (mid:=654947121) (hi:=654954340) (u:=10514) (v:=7219) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643118080=654941843 :=
  positive_midpoint (a:=14642995200) (b:=14643118080) (c:=14643240960) (lo:=654936607) (mid:=654941843) (hi:=654947121) (u:=5236) (v:=5278) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643363840=654952341 :=
  positive_midpoint (a:=14643240960) (b:=14643363840) (c:=14643410978) (lo:=654947121) (mid:=654952341) (hi:=654954340) (u:=5220) (v:=1999) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645207040=655031181 :=
  positive_midpoint (a:=14643410978) (b:=14645207040) (c:=14646628127) (lo:=654954340) (mid:=655031181) (hi:=655092004) (u:=76841) (v:=60823) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644346880=654994405 :=
  positive_midpoint (a:=14643410978) (b:=14644346880) (c:=14645207040) (lo:=654954340) (mid:=654994405) (hi:=655031181) (u:=40065) (v:=36776) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643855360=654973341 :=
  positive_midpoint (a:=14643410978) (b:=14643855360) (c:=14644346880) (lo:=654954340) (mid:=654973341) (hi:=654994405) (u:=19001) (v:=21064) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643609600=654962789 :=
  positive_midpoint (a:=14643410978) (b:=14643609600) (c:=14643855360) (lo:=654954340) (mid:=654962789) (hi:=654973341) (u:=8449) (v:=10552) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643486720=654957557 :=
  positive_midpoint (a:=14643410978) (b:=14643486720) (c:=14643609600) (lo:=654954340) (mid:=654957557) (hi:=654962789) (u:=3217) (v:=5232) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643732480=654968051 :=
  positive_midpoint (a:=14643609600) (b:=14643732480) (c:=14643855360) (lo:=654962789) (mid:=654968051) (hi:=654973341) (u:=5262) (v:=5290) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644101120=654983840 :=
  positive_midpoint (a:=14643855360) (b:=14644101120) (c:=14644346880) (lo:=654973341) (mid:=654983840) (hi:=654994405) (u:=10499) (v:=10565) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14643978240=654978601 :=
  positive_midpoint (a:=14643855360) (b:=14643978240) (c:=14644101120) (lo:=654973341) (mid:=654978601) (hi:=654983840) (u:=5260) (v:=5239) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644224000=654989084 :=
  positive_midpoint (a:=14644101120) (b:=14644224000) (c:=14644346880) (lo:=654983840) (mid:=654989084) (hi:=654994405) (u:=5244) (v:=5321) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644838400=655015424 :=
  positive_midpoint (a:=14644346880) (b:=14644838400) (c:=14645207040) (lo:=654994405) (mid:=655015424) (hi:=655031181) (u:=21019) (v:=15757) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644592640=655004914 :=
  positive_midpoint (a:=14644346880) (b:=14644592640) (c:=14644838400) (lo:=654994405) (mid:=655004914) (hi:=655015424) (u:=10509) (v:=10510) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644469760=654999670 :=
  positive_midpoint (a:=14644346880) (b:=14644469760) (c:=14644592640) (lo:=654994405) (mid:=654999670) (hi:=655004914) (u:=5265) (v:=5244) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644715520=655010183 :=
  positive_midpoint (a:=14644592640) (b:=14644715520) (c:=14644838400) (lo:=655004914) (mid:=655010183) (hi:=655015424) (u:=5269) (v:=5241) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645084160=655025964 :=
  positive_midpoint (a:=14644838400) (b:=14645084160) (c:=14645207040) (lo:=655015424) (mid:=655025964) (hi:=655031181) (u:=10540) (v:=5217) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14644961280=655020664 :=
  positive_midpoint (a:=14644838400) (b:=14644961280) (c:=14645084160) (lo:=655015424) (mid:=655020664) (hi:=655025964) (u:=5240) (v:=5300) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645169511=655029595 :=
  positive_midpoint (a:=14645084160) (b:=14645169511) (c:=14645207040) (lo:=655025964) (mid:=655029595) (hi:=655031181) (u:=3631) (v:=1586) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645944320=655062689 :=
  positive_midpoint (a:=14645207040) (b:=14645944320) (c:=14646628127) (lo:=655031181) (mid:=655062689) (hi:=655092004) (u:=31508) (v:=29315) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645575680=655046990 :=
  positive_midpoint (a:=14645207040) (b:=14645575680) (c:=14645944320) (lo:=655031181) (mid:=655046990) (hi:=655062689) (u:=15809) (v:=15699) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645341098=655036920 :=
  positive_midpoint (a:=14645207040) (b:=14645341098) (c:=14645575680) (lo:=655031181) (mid:=655036920) (hi:=655046990) (u:=5739) (v:=10070) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645329920=655036443 :=
  positive_midpoint (a:=14645207040) (b:=14645329920) (c:=14645341098) (lo:=655031181) (mid:=655036443) (hi:=655036920) (u:=5262) (v:=477) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645452800=655041724 :=
  positive_midpoint (a:=14645341098) (b:=14645452800) (c:=14645575680) (lo:=655036920) (mid:=655041724) (hi:=655046990) (u:=4804) (v:=5266) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645812982=655057041 :=
  positive_midpoint (a:=14645575680) (b:=14645812982) (c:=14645944320) (lo:=655046990) (mid:=655057041) (hi:=655062689) (u:=10051) (v:=5648) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645698560=655052189 :=
  positive_midpoint (a:=14645575680) (b:=14645698560) (c:=14645812982) (lo:=655046990) (mid:=655052189) (hi:=655057041) (u:=5199) (v:=4852) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14645821440=655057398 :=
  positive_midpoint (a:=14645812982) (b:=14645821440) (c:=14645944320) (lo:=655057041) (mid:=655057398) (hi:=655062689) (u:=357) (v:=5291) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646312960=655078474 :=
  positive_midpoint (a:=14645944320) (b:=14646312960) (c:=14646628127) (lo:=655062689) (mid:=655078474) (hi:=655092004) (u:=15785) (v:=13530) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646070387=655068083 :=
  positive_midpoint (a:=14645944320) (b:=14646070387) (c:=14646312960) (lo:=655062689) (mid:=655068083) (hi:=655078474) (u:=5394) (v:=10391) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646067200=655067953 :=
  positive_midpoint (a:=14645944320) (b:=14646067200) (c:=14646070387) (lo:=655062689) (mid:=655067953) (hi:=655068083) (u:=5264) (v:=130) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646190080=655073225 :=
  positive_midpoint (a:=14646070387) (b:=14646190080) (c:=14646312960) (lo:=655068083) (mid:=655073225) (hi:=655078474) (u:=5142) (v:=5249) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646435840=655083719 :=
  positive_midpoint (a:=14646312960) (b:=14646435840) (c:=14646628127) (lo:=655078474) (mid:=655083719) (hi:=655092004) (u:=5245) (v:=8285) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646370703=655080899 :=
  positive_midpoint (a:=14646312960) (b:=14646370703) (c:=14646435840) (lo:=655078474) (mid:=655080899) (hi:=655083719) (u:=2425) (v:=2820) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14646558720=655089006 :=
  positive_midpoint (a:=14646435840) (b:=14646558720) (c:=14646628127) (lo:=655083719) (mid:=655089006) (hi:=655092004) (u:=5287) (v:=2998) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank683041FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14640409580:ℕ).primeCounting=654826076 := c192 h0 h1
theorem rank683021FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14640838275:ℕ).primeCounting=654844523 := c197 h0 h1
theorem rank683003FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14641224123:ℕ).primeCounting=654861129 := c201 h0 h1
theorem rank682967FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14641995879:ℕ).primeCounting=654894112 := c208 h0 h1
theorem rank682951FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14642338908:ℕ).primeCounting=654908792 := c212 h0 h1
theorem rank682943FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14642510429:ℕ).primeCounting=654916074 := c215 h0 h1
theorem rank682933FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14642724835:ℕ).primeCounting=654925178 := c217 h0 h1
theorem rank682901FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14643410977:ℕ).primeCounting=654954340 := c224 h0 h1
theorem rank682819FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14645169510:ℕ).primeCounting=655029595 := c239 h0 h1
theorem rank682811FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14645341097:ℕ).primeCounting=655036920 := c242 h0 h1
theorem rank682789FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14645812981:ℕ).primeCounting=655057041 := c246 h0 h1
theorem rank682777FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14646070386:ℕ).primeCounting=655068083 := c250 h0 h1
theorem rank682763FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14646370702:ℕ).primeCounting=655080899 := c253 h0 h1
end ConfirmedCensus14623825920To15127142400
