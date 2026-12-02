module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c224 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727874560=1164053603 :=
  positive_midpoint (a:=26724462772) (b:=26727874560) (c:=26731315200) (lo:=1163911884) (mid:=1164053603) (hi:=1164196851) (u:=141719) (v:=143248) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726154240=1163982298 :=
  positive_midpoint (a:=26724462772) (b:=26726154240) (c:=26727874560) (lo:=1163911884) (mid:=1163982298) (hi:=1164053603) (u:=70414) (v:=71305) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725319836=1163947718 :=
  positive_midpoint (a:=26724462772) (b:=26725319836) (c:=26726154240) (lo:=1163911884) (mid:=1163947718) (hi:=1163982298) (u:=35834) (v:=34580) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724925440=1163931190 :=
  positive_midpoint (a:=26724462772) (b:=26724925440) (c:=26725319836) (lo:=1163911884) (mid:=1163931190) (hi:=1163947718) (u:=19306) (v:=16528) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724679680=1163920942 :=
  positive_midpoint (a:=26724462772) (b:=26724679680) (c:=26724925440) (lo:=1163911884) (mid:=1163920942) (hi:=1163931190) (u:=9058) (v:=10248) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724556800=1163915841 :=
  positive_midpoint (a:=26724462772) (b:=26724556800) (c:=26724679680) (lo:=1163911884) (mid:=1163915841) (hi:=1163920942) (u:=3957) (v:=5101) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724802560=1163926060 :=
  positive_midpoint (a:=26724679680) (b:=26724802560) (c:=26724925440) (lo:=1163920942) (mid:=1163926060) (hi:=1163931190) (u:=5118) (v:=5130) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725171200=1163941526 :=
  positive_midpoint (a:=26724925440) (b:=26725171200) (c:=26725319836) (lo:=1163931190) (mid:=1163941526) (hi:=1163947718) (u:=10336) (v:=6192) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725048320=1163936403 :=
  positive_midpoint (a:=26724925440) (b:=26725048320) (c:=26725171200) (lo:=1163931190) (mid:=1163936403) (hi:=1163941526) (u:=5213) (v:=5123) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725294080=1163946652 :=
  positive_midpoint (a:=26725171200) (b:=26725294080) (c:=26725319836) (lo:=1163941526) (mid:=1163946652) (hi:=1163947718) (u:=5126) (v:=1066) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725662720=1163961949 :=
  positive_midpoint (a:=26725319836) (b:=26725662720) (c:=26726154240) (lo:=1163947718) (mid:=1163961949) (hi:=1163982298) (u:=14231) (v:=20349) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725539840=1163956890 :=
  positive_midpoint (a:=26725319836) (b:=26725539840) (c:=26725662720) (lo:=1163947718) (mid:=1163956890) (hi:=1163961949) (u:=9172) (v:=5059) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725416960=1163951758 :=
  positive_midpoint (a:=26725319836) (b:=26725416960) (c:=26725539840) (lo:=1163947718) (mid:=1163951758) (hi:=1163956890) (u:=4040) (v:=5132) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725605536=1163959592 :=
  positive_midpoint (a:=26725539840) (b:=26725605536) (c:=26725662720) (lo:=1163956890) (mid:=1163959592) (hi:=1163961949) (u:=2702) (v:=2357) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725908480=1163972218 :=
  positive_midpoint (a:=26725662720) (b:=26725908480) (c:=26726154240) (lo:=1163961949) (mid:=1163972218) (hi:=1163982298) (u:=10269) (v:=10080) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26725785600=1163967128 :=
  positive_midpoint (a:=26725662720) (b:=26725785600) (c:=26725908480) (lo:=1163961949) (mid:=1163967128) (hi:=1163972218) (u:=5179) (v:=5090) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726031360=1163977293 :=
  positive_midpoint (a:=26725908480) (b:=26726031360) (c:=26726154240) (lo:=1163972218) (mid:=1163977293) (hi:=1163982298) (u:=5075) (v:=5005) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727014400=1164018006 :=
  positive_midpoint (a:=26726154240) (b:=26727014400) (c:=26727874560) (lo:=1163982298) (mid:=1164018006) (hi:=1164053603) (u:=35708) (v:=35597) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726605535=1164001066 :=
  positive_midpoint (a:=26726154240) (b:=26726605535) (c:=26727014400) (lo:=1163982298) (mid:=1164001066) (hi:=1164018006) (u:=18768) (v:=16940) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726400000=1163992533 :=
  positive_midpoint (a:=26726154240) (b:=26726400000) (c:=26726605535) (lo:=1163982298) (mid:=1163992533) (hi:=1164001066) (u:=10235) (v:=8533) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726277120=1163987412 :=
  positive_midpoint (a:=26726154240) (b:=26726277120) (c:=26726400000) (lo:=1163982298) (mid:=1163987412) (hi:=1163992533) (u:=5114) (v:=5121) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726522880=1163997628 :=
  positive_midpoint (a:=26726400000) (b:=26726522880) (c:=26726605535) (lo:=1163992533) (mid:=1163997628) (hi:=1164001066) (u:=5095) (v:=3438) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726768640=1164007806 :=
  positive_midpoint (a:=26726605535) (b:=26726768640) (c:=26727014400) (lo:=1164001066) (mid:=1164007806) (hi:=1164018006) (u:=6740) (v:=10200) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726645760=1164002673 :=
  positive_midpoint (a:=26726605535) (b:=26726645760) (c:=26726768640) (lo:=1164001066) (mid:=1164002673) (hi:=1164007806) (u:=1607) (v:=5133) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26726891520=1164012926 :=
  positive_midpoint (a:=26726768640) (b:=26726891520) (c:=26727014400) (lo:=1164007806) (mid:=1164012926) (hi:=1164018006) (u:=5120) (v:=5080) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727383040=1164033247 :=
  positive_midpoint (a:=26727014400) (b:=26727383040) (c:=26727874560) (lo:=1164018006) (mid:=1164033247) (hi:=1164053603) (u:=15241) (v:=20356) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727260160=1164028130 :=
  positive_midpoint (a:=26727014400) (b:=26727260160) (c:=26727383040) (lo:=1164018006) (mid:=1164028130) (hi:=1164033247) (u:=10124) (v:=5117) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727137280=1164023076 :=
  positive_midpoint (a:=26727014400) (b:=26727137280) (c:=26727260160) (lo:=1164018006) (mid:=1164023076) (hi:=1164028130) (u:=5070) (v:=5054) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727319865=1164030644 :=
  positive_midpoint (a:=26727260160) (b:=26727319865) (c:=26727383040) (lo:=1164028130) (mid:=1164030644) (hi:=1164033247) (u:=2514) (v:=2603) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727628800=1164043297 :=
  positive_midpoint (a:=26727383040) (b:=26727628800) (c:=26727874560) (lo:=1164033247) (mid:=1164043297) (hi:=1164053603) (u:=10050) (v:=10306) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727505920=1164038215 :=
  positive_midpoint (a:=26727383040) (b:=26727505920) (c:=26727628800) (lo:=1164033247) (mid:=1164038215) (hi:=1164043297) (u:=4968) (v:=5082) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727751680=1164048546 :=
  positive_midpoint (a:=26727628800) (b:=26727751680) (c:=26727874560) (lo:=1164043297) (mid:=1164048546) (hi:=1164053603) (u:=5249) (v:=5057) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729594880=1164125344 :=
  positive_midpoint (a:=26727874560) (b:=26729594880) (c:=26731315200) (lo:=1164053603) (mid:=1164125344) (hi:=1164196851) (u:=71741) (v:=71507) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728734720=1164089538 :=
  positive_midpoint (a:=26727874560) (b:=26728734720) (c:=26729594880) (lo:=1164053603) (mid:=1164089538) (hi:=1164125344) (u:=35935) (v:=35806) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728243200=1164068994 :=
  positive_midpoint (a:=26727874560) (b:=26728243200) (c:=26728734720) (lo:=1164053603) (mid:=1164068994) (hi:=1164089538) (u:=15391) (v:=20544) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728120320=1164063906 :=
  positive_midpoint (a:=26727874560) (b:=26728120320) (c:=26728243200) (lo:=1164053603) (mid:=1164063906) (hi:=1164068994) (u:=10303) (v:=5088) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26727997440=1164058717 :=
  positive_midpoint (a:=26727874560) (b:=26727997440) (c:=26728120320) (lo:=1164053603) (mid:=1164058717) (hi:=1164063906) (u:=5114) (v:=5189) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728177112=1164066254 :=
  positive_midpoint (a:=26728120320) (b:=26728177112) (c:=26728243200) (lo:=1164063906) (mid:=1164066254) (hi:=1164068994) (u:=2348) (v:=2740) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728488960=1164079304 :=
  positive_midpoint (a:=26728243200) (b:=26728488960) (c:=26728734720) (lo:=1164068994) (mid:=1164079304) (hi:=1164089538) (u:=10310) (v:=10234) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728366080=1164074177 :=
  positive_midpoint (a:=26728243200) (b:=26728366080) (c:=26728488960) (lo:=1164068994) (mid:=1164074177) (hi:=1164079304) (u:=5183) (v:=5127) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728611840=1164084390 :=
  positive_midpoint (a:=26728488960) (b:=26728611840) (c:=26728734720) (lo:=1164079304) (mid:=1164084390) (hi:=1164089538) (u:=5086) (v:=5148) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729177303=1164107926 :=
  positive_midpoint (a:=26728734720) (b:=26729177303) (c:=26729594880) (lo:=1164089538) (mid:=1164107926) (hi:=1164125344) (u:=18388) (v:=17418) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728980480=1164099714 :=
  positive_midpoint (a:=26728734720) (b:=26728980480) (c:=26729177303) (lo:=1164089538) (mid:=1164099714) (hi:=1164107926) (u:=10176) (v:=8212) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26728857600=1164094662 :=
  positive_midpoint (a:=26728734720) (b:=26728857600) (c:=26728980480) (lo:=1164089538) (mid:=1164094662) (hi:=1164099714) (u:=5124) (v:=5052) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729103360=1164104852 :=
  positive_midpoint (a:=26728980480) (b:=26729103360) (c:=26729177303) (lo:=1164099714) (mid:=1164104852) (hi:=1164107926) (u:=5138) (v:=3074) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729349120=1164115106 :=
  positive_midpoint (a:=26729177303) (b:=26729349120) (c:=26729594880) (lo:=1164107926) (mid:=1164115106) (hi:=1164125344) (u:=7180) (v:=10238) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729226240=1164110010 :=
  positive_midpoint (a:=26729177303) (b:=26729226240) (c:=26729349120) (lo:=1164107926) (mid:=1164110010) (hi:=1164115106) (u:=2084) (v:=5096) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729472000=1164120199 :=
  positive_midpoint (a:=26729349120) (b:=26729472000) (c:=26729594880) (lo:=1164115106) (mid:=1164120199) (hi:=1164125344) (u:=5093) (v:=5145) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730332160=1164155998 :=
  positive_midpoint (a:=26729594880) (b:=26730332160) (c:=26731315200) (lo:=1164125344) (mid:=1164155998) (hi:=1164196851) (u:=30654) (v:=40853) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729963520=1164140608 :=
  positive_midpoint (a:=26729594880) (b:=26729963520) (c:=26730332160) (lo:=1164125344) (mid:=1164140608) (hi:=1164155998) (u:=15264) (v:=15390) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729717760=1164130457 :=
  positive_midpoint (a:=26729594880) (b:=26729717760) (c:=26729963520) (lo:=1164125344) (mid:=1164130457) (hi:=1164140608) (u:=5113) (v:=10151) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729605979=1164125795 :=
  positive_midpoint (a:=26729594880) (b:=26729605979) (c:=26729717760) (lo:=1164125344) (mid:=1164125795) (hi:=1164130457) (u:=451) (v:=4662) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26729840640=1164135542 :=
  positive_midpoint (a:=26729717760) (b:=26729840640) (c:=26729963520) (lo:=1164130457) (mid:=1164135542) (hi:=1164140608) (u:=5085) (v:=5066) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730086400=1164145779 :=
  positive_midpoint (a:=26729963520) (b:=26730086400) (c:=26730332160) (lo:=1164140608) (mid:=1164145779) (hi:=1164155998) (u:=5171) (v:=10219) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730034669=1164143596 :=
  positive_midpoint (a:=26729963520) (b:=26730034669) (c:=26730086400) (lo:=1164140608) (mid:=1164143596) (hi:=1164145779) (u:=2988) (v:=2183) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730209280=1164150882 :=
  positive_midpoint (a:=26730086400) (b:=26730209280) (c:=26730332160) (lo:=1164145779) (mid:=1164150882) (hi:=1164155998) (u:=5103) (v:=5116) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730823680=1164176363 :=
  positive_midpoint (a:=26730332160) (b:=26730823680) (c:=26731315200) (lo:=1164155998) (mid:=1164176363) (hi:=1164196851) (u:=20365) (v:=20488) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730577920=1164166205 :=
  positive_midpoint (a:=26730332160) (b:=26730577920) (c:=26730823680) (lo:=1164155998) (mid:=1164166205) (hi:=1164176363) (u:=10207) (v:=10158) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730455040=1164161101 :=
  positive_midpoint (a:=26730332160) (b:=26730455040) (c:=26730577920) (lo:=1164155998) (mid:=1164161101) (hi:=1164166205) (u:=5103) (v:=5104) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730700800=1164171249 :=
  positive_midpoint (a:=26730577920) (b:=26730700800) (c:=26730823680) (lo:=1164166205) (mid:=1164171249) (hi:=1164176363) (u:=5044) (v:=5114) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26731069440=1164186524 :=
  positive_midpoint (a:=26730823680) (b:=26731069440) (c:=26731315200) (lo:=1164176363) (mid:=1164186524) (hi:=1164196851) (u:=10161) (v:=10327) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26730946560=1164181462 :=
  positive_midpoint (a:=26730823680) (b:=26730946560) (c:=26731069440) (lo:=1164176363) (mid:=1164181462) (hi:=1164186524) (u:=5099) (v:=5062) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26731192320=1164191685 :=
  positive_midpoint (a:=26731069440) (b:=26731192320) (c:=26731315200) (lo:=1164186524) (mid:=1164191685) (hi:=1164196851) (u:=5161) (v:=5166) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank374189FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26724462771:ℕ).primeCounting=1163911884 := c192 h0 h1
theorem rank374177FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26725319835:ℕ).primeCounting=1163947718 := c200 h0 h1
theorem rank374173FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26725605535:ℕ).primeCounting=1163959592 := c203 h0 h1
theorem rank374159FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26726605534:ℕ).primeCounting=1164001066 := c212 h0 h1
theorem rank374149FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26727319864:ℕ).primeCounting=1164030644 := c219 h0 h1
theorem rank374137FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26728177111:ℕ).primeCounting=1164066254 := c227 h0 h1
theorem rank374123FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26729177302:ℕ).primeCounting=1164107926 := c236 h0 h1
theorem rank374117FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26729605978:ℕ).primeCounting=1164125795 := c241 h0 h1
theorem rank374111FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26730034668:ℕ).primeCounting=1164143596 := c245 h0 h1
end ConfirmedCensus26703421440To27206737920
