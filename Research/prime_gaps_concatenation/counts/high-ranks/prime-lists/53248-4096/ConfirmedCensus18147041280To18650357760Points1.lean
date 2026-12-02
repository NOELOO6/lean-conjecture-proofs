module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18147041280To18650357760Boundaries
import ConfirmedCensus18147041280To18650357760Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18147041280To18650357760
theorem c96 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156011520=804307634 :=
  positive_midpoint (a:=18153185280) (b:=18156011520) (c:=18159083520) (lo:=804187896) (mid:=804307634) (hi:=804437535) (u:=119738) (v:=129901) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154536960=804245110 :=
  positive_midpoint (a:=18153185280) (b:=18154536960) (c:=18156011520) (lo:=804187896) (mid:=804245110) (hi:=804307634) (u:=57214) (v:=62524) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153922560=804219230 :=
  positive_midpoint (a:=18153185280) (b:=18153922560) (c:=18154536960) (lo:=804187896) (mid:=804219230) (hi:=804245110) (u:=31334) (v:=25880) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153465769=804199824 :=
  positive_midpoint (a:=18153185280) (b:=18153465769) (c:=18153922560) (lo:=804187896) (mid:=804199824) (hi:=804219230) (u:=11928) (v:=19406) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153399860=804197043 :=
  positive_midpoint (a:=18153185280) (b:=18153399860) (c:=18153465769) (lo:=804187896) (mid:=804197043) (hi:=804199824) (u:=9147) (v:=2781) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153308160=804193100 :=
  positive_midpoint (a:=18153185280) (b:=18153308160) (c:=18153399860) (lo:=804187896) (mid:=804193100) (hi:=804197043) (u:=5204) (v:=3943) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153431040=804198368 :=
  positive_midpoint (a:=18153399860) (b:=18153431040) (c:=18153465769) (lo:=804197043) (mid:=804198368) (hi:=804199824) (u:=1325) (v:=1456) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153676800=804208841 :=
  positive_midpoint (a:=18153465769) (b:=18153676800) (c:=18153922560) (lo:=804199824) (mid:=804208841) (hi:=804219230) (u:=9017) (v:=10389) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153553920=804203622 :=
  positive_midpoint (a:=18153465769) (b:=18153553920) (c:=18153676800) (lo:=804199824) (mid:=804203622) (hi:=804208841) (u:=3798) (v:=5219) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153799680=804213990 :=
  positive_midpoint (a:=18153676800) (b:=18153799680) (c:=18153922560) (lo:=804208841) (mid:=804213990) (hi:=804219230) (u:=5149) (v:=5240) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154168320=804229572 :=
  positive_midpoint (a:=18153922560) (b:=18154168320) (c:=18154536960) (lo:=804219230) (mid:=804229572) (hi:=804245110) (u:=10342) (v:=15538) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154045440=804224350 :=
  positive_midpoint (a:=18153922560) (b:=18154045440) (c:=18154168320) (lo:=804219230) (mid:=804224350) (hi:=804229572) (u:=5120) (v:=5222) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18153993062=804222155 :=
  positive_midpoint (a:=18153922560) (b:=18153993062) (c:=18154045440) (lo:=804219230) (mid:=804222155) (hi:=804224350) (u:=2925) (v:=2195) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154058976=804224958 :=
  positive_midpoint (a:=18154045440) (b:=18154058976) (c:=18154168320) (lo:=804224350) (mid:=804224958) (hi:=804229572) (u:=608) (v:=4614) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154388552=804238841 :=
  positive_midpoint (a:=18154168320) (b:=18154388552) (c:=18154536960) (lo:=804229572) (mid:=804238841) (hi:=804245110) (u:=9269) (v:=6269) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154291200=804234765 :=
  positive_midpoint (a:=18154168320) (b:=18154291200) (c:=18154388552) (lo:=804229572) (mid:=804234765) (hi:=804238841) (u:=5193) (v:=4076) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154414080=804239909 :=
  positive_midpoint (a:=18154388552) (b:=18154414080) (c:=18154536960) (lo:=804238841) (mid:=804239909) (hi:=804245110) (u:=1068) (v:=5201) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155274240=804276353 :=
  positive_midpoint (a:=18154536960) (b:=18155274240) (c:=18156011520) (lo:=804245110) (mid:=804276353) (hi:=804307634) (u:=31243) (v:=31281) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154981818=804263962 :=
  positive_midpoint (a:=18154536960) (b:=18154981818) (c:=18155274240) (lo:=804245110) (mid:=804263962) (hi:=804276353) (u:=18852) (v:=12391) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154782720=804255438 :=
  positive_midpoint (a:=18154536960) (b:=18154782720) (c:=18154981818) (lo:=804245110) (mid:=804255438) (hi:=804263962) (u:=10328) (v:=8524) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154659840=804250268 :=
  positive_midpoint (a:=18154536960) (b:=18154659840) (c:=18154782720) (lo:=804245110) (mid:=804250268) (hi:=804255438) (u:=5158) (v:=5170) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18154905600=804260722 :=
  positive_midpoint (a:=18154782720) (b:=18154905600) (c:=18154981818) (lo:=804255438) (mid:=804260722) (hi:=804263962) (u:=5284) (v:=3240) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155047739=804266764 :=
  positive_midpoint (a:=18154981818) (b:=18155047739) (c:=18155274240) (lo:=804263962) (mid:=804266764) (hi:=804276353) (u:=2802) (v:=9589) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155028480=804265941 :=
  positive_midpoint (a:=18154981818) (b:=18155028480) (c:=18155047739) (lo:=804263962) (mid:=804265941) (hi:=804266764) (u:=1979) (v:=823) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155151360=804271154 :=
  positive_midpoint (a:=18155047739) (b:=18155151360) (c:=18155274240) (lo:=804266764) (mid:=804271154) (hi:=804276353) (u:=4390) (v:=5199) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155642880=804292037 :=
  positive_midpoint (a:=18155274240) (b:=18155642880) (c:=18156011520) (lo:=804276353) (mid:=804292037) (hi:=804307634) (u:=15684) (v:=15597) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155397120=804281575 :=
  positive_midpoint (a:=18155274240) (b:=18155397120) (c:=18155642880) (lo:=804276353) (mid:=804281575) (hi:=804292037) (u:=5222) (v:=10462) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155377351=804280736 :=
  positive_midpoint (a:=18155274240) (b:=18155377351) (c:=18155397120) (lo:=804276353) (mid:=804280736) (hi:=804281575) (u:=4383) (v:=839) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155520000=804286810 :=
  positive_midpoint (a:=18155397120) (b:=18155520000) (c:=18155642880) (lo:=804281575) (mid:=804286810) (hi:=804292037) (u:=5235) (v:=5227) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155772901=804297560 :=
  positive_midpoint (a:=18155642880) (b:=18155772901) (c:=18156011520) (lo:=804292037) (mid:=804297560) (hi:=804307634) (u:=5523) (v:=10074) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155765760=804297263 :=
  positive_midpoint (a:=18155642880) (b:=18155765760) (c:=18155772901) (lo:=804292037) (mid:=804297263) (hi:=804297560) (u:=5226) (v:=297) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18155888640=804302453 :=
  positive_midpoint (a:=18155772901) (b:=18155888640) (c:=18156011520) (lo:=804297560) (mid:=804302453) (hi:=804307634) (u:=4893) (v:=5181) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157619028=804375725 :=
  positive_midpoint (a:=18156011520) (b:=18157619028) (c:=18159083520) (lo:=804307634) (mid:=804375725) (hi:=804437535) (u:=68091) (v:=61810) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156827785=804342200 :=
  positive_midpoint (a:=18156011520) (b:=18156827785) (c:=18157619028) (lo:=804307634) (mid:=804342200) (hi:=804375725) (u:=34566) (v:=33525) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156503040=804328513 :=
  positive_midpoint (a:=18156011520) (b:=18156503040) (c:=18156827785) (lo:=804307634) (mid:=804328513) (hi:=804342200) (u:=20879) (v:=13687) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156257280=804318097 :=
  positive_midpoint (a:=18156011520) (b:=18156257280) (c:=18156503040) (lo:=804307634) (mid:=804318097) (hi:=804328513) (u:=10463) (v:=10416) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156134400=804312862 :=
  positive_midpoint (a:=18156011520) (b:=18156134400) (c:=18156257280) (lo:=804307634) (mid:=804312862) (hi:=804318097) (u:=5228) (v:=5235) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156380160=804323279 :=
  positive_midpoint (a:=18156257280) (b:=18156380160) (c:=18156503040) (lo:=804318097) (mid:=804323279) (hi:=804328513) (u:=5182) (v:=5234) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156629985=804333921 :=
  positive_midpoint (a:=18156503040) (b:=18156629985) (c:=18156827785) (lo:=804328513) (mid:=804333921) (hi:=804342200) (u:=5408) (v:=8279) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156625920=804333740 :=
  positive_midpoint (a:=18156503040) (b:=18156625920) (c:=18156629985) (lo:=804328513) (mid:=804333740) (hi:=804333921) (u:=5227) (v:=181) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156748800=804338947 :=
  positive_midpoint (a:=18156629985) (b:=18156748800) (c:=18156827785) (lo:=804333921) (mid:=804338947) (hi:=804342200) (u:=5026) (v:=3253) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157240320=804359667 :=
  positive_midpoint (a:=18156827785) (b:=18157240320) (c:=18157619028) (lo:=804342200) (mid:=804359667) (hi:=804375725) (u:=17467) (v:=16058) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156994560=804349252 :=
  positive_midpoint (a:=18156827785) (b:=18156994560) (c:=18157240320) (lo:=804342200) (mid:=804349252) (hi:=804359667) (u:=7052) (v:=10415) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18156871680=804344062 :=
  positive_midpoint (a:=18156827785) (b:=18156871680) (c:=18156994560) (lo:=804342200) (mid:=804344062) (hi:=804349252) (u:=1862) (v:=5190) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157117440=804354446 :=
  positive_midpoint (a:=18156994560) (b:=18157117440) (c:=18157240320) (lo:=804349252) (mid:=804354446) (hi:=804359667) (u:=5194) (v:=5221) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157486080=804370183 :=
  positive_midpoint (a:=18157240320) (b:=18157486080) (c:=18157619028) (lo:=804359667) (mid:=804370183) (hi:=804375725) (u:=10516) (v:=5542) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157363200=804364882 :=
  positive_midpoint (a:=18157240320) (b:=18157363200) (c:=18157486080) (lo:=804359667) (mid:=804364882) (hi:=804370183) (u:=5215) (v:=5301) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157608960=804375286 :=
  positive_midpoint (a:=18157486080) (b:=18157608960) (c:=18157619028) (lo:=804370183) (mid:=804375286) (hi:=804375725) (u:=5103) (v:=439) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158346240=804406465 :=
  positive_midpoint (a:=18157619028) (b:=18158346240) (c:=18159083520) (lo:=804375725) (mid:=804406465) (hi:=804437535) (u:=30740) (v:=31070) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158014676=804392570 :=
  positive_midpoint (a:=18157619028) (b:=18158014676) (c:=18158346240) (lo:=804375725) (mid:=804392570) (hi:=804406465) (u:=16845) (v:=13895) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157854720=804385846 :=
  positive_midpoint (a:=18157619028) (b:=18157854720) (c:=18158014676) (lo:=804375725) (mid:=804385846) (hi:=804392570) (u:=10121) (v:=6724) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157731840=804380600 :=
  positive_midpoint (a:=18157619028) (b:=18157731840) (c:=18157854720) (lo:=804375725) (mid:=804380600) (hi:=804385846) (u:=4875) (v:=5246) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18157977600=804391006 :=
  positive_midpoint (a:=18157854720) (b:=18157977600) (c:=18158014676) (lo:=804385846) (mid:=804391006) (hi:=804392570) (u:=5160) (v:=1564) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158146562=804398088 :=
  positive_midpoint (a:=18158014676) (b:=18158146562) (c:=18158346240) (lo:=804392570) (mid:=804398088) (hi:=804406465) (u:=5518) (v:=8377) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158100480=804396150 :=
  positive_midpoint (a:=18158014676) (b:=18158100480) (c:=18158146562) (lo:=804392570) (mid:=804396150) (hi:=804398088) (u:=3580) (v:=1938) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158223360=804401260 :=
  positive_midpoint (a:=18158146562) (b:=18158223360) (c:=18158346240) (lo:=804398088) (mid:=804401260) (hi:=804406465) (u:=3172) (v:=5205) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158714880=804421966 :=
  positive_midpoint (a:=18158346240) (b:=18158714880) (c:=18159083520) (lo:=804406465) (mid:=804421966) (hi:=804437535) (u:=15501) (v:=15569) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158592000=804416788 :=
  positive_midpoint (a:=18158346240) (b:=18158592000) (c:=18158714880) (lo:=804406465) (mid:=804416788) (hi:=804421966) (u:=10323) (v:=5178) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158469120=804411649 :=
  positive_midpoint (a:=18158346240) (b:=18158469120) (c:=18158592000) (lo:=804406465) (mid:=804411649) (hi:=804416788) (u:=5184) (v:=5139) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158608180=804417489 :=
  positive_midpoint (a:=18158592000) (b:=18158608180) (c:=18158714880) (lo:=804416788) (mid:=804417489) (hi:=804421966) (u:=701) (v:=4477) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158960640=804432363 :=
  positive_midpoint (a:=18158714880) (b:=18158960640) (c:=18159083520) (lo:=804421966) (mid:=804432363) (hi:=804437535) (u:=10397) (v:=5172) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18158837760=804427135 :=
  positive_midpoint (a:=18158714880) (b:=18158837760) (c:=18158960640) (lo:=804421966) (mid:=804427135) (hi:=804432363) (u:=5169) (v:=5228) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : Nat.count Nat.Prime 18159003870=804434223 :=
  positive_midpoint (a:=18158960640) (b:=18159003870) (c:=18159083520) (lo:=804432363) (mid:=804434223) (hi:=804437535) (u:=1860) (v:=3312) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank550861FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18153399859:ℕ).primeCounting=804197043 := c66 h0 h1
