module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c96 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135252480=675952417 :=
  positive_midpoint (a:=15132782601) (b:=15135252480) (c:=15137955840) (lo:=675847020) (mid:=675952417) (hi:=676068186) (u:=105397) (v:=115769) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133900800=675894688 :=
  positive_midpoint (a:=15132782601) (b:=15133900800) (c:=15135252480) (lo:=675847020) (mid:=675894688) (hi:=675952417) (u:=47668) (v:=57729) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133286400=675868497 :=
  positive_midpoint (a:=15132782601) (b:=15133286400) (c:=15133900800) (lo:=675847020) (mid:=675868497) (hi:=675894688) (u:=21477) (v:=26191) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132965805=675854835 :=
  positive_midpoint (a:=15132782601) (b:=15132965805) (c:=15133286400) (lo:=675847020) (mid:=675854835) (hi:=675868497) (u:=7815) (v:=13662) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132917760=675852843 :=
  positive_midpoint (a:=15132782601) (b:=15132917760) (c:=15132965805) (lo:=675847020) (mid:=675852843) (hi:=675854835) (u:=5823) (v:=1992) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132794880=675847532 :=
  positive_midpoint (a:=15132782601) (b:=15132794880) (c:=15132917760) (lo:=675847020) (mid:=675847532) (hi:=675852843) (u:=512) (v:=5311) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15132920003=675852939 :=
  positive_midpoint (a:=15132917760) (b:=15132920003) (c:=15132965805) (lo:=675852843) (mid:=675852939) (hi:=675854835) (u:=96) (v:=1896) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133163520=675863258 :=
  positive_midpoint (a:=15132965805) (b:=15133163520) (c:=15133286400) (lo:=675854835) (mid:=675863258) (hi:=675868497) (u:=8423) (v:=5239) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133040640=675858024 :=
  positive_midpoint (a:=15132965805) (b:=15133040640) (c:=15133163520) (lo:=675854835) (mid:=675858024) (hi:=675863258) (u:=3189) (v:=5234) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133194815=675864574 :=
  positive_midpoint (a:=15133163520) (b:=15133194815) (c:=15133286400) (lo:=675863258) (mid:=675864574) (hi:=675868497) (u:=1316) (v:=3923) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133532160=675879018 :=
  positive_midpoint (a:=15133286400) (b:=15133532160) (c:=15133900800) (lo:=675868497) (mid:=675879018) (hi:=675894688) (u:=10521) (v:=15670) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133409280=675873789 :=
  positive_midpoint (a:=15133286400) (b:=15133409280) (c:=15133532160) (lo:=675868497) (mid:=675873789) (hi:=675879018) (u:=5292) (v:=5229) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133378028=675872422 :=
  positive_midpoint (a:=15133286400) (b:=15133378028) (c:=15133409280) (lo:=675868497) (mid:=675872422) (hi:=675873789) (u:=3925) (v:=1367) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133469636=675876334 :=
  positive_midpoint (a:=15133409280) (b:=15133469636) (c:=15133532160) (lo:=675873789) (mid:=675876334) (hi:=675879018) (u:=2545) (v:=2684) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133777920=675889435 :=
  positive_midpoint (a:=15133532160) (b:=15133777920) (c:=15133900800) (lo:=675879018) (mid:=675889435) (hi:=675894688) (u:=10417) (v:=5253) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133655040=675884227 :=
  positive_midpoint (a:=15133532160) (b:=15133655040) (c:=15133777920) (lo:=675879018) (mid:=675884227) (hi:=675889435) (u:=5209) (v:=5208) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15133881887=675893860 :=
  positive_midpoint (a:=15133777920) (b:=15133881887) (c:=15133900800) (lo:=675889435) (mid:=675893860) (hi:=675894688) (u:=4425) (v:=828) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134706455=675929094 :=
  positive_midpoint (a:=15133900800) (b:=15134706455) (c:=15135252480) (lo:=675894688) (mid:=675929094) (hi:=675952417) (u:=34406) (v:=23323) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134269440=675910402 :=
  positive_midpoint (a:=15133900800) (b:=15134269440) (c:=15134706455) (lo:=675894688) (mid:=675910402) (hi:=675929094) (u:=15714) (v:=18692) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134146560=675905077 :=
  positive_midpoint (a:=15133900800) (b:=15134146560) (c:=15134269440) (lo:=675894688) (mid:=675905077) (hi:=675910402) (u:=10389) (v:=5325) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134023680=675899861 :=
  positive_midpoint (a:=15133900800) (b:=15134023680) (c:=15134146560) (lo:=675894688) (mid:=675899861) (hi:=675905077) (u:=5173) (v:=5216) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134156733=675905508 :=
  positive_midpoint (a:=15134146560) (b:=15134156733) (c:=15134269440) (lo:=675905077) (mid:=675905508) (hi:=675910402) (u:=431) (v:=4894) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134515200=675920928 :=
  positive_midpoint (a:=15134269440) (b:=15134515200) (c:=15134706455) (lo:=675910402) (mid:=675920928) (hi:=675929094) (u:=10526) (v:=8166) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134392320=675915635 :=
  positive_midpoint (a:=15134269440) (b:=15134392320) (c:=15134515200) (lo:=675910402) (mid:=675915635) (hi:=675920928) (u:=5233) (v:=5293) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134638080=675926151 :=
  positive_midpoint (a:=15134515200) (b:=15134638080) (c:=15134706455) (lo:=675920928) (mid:=675926151) (hi:=675929094) (u:=5223) (v:=2943) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134883840=675936559 :=
  positive_midpoint (a:=15134706455) (b:=15134883840) (c:=15135252480) (lo:=675929094) (mid:=675936559) (hi:=675952417) (u:=7465) (v:=15858) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134760960=675931380 :=
  positive_midpoint (a:=15134706455) (b:=15134760960) (c:=15134883840) (lo:=675929094) (mid:=675931380) (hi:=675936559) (u:=2286) (v:=5179) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134752267=675931027 :=
  positive_midpoint (a:=15134706455) (b:=15134752267) (c:=15134760960) (lo:=675929094) (mid:=675931027) (hi:=675931380) (u:=1933) (v:=353) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15134843892=675934878 :=
  positive_midpoint (a:=15134760960) (b:=15134843892) (c:=15134883840) (lo:=675931380) (mid:=675934878) (hi:=675936559) (u:=3498) (v:=1681) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135027145=675942693 :=
  positive_midpoint (a:=15134883840) (b:=15135027145) (c:=15135252480) (lo:=675936559) (mid:=675942693) (hi:=675952417) (u:=6134) (v:=9724) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135006720=675941871 :=
  positive_midpoint (a:=15134883840) (b:=15135006720) (c:=15135027145) (lo:=675936559) (mid:=675941871) (hi:=675942693) (u:=5312) (v:=822) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135129600=675947104 :=
  positive_midpoint (a:=15135027145) (b:=15135129600) (c:=15135252480) (lo:=675942693) (mid:=675947104) (hi:=675952417) (u:=4411) (v:=5313) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136768270=676017344 :=
  positive_midpoint (a:=15135252480) (b:=15136768270) (c:=15137955840) (lo:=675952417) (mid:=676017344) (hi:=676068186) (u:=64927) (v:=50842) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136112640=675989186 :=
  positive_midpoint (a:=15135252480) (b:=15136112640) (c:=15136768270) (lo:=675952417) (mid:=675989186) (hi:=676017344) (u:=36769) (v:=28158) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135744000=675973589 :=
  positive_midpoint (a:=15135252480) (b:=15135744000) (c:=15136112640) (lo:=675952417) (mid:=675973589) (hi:=675989186) (u:=21172) (v:=15597) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135498240=675962973 :=
  positive_midpoint (a:=15135252480) (b:=15135498240) (c:=15135744000) (lo:=675952417) (mid:=675962973) (hi:=675973589) (u:=10556) (v:=10616) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135375360=675957668 :=
  positive_midpoint (a:=15135252480) (b:=15135375360) (c:=15135498240) (lo:=675952417) (mid:=675957668) (hi:=675962973) (u:=5251) (v:=5305) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135621120=675968329 :=
  positive_midpoint (a:=15135498240) (b:=15135621120) (c:=15135744000) (lo:=675962973) (mid:=675968329) (hi:=675973589) (u:=5356) (v:=5260) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135866880=675978861 :=
  positive_midpoint (a:=15135744000) (b:=15135866880) (c:=15136112640) (lo:=675973589) (mid:=675978861) (hi:=675989186) (u:=5272) (v:=10325) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135851839=675978233 :=
  positive_midpoint (a:=15135744000) (b:=15135851839) (c:=15135866880) (lo:=675973589) (mid:=675978233) (hi:=675978861) (u:=4644) (v:=628) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15135989760=675984016 :=
  positive_midpoint (a:=15135866880) (b:=15135989760) (c:=15136112640) (lo:=675978861) (mid:=675984016) (hi:=675989186) (u:=5155) (v:=5170) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136401684=676001541 :=
  positive_midpoint (a:=15136112640) (b:=15136401684) (c:=15136768270) (lo:=675989186) (mid:=676001541) (hi:=676017344) (u:=12355) (v:=15803) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136355862=675999559 :=
  positive_midpoint (a:=15136112640) (b:=15136355862) (c:=15136401684) (lo:=675989186) (mid:=675999559) (hi:=676001541) (u:=10373) (v:=1982) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136235520=675994447 :=
  positive_midpoint (a:=15136112640) (b:=15136235520) (c:=15136355862) (lo:=675989186) (mid:=675994447) (hi:=675999559) (u:=5261) (v:=5112) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136358400=675999667 :=
  positive_midpoint (a:=15136355862) (b:=15136358400) (c:=15136401684) (lo:=675999559) (mid:=675999667) (hi:=676001541) (u:=108) (v:=1874) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136604160=676010190 :=
  positive_midpoint (a:=15136401684) (b:=15136604160) (c:=15136768270) (lo:=676001541) (mid:=676010190) (hi:=676017344) (u:=8649) (v:=7154) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136481280=676004967 :=
  positive_midpoint (a:=15136401684) (b:=15136481280) (c:=15136604160) (lo:=676001541) (mid:=676004967) (hi:=676010190) (u:=3426) (v:=5223) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136727040=676015559 :=
  positive_midpoint (a:=15136604160) (b:=15136727040) (c:=15136768270) (lo:=676010190) (mid:=676015559) (hi:=676017344) (u:=5369) (v:=1785) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137464320=676047233 :=
  positive_midpoint (a:=15136768270) (b:=15137464320) (c:=15137955840) (lo:=676017344) (mid:=676047233) (hi:=676068186) (u:=29889) (v:=20953) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137218560=676036679 :=
  positive_midpoint (a:=15136768270) (b:=15137218560) (c:=15137464320) (lo:=676017344) (mid:=676036679) (hi:=676047233) (u:=19335) (v:=10554) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136972800=676026112 :=
  positive_midpoint (a:=15136768270) (b:=15136972800) (c:=15137218560) (lo:=676017344) (mid:=676026112) (hi:=676036679) (u:=8768) (v:=10567) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15136849920=676020841 :=
  positive_midpoint (a:=15136768270) (b:=15136849920) (c:=15136972800) (lo:=676017344) (mid:=676020841) (hi:=676026112) (u:=3497) (v:=5271) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137095680=676031417 :=
  positive_midpoint (a:=15136972800) (b:=15137095680) (c:=15137218560) (lo:=676026112) (mid:=676031417) (hi:=676036679) (u:=5305) (v:=5262) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137341440=676041952 :=
  positive_midpoint (a:=15137218560) (b:=15137341440) (c:=15137464320) (lo:=676036679) (mid:=676041952) (hi:=676047233) (u:=5273) (v:=5281) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137318182=676040924 :=
  positive_midpoint (a:=15137218560) (b:=15137318182) (c:=15137341440) (lo:=676036679) (mid:=676040924) (hi:=676041952) (u:=4245) (v:=1028) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137364010=676042929 :=
  positive_midpoint (a:=15137341440) (b:=15137364010) (c:=15137464320) (lo:=676041952) (mid:=676042929) (hi:=676047233) (u:=977) (v:=4304) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137730643=676058545 :=
  positive_midpoint (a:=15137464320) (b:=15137730643) (c:=15137955840) (lo:=676047233) (mid:=676058545) (hi:=676068186) (u:=11312) (v:=9641) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137593153=676052733 :=
  positive_midpoint (a:=15137464320) (b:=15137593153) (c:=15137730643) (lo:=676047233) (mid:=676052733) (hi:=676058545) (u:=5500) (v:=5812) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137587200=676052470 :=
  positive_midpoint (a:=15137464320) (b:=15137587200) (c:=15137593153) (lo:=676047233) (mid:=676052470) (hi:=676052733) (u:=5237) (v:=263) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137710080=676057694 :=
  positive_midpoint (a:=15137593153) (b:=15137710080) (c:=15137730643) (lo:=676052733) (mid:=676057694) (hi:=676058545) (u:=4961) (v:=851) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137832960=676062921 :=
  positive_midpoint (a:=15137730643) (b:=15137832960) (c:=15137955840) (lo:=676058545) (mid:=676062921) (hi:=676068186) (u:=4376) (v:=5265) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137776473=676060513 :=
  positive_midpoint (a:=15137730643) (b:=15137776473) (c:=15137832960) (lo:=676058545) (mid:=676060513) (hi:=676062921) (u:=1968) (v:=2408) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15137913966=676066401 :=
  positive_midpoint (a:=15137832960) (b:=15137913966) (c:=15137955840) (lo:=676062921) (mid:=676066401) (hi:=676068186) (u:=3480) (v:=1785) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank660817FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15132782600:ℕ).primeCounting=675847020 := c64 h0 h1
