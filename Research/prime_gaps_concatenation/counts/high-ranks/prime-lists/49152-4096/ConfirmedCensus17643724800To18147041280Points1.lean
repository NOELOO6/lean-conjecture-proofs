module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c96 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652449280=782978731 :=
  positive_midpoint (a:=17649623040) (b:=17652449280) (c:=17655398400) (lo:=782858790) (mid:=782978731) (hi:=783103802) (u:=119941) (v:=125071) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650910876=782913481 :=
  positive_midpoint (a:=17649623040) (b:=17650910876) (c:=17652449280) (lo:=782858790) (mid:=782913481) (hi:=782978731) (u:=54691) (v:=65250) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650360320=782890163 :=
  positive_midpoint (a:=17649623040) (b:=17650360320) (c:=17650910876) (lo:=782858790) (mid:=782890163) (hi:=782913481) (u:=31373) (v:=23318) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650114560=782879684 :=
  positive_midpoint (a:=17649623040) (b:=17650114560) (c:=17650360320) (lo:=782858790) (mid:=782879684) (hi:=782890163) (u:=20894) (v:=10479) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649868800=782869292 :=
  positive_midpoint (a:=17649623040) (b:=17649868800) (c:=17650114560) (lo:=782858790) (mid:=782869292) (hi:=782879684) (u:=10502) (v:=10392) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649745920=782864058 :=
  positive_midpoint (a:=17649623040) (b:=17649745920) (c:=17649868800) (lo:=782858790) (mid:=782864058) (hi:=782869292) (u:=5268) (v:=5234) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17649991680=782874495 :=
  positive_midpoint (a:=17649868800) (b:=17649991680) (c:=17650114560) (lo:=782869292) (mid:=782874495) (hi:=782879684) (u:=5203) (v:=5189) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650237440=782884893 :=
  positive_midpoint (a:=17650114560) (b:=17650237440) (c:=17650360320) (lo:=782879684) (mid:=782884893) (hi:=782890163) (u:=5209) (v:=5270) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650163176=782881745 :=
  positive_midpoint (a:=17650114560) (b:=17650163176) (c:=17650237440) (lo:=782879684) (mid:=782881745) (hi:=782884893) (u:=2061) (v:=3148) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650287788=782887029 :=
  positive_midpoint (a:=17650237440) (b:=17650287788) (c:=17650360320) (lo:=782884893) (mid:=782887029) (hi:=782890163) (u:=2136) (v:=3134) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650661636=782902918 :=
  positive_midpoint (a:=17650360320) (b:=17650661636) (c:=17650910876) (lo:=782890163) (mid:=782902918) (hi:=782913481) (u:=12755) (v:=10563) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650483200=782895342 :=
  positive_midpoint (a:=17650360320) (b:=17650483200) (c:=17650661636) (lo:=782890163) (mid:=782895342) (hi:=782902918) (u:=5179) (v:=7576) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650474710=782894973 :=
  positive_midpoint (a:=17650360320) (b:=17650474710) (c:=17650483200) (lo:=782890163) (mid:=782894973) (hi:=782895342) (u:=4810) (v:=369) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650606080=782900552 :=
  positive_midpoint (a:=17650483200) (b:=17650606080) (c:=17650661636) (lo:=782895342) (mid:=782900552) (hi:=782902918) (u:=5210) (v:=2366) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650728960=782905786 :=
  positive_midpoint (a:=17650661636) (b:=17650728960) (c:=17650910876) (lo:=782902918) (mid:=782905786) (hi:=782913481) (u:=2868) (v:=7695) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650723945=782905574 :=
  positive_midpoint (a:=17650661636) (b:=17650723945) (c:=17650728960) (lo:=782902918) (mid:=782905574) (hi:=782905786) (u:=2656) (v:=212) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650851840=782910931 :=
  positive_midpoint (a:=17650728960) (b:=17650851840) (c:=17650910876) (lo:=782905786) (mid:=782910931) (hi:=782913481) (u:=5145) (v:=2550) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651589120=782942159 :=
  positive_midpoint (a:=17650910876) (b:=17651589120) (c:=17652449280) (lo:=782913481) (mid:=782942159) (hi:=782978731) (u:=28678) (v:=36572) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651097811=782921415 :=
  positive_midpoint (a:=17650910876) (b:=17651097811) (c:=17651589120) (lo:=782913481) (mid:=782921415) (hi:=782942159) (u:=7934) (v:=20744) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651035498=782918802 :=
  positive_midpoint (a:=17650910876) (b:=17651035498) (c:=17651097811) (lo:=782913481) (mid:=782918802) (hi:=782921415) (u:=5321) (v:=2613) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17650974720=782916208 :=
  positive_midpoint (a:=17650910876) (b:=17650974720) (c:=17651035498) (lo:=782913481) (mid:=782916208) (hi:=782918802) (u:=2727) (v:=2594) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651097600=782921407 :=
  positive_midpoint (a:=17651035498) (b:=17651097600) (c:=17651097811) (lo:=782918802) (mid:=782921407) (hi:=782921415) (u:=2605) (v:=8) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651343360=782931781 :=
  positive_midpoint (a:=17651097811) (b:=17651343360) (c:=17651589120) (lo:=782921415) (mid:=782931781) (hi:=782942159) (u:=10366) (v:=10378) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651220480=782926604 :=
  positive_midpoint (a:=17651097811) (b:=17651220480) (c:=17651343360) (lo:=782921415) (mid:=782926604) (hi:=782931781) (u:=5189) (v:=5177) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651466240=782936967 :=
  positive_midpoint (a:=17651343360) (b:=17651466240) (c:=17651589120) (lo:=782931781) (mid:=782936967) (hi:=782942159) (u:=5186) (v:=5192) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651957760=782957884 :=
  positive_midpoint (a:=17651589120) (b:=17651957760) (c:=17652449280) (lo:=782942159) (mid:=782957884) (hi:=782978731) (u:=15725) (v:=20847) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651712000=782947396 :=
  positive_midpoint (a:=17651589120) (b:=17651712000) (c:=17651957760) (lo:=782942159) (mid:=782947396) (hi:=782957884) (u:=5237) (v:=10488) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651596323=782942456 :=
  positive_midpoint (a:=17651589120) (b:=17651596323) (c:=17651712000) (lo:=782942159) (mid:=782942456) (hi:=782947396) (u:=297) (v:=4940) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17651834880=782952622 :=
  positive_midpoint (a:=17651712000) (b:=17651834880) (c:=17651957760) (lo:=782947396) (mid:=782952622) (hi:=782957884) (u:=5226) (v:=5262) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652203520=782968374 :=
  positive_midpoint (a:=17651957760) (b:=17652203520) (c:=17652449280) (lo:=782957884) (mid:=782968374) (hi:=782978731) (u:=10490) (v:=10357) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652080640=782963150 :=
  positive_midpoint (a:=17651957760) (b:=17652080640) (c:=17652203520) (lo:=782957884) (mid:=782963150) (hi:=782968374) (u:=5266) (v:=5224) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652326400=782973559 :=
  positive_midpoint (a:=17652203520) (b:=17652326400) (c:=17652449280) (lo:=782968374) (mid:=782973559) (hi:=782978731) (u:=5185) (v:=5172) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654089305=783048349 :=
  positive_midpoint (a:=17652449280) (b:=17654089305) (c:=17655398400) (lo:=782978731) (mid:=783048349) (hi:=783103802) (u:=69618) (v:=55453) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653432320=783020388 :=
  positive_midpoint (a:=17652449280) (b:=17653432320) (c:=17654089305) (lo:=782978731) (mid:=783020388) (hi:=783048349) (u:=41657) (v:=27961) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652940800=782999539 :=
  positive_midpoint (a:=17652449280) (b:=17652940800) (c:=17653432320) (lo:=782978731) (mid:=782999539) (hi:=783020388) (u:=20808) (v:=20849) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652695040=782989094 :=
  positive_midpoint (a:=17652449280) (b:=17652695040) (c:=17652940800) (lo:=782978731) (mid:=782989094) (hi:=782999539) (u:=10363) (v:=10445) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652572160=782983930 :=
  positive_midpoint (a:=17652449280) (b:=17652572160) (c:=17652695040) (lo:=782978731) (mid:=782983930) (hi:=782989094) (u:=5199) (v:=5164) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17652817920=782994309 :=
  positive_midpoint (a:=17652695040) (b:=17652817920) (c:=17652940800) (lo:=782989094) (mid:=782994309) (hi:=782999539) (u:=5215) (v:=5230) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653186560=783010016 :=
  positive_midpoint (a:=17652940800) (b:=17653186560) (c:=17653432320) (lo:=782999539) (mid:=783010016) (hi:=783020388) (u:=10477) (v:=10372) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653063680=783004796 :=
  positive_midpoint (a:=17652940800) (b:=17653063680) (c:=17653186560) (lo:=782999539) (mid:=783004796) (hi:=783010016) (u:=5257) (v:=5220) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653309440=783015255 :=
  positive_midpoint (a:=17653186560) (b:=17653309440) (c:=17653432320) (lo:=783010016) (mid:=783015255) (hi:=783020388) (u:=5239) (v:=5133) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653800960=783036054 :=
  positive_midpoint (a:=17653432320) (b:=17653800960) (c:=17654089305) (lo:=783020388) (mid:=783036054) (hi:=783048349) (u:=15666) (v:=12295) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653678080=783030802 :=
  positive_midpoint (a:=17653432320) (b:=17653678080) (c:=17653800960) (lo:=783020388) (mid:=783030802) (hi:=783036054) (u:=10414) (v:=5252) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653555200=783025565 :=
  positive_midpoint (a:=17653432320) (b:=17653555200) (c:=17653678080) (lo:=783020388) (mid:=783025565) (hi:=783030802) (u:=5177) (v:=5237) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653715313=783032379 :=
  positive_midpoint (a:=17653678080) (b:=17653715313) (c:=17653800960) (lo:=783030802) (mid:=783032379) (hi:=783036054) (u:=1577) (v:=3675) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654026972=783045665 :=
  positive_midpoint (a:=17653800960) (b:=17654026972) (c:=17654089305) (lo:=783036054) (mid:=783045665) (hi:=783048349) (u:=9611) (v:=2684) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17653923840=783041266 :=
  positive_midpoint (a:=17653800960) (b:=17653923840) (c:=17654026972) (lo:=783036054) (mid:=783041266) (hi:=783045665) (u:=5212) (v:=4399) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654046720=783046483 :=
  positive_midpoint (a:=17654026972) (b:=17654046720) (c:=17654089305) (lo:=783045665) (mid:=783046483) (hi:=783048349) (u:=818) (v:=1866) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654661120=783072464 :=
  positive_midpoint (a:=17654089305) (b:=17654661120) (c:=17655398400) (lo:=783048349) (mid:=783072464) (hi:=783103802) (u:=24115) (v:=31338) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654400978=783061470 :=
  positive_midpoint (a:=17654089305) (b:=17654400978) (c:=17654661120) (lo:=783048349) (mid:=783061470) (hi:=783072464) (u:=13121) (v:=10994) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654213973=783053566 :=
  positive_midpoint (a:=17654089305) (b:=17654213973) (c:=17654400978) (lo:=783048349) (mid:=783053566) (hi:=783061470) (u:=5217) (v:=7904) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654169600=783051694 :=
  positive_midpoint (a:=17654089305) (b:=17654169600) (c:=17654213973) (lo:=783048349) (mid:=783051694) (hi:=783053566) (u:=3345) (v:=1872) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654292480=783056855 :=
  positive_midpoint (a:=17654213973) (b:=17654292480) (c:=17654400978) (lo:=783053566) (mid:=783056855) (hi:=783061470) (u:=3289) (v:=4615) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654463314=783064132 :=
  positive_midpoint (a:=17654400978) (b:=17654463314) (c:=17654661120) (lo:=783061470) (mid:=783064132) (hi:=783072464) (u:=2662) (v:=8332) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654415360=783062073 :=
  positive_midpoint (a:=17654400978) (b:=17654415360) (c:=17654463314) (lo:=783061470) (mid:=783062073) (hi:=783064132) (u:=603) (v:=2059) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654538240=783067333 :=
  positive_midpoint (a:=17654463314) (b:=17654538240) (c:=17654661120) (lo:=783064132) (mid:=783067333) (hi:=783072464) (u:=3201) (v:=5131) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654962016=783085230 :=
  positive_midpoint (a:=17654661120) (b:=17654962016) (c:=17655398400) (lo:=783072464) (mid:=783085230) (hi:=783103802) (u:=12766) (v:=18572) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654837338=783079868 :=
  positive_midpoint (a:=17654661120) (b:=17654837338) (c:=17654962016) (lo:=783072464) (mid:=783079868) (hi:=783085230) (u:=7404) (v:=5362) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654784000=783077663 :=
  positive_midpoint (a:=17654661120) (b:=17654784000) (c:=17654837338) (lo:=783072464) (mid:=783077663) (hi:=783079868) (u:=5199) (v:=2205) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17654906880=783082846 :=
  positive_midpoint (a:=17654837338) (b:=17654906880) (c:=17654962016) (lo:=783079868) (mid:=783082846) (hi:=783085230) (u:=2978) (v:=2384) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655152640=783093342 :=
  positive_midpoint (a:=17654962016) (b:=17655152640) (c:=17655398400) (lo:=783085230) (mid:=783093342) (hi:=783103802) (u:=8112) (v:=10460) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655029760=783088092 :=
  positive_midpoint (a:=17654962016) (b:=17655029760) (c:=17655152640) (lo:=783085230) (mid:=783088092) (hi:=783093342) (u:=2862) (v:=5250) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655275520=783098603 :=
  positive_midpoint (a:=17655152640) (b:=17655275520) (c:=17655398400) (lo:=783093342) (mid:=783098603) (hi:=783103802) (u:=5261) (v:=5199) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank566567FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17650163175:ℕ).primeCounting=782881745 := c69 h0 h1
