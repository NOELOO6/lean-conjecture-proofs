module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c96 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645816320=740262198 :=
  positive_midpoint (a:=16642621440) (b:=16645816320) (c:=16648765440) (lo:=740126256) (mid:=740262198) (hi:=740387837) (u:=135942) (v:=125639) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643973120=740183925 :=
  positive_midpoint (a:=16642621440) (b:=16643973120) (c:=16645816320) (lo:=740126256) (mid:=740183925) (hi:=740262198) (u:=57669) (v:=78273) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643358720=740157635 :=
  positive_midpoint (a:=16642621440) (b:=16643358720) (c:=16643973120) (lo:=740126256) (mid:=740157635) (hi:=740183925) (u:=31379) (v:=26290) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642990080=740141866 :=
  positive_midpoint (a:=16642621440) (b:=16642990080) (c:=16643358720) (lo:=740126256) (mid:=740141866) (hi:=740157635) (u:=15610) (v:=15769) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642867200=740136708 :=
  positive_midpoint (a:=16642621440) (b:=16642867200) (c:=16642990080) (lo:=740126256) (mid:=740136708) (hi:=740141866) (u:=10452) (v:=5158) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642744320=740131545 :=
  positive_midpoint (a:=16642621440) (b:=16642744320) (c:=16642867200) (lo:=740126256) (mid:=740131545) (hi:=740136708) (u:=5289) (v:=5163) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642895065=740137854 :=
  positive_midpoint (a:=16642867200) (b:=16642895065) (c:=16642990080) (lo:=740136708) (mid:=740137854) (hi:=740141866) (u:=1146) (v:=4012) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643235840=740152456 :=
  positive_midpoint (a:=16642990080) (b:=16643235840) (c:=16643358720) (lo:=740141866) (mid:=740152456) (hi:=740157635) (u:=10590) (v:=5179) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643112960=740147159 :=
  positive_midpoint (a:=16642990080) (b:=16643112960) (c:=16643235840) (lo:=740141866) (mid:=740147159) (hi:=740152456) (u:=5293) (v:=5297) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643338255=740156781 :=
  positive_midpoint (a:=16643235840) (b:=16643338255) (c:=16643358720) (lo:=740152456) (mid:=740156781) (hi:=740157635) (u:=4325) (v:=854) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643726065=740173451 :=
  positive_midpoint (a:=16643358720) (b:=16643726065) (c:=16643973120) (lo:=740157635) (mid:=740173451) (hi:=740183925) (u:=15816) (v:=10474) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643559858=740166330 :=
  positive_midpoint (a:=16643358720) (b:=16643559858) (c:=16643726065) (lo:=740157635) (mid:=740166330) (hi:=740173451) (u:=8695) (v:=7121) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643481600=740162922 :=
  positive_midpoint (a:=16643358720) (b:=16643481600) (c:=16643559858) (lo:=740157635) (mid:=740162922) (hi:=740166330) (u:=5287) (v:=3408) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643604480=740168263 :=
  positive_midpoint (a:=16643559858) (b:=16643604480) (c:=16643726065) (lo:=740166330) (mid:=740168263) (hi:=740173451) (u:=1933) (v:=5188) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643836871=740178106 :=
  positive_midpoint (a:=16643726065) (b:=16643836871) (c:=16643973120) (lo:=740173451) (mid:=740178106) (hi:=740183925) (u:=4655) (v:=5819) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643727360=740173508 :=
  positive_midpoint (a:=16643726065) (b:=16643727360) (c:=16643836871) (lo:=740173451) (mid:=740173508) (hi:=740178106) (u:=57) (v:=4598) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16643850240=740178699 :=
  positive_midpoint (a:=16643836871) (b:=16643850240) (c:=16643973120) (lo:=740178106) (mid:=740178699) (hi:=740183925) (u:=593) (v:=5226) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644833280=740220480 :=
  positive_midpoint (a:=16643973120) (b:=16644833280) (c:=16645816320) (lo:=740183925) (mid:=740220480) (hi:=740262198) (u:=36555) (v:=41718) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644464640=740204832 :=
  positive_midpoint (a:=16643973120) (b:=16644464640) (c:=16644833280) (lo:=740183925) (mid:=740204832) (hi:=740220480) (u:=20907) (v:=15648) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644218880=740194429 :=
  positive_midpoint (a:=16643973120) (b:=16644218880) (c:=16644464640) (lo:=740183925) (mid:=740194429) (hi:=740204832) (u:=10504) (v:=10403) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644096000=740189224 :=
  positive_midpoint (a:=16643973120) (b:=16644096000) (c:=16644218880) (lo:=740183925) (mid:=740189224) (hi:=740194429) (u:=5299) (v:=5205) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644341760=740199610 :=
  positive_midpoint (a:=16644218880) (b:=16644341760) (c:=16644464640) (lo:=740194429) (mid:=740199610) (hi:=740204832) (u:=5181) (v:=5222) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644710400=740215204 :=
  positive_midpoint (a:=16644464640) (b:=16644710400) (c:=16644833280) (lo:=740204832) (mid:=740215204) (hi:=740220480) (u:=10372) (v:=5276) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644587520=740210004 :=
  positive_midpoint (a:=16644464640) (b:=16644587520) (c:=16644710400) (lo:=740204832) (mid:=740210004) (hi:=740215204) (u:=5172) (v:=5200) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644723374=740215772 :=
  positive_midpoint (a:=16644710400) (b:=16644723374) (c:=16644833280) (lo:=740215204) (mid:=740215772) (hi:=740220480) (u:=568) (v:=4708) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645324800=740241381 :=
  positive_midpoint (a:=16644833280) (b:=16645324800) (c:=16645816320) (lo:=740220480) (mid:=740241381) (hi:=740262198) (u:=20901) (v:=20817) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645079040=740230913 :=
  positive_midpoint (a:=16644833280) (b:=16645079040) (c:=16645324800) (lo:=740220480) (mid:=740230913) (hi:=740241381) (u:=10433) (v:=10468) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16644956160=740225681 :=
  positive_midpoint (a:=16644833280) (b:=16644956160) (c:=16645079040) (lo:=740220480) (mid:=740225681) (hi:=740230913) (u:=5201) (v:=5232) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645201920=740236172 :=
  positive_midpoint (a:=16645079040) (b:=16645201920) (c:=16645324800) (lo:=740230913) (mid:=740236172) (hi:=740241381) (u:=5259) (v:=5209) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645570560=740251871 :=
  positive_midpoint (a:=16645324800) (b:=16645570560) (c:=16645816320) (lo:=740241381) (mid:=740251871) (hi:=740262198) (u:=10490) (v:=10327) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645447680=740246590 :=
  positive_midpoint (a:=16645324800) (b:=16645447680) (c:=16645570560) (lo:=740241381) (mid:=740246590) (hi:=740251871) (u:=5209) (v:=5281) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645693440=740256985 :=
  positive_midpoint (a:=16645570560) (b:=16645693440) (c:=16645816320) (lo:=740251871) (mid:=740256985) (hi:=740262198) (u:=5114) (v:=5213) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647290880=740325039 :=
  positive_midpoint (a:=16645816320) (b:=16647290880) (c:=16648765440) (lo:=740262198) (mid:=740325039) (hi:=740387837) (u:=62841) (v:=62798) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646553600=740293501 :=
  positive_midpoint (a:=16645816320) (b:=16646553600) (c:=16647290880) (lo:=740262198) (mid:=740293501) (hi:=740325039) (u:=31303) (v:=31538) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646184960=740277905 :=
  positive_midpoint (a:=16645816320) (b:=16646184960) (c:=16646553600) (lo:=740262198) (mid:=740277905) (hi:=740293501) (u:=15707) (v:=15596) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645939200=740267457 :=
  positive_midpoint (a:=16645816320) (b:=16645939200) (c:=16646184960) (lo:=740262198) (mid:=740267457) (hi:=740277905) (u:=5259) (v:=10448) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16645831635=740262845 :=
  positive_midpoint (a:=16645816320) (b:=16645831635) (c:=16645939200) (lo:=740262198) (mid:=740262845) (hi:=740267457) (u:=647) (v:=4612) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646062080=740272720 :=
  positive_midpoint (a:=16645939200) (b:=16646062080) (c:=16646184960) (lo:=740267457) (mid:=740272720) (hi:=740277905) (u:=5263) (v:=5185) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646430720=740288347 :=
  positive_midpoint (a:=16646184960) (b:=16646430720) (c:=16646553600) (lo:=740277905) (mid:=740288347) (hi:=740293501) (u:=10442) (v:=5154) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646307840=740283120 :=
  positive_midpoint (a:=16646184960) (b:=16646307840) (c:=16646430720) (lo:=740277905) (mid:=740283120) (hi:=740288347) (u:=5215) (v:=5227) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646496662=740291085 :=
  positive_midpoint (a:=16646430720) (b:=16646496662) (c:=16646553600) (lo:=740288347) (mid:=740291085) (hi:=740293501) (u:=2738) (v:=2416) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647045120=740314477 :=
  positive_midpoint (a:=16646553600) (b:=16647045120) (c:=16647290880) (lo:=740293501) (mid:=740314477) (hi:=740325039) (u:=20976) (v:=10562) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646799360=740303943 :=
  positive_midpoint (a:=16646553600) (b:=16646799360) (c:=16647045120) (lo:=740293501) (mid:=740303943) (hi:=740314477) (u:=10442) (v:=10534) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646676480=740298711 :=
  positive_midpoint (a:=16646553600) (b:=16646676480) (c:=16646799360) (lo:=740293501) (mid:=740298711) (hi:=740303943) (u:=5210) (v:=5232) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16646922240=740309262 :=
  positive_midpoint (a:=16646799360) (b:=16646922240) (c:=16647045120) (lo:=740303943) (mid:=740309262) (hi:=740314477) (u:=5319) (v:=5215) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647168000=740319738 :=
  positive_midpoint (a:=16647045120) (b:=16647168000) (c:=16647290880) (lo:=740314477) (mid:=740319738) (hi:=740325039) (u:=5261) (v:=5301) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647161743=740319475 :=
  positive_midpoint (a:=16647045120) (b:=16647161743) (c:=16647168000) (lo:=740314477) (mid:=740319475) (hi:=740319738) (u:=4998) (v:=263) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647217168=740321844 :=
  positive_midpoint (a:=16647168000) (b:=16647217168) (c:=16647290880) (lo:=740319738) (mid:=740321844) (hi:=740325039) (u:=2106) (v:=3195) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647993168=740354918 :=
  positive_midpoint (a:=16647290880) (b:=16647993168) (c:=16648765440) (lo:=740325039) (mid:=740354918) (hi:=740387837) (u:=29879) (v:=32919) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647549731=740336082 :=
  positive_midpoint (a:=16647290880) (b:=16647549731) (c:=16647993168) (lo:=740325039) (mid:=740336082) (hi:=740354918) (u:=11043) (v:=18836) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647413760=740330272 :=
  positive_midpoint (a:=16647290880) (b:=16647413760) (c:=16647549731) (lo:=740325039) (mid:=740330272) (hi:=740336082) (u:=5233) (v:=5810) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647328021=740326630 :=
  positive_midpoint (a:=16647290880) (b:=16647328021) (c:=16647413760) (lo:=740325039) (mid:=740326630) (hi:=740330272) (u:=1591) (v:=3642) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647536640=740335533 :=
  positive_midpoint (a:=16647413760) (b:=16647536640) (c:=16647549731) (lo:=740330272) (mid:=740335533) (hi:=740336082) (u:=5261) (v:=549) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647782400=740345929 :=
  positive_midpoint (a:=16647549731) (b:=16647782400) (c:=16647993168) (lo:=740336082) (mid:=740345929) (hi:=740354918) (u:=9847) (v:=8989) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647659520=740340701 :=
  positive_midpoint (a:=16647549731) (b:=16647659520) (c:=16647782400) (lo:=740336082) (mid:=740340701) (hi:=740345929) (u:=4619) (v:=5228) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16647905280=740351186 :=
  positive_midpoint (a:=16647782400) (b:=16647905280) (c:=16647993168) (lo:=740345929) (mid:=740351186) (hi:=740354918) (u:=5257) (v:=3732) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648381195=740371359 :=
  positive_midpoint (a:=16647993168) (b:=16648381195) (c:=16648765440) (lo:=740354918) (mid:=740371359) (hi:=740387837) (u:=16441) (v:=16478) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648151040=740361545 :=
  positive_midpoint (a:=16647993168) (b:=16648151040) (c:=16648381195) (lo:=740354918) (mid:=740361545) (hi:=740371359) (u:=6627) (v:=9814) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648028160=740356368 :=
  positive_midpoint (a:=16647993168) (b:=16648028160) (c:=16648151040) (lo:=740354918) (mid:=740356368) (hi:=740361545) (u:=1450) (v:=5177) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648273920=740366794 :=
  positive_midpoint (a:=16648151040) (b:=16648273920) (c:=16648381195) (lo:=740361545) (mid:=740366794) (hi:=740371359) (u:=5249) (v:=4565) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648519680=740377261 :=
  positive_midpoint (a:=16648381195) (b:=16648519680) (c:=16648765440) (lo:=740371359) (mid:=740377261) (hi:=740387837) (u:=5902) (v:=10576) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648396800=740372029 :=
  positive_midpoint (a:=16648381195) (b:=16648396800) (c:=16648519680) (lo:=740371359) (mid:=740372029) (hi:=740377261) (u:=670) (v:=5232) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648642560=740382567 :=
  positive_midpoint (a:=16648519680) (b:=16648642560) (c:=16648765440) (lo:=740377261) (mid:=740382567) (hi:=740387837) (u:=5306) (v:=5270) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank600857FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16642895064:ℕ).primeCounting=740137854 := c67 h0 h1
