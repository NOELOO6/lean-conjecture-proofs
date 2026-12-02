module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c224 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657612800=740763882 :=
  positive_midpoint (a:=16654786560) (b:=16657612800) (c:=16660193280) (lo:=740644003) (mid:=740763882) (hi:=740873271) (u:=119879) (v:=109389) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656261120=740706747 :=
  positive_midpoint (a:=16654786560) (b:=16656261120) (c:=16657612800) (lo:=740644003) (mid:=740706747) (hi:=740763882) (u:=62744) (v:=57135) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655479737=740673570 :=
  positive_midpoint (a:=16654786560) (b:=16655479737) (c:=16656261120) (lo:=740644003) (mid:=740673570) (hi:=740706747) (u:=29567) (v:=33177) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655155200=740659704 :=
  positive_midpoint (a:=16654786560) (b:=16655155200) (c:=16655479737) (lo:=740644003) (mid:=740659704) (hi:=740673570) (u:=15701) (v:=13866) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654980423=740652224 :=
  positive_midpoint (a:=16654786560) (b:=16654980423) (c:=16655155200) (lo:=740644003) (mid:=740652224) (hi:=740659704) (u:=8221) (v:=7480) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654909440=740649189 :=
  positive_midpoint (a:=16654786560) (b:=16654909440) (c:=16654980423) (lo:=740644003) (mid:=740649189) (hi:=740652224) (u:=5186) (v:=3035) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655032320=740654463 :=
  positive_midpoint (a:=16654980423) (b:=16655032320) (c:=16655155200) (lo:=740652224) (mid:=740654463) (hi:=740659704) (u:=2239) (v:=5241) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655368775=740668877 :=
  positive_midpoint (a:=16655155200) (b:=16655368775) (c:=16655479737) (lo:=740659704) (mid:=740668877) (hi:=740673570) (u:=9173) (v:=4693) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655278080=740664976 :=
  positive_midpoint (a:=16655155200) (b:=16655278080) (c:=16655368775) (lo:=740659704) (mid:=740664976) (hi:=740668877) (u:=5272) (v:=3901) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655400960=740670216 :=
  positive_midpoint (a:=16655368775) (b:=16655400960) (c:=16655479737) (lo:=740668877) (mid:=740670216) (hi:=740673570) (u:=1339) (v:=3354) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655769600=740685981 :=
  positive_midpoint (a:=16655479737) (b:=16655769600) (c:=16656261120) (lo:=740673570) (mid:=740685981) (hi:=740706747) (u:=12411) (v:=20766) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655535218=740675994 :=
  positive_midpoint (a:=16655479737) (b:=16655535218) (c:=16655769600) (lo:=740673570) (mid:=740675994) (hi:=740685981) (u:=2424) (v:=9987) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655523840=740675479 :=
  positive_midpoint (a:=16655479737) (b:=16655523840) (c:=16655535218) (lo:=740673570) (mid:=740675479) (hi:=740675994) (u:=1909) (v:=515) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655646720=740680687 :=
  positive_midpoint (a:=16655535218) (b:=16655646720) (c:=16655769600) (lo:=740675994) (mid:=740680687) (hi:=740685981) (u:=4693) (v:=5294) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656015360=740696306 :=
  positive_midpoint (a:=16655769600) (b:=16656015360) (c:=16656261120) (lo:=740685981) (mid:=740696306) (hi:=740706747) (u:=10325) (v:=10441) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16655892480=740691120 :=
  positive_midpoint (a:=16655769600) (b:=16655892480) (c:=16656015360) (lo:=740685981) (mid:=740691120) (hi:=740696306) (u:=5139) (v:=5186) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656138240=740701573 :=
  positive_midpoint (a:=16656015360) (b:=16656138240) (c:=16656261120) (lo:=740696306) (mid:=740701573) (hi:=740706747) (u:=5267) (v:=5174) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656752640=740727598 :=
  positive_midpoint (a:=16656261120) (b:=16656752640) (c:=16657612800) (lo:=740706747) (mid:=740727598) (hi:=740763882) (u:=20851) (v:=36284) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656506880=740717265 :=
  positive_midpoint (a:=16656261120) (b:=16656506880) (c:=16656752640) (lo:=740706747) (mid:=740717265) (hi:=740727598) (u:=10518) (v:=10333) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656384000=740712023 :=
  positive_midpoint (a:=16656261120) (b:=16656384000) (c:=16656506880) (lo:=740706747) (mid:=740712023) (hi:=740717265) (u:=5276) (v:=5242) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656367480=740711302 :=
  positive_midpoint (a:=16656261120) (b:=16656367480) (c:=16656384000) (lo:=740706747) (mid:=740711302) (hi:=740712023) (u:=4555) (v:=721) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656478455=740716058 :=
  positive_midpoint (a:=16656384000) (b:=16656478455) (c:=16656506880) (lo:=740712023) (mid:=740716058) (hi:=740717265) (u:=4035) (v:=1207) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656644919=740723111 :=
  positive_midpoint (a:=16656506880) (b:=16656644919) (c:=16656752640) (lo:=740717265) (mid:=740723111) (hi:=740727598) (u:=5846) (v:=4487) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656629760=740722491 :=
  positive_midpoint (a:=16656506880) (b:=16656629760) (c:=16656644919) (lo:=740717265) (mid:=740722491) (hi:=740723111) (u:=5226) (v:=620) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656700408=740725440 :=
  positive_midpoint (a:=16656644919) (b:=16656700408) (c:=16656752640) (lo:=740723111) (mid:=740725440) (hi:=740727598) (u:=2329) (v:=2158) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657244160=740748408 :=
  positive_midpoint (a:=16656752640) (b:=16657244160) (c:=16657612800) (lo:=740727598) (mid:=740748408) (hi:=740763882) (u:=20810) (v:=15474) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656998400=740738057 :=
  positive_midpoint (a:=16656752640) (b:=16656998400) (c:=16657244160) (lo:=740727598) (mid:=740738057) (hi:=740748408) (u:=10459) (v:=10351) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16656875520=740732858 :=
  positive_midpoint (a:=16656752640) (b:=16656875520) (c:=16656998400) (lo:=740727598) (mid:=740732858) (hi:=740738057) (u:=5260) (v:=5199) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657121280=740743262 :=
  positive_midpoint (a:=16656998400) (b:=16657121280) (c:=16657244160) (lo:=740738057) (mid:=740743262) (hi:=740748408) (u:=5205) (v:=5146) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657367040=740753666 :=
  positive_midpoint (a:=16657244160) (b:=16657367040) (c:=16657612800) (lo:=740748408) (mid:=740753666) (hi:=740763882) (u:=5258) (v:=10216) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657310811=740751278 :=
  positive_midpoint (a:=16657244160) (b:=16657310811) (c:=16657367040) (lo:=740748408) (mid:=740751278) (hi:=740753666) (u:=2870) (v:=2388) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657489920=740758766 :=
  positive_midpoint (a:=16657367040) (b:=16657489920) (c:=16657612800) (lo:=740753666) (mid:=740758766) (hi:=740763882) (u:=5100) (v:=5116) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658809262=740814668 :=
  positive_midpoint (a:=16657612800) (b:=16658809262) (c:=16660193280) (lo:=740763882) (mid:=740814668) (hi:=740873271) (u:=50786) (v:=58603) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658143251=740786458 :=
  positive_midpoint (a:=16657612800) (b:=16658143251) (c:=16658809262) (lo:=740763882) (mid:=740786458) (hi:=740814668) (u:=22576) (v:=28210) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657865761=740774629 :=
  positive_midpoint (a:=16657612800) (b:=16657865761) (c:=16658143251) (lo:=740763882) (mid:=740774629) (hi:=740786458) (u:=10747) (v:=11829) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657810265=740772262 :=
  positive_midpoint (a:=16657612800) (b:=16657810265) (c:=16657865761) (lo:=740763882) (mid:=740772262) (hi:=740774629) (u:=8380) (v:=2367) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657735680=740769104 :=
  positive_midpoint (a:=16657612800) (b:=16657735680) (c:=16657810265) (lo:=740763882) (mid:=740769104) (hi:=740772262) (u:=5222) (v:=3158) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657858560=740774326 :=
  positive_midpoint (a:=16657810265) (b:=16657858560) (c:=16657865761) (lo:=740772262) (mid:=740774326) (hi:=740774629) (u:=2064) (v:=303) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658032254=740781681 :=
  positive_midpoint (a:=16657865761) (b:=16658032254) (c:=16658143251) (lo:=740774629) (mid:=740781681) (hi:=740786458) (u:=7052) (v:=4777) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16657981440=740779570 :=
  positive_midpoint (a:=16657865761) (b:=16657981440) (c:=16658032254) (lo:=740774629) (mid:=740779570) (hi:=740781681) (u:=4941) (v:=2111) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658104320=740784783 :=
  positive_midpoint (a:=16658032254) (b:=16658104320) (c:=16658143251) (lo:=740781681) (mid:=740784783) (hi:=740786458) (u:=3102) (v:=1675) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658531751=740802936 :=
  positive_midpoint (a:=16658143251) (b:=16658531751) (c:=16658809262) (lo:=740786458) (mid:=740802936) (hi:=740814668) (u:=16478) (v:=11732) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658350080=740795207 :=
  positive_midpoint (a:=16658143251) (b:=16658350080) (c:=16658531751) (lo:=740786458) (mid:=740795207) (hi:=740802936) (u:=8749) (v:=7729) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658227200=740789998 :=
  positive_midpoint (a:=16658143251) (b:=16658227200) (c:=16658350080) (lo:=740786458) (mid:=740789998) (hi:=740795207) (u:=3540) (v:=5209) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658472960=740800434 :=
  positive_midpoint (a:=16658350080) (b:=16658472960) (c:=16658531751) (lo:=740795207) (mid:=740800434) (hi:=740802936) (u:=5227) (v:=2502) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658642754=740807652 :=
  positive_midpoint (a:=16658531751) (b:=16658642754) (c:=16658809262) (lo:=740802936) (mid:=740807652) (hi:=740814668) (u:=4716) (v:=7016) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658595840=740805639 :=
  positive_midpoint (a:=16658531751) (b:=16658595840) (c:=16658642754) (lo:=740802936) (mid:=740805639) (hi:=740807652) (u:=2703) (v:=2013) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658718720=740810897 :=
  positive_midpoint (a:=16658642754) (b:=16658718720) (c:=16658809262) (lo:=740807652) (mid:=740810897) (hi:=740814668) (u:=3245) (v:=3771) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659578880=740847302 :=
  positive_midpoint (a:=16658809262) (b:=16659578880) (c:=16660193280) (lo:=740814668) (mid:=740847302) (hi:=740873271) (u:=32634) (v:=25969) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659197793=740831076 :=
  positive_midpoint (a:=16658809262) (b:=16659197793) (c:=16659578880) (lo:=740814668) (mid:=740831076) (hi:=740847302) (u:=16408) (v:=16226) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658964480=740821190 :=
  positive_midpoint (a:=16658809262) (b:=16658964480) (c:=16659197793) (lo:=740814668) (mid:=740821190) (hi:=740831076) (u:=6522) (v:=9886) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16658841600=740816023 :=
  positive_midpoint (a:=16658809262) (b:=16658841600) (c:=16658964480) (lo:=740814668) (mid:=740816023) (hi:=740821190) (u:=1355) (v:=5167) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659087360=740826426 :=
  positive_midpoint (a:=16658964480) (b:=16659087360) (c:=16659197793) (lo:=740821190) (mid:=740826426) (hi:=740831076) (u:=5236) (v:=4650) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659333120=740836864 :=
  positive_midpoint (a:=16659197793) (b:=16659333120) (c:=16659578880) (lo:=740831076) (mid:=740836864) (hi:=740847302) (u:=5788) (v:=10438) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659210240=740831591 :=
  positive_midpoint (a:=16659197793) (b:=16659210240) (c:=16659333120) (lo:=740831076) (mid:=740831591) (hi:=740836864) (u:=515) (v:=5273) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659456000=740842077 :=
  positive_midpoint (a:=16659333120) (b:=16659456000) (c:=16659578880) (lo:=740836864) (mid:=740842077) (hi:=740847302) (u:=5213) (v:=5225) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659947520=740862874 :=
  positive_midpoint (a:=16659578880) (b:=16659947520) (c:=16660193280) (lo:=740847302) (mid:=740862874) (hi:=740873271) (u:=15572) (v:=10397) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659808379=740856980 :=
  positive_midpoint (a:=16659578880) (b:=16659808379) (c:=16659947520) (lo:=740847302) (mid:=740856980) (hi:=740862874) (u:=9678) (v:=5894) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659701760=740852493 :=
  positive_midpoint (a:=16659578880) (b:=16659701760) (c:=16659808379) (lo:=740847302) (mid:=740852493) (hi:=740856980) (u:=5191) (v:=4487) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659824640=740857650 :=
  positive_midpoint (a:=16659808379) (b:=16659824640) (c:=16659947520) (lo:=740856980) (mid:=740857650) (hi:=740862874) (u:=670) (v:=5224) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660030422=740866441 :=
  positive_midpoint (a:=16659947520) (b:=16660030422) (c:=16660193280) (lo:=740862874) (mid:=740866441) (hi:=740873271) (u:=3567) (v:=6830) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16659974911=740864044 :=
  positive_midpoint (a:=16659947520) (b:=16659974911) (c:=16660030422) (lo:=740862874) (mid:=740864044) (hi:=740866441) (u:=1170) (v:=2397) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16660070400=740868135 :=
  positive_midpoint (a:=16660030422) (b:=16660070400) (c:=16660193280) (lo:=740866441) (mid:=740868135) (hi:=740873271) (u:=1694) (v:=5136) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank600421FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16654980422:ℕ).primeCounting=740652224 := c194 h0 h1
