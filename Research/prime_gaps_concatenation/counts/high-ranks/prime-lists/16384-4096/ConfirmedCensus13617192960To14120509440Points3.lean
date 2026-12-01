module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13617192960To14120509440Boundaries
import ConfirmedCensus13617192960To14120509440Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13617192960To14120509440
theorem c224 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635870720=611846660 :=
  positive_midpoint (a:=13633290240) (b:=13635870720) (c:=13638205440) (lo:=611735899) (mid:=611846660) (hi:=611946562) (u:=110761) (v:=99902) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634641920=611793870 :=
  positive_midpoint (a:=13633290240) (b:=13634641920) (c:=13635870720) (lo:=611735899) (mid:=611793870) (hi:=611846660) (u:=57971) (v:=52790) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634027260=611767468 :=
  positive_midpoint (a:=13633290240) (b:=13634027260) (c:=13634641920) (lo:=611735899) (mid:=611767468) (hi:=611793870) (u:=31569) (v:=26402) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633658880=611751625 :=
  positive_midpoint (a:=13633290240) (b:=13633658880) (c:=13634027260) (lo:=611735899) (mid:=611751625) (hi:=611767468) (u:=15726) (v:=15843) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633469623=611743545 :=
  positive_midpoint (a:=13633290240) (b:=13633469623) (c:=13633658880) (lo:=611735899) (mid:=611743545) (hi:=611751625) (u:=7646) (v:=8080) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633413120=611741140 :=
  positive_midpoint (a:=13633290240) (b:=13633413120) (c:=13633469623) (lo:=611735899) (mid:=611741140) (hi:=611743545) (u:=5241) (v:=2405) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633536000=611746402 :=
  positive_midpoint (a:=13633469623) (b:=13633536000) (c:=13633658880) (lo:=611743545) (mid:=611746402) (hi:=611751625) (u:=2857) (v:=5223) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633781760=611756950 :=
  positive_midpoint (a:=13633658880) (b:=13633781760) (c:=13634027260) (lo:=611751625) (mid:=611756950) (hi:=611767468) (u:=5325) (v:=10518) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633692673=611753086 :=
  positive_midpoint (a:=13633658880) (b:=13633692673) (c:=13633781760) (lo:=611751625) (mid:=611753086) (hi:=611756950) (u:=1461) (v:=3864) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13633904640=611762190 :=
  positive_midpoint (a:=13633781760) (b:=13633904640) (c:=13634027260) (lo:=611756950) (mid:=611762190) (hi:=611767468) (u:=5240) (v:=5278) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634396160=611783265 :=
  positive_midpoint (a:=13634027260) (b:=13634396160) (c:=13634641920) (lo:=611767468) (mid:=611783265) (hi:=611793870) (u:=15797) (v:=10605) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634150400=611772766 :=
  positive_midpoint (a:=13634027260) (b:=13634150400) (c:=13634396160) (lo:=611767468) (mid:=611772766) (hi:=611783265) (u:=5298) (v:=10499) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634027520=611767479 :=
  positive_midpoint (a:=13634027260) (b:=13634027520) (c:=13634150400) (lo:=611767468) (mid:=611767479) (hi:=611772766) (u:=11) (v:=5287) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634273280=611778029 :=
  positive_midpoint (a:=13634150400) (b:=13634273280) (c:=13634396160) (lo:=611772766) (mid:=611778029) (hi:=611783265) (u:=5263) (v:=5236) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634519040=611788573 :=
  positive_midpoint (a:=13634396160) (b:=13634519040) (c:=13634641920) (lo:=611783265) (mid:=611788573) (hi:=611793870) (u:=5308) (v:=5297) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634510583=611788188 :=
  positive_midpoint (a:=13634396160) (b:=13634510583) (c:=13634519040) (lo:=611783265) (mid:=611788188) (hi:=611788573) (u:=4923) (v:=385) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634622124=611793030 :=
  positive_midpoint (a:=13634519040) (b:=13634622124) (c:=13634641920) (lo:=611788573) (mid:=611793030) (hi:=611793870) (u:=4457) (v:=840) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635256320=611820221 :=
  positive_midpoint (a:=13634641920) (b:=13635256320) (c:=13635870720) (lo:=611793870) (mid:=611820221) (hi:=611846660) (u:=26351) (v:=26439) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635010560=611809780 :=
  positive_midpoint (a:=13634641920) (b:=13635010560) (c:=13635256320) (lo:=611793870) (mid:=611809780) (hi:=611820221) (u:=15910) (v:=10441) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634887680=611804435 :=
  positive_midpoint (a:=13634641920) (b:=13634887680) (c:=13635010560) (lo:=611793870) (mid:=611804435) (hi:=611809780) (u:=10565) (v:=5345) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634764800=611799091 :=
  positive_midpoint (a:=13634641920) (b:=13634764800) (c:=13634887680) (lo:=611793870) (mid:=611799091) (hi:=611804435) (u:=5221) (v:=5344) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13634956757=611807436 :=
  positive_midpoint (a:=13634887680) (b:=13634956757) (c:=13635010560) (lo:=611804435) (mid:=611807436) (hi:=611809780) (u:=3001) (v:=2344) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635142672=611815376 :=
  positive_midpoint (a:=13635010560) (b:=13635142672) (c:=13635256320) (lo:=611809780) (mid:=611815376) (hi:=611820221) (u:=5596) (v:=4845) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635133440=611815000 :=
  positive_midpoint (a:=13635010560) (b:=13635133440) (c:=13635142672) (lo:=611809780) (mid:=611815000) (hi:=611815376) (u:=5220) (v:=376) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635254223=611820147 :=
  positive_midpoint (a:=13635142672) (b:=13635254223) (c:=13635256320) (lo:=611815376) (mid:=611820147) (hi:=611820221) (u:=4771) (v:=74) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635502080=611830744 :=
  positive_midpoint (a:=13635256320) (b:=13635502080) (c:=13635870720) (lo:=611820221) (mid:=611830744) (hi:=611846660) (u:=10523) (v:=15916) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635365776=611824936 :=
  positive_midpoint (a:=13635256320) (b:=13635365776) (c:=13635502080) (lo:=611820221) (mid:=611824936) (hi:=611830744) (u:=4715) (v:=5808) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635291407=611821767 :=
  positive_midpoint (a:=13635256320) (b:=13635291407) (c:=13635365776) (lo:=611820221) (mid:=611821767) (hi:=611824936) (u:=1546) (v:=3169) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635379200=611825499 :=
  positive_midpoint (a:=13635365776) (b:=13635379200) (c:=13635502080) (lo:=611824936) (mid:=611825499) (hi:=611830744) (u:=563) (v:=5245) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635626073=611836107 :=
  positive_midpoint (a:=13635502080) (b:=13635626073) (c:=13635870720) (lo:=611830744) (mid:=611836107) (hi:=611846660) (u:=5363) (v:=10553) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635624960=611836048 :=
  positive_midpoint (a:=13635502080) (b:=13635624960) (c:=13635626073) (lo:=611830744) (mid:=611836048) (hi:=611836107) (u:=5304) (v:=59) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635747840=611841293 :=
  positive_midpoint (a:=13635626073) (b:=13635747840) (c:=13635870720) (lo:=611836107) (mid:=611841293) (hi:=611846660) (u:=5186) (v:=5367) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636976640=611893926 :=
  positive_midpoint (a:=13635870720) (b:=13636976640) (c:=13638205440) (lo:=611846660) (mid:=611893926) (hi:=611946562) (u:=47266) (v:=52636) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636407025=611869590 :=
  positive_midpoint (a:=13635870720) (b:=13636407025) (c:=13636976640) (lo:=611846660) (mid:=611869590) (hi:=611893926) (u:=22930) (v:=24336) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636239360=611862433 :=
  positive_midpoint (a:=13635870720) (b:=13636239360) (c:=13636407025) (lo:=611846660) (mid:=611862433) (hi:=611869590) (u:=15773) (v:=7157) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636035132=611853764 :=
  positive_midpoint (a:=13635870720) (b:=13636035132) (c:=13636239360) (lo:=611846660) (mid:=611853764) (hi:=611862433) (u:=7104) (v:=8669) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13635993600=611851959 :=
  positive_midpoint (a:=13635870720) (b:=13635993600) (c:=13636035132) (lo:=611846660) (mid:=611851959) (hi:=611853764) (u:=5299) (v:=1805) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636116480=611857161 :=
  positive_midpoint (a:=13636035132) (b:=13636116480) (c:=13636239360) (lo:=611853764) (mid:=611857161) (hi:=611862433) (u:=3397) (v:=5272) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636362240=611867666 :=
  positive_midpoint (a:=13636239360) (b:=13636362240) (c:=13636407025) (lo:=611862433) (mid:=611867666) (hi:=611869590) (u:=5233) (v:=1924) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636258266=611863254 :=
  positive_midpoint (a:=13636239360) (b:=13636258266) (c:=13636362240) (lo:=611862433) (mid:=611863254) (hi:=611867666) (u:=821) (v:=4412) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636369835=611867991 :=
  positive_midpoint (a:=13636362240) (b:=13636369835) (c:=13636407025) (lo:=611867666) (mid:=611867991) (hi:=611869590) (u:=325) (v:=1599) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636730880=611883348 :=
  positive_midpoint (a:=13636407025) (b:=13636730880) (c:=13636976640) (lo:=611869590) (mid:=611883348) (hi:=611893926) (u:=13758) (v:=10578) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636592980=611877497 :=
  positive_midpoint (a:=13636407025) (b:=13636592980) (c:=13636730880) (lo:=611869590) (mid:=611877497) (hi:=611883348) (u:=7907) (v:=5851) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636485120=611872913 :=
  positive_midpoint (a:=13636407025) (b:=13636485120) (c:=13636592980) (lo:=611869590) (mid:=611872913) (hi:=611877497) (u:=3323) (v:=4584) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636608000=611878141 :=
  positive_midpoint (a:=13636592980) (b:=13636608000) (c:=13636730880) (lo:=611877497) (mid:=611878141) (hi:=611883348) (u:=644) (v:=5207) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636853760=611888663 :=
  positive_midpoint (a:=13636730880) (b:=13636853760) (c:=13636976640) (lo:=611883348) (mid:=611888663) (hi:=611893926) (u:=5315) (v:=5263) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636853324=611888646 :=
  positive_midpoint (a:=13636730880) (b:=13636853324) (c:=13636853760) (lo:=611883348) (mid:=611888646) (hi:=611888663) (u:=5298) (v:=17) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13636964903=611893410 :=
  positive_midpoint (a:=13636853760) (b:=13636964903) (c:=13636976640) (lo:=611888663) (mid:=611893410) (hi:=611893926) (u:=4747) (v:=516) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637485630=611915784 :=
  positive_midpoint (a:=13636976640) (b:=13637485630) (c:=13638205440) (lo:=611893926) (mid:=611915784) (hi:=611946562) (u:=21858) (v:=30778) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637299652=611907842 :=
  positive_midpoint (a:=13636976640) (b:=13637299652) (c:=13637485630) (lo:=611893926) (mid:=611907842) (hi:=611915784) (u:=13916) (v:=7942) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637188067=611903039 :=
  positive_midpoint (a:=13636976640) (b:=13637188067) (c:=13637299652) (lo:=611893926) (mid:=611903039) (hi:=611907842) (u:=9113) (v:=4803) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637099520=611899268 :=
  positive_midpoint (a:=13636976640) (b:=13637099520) (c:=13637188067) (lo:=611893926) (mid:=611899268) (hi:=611903039) (u:=5342) (v:=3771) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637222400=611904526 :=
  positive_midpoint (a:=13637188067) (b:=13637222400) (c:=13637299652) (lo:=611903039) (mid:=611904526) (hi:=611907842) (u:=1487) (v:=3316) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637411238=611912631 :=
  positive_midpoint (a:=13637299652) (b:=13637411238) (c:=13637485630) (lo:=611907842) (mid:=611912631) (hi:=611915784) (u:=4789) (v:=3153) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637345280=611909864 :=
  positive_midpoint (a:=13637299652) (b:=13637345280) (c:=13637411238) (lo:=611907842) (mid:=611909864) (hi:=611912631) (u:=2022) (v:=2767) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637468160=611915040 :=
  positive_midpoint (a:=13637411238) (b:=13637468160) (c:=13637485630) (lo:=611912631) (mid:=611915040) (hi:=611915784) (u:=2409) (v:=744) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637959680=611936107 :=
  positive_midpoint (a:=13637485630) (b:=13637959680) (c:=13638205440) (lo:=611915784) (mid:=611936107) (hi:=611946562) (u:=20323) (v:=10455) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637713920=611925478 :=
  positive_midpoint (a:=13637485630) (b:=13637713920) (c:=13637959680) (lo:=611915784) (mid:=611925478) (hi:=611936107) (u:=9694) (v:=10629) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637591040=611920257 :=
  positive_midpoint (a:=13637485630) (b:=13637591040) (c:=13637713920) (lo:=611915784) (mid:=611920257) (hi:=611925478) (u:=4473) (v:=5221) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13637836800=611930767 :=
  positive_midpoint (a:=13637713920) (b:=13637836800) (c:=13637959680) (lo:=611925478) (mid:=611930767) (hi:=611936107) (u:=5289) (v:=5340) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638082560=611941354 :=
  positive_midpoint (a:=13637959680) (b:=13638082560) (c:=13638205440) (lo:=611936107) (mid:=611941354) (hi:=611946562) (u:=5247) (v:=5208) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638080795=611941269 :=
  positive_midpoint (a:=13637959680) (b:=13638080795) (c:=13638082560) (lo:=611936107) (mid:=611941269) (hi:=611941354) (u:=5162) (v:=85) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : Nat.count Nat.Prime 13638155195=611944434 :=
  positive_midpoint (a:=13638082560) (b:=13638155195) (c:=13638205440) (lo:=611941354) (mid:=611944434) (hi:=611946562) (u:=3080) (v:=2128) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank733489FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13633469622:ℕ).primeCounting=611743545 := c194 h0 h1