theorem rank600841FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16643338254:ℕ).primeCounting=740156781 := c71 h0 h1
theorem rank600833FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16643559857:ℕ).primeCounting=740166330 := c74 h0 h1
theorem rank600827FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16643726064:ℕ).primeCounting=740173451 := c76 h0 h1
theorem rank600823FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16643836870:ℕ).primeCounting=740178106 := c78 h0 h1
theorem rank600791FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16644723373:ℕ).primeCounting=740215772 := c87 h0 h1
theorem rank600751FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16645831634:ℕ).primeCounting=740262845 := c97 h0 h1
theorem rank600727FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16646496661:ℕ).primeCounting=740291085 := c103 h0 h1
theorem rank600703FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16647161742:ℕ).primeCounting=740319475 := c109 h0 h1
theorem rank600701FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16647217167:ℕ).primeCounting=740321844 := c111 h0 h1
theorem rank600697FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16647328020:ℕ).primeCounting=740326630 := c113 h0 h1
theorem rank600689FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16647549730:ℕ).primeCounting=740336082 := c116 h0 h1
theorem rank600673FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16647993167:ℕ).primeCounting=740354918 := c120 h0 h1
theorem rank600659FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16648381194:ℕ).primeCounting=740371359 := c124 h0 h1
end ConfirmedCensus16637091840To17140408320
