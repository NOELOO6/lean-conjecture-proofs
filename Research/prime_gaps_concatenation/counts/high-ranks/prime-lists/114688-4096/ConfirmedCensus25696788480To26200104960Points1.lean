module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Boundaries
import ConfirmedCensus25696788480To26200104960Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem c96 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706864640=1121491754 :=
  positive_midpoint (a:=25703669760) (b:=25706864640) (c:=25710428160) (lo:=1121358600) (mid:=1121491754) (hi:=1121640405) (u:=133154) (v:=148651) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705156712=1121420556 :=
  positive_midpoint (a:=25703669760) (b:=25705156712) (c:=25706864640) (lo:=1121358600) (mid:=1121420556) (hi:=1121491754) (u:=61956) (v:=71198) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704407040=1121389186 :=
  positive_midpoint (a:=25703669760) (b:=25704407040) (c:=25705156712) (lo:=1121358600) (mid:=1121389186) (hi:=1121420556) (u:=30586) (v:=31370) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704038400=1121373883 :=
  positive_midpoint (a:=25703669760) (b:=25704038400) (c:=25704407040) (lo:=1121358600) (mid:=1121373883) (hi:=1121389186) (u:=15283) (v:=15303) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703835270=1121365498 :=
  positive_midpoint (a:=25703669760) (b:=25703835270) (c:=25704038400) (lo:=1121358600) (mid:=1121365498) (hi:=1121373883) (u:=6898) (v:=8385) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703792640=1121363729 :=
  positive_midpoint (a:=25703669760) (b:=25703792640) (c:=25703835270) (lo:=1121358600) (mid:=1121363729) (hi:=1121365498) (u:=5129) (v:=1769) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25703915520=1121368837 :=
  positive_midpoint (a:=25703835270) (b:=25703915520) (c:=25704038400) (lo:=1121365498) (mid:=1121368837) (hi:=1121373883) (u:=3339) (v:=5046) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704231688=1121381965 :=
  positive_midpoint (a:=25704038400) (b:=25704231688) (c:=25704407040) (lo:=1121373883) (mid:=1121381965) (hi:=1121389186) (u:=8082) (v:=7221) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704161280=1121379036 :=
  positive_midpoint (a:=25704038400) (b:=25704161280) (c:=25704231688) (lo:=1121373883) (mid:=1121379036) (hi:=1121381965) (u:=5153) (v:=2929) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704284160=1121384149 :=
  positive_midpoint (a:=25704231688) (b:=25704284160) (c:=25704407040) (lo:=1121381965) (mid:=1121384149) (hi:=1121389186) (u:=2184) (v:=5037) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704898560=1121409774 :=
  positive_midpoint (a:=25704407040) (b:=25704898560) (c:=25705156712) (lo:=1121389186) (mid:=1121409774) (hi:=1121420556) (u:=20588) (v:=10782) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704652800=1121399522 :=
  positive_midpoint (a:=25704407040) (b:=25704652800) (c:=25704898560) (lo:=1121389186) (mid:=1121399522) (hi:=1121409774) (u:=10336) (v:=10252) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704529920=1121394379 :=
  positive_midpoint (a:=25704407040) (b:=25704529920) (c:=25704652800) (lo:=1121389186) (mid:=1121394379) (hi:=1121399522) (u:=5193) (v:=5143) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25704775680=1121404647 :=
  positive_midpoint (a:=25704652800) (b:=25704775680) (c:=25704898560) (lo:=1121399522) (mid:=1121404647) (hi:=1121409774) (u:=5125) (v:=5127) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705024562=1121415038 :=
  positive_midpoint (a:=25704898560) (b:=25705024562) (c:=25705156712) (lo:=1121409774) (mid:=1121415038) (hi:=1121420556) (u:=5264) (v:=5518) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705021440=1121414917 :=
  positive_midpoint (a:=25704898560) (b:=25705021440) (c:=25705024562) (lo:=1121409774) (mid:=1121414917) (hi:=1121415038) (u:=5143) (v:=121) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705144320=1121420028 :=
  positive_midpoint (a:=25705024562) (b:=25705144320) (c:=25705156712) (lo:=1121415038) (mid:=1121420028) (hi:=1121420556) (u:=4990) (v:=528) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706004480=1121455969 :=
  positive_midpoint (a:=25705156712) (b:=25706004480) (c:=25706864640) (lo:=1121420556) (mid:=1121455969) (hi:=1121491754) (u:=35413) (v:=35785) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705512960=1121435458 :=
  positive_midpoint (a:=25705156712) (b:=25705512960) (c:=25706004480) (lo:=1121420556) (mid:=1121435458) (hi:=1121455969) (u:=14902) (v:=20511) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705390080=1121430319 :=
  positive_midpoint (a:=25705156712) (b:=25705390080) (c:=25705512960) (lo:=1121420556) (mid:=1121430319) (hi:=1121435458) (u:=9763) (v:=5139) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705267200=1121425198 :=
  positive_midpoint (a:=25705156712) (b:=25705267200) (c:=25705390080) (lo:=1121420556) (mid:=1121425198) (hi:=1121430319) (u:=4642) (v:=5121) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705421017=1121431616 :=
  positive_midpoint (a:=25705390080) (b:=25705421017) (c:=25705512960) (lo:=1121430319) (mid:=1121431616) (hi:=1121435458) (u:=1297) (v:=3842) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705758720=1121445738 :=
  positive_midpoint (a:=25705512960) (b:=25705758720) (c:=25706004480) (lo:=1121435458) (mid:=1121445738) (hi:=1121455969) (u:=10280) (v:=10231) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705635840=1121440588 :=
  positive_midpoint (a:=25705512960) (b:=25705635840) (c:=25705758720) (lo:=1121435458) (mid:=1121440588) (hi:=1121445738) (u:=5130) (v:=5150) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25705881600=1121450842 :=
  positive_midpoint (a:=25705758720) (b:=25705881600) (c:=25706004480) (lo:=1121445738) (mid:=1121450842) (hi:=1121455969) (u:=5104) (v:=5127) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706496000=1121476446 :=
  positive_midpoint (a:=25706004480) (b:=25706496000) (c:=25706864640) (lo:=1121455969) (mid:=1121476446) (hi:=1121491754) (u:=20477) (v:=15308) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706250240=1121466125 :=
  positive_midpoint (a:=25706004480) (b:=25706250240) (c:=25706496000) (lo:=1121455969) (mid:=1121466125) (hi:=1121476446) (u:=10156) (v:=10321) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706127360=1121461060 :=
  positive_midpoint (a:=25706004480) (b:=25706127360) (c:=25706250240) (lo:=1121455969) (mid:=1121461060) (hi:=1121466125) (u:=5091) (v:=5065) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706373120=1121471333 :=
  positive_midpoint (a:=25706250240) (b:=25706373120) (c:=25706496000) (lo:=1121466125) (mid:=1121471333) (hi:=1121476446) (u:=5208) (v:=5113) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706741760=1121486604 :=
  positive_midpoint (a:=25706496000) (b:=25706741760) (c:=25706864640) (lo:=1121476446) (mid:=1121486604) (hi:=1121491754) (u:=10158) (v:=5150) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706618880=1121481550 :=
  positive_midpoint (a:=25706496000) (b:=25706618880) (c:=25706741760) (lo:=1121476446) (mid:=1121481550) (hi:=1121486604) (u:=5104) (v:=5054) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706742622=1121486645 :=
  positive_midpoint (a:=25706741760) (b:=25706742622) (c:=25706864640) (lo:=1121486604) (mid:=1121486645) (hi:=1121491754) (u:=41) (v:=5109) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708707840=1121568589 :=
  positive_midpoint (a:=25706864640) (b:=25708707840) (c:=25710428160) (lo:=1121491754) (mid:=1121568589) (hi:=1121640405) (u:=76835) (v:=71816) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707724800=1121527662 :=
  positive_midpoint (a:=25706864640) (b:=25707724800) (c:=25708707840) (lo:=1121491754) (mid:=1121527662) (hi:=1121568589) (u:=35908) (v:=40927) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707356160=1121512311 :=
  positive_midpoint (a:=25706864640) (b:=25707356160) (c:=25707724800) (lo:=1121491754) (mid:=1121512311) (hi:=1121527662) (u:=20557) (v:=15351) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707110400=1121501957 :=
  positive_midpoint (a:=25706864640) (b:=25707110400) (c:=25707356160) (lo:=1121491754) (mid:=1121501957) (hi:=1121512311) (u:=10203) (v:=10354) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25706987520=1121496804 :=
  positive_midpoint (a:=25706864640) (b:=25706987520) (c:=25707110400) (lo:=1121491754) (mid:=1121496804) (hi:=1121501957) (u:=5050) (v:=5153) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707233280=1121507148 :=
  positive_midpoint (a:=25707110400) (b:=25707233280) (c:=25707356160) (lo:=1121501957) (mid:=1121507148) (hi:=1121512311) (u:=5191) (v:=5163) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707535650=1121519713 :=
  positive_midpoint (a:=25707356160) (b:=25707535650) (c:=25707724800) (lo:=1121512311) (mid:=1121519713) (hi:=1121527662) (u:=7402) (v:=7949) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707479040=1121517438 :=
  positive_midpoint (a:=25707356160) (b:=25707479040) (c:=25707535650) (lo:=1121512311) (mid:=1121517438) (hi:=1121519713) (u:=5127) (v:=2275) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707601920=1121522497 :=
  positive_midpoint (a:=25707535650) (b:=25707601920) (c:=25707724800) (lo:=1121519713) (mid:=1121522497) (hi:=1121527662) (u:=2784) (v:=5165) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708216320=1121548097 :=
  positive_midpoint (a:=25707724800) (b:=25708216320) (c:=25708707840) (lo:=1121527662) (mid:=1121548097) (hi:=1121568589) (u:=20435) (v:=20492) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707970560=1121537937 :=
  positive_midpoint (a:=25707724800) (b:=25707970560) (c:=25708216320) (lo:=1121527662) (mid:=1121537937) (hi:=1121548097) (u:=10275) (v:=10160) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25707847680=1121532772 :=
  positive_midpoint (a:=25707724800) (b:=25707847680) (c:=25707970560) (lo:=1121527662) (mid:=1121532772) (hi:=1121537937) (u:=5110) (v:=5165) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708093440=1121542986 :=
  positive_midpoint (a:=25707970560) (b:=25708093440) (c:=25708216320) (lo:=1121537937) (mid:=1121542986) (hi:=1121548097) (u:=5049) (v:=5111) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708462080=1121558263 :=
  positive_midpoint (a:=25708216320) (b:=25708462080) (c:=25708707840) (lo:=1121548097) (mid:=1121558263) (hi:=1121568589) (u:=10166) (v:=10326) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708339200=1121553193 :=
  positive_midpoint (a:=25708216320) (b:=25708339200) (c:=25708462080) (lo:=1121548097) (mid:=1121553193) (hi:=1121558263) (u:=5096) (v:=5070) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708584960=1121563433 :=
  positive_midpoint (a:=25708462080) (b:=25708584960) (c:=25708707840) (lo:=1121558263) (mid:=1121563433) (hi:=1121568589) (u:=5170) (v:=5156) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709518436=1121602361 :=
  positive_midpoint (a:=25708707840) (b:=25709518436) (c:=25710428160) (lo:=1121568589) (mid:=1121602361) (hi:=1121640405) (u:=33772) (v:=38044) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709199360=1121589032 :=
  positive_midpoint (a:=25708707840) (b:=25709199360) (c:=25709518436) (lo:=1121568589) (mid:=1121589032) (hi:=1121602361) (u:=20443) (v:=13329) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708953600=1121578850 :=
  positive_midpoint (a:=25708707840) (b:=25708953600) (c:=25709199360) (lo:=1121568589) (mid:=1121578850) (hi:=1121589032) (u:=10261) (v:=10182) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25708830720=1121573738 :=
  positive_midpoint (a:=25708707840) (b:=25708830720) (c:=25708953600) (lo:=1121568589) (mid:=1121573738) (hi:=1121578850) (u:=5149) (v:=5112) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709076480=1121583946 :=
  positive_midpoint (a:=25708953600) (b:=25709076480) (c:=25709199360) (lo:=1121578850) (mid:=1121583946) (hi:=1121589032) (u:=5096) (v:=5086) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709386240=1121596850 :=
  positive_midpoint (a:=25709199360) (b:=25709386240) (c:=25709518436) (lo:=1121589032) (mid:=1121596850) (hi:=1121602361) (u:=7818) (v:=5511) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709322240=1121594141 :=
  positive_midpoint (a:=25709199360) (b:=25709322240) (c:=25709386240) (lo:=1121589032) (mid:=1121594141) (hi:=1121596850) (u:=5109) (v:=2709) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709445120=1121599337 :=
  positive_midpoint (a:=25709386240) (b:=25709445120) (c:=25709518436) (lo:=1121596850) (mid:=1121599337) (hi:=1121602361) (u:=2487) (v:=3024) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709936640=1121619896 :=
  positive_midpoint (a:=25709518436) (b:=25709936640) (c:=25710428160) (lo:=1121602361) (mid:=1121619896) (hi:=1121640405) (u:=17535) (v:=20509) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709690880=1121609593 :=
  positive_midpoint (a:=25709518436) (b:=25709690880) (c:=25709936640) (lo:=1121602361) (mid:=1121609593) (hi:=1121619896) (u:=7232) (v:=10303) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709568000=1121604452 :=
  positive_midpoint (a:=25709518436) (b:=25709568000) (c:=25709690880) (lo:=1121602361) (mid:=1121604452) (hi:=1121609593) (u:=2091) (v:=5141) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25709813760=1121614773 :=
  positive_midpoint (a:=25709690880) (b:=25709813760) (c:=25709936640) (lo:=1121609593) (mid:=1121614773) (hi:=1121619896) (u:=5180) (v:=5123) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710182400=1121630124 :=
  positive_midpoint (a:=25709936640) (b:=25710182400) (c:=25710428160) (lo:=1121619896) (mid:=1121630124) (hi:=1121640405) (u:=10228) (v:=10281) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710059520=1121625015 :=
  positive_midpoint (a:=25709936640) (b:=25710059520) (c:=25710182400) (lo:=1121619896) (mid:=1121625015) (hi:=1121630124) (u:=5119) (v:=5109) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710305280=1121635226 :=
  positive_midpoint (a:=25710182400) (b:=25710305280) (c:=25710428160) (lo:=1121630124) (mid:=1121635226) (hi:=1121640405) (u:=5102) (v:=5179) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank389047FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25703835269:ℕ).primeCounting=1121365498 := c66 h0 h1
theorem rank389041FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25704231687:ℕ).primeCounting=1121381965 := c70 h0 h1
theorem rank389029FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25705024561:ℕ).primeCounting=1121415038 := c78 h0 h1
theorem rank389027FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25705156711:ℕ).primeCounting=1121420556 := c80 h0 h1
theorem rank389023FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25705421016:ℕ).primeCounting=1121431616 := c83 h0 h1
theorem rank389003FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25706742621:ℕ).primeCounting=1121486645 := c95 h0 h1
theorem rank388991FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25707535649:ℕ).primeCounting=1121519713 := c102 h0 h1
theorem rank388963FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25709386239:ℕ).primeCounting=1121596850 := c118 h0 h1
theorem rank388961FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25709518435:ℕ).primeCounting=1121602361 := c120 h0 h1
end ConfirmedCensus25696788480To26200104960
