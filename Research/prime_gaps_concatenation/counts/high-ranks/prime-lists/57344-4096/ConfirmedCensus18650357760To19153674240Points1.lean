module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c96 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659536236=825610189 :=
  positive_midpoint (a:=18656624640) (b:=18659536236) (c:=18662891520) (lo:=825487142) (mid:=825610189) (hi:=825752220) (u:=123047) (v:=142031) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658099200=825549461 :=
  positive_midpoint (a:=18656624640) (b:=18658099200) (c:=18659536236) (lo:=825487142) (mid:=825549461) (hi:=825610189) (u:=62319) (v:=60728) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657361920=825518179 :=
  positive_midpoint (a:=18656624640) (b:=18657361920) (c:=18658099200) (lo:=825487142) (mid:=825518179) (hi:=825549461) (u:=31037) (v:=31282) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656993280=825502704 :=
  positive_midpoint (a:=18656624640) (b:=18656993280) (c:=18657361920) (lo:=825487142) (mid:=825502704) (hi:=825518179) (u:=15562) (v:=15475) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656751226=825492475 :=
  positive_midpoint (a:=18656624640) (b:=18656751226) (c:=18656993280) (lo:=825487142) (mid:=825492475) (hi:=825502704) (u:=5333) (v:=10229) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656747520=825492310 :=
  positive_midpoint (a:=18656624640) (b:=18656747520) (c:=18656751226) (lo:=825487142) (mid:=825492310) (hi:=825492475) (u:=5168) (v:=165) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18656870400=825497518 :=
  positive_midpoint (a:=18656751226) (b:=18656870400) (c:=18656993280) (lo:=825492475) (mid:=825497518) (hi:=825502704) (u:=5043) (v:=5186) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657116160=825507867 :=
  positive_midpoint (a:=18656993280) (b:=18657116160) (c:=18657361920) (lo:=825502704) (mid:=825507867) (hi:=825518179) (u:=5163) (v:=10312) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657029689=825504235 :=
  positive_midpoint (a:=18656993280) (b:=18657029689) (c:=18657116160) (lo:=825502704) (mid:=825504235) (hi:=825507867) (u:=1531) (v:=3632) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657239040=825513032 :=
  positive_midpoint (a:=18657116160) (b:=18657239040) (c:=18657361920) (lo:=825507867) (mid:=825513032) (hi:=825518179) (u:=5165) (v:=5147) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657730560=825533835 :=
  positive_midpoint (a:=18657361920) (b:=18657730560) (c:=18658099200) (lo:=825518179) (mid:=825533835) (hi:=825549461) (u:=15656) (v:=15626) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657607680=825528579 :=
  positive_midpoint (a:=18657361920) (b:=18657607680) (c:=18657730560) (lo:=825518179) (mid:=825528579) (hi:=825533835) (u:=10400) (v:=5256) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657484800=825523386 :=
  positive_midpoint (a:=18657361920) (b:=18657484800) (c:=18657607680) (lo:=825518179) (mid:=825523386) (hi:=825528579) (u:=5207) (v:=5193) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657656263=825530638 :=
  positive_midpoint (a:=18657607680) (b:=18657656263) (c:=18657730560) (lo:=825528579) (mid:=825530638) (hi:=825533835) (u:=2059) (v:=3197) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657865130=825539592 :=
  positive_midpoint (a:=18657730560) (b:=18657865130) (c:=18658099200) (lo:=825533835) (mid:=825539592) (hi:=825549461) (u:=5757) (v:=9869) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657853440=825539095 :=
  positive_midpoint (a:=18657730560) (b:=18657853440) (c:=18657865130) (lo:=825533835) (mid:=825539095) (hi:=825539592) (u:=5260) (v:=497) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18657976320=825544248 :=
  positive_midpoint (a:=18657865130) (b:=18657976320) (c:=18658099200) (lo:=825539592) (mid:=825544248) (hi:=825549461) (u:=4656) (v:=5213) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658836480=825580685 :=
  positive_midpoint (a:=18658099200) (b:=18658836480) (c:=18659536236) (lo:=825549461) (mid:=825580685) (hi:=825610189) (u:=31224) (v:=29504) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658467840=825565022 :=
  positive_midpoint (a:=18658099200) (b:=18658467840) (c:=18658836480) (lo:=825549461) (mid:=825565022) (hi:=825580685) (u:=15561) (v:=15663) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658222080=825554678 :=
  positive_midpoint (a:=18658099200) (b:=18658222080) (c:=18658467840) (lo:=825549461) (mid:=825554678) (hi:=825565022) (u:=5217) (v:=10344) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658213253=825554311 :=
  positive_midpoint (a:=18658099200) (b:=18658213253) (c:=18658222080) (lo:=825549461) (mid:=825554311) (hi:=825554678) (u:=4850) (v:=367) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658344960=825559893 :=
  positive_midpoint (a:=18658222080) (b:=18658344960) (c:=18658467840) (lo:=825554678) (mid:=825559893) (hi:=825565022) (u:=5215) (v:=5129) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658700646=825574892 :=
  positive_midpoint (a:=18658467840) (b:=18658700646) (c:=18658836480) (lo:=825565022) (mid:=825574892) (hi:=825580685) (u:=9870) (v:=5793) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658590720=825570182 :=
  positive_midpoint (a:=18658467840) (b:=18658590720) (c:=18658700646) (lo:=825565022) (mid:=825570182) (hi:=825574892) (u:=5160) (v:=4710) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658713600=825575437 :=
  positive_midpoint (a:=18658700646) (b:=18658713600) (c:=18658836480) (lo:=825574892) (mid:=825575437) (hi:=825580685) (u:=545) (v:=5248) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659082240=825591075 :=
  positive_midpoint (a:=18658836480) (b:=18659082240) (c:=18659536236) (lo:=825580685) (mid:=825591075) (hi:=825610189) (u:=10390) (v:=19114) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658909537=825583774 :=
  positive_midpoint (a:=18658836480) (b:=18658909537) (c:=18659082240) (lo:=825580685) (mid:=825583774) (hi:=825591075) (u:=3089) (v:=7301) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658839906=825580821 :=
  positive_midpoint (a:=18658836480) (b:=18658839906) (c:=18658909537) (lo:=825580685) (mid:=825580821) (hi:=825583774) (u:=136) (v:=2953) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18658959360=825585877 :=
  positive_midpoint (a:=18658909537) (b:=18658959360) (c:=18659082240) (lo:=825583774) (mid:=825585877) (hi:=825591075) (u:=2103) (v:=5198) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659328000=825601389 :=
  positive_midpoint (a:=18659082240) (b:=18659328000) (c:=18659536236) (lo:=825591075) (mid:=825601389) (hi:=825610189) (u:=10314) (v:=8800) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659205120=825596208 :=
  positive_midpoint (a:=18659082240) (b:=18659205120) (c:=18659328000) (lo:=825591075) (mid:=825596208) (hi:=825601389) (u:=5133) (v:=5181) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659450880=825606585 :=
  positive_midpoint (a:=18659328000) (b:=18659450880) (c:=18659536236) (lo:=825601389) (mid:=825606585) (hi:=825610189) (u:=5196) (v:=3604) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661294080=825684913 :=
  positive_midpoint (a:=18659536236) (b:=18661294080) (c:=18662891520) (lo:=825610189) (mid:=825684913) (hi:=825752220) (u:=74724) (v:=67307) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660433920=825648453 :=
  positive_midpoint (a:=18659536236) (b:=18660433920) (c:=18661294080) (lo:=825610189) (mid:=825648453) (hi:=825684913) (u:=38264) (v:=36460) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659942400=825627542 :=
  positive_midpoint (a:=18659536236) (b:=18659942400) (c:=18660433920) (lo:=825610189) (mid:=825627542) (hi:=825648453) (u:=17353) (v:=20911) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659696640=825617108 :=
  positive_midpoint (a:=18659536236) (b:=18659696640) (c:=18659942400) (lo:=825610189) (mid:=825617108) (hi:=825627542) (u:=6919) (v:=10434) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659573760=825611797 :=
  positive_midpoint (a:=18659536236) (b:=18659573760) (c:=18659696640) (lo:=825610189) (mid:=825611797) (hi:=825617108) (u:=1608) (v:=5311) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18659819520=825622304 :=
  positive_midpoint (a:=18659696640) (b:=18659819520) (c:=18659942400) (lo:=825617108) (mid:=825622304) (hi:=825627542) (u:=5196) (v:=5238) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660188160=825638021 :=
  positive_midpoint (a:=18659942400) (b:=18660188160) (c:=18660433920) (lo:=825627542) (mid:=825638021) (hi:=825648453) (u:=10479) (v:=10432) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660065280=825632823 :=
  positive_midpoint (a:=18659942400) (b:=18660065280) (c:=18660188160) (lo:=825627542) (mid:=825632823) (hi:=825638021) (u:=5281) (v:=5198) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660311040=825643294 :=
  positive_midpoint (a:=18660188160) (b:=18660311040) (c:=18660433920) (lo:=825638021) (mid:=825643294) (hi:=825648453) (u:=5273) (v:=5159) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660925440=825669334 :=
  positive_midpoint (a:=18660433920) (b:=18660925440) (c:=18661294080) (lo:=825648453) (mid:=825669334) (hi:=825684913) (u:=20881) (v:=15579) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660679680=825658915 :=
  positive_midpoint (a:=18660433920) (b:=18660679680) (c:=18660925440) (lo:=825648453) (mid:=825658915) (hi:=825669334) (u:=10462) (v:=10419) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660556800=825653667 :=
  positive_midpoint (a:=18660433920) (b:=18660556800) (c:=18660679680) (lo:=825648453) (mid:=825653667) (hi:=825658915) (u:=5214) (v:=5248) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660802560=825664141 :=
  positive_midpoint (a:=18660679680) (b:=18660802560) (c:=18660925440) (lo:=825658915) (mid:=825664141) (hi:=825669334) (u:=5226) (v:=5193) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661048320=825674541 :=
  positive_midpoint (a:=18660925440) (b:=18661048320) (c:=18661294080) (lo:=825669334) (mid:=825674541) (hi:=825684913) (u:=5207) (v:=10372) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18660929054=825669491 :=
  positive_midpoint (a:=18660925440) (b:=18660929054) (c:=18661048320) (lo:=825669334) (mid:=825669491) (hi:=825674541) (u:=157) (v:=5050) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661171200=825679715 :=
  positive_midpoint (a:=18661048320) (b:=18661171200) (c:=18661294080) (lo:=825674541) (mid:=825679715) (hi:=825684913) (u:=5174) (v:=5198) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661973803=825713515 :=
  positive_midpoint (a:=18661294080) (b:=18661973803) (c:=18662891520) (lo:=825684913) (mid:=825713515) (hi:=825752220) (u:=28602) (v:=38705) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661625540=825698882 :=
  positive_midpoint (a:=18661294080) (b:=18661625540) (c:=18661973803) (lo:=825684913) (mid:=825698882) (hi:=825713515) (u:=13969) (v:=14633) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661539840=825695276 :=
  positive_midpoint (a:=18661294080) (b:=18661539840) (c:=18661625540) (lo:=825684913) (mid:=825695276) (hi:=825698882) (u:=10363) (v:=3606) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661416960=825690119 :=
  positive_midpoint (a:=18661294080) (b:=18661416960) (c:=18661539840) (lo:=825684913) (mid:=825690119) (hi:=825695276) (u:=5206) (v:=5157) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661555889=825695970 :=
  positive_midpoint (a:=18661539840) (b:=18661555889) (c:=18661625540) (lo:=825695276) (mid:=825695970) (hi:=825698882) (u:=694) (v:=2912) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661785600=825705680 :=
  positive_midpoint (a:=18661625540) (b:=18661785600) (c:=18661973803) (lo:=825698882) (mid:=825705680) (hi:=825713515) (u:=6798) (v:=7835) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661662720=825700479 :=
  positive_midpoint (a:=18661625540) (b:=18661662720) (c:=18661785600) (lo:=825698882) (mid:=825700479) (hi:=825705680) (u:=1597) (v:=5201) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18661908480=825710782 :=
  positive_midpoint (a:=18661785600) (b:=18661908480) (c:=18661973803) (lo:=825705680) (mid:=825710782) (hi:=825713515) (u:=5102) (v:=2733) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662400000=825731575 :=
  positive_midpoint (a:=18661973803) (b:=18662400000) (c:=18662891520) (lo:=825713515) (mid:=825731575) (hi:=825752220) (u:=18060) (v:=20645) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662154240=825721141 :=
  positive_midpoint (a:=18661973803) (b:=18662154240) (c:=18662400000) (lo:=825713515) (mid:=825721141) (hi:=825731575) (u:=7626) (v:=10434) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662031360=825715919 :=
  positive_midpoint (a:=18661973803) (b:=18662031360) (c:=18662154240) (lo:=825713515) (mid:=825715919) (hi:=825721141) (u:=2404) (v:=5222) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662277120=825726345 :=
  positive_midpoint (a:=18662154240) (b:=18662277120) (c:=18662400000) (lo:=825721141) (mid:=825726345) (hi:=825731575) (u:=5204) (v:=5230) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662645760=825741866 :=
  positive_midpoint (a:=18662400000) (b:=18662645760) (c:=18662891520) (lo:=825731575) (mid:=825741866) (hi:=825752220) (u:=10291) (v:=10354) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662522880=825736701 :=
  positive_midpoint (a:=18662400000) (b:=18662522880) (c:=18662645760) (lo:=825731575) (mid:=825736701) (hi:=825741866) (u:=5126) (v:=5165) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18662768640=825747009 :=
  positive_midpoint (a:=18662645760) (b:=18662768640) (c:=18662891520) (lo:=825741866) (mid:=825747009) (hi:=825752220) (u:=5143) (v:=5211) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank535999FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18656751225:ℕ).primeCounting=825492475 := c66 h0 h1
theorem rank535991FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18657029688:ℕ).primeCounting=825504235 := c69 h0 h1
theorem rank535973FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18657656262:ℕ).primeCounting=825530638 := c75 h0 h1
theorem rank535967FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18657865129:ℕ).primeCounting=825539592 := c78 h0 h1
theorem rank535957FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18658213252:ℕ).primeCounting=825554311 := c81 h0 h1
theorem rank535943FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18658700645:ℕ).primeCounting=825574892 := c86 h0 h1
theorem rank535939FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18658839905:ℕ).primeCounting=825580821 := c89 h0 h1
theorem rank535937FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18658909536:ℕ).primeCounting=825583774 := c90 h0 h1
theorem rank535919FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18659536235:ℕ).primeCounting=825610189 := c96 h0 h1
theorem rank535879FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18660929053:ℕ).primeCounting=825669491 := c109 h0 h1
theorem rank535861FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18661555888:ℕ).primeCounting=825695970 := c115 h0 h1
theorem rank535859FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18661625539:ℕ).primeCounting=825698882 := c116 h0 h1
theorem rank535849FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18661973802:ℕ).primeCounting=825713515 := c120 h0 h1
end ConfirmedCensus18650357760To19153674240