theorem rank600407FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16655368774:ℕ).primeCounting=740668877 := c198 h0 h1
theorem rank600403FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16655479736:ℕ).primeCounting=740673570 := c200 h0 h1
theorem rank600401FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16655535217:ℕ).primeCounting=740675994 := c202 h0 h1
theorem rank600371FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16656367479:ℕ).primeCounting=740711302 := c209 h0 h1
theorem rank600367FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16656478454:ℕ).primeCounting=740716058 := c211 h0 h1
theorem rank600361FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16656644918:ℕ).primeCounting=740723111 := c214 h0 h1
theorem rank600359FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16656700407:ℕ).primeCounting=740725440 := c215 h0 h1
theorem rank600337FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16657310810:ℕ).primeCounting=740751278 := c221 h0 h1
theorem rank600319FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16657810264:ℕ).primeCounting=740772262 := c226 h0 h1
theorem rank600317FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16657865760:ℕ).primeCounting=740774629 := c228 h0 h1
theorem rank600311FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16658032253:ℕ).primeCounting=740781681 := c230 h0 h1
theorem rank600307FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16658143250:ℕ).primeCounting=740786458 := c232 h0 h1
theorem rank600293FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16658531750:ℕ).primeCounting=740802936 := c236 h0 h1
theorem rank600289FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16658642753:ℕ).primeCounting=740807652 := c238 h0 h1
theorem rank600283FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16658809261:ℕ).primeCounting=740814668 := c240 h0 h1
theorem rank600269FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16659197792:ℕ).primeCounting=740831076 := c244 h0 h1
theorem rank600247FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16659808378:ℕ).primeCounting=740856980 := c250 h0 h1
theorem rank600241FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16659974910:ℕ).primeCounting=740864044 := c253 h0 h1
theorem rank600239FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16660030421:ℕ).primeCounting=740866441 := c254 h0 h1
end ConfirmedCensus16637091840To17140408320