theorem rank566563FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17650287787:ℕ).primeCounting=782887029 := c71 h0 h1
theorem rank566557FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17650474709:ℕ).primeCounting=782894973 := c73 h0 h1
theorem rank566551FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17650661635:ℕ).primeCounting=782902918 := c76 h0 h1
theorem rank566549FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17650723944:ℕ).primeCounting=782905574 := c77 h0 h1
theorem rank566543FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17650910875:ℕ).primeCounting=782913481 := c80 h0 h1
theorem rank566539FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17651035497:ℕ).primeCounting=782918802 := c82 h0 h1
theorem rank566537FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17651097810:ℕ).primeCounting=782921415 := c84 h0 h1
theorem rank566521FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17651596322:ℕ).primeCounting=782942456 := c89 h0 h1
theorem rank566453FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17653715312:ℕ).primeCounting=783032379 := c107 h0 h1
theorem rank566443FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654026971:ℕ).primeCounting=783045665 := c110 h0 h1
theorem rank566441FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654089304:ℕ).primeCounting=783048349 := c112 h0 h1
theorem rank566437FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654213972:ℕ).primeCounting=783053566 := c114 h0 h1
theorem rank566431FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654400977:ℕ).primeCounting=783061470 := c116 h0 h1
theorem rank566429FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654463313:ℕ).primeCounting=783064132 := c118 h0 h1
theorem rank566417FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654837337:ℕ).primeCounting=783079868 := c122 h0 h1
theorem rank566413FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17654962015:ℕ).primeCounting=783085230 := c124 h0 h1
end ConfirmedCensus17643724800To18147041280