theorem rank733477FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13633692672:ℕ).primeCounting=611753086 := c197 h0 h1
theorem rank733459FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13634027259:ℕ).primeCounting=611767468 := c200 h0 h1
theorem rank733433FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13634510582:ℕ).primeCounting=611788188 := c205 h0 h1
theorem rank733427FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13634622123:ℕ).primeCounting=611793030 := c207 h0 h1
theorem rank733409FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13634956756:ℕ).primeCounting=611807436 := c211 h0 h1
theorem rank733399FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13635142671:ℕ).primeCounting=611815376 := c214 h0 h1
theorem rank733393FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13635254222:ℕ).primeCounting=611820147 := c215 h0 h1
theorem rank733391FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13635291406:ℕ).primeCounting=611821767 := c217 h0 h1
theorem rank733387FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13635365775:ℕ).primeCounting=611824936 := c218 h0 h1
theorem rank733373FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13635626072:ℕ).primeCounting=611836107 := c222 h0 h1
theorem rank733351FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636035131:ℕ).primeCounting=611853764 := c226 h0 h1
theorem rank733339FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636258265:ℕ).primeCounting=611863254 := c229 h0 h1
theorem rank733333FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636369834:ℕ).primeCounting=611867991 := c231 h0 h1
theorem rank733331FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636407024:ℕ).primeCounting=611869590 := c232 h0 h1
theorem rank733321FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636592979:ℕ).primeCounting=611877497 := c234 h0 h1
theorem rank733307FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636853323:ℕ).primeCounting=611888646 := c237 h0 h1
theorem rank733301FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13636964902:ℕ).primeCounting=611893410 := c239 h0 h1
theorem rank733289FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13637188066:ℕ).primeCounting=611903039 := c242 h0 h1
theorem rank733283FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13637299651:ℕ).primeCounting=611907842 := c244 h0 h1
theorem rank733277FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13637411237:ℕ).primeCounting=611912631 := c246 h0 h1
theorem rank733273FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13637485629:ℕ).primeCounting=611915784 := c248 h0 h1
theorem rank733241FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13638080794:ℕ).primeCounting=611941269 := c253 h0 h1
theorem rank733237FromCounts (h0 : Nat.count Nat.Prime 13617192960=611045559) (h1 : Nat.count Nat.Prime 14120509440=632595889) : (13638155194:ℕ).primeCounting=611944434 := c255 h0 h1
end ConfirmedCensus13617192960To14120509440