theorem rank660811FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15132920002:ℕ).primeCounting=675852939 := c67 h0 h1
theorem rank660809FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15132965804:ℕ).primeCounting=675854835 := c68 h0 h1
theorem rank660799FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15133194814:ℕ).primeCounting=675864574 := c71 h0 h1
theorem rank660791FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15133378027:ℕ).primeCounting=675872422 := c73 h0 h1
theorem rank660787FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15133469635:ℕ).primeCounting=675876334 := c75 h0 h1
theorem rank660769FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15133881886:ℕ).primeCounting=675893860 := c79 h0 h1
theorem rank660757FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15134156732:ℕ).primeCounting=675905508 := c83 h0 h1
theorem rank660733FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15134706454:ℕ).primeCounting=675929094 := c88 h0 h1
theorem rank660731FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15134752266:ℕ).primeCounting=675931027 := c89 h0 h1
theorem rank660727FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15134843891:ℕ).primeCounting=675934878 := c91 h0 h1
theorem rank660719FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15135027144:ℕ).primeCounting=675942693 := c94 h0 h1
theorem rank660683FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15135851838:ℕ).primeCounting=675978233 := c101 h0 h1
theorem rank660661FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15136355861:ℕ).primeCounting=675999559 := c106 h0 h1
theorem rank660659FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15136401683:ℕ).primeCounting=676001541 := c108 h0 h1
theorem rank660643FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15136768269:ℕ).primeCounting=676017344 := c112 h0 h1
theorem rank660619FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15137318181:ℕ).primeCounting=676040924 := c117 h0 h1
theorem rank660617FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15137364009:ℕ).primeCounting=676042929 := c119 h0 h1
theorem rank660607FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15137593152:ℕ).primeCounting=676052733 := c122 h0 h1
theorem rank660601FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15137730642:ℕ).primeCounting=676058545 := c124 h0 h1
theorem rank660599FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15137776472:ℕ).primeCounting=676060513 := c125 h0 h1
theorem rank660593FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15137913965:ℕ).primeCounting=676066401 := c127 h0 h1
end ConfirmedCensus15127142400To15630458880