theorem rank550859FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18153465768:ℕ).primeCounting=804199824 := c68 h0 h1
theorem rank550843FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18153993061:ℕ).primeCounting=804222155 := c73 h0 h1
theorem rank550841FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18154058975:ℕ).primeCounting=804224958 := c75 h0 h1
theorem rank550831FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18154388551:ℕ).primeCounting=804238841 := c78 h0 h1
theorem rank550813FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18154981817:ℕ).primeCounting=804263962 := c84 h0 h1
theorem rank550811FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18155047738:ℕ).primeCounting=804266764 := c86 h0 h1
theorem rank550801FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18155377350:ℕ).primeCounting=804280736 := c89 h0 h1
theorem rank550789FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18155772900:ℕ).primeCounting=804297560 := c94 h0 h1
theorem rank550763FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18156629984:ℕ).primeCounting=804333921 := c102 h0 h1
theorem rank550757FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18156827784:ℕ).primeCounting=804342200 := c104 h0 h1
theorem rank550733FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18157619027:ℕ).primeCounting=804375725 := c112 h0 h1
theorem rank550721FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18158014675:ℕ).primeCounting=804392570 := c116 h0 h1
theorem rank550717FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18158146561:ℕ).primeCounting=804398088 := c118 h0 h1
theorem rank550703FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18158608179:ℕ).primeCounting=804417489 := c123 h0 h1
theorem rank550691FromCounts (h0 : Nat.count Nat.Prime 18147041280=803927634) (h1 : Nat.count Nat.Prime 18650357760=825222430) : (18159003869:ℕ).primeCounting=804434223 := c127 h0 h1
end ConfirmedCensus18147041280To18650357760
