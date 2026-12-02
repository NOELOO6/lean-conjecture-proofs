module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c4128 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571217920=906276119 :=
  positive_midpoint (a:=20568023040) (b:=20571217920) (c:=20574395988) (lo:=906141619) (mid:=906276119) (hi:=906410009) (u:=134500) (v:=133890) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569620480=906208982 :=
  positive_midpoint (a:=20568023040) (b:=20569620480) (c:=20571217920) (lo:=906141619) (mid:=906208982) (hi:=906276119) (u:=67363) (v:=67137) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568760320=906172703 :=
  positive_midpoint (a:=20568023040) (b:=20568760320) (c:=20569620480) (lo:=906141619) (mid:=906172703) (hi:=906208982) (u:=31084) (v:=36279) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568471413=906160546 :=
  positive_midpoint (a:=20568023040) (b:=20568471413) (c:=20568760320) (lo:=906141619) (mid:=906160546) (hi:=906172703) (u:=18927) (v:=12157) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568268800=906152001 :=
  positive_midpoint (a:=20568023040) (b:=20568268800) (c:=20568471413) (lo:=906141619) (mid:=906152001) (hi:=906160546) (u:=10382) (v:=8545) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568145920=906146814 :=
  positive_midpoint (a:=20568023040) (b:=20568145920) (c:=20568268800) (lo:=906141619) (mid:=906146814) (hi:=906152001) (u:=5195) (v:=5187) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568391680=906157156 :=
  positive_midpoint (a:=20568268800) (b:=20568391680) (c:=20568471413) (lo:=906152001) (mid:=906157156) (hi:=906160546) (u:=5155) (v:=3390) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568556026=906164077 :=
  positive_midpoint (a:=20568471413) (b:=20568556026) (c:=20568760320) (lo:=906160546) (mid:=906164077) (hi:=906172703) (u:=3531) (v:=8626) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568514560=906162366 :=
  positive_midpoint (a:=20568471413) (b:=20568514560) (c:=20568556026) (lo:=906160546) (mid:=906162366) (hi:=906164077) (u:=1820) (v:=1711) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568637440=906167458 :=
  positive_midpoint (a:=20568556026) (b:=20568637440) (c:=20568760320) (lo:=906164077) (mid:=906167458) (hi:=906172703) (u:=3381) (v:=5245) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569232953=906192683 :=
  positive_midpoint (a:=20568760320) (b:=20569232953) (c:=20569620480) (lo:=906172703) (mid:=906192683) (hi:=906208982) (u:=19980) (v:=16299) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569006080=906183105 :=
  positive_midpoint (a:=20568760320) (b:=20569006080) (c:=20569232953) (lo:=906172703) (mid:=906183105) (hi:=906192683) (u:=10402) (v:=9578) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20568883200=906177883 :=
  positive_midpoint (a:=20568760320) (b:=20568883200) (c:=20569006080) (lo:=906172703) (mid:=906177883) (hi:=906183105) (u:=5180) (v:=5222) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569128960=906188285 :=
  positive_midpoint (a:=20569006080) (b:=20569128960) (c:=20569232953) (lo:=906183105) (mid:=906188285) (hi:=906192683) (u:=5180) (v:=4398) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569374720=906198693 :=
  positive_midpoint (a:=20569232953) (b:=20569374720) (c:=20569620480) (lo:=906192683) (mid:=906198693) (hi:=906208982) (u:=6010) (v:=10289) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569251840=906193465 :=
  positive_midpoint (a:=20569232953) (b:=20569251840) (c:=20569374720) (lo:=906192683) (mid:=906193465) (hi:=906198693) (u:=782) (v:=5228) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569497600=906203786 :=
  positive_midpoint (a:=20569374720) (b:=20569497600) (c:=20569620480) (lo:=906198693) (mid:=906203786) (hi:=906208982) (u:=5093) (v:=5196) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570480640=906245153 :=
  positive_midpoint (a:=20569620480) (b:=20570480640) (c:=20571217920) (lo:=906208982) (mid:=906245153) (hi:=906276119) (u:=36171) (v:=30966) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570112000=906229578 :=
  positive_midpoint (a:=20569620480) (b:=20570112000) (c:=20570480640) (lo:=906208982) (mid:=906229578) (hi:=906245153) (u:=20596) (v:=15575) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569866240=906219248 :=
  positive_midpoint (a:=20569620480) (b:=20569866240) (c:=20570112000) (lo:=906208982) (mid:=906219248) (hi:=906229578) (u:=10266) (v:=10330) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569743360=906214143 :=
  positive_midpoint (a:=20569620480) (b:=20569743360) (c:=20569866240) (lo:=906208982) (mid:=906214143) (hi:=906219248) (u:=5161) (v:=5105) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20569989120=906224387 :=
  positive_midpoint (a:=20569866240) (b:=20569989120) (c:=20570112000) (lo:=906219248) (mid:=906224387) (hi:=906229578) (u:=5139) (v:=5191) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570248427=906235385 :=
  positive_midpoint (a:=20570112000) (b:=20570248427) (c:=20570480640) (lo:=906229578) (mid:=906235385) (hi:=906245153) (u:=5807) (v:=9768) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570234880=906234816 :=
  positive_midpoint (a:=20570112000) (b:=20570234880) (c:=20570248427) (lo:=906229578) (mid:=906234816) (hi:=906235385) (u:=5238) (v:=569) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570357760=906240015 :=
  positive_midpoint (a:=20570248427) (b:=20570357760) (c:=20570480640) (lo:=906235385) (mid:=906240015) (hi:=906245153) (u:=4630) (v:=5138) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570849280=906260586 :=
  positive_midpoint (a:=20570480640) (b:=20570849280) (c:=20571217920) (lo:=906245153) (mid:=906260586) (hi:=906276119) (u:=15433) (v:=15533) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570603520=906250258 :=
  positive_midpoint (a:=20570480640) (b:=20570603520) (c:=20570849280) (lo:=906245153) (mid:=906250258) (hi:=906260586) (u:=5105) (v:=10328) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570502312=906246047 :=
  positive_midpoint (a:=20570480640) (b:=20570502312) (c:=20570603520) (lo:=906245153) (mid:=906246047) (hi:=906250258) (u:=894) (v:=4211) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570726400=906255425 :=
  positive_midpoint (a:=20570603520) (b:=20570726400) (c:=20570849280) (lo:=906250258) (mid:=906255425) (hi:=906260586) (u:=5167) (v:=5161) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571094732=906270906 :=
  positive_midpoint (a:=20570849280) (b:=20571094732) (c:=20571217920) (lo:=906260586) (mid:=906270906) (hi:=906276119) (u:=10320) (v:=5213) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20570972160=906265726 :=
  positive_midpoint (a:=20570849280) (b:=20570972160) (c:=20571094732) (lo:=906260586) (mid:=906265726) (hi:=906270906) (u:=5140) (v:=5180) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571095040=906270919 :=
  positive_midpoint (a:=20571094732) (b:=20571095040) (c:=20571217920) (lo:=906270906) (mid:=906270919) (hi:=906276119) (u:=13) (v:=5200) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572938240=906348451 :=
  positive_midpoint (a:=20571217920) (b:=20572938240) (c:=20574395988) (lo:=906276119) (mid:=906348451) (hi:=906410009) (u:=72332) (v:=61558) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572078080=906312235 :=
  positive_midpoint (a:=20571217920) (b:=20572078080) (c:=20572938240) (lo:=906276119) (mid:=906312235) (hi:=906348451) (u:=36116) (v:=36216) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571709440=906296829 :=
  positive_midpoint (a:=20571217920) (b:=20571709440) (c:=20572078080) (lo:=906276119) (mid:=906296829) (hi:=906312235) (u:=20710) (v:=15406) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571463680=906286386 :=
  positive_midpoint (a:=20571217920) (b:=20571463680) (c:=20571709440) (lo:=906276119) (mid:=906286386) (hi:=906296829) (u:=10267) (v:=10443) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571340800=906281265 :=
  positive_midpoint (a:=20571217920) (b:=20571340800) (c:=20571463680) (lo:=906276119) (mid:=906281265) (hi:=906286386) (u:=5146) (v:=5121) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571586560=906291562 :=
  positive_midpoint (a:=20571463680) (b:=20571586560) (c:=20571709440) (lo:=906286386) (mid:=906291562) (hi:=906296829) (u:=5176) (v:=5267) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571832320=906301885 :=
  positive_midpoint (a:=20571709440) (b:=20571832320) (c:=20572078080) (lo:=906296829) (mid:=906301885) (hi:=906312235) (u:=5056) (v:=10350) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571771827=906299399 :=
  positive_midpoint (a:=20571709440) (b:=20571771827) (c:=20571832320) (lo:=906296829) (mid:=906299399) (hi:=906301885) (u:=2570) (v:=2486) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20571955200=906307128 :=
  positive_midpoint (a:=20571832320) (b:=20571955200) (c:=20572078080) (lo:=906301885) (mid:=906307128) (hi:=906312235) (u:=5243) (v:=5107) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572446720=906327679 :=
  positive_midpoint (a:=20572078080) (b:=20572446720) (c:=20572938240) (lo:=906312235) (mid:=906327679) (hi:=906348451) (u:=15444) (v:=20772) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572279677=906320731 :=
  positive_midpoint (a:=20572078080) (b:=20572279677) (c:=20572446720) (lo:=906312235) (mid:=906320731) (hi:=906327679) (u:=8496) (v:=6948) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572200960=906317414 :=
  positive_midpoint (a:=20572078080) (b:=20572200960) (c:=20572279677) (lo:=906312235) (mid:=906317414) (hi:=906320731) (u:=5179) (v:=3317) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572323840=906322566 :=
  positive_midpoint (a:=20572279677) (b:=20572323840) (c:=20572446720) (lo:=906320731) (mid:=906322566) (hi:=906327679) (u:=1835) (v:=5113) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572692480=906338016 :=
  positive_midpoint (a:=20572446720) (b:=20572692480) (c:=20572938240) (lo:=906327679) (mid:=906338016) (hi:=906348451) (u:=10337) (v:=10435) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572569600=906332871 :=
  positive_midpoint (a:=20572446720) (b:=20572569600) (c:=20572692480) (lo:=906327679) (mid:=906332871) (hi:=906338016) (u:=5192) (v:=5145) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20572815360=906343230 :=
  positive_midpoint (a:=20572692480) (b:=20572815360) (c:=20572938240) (lo:=906338016) (mid:=906343230) (hi:=906348451) (u:=5214) (v:=5221) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573675520=906379510 :=
  positive_midpoint (a:=20572938240) (b:=20573675520) (c:=20574395988) (lo:=906348451) (mid:=906379510) (hi:=906410009) (u:=31059) (v:=30499) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573306880=906363895 :=
  positive_midpoint (a:=20572938240) (b:=20573306880) (c:=20573675520) (lo:=906348451) (mid:=906363895) (hi:=906379510) (u:=15444) (v:=15615) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573126149=906356280 :=
  positive_midpoint (a:=20572938240) (b:=20573126149) (c:=20573306880) (lo:=906348451) (mid:=906356280) (hi:=906363895) (u:=7829) (v:=7615) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573061120=906353548 :=
  positive_midpoint (a:=20572938240) (b:=20573061120) (c:=20573126149) (lo:=906348451) (mid:=906353548) (hi:=906356280) (u:=5097) (v:=2732) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573184000=906358787 :=
  positive_midpoint (a:=20573126149) (b:=20573184000) (c:=20573306880) (lo:=906356280) (mid:=906358787) (hi:=906363895) (u:=2507) (v:=5108) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573549411=906374139 :=
  positive_midpoint (a:=20573306880) (b:=20573549411) (c:=20573675520) (lo:=906363895) (mid:=906374139) (hi:=906379510) (u:=10244) (v:=5371) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573429760=906369127 :=
  positive_midpoint (a:=20573306880) (b:=20573429760) (c:=20573549411) (lo:=906363895) (mid:=906369127) (hi:=906374139) (u:=5232) (v:=5012) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573552640=906374263 :=
  positive_midpoint (a:=20573549411) (b:=20573552640) (c:=20573675520) (lo:=906374139) (mid:=906374263) (hi:=906379510) (u:=124) (v:=5247) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20574044160=906395126 :=
  positive_midpoint (a:=20573675520) (b:=20574044160) (c:=20574395988) (lo:=906379510) (mid:=906395126) (hi:=906410009) (u:=15616) (v:=14883) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573888033=906388499 :=
  positive_midpoint (a:=20573675520) (b:=20573888033) (c:=20574044160) (lo:=906379510) (mid:=906388499) (hi:=906395126) (u:=8989) (v:=6627) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573798400=906384661 :=
  positive_midpoint (a:=20573675520) (b:=20573798400) (c:=20573888033) (lo:=906379510) (mid:=906384661) (hi:=906388499) (u:=5151) (v:=3838) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20573921280=906389916 :=
  positive_midpoint (a:=20573888033) (b:=20573921280) (c:=20574044160) (lo:=906388499) (mid:=906389916) (hi:=906395126) (u:=1417) (v:=5210) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20574289920=906405421 :=
  positive_midpoint (a:=20574044160) (b:=20574289920) (c:=20574395988) (lo:=906395126) (mid:=906405421) (hi:=906410009) (u:=10295) (v:=4588) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20574167040=906400270 :=
  positive_midpoint (a:=20574044160) (b:=20574167040) (c:=20574289920) (lo:=906395126) (mid:=906400270) (hi:=906405421) (u:=5144) (v:=5151) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20574311327=906406354 :=
  positive_midpoint (a:=20574289920) (b:=20574311327) (c:=20574395988) (lo:=906405421) (mid:=906406354) (hi:=906410009) (u:=933) (v:=3655) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank486181FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20568471412:ℕ).primeCounting=906160546 := c4100 h0 h1
theorem rank486179FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20568556025:ℕ).primeCounting=906164077 := c4102 h0 h1
theorem rank486163FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20569232952:ℕ).primeCounting=906192683 := c4108 h0 h1
theorem rank486139FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20570248426:ℕ).primeCounting=906235385 := c4118 h0 h1
theorem rank486133FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20570502311:ℕ).primeCounting=906246047 := c4121 h0 h1
theorem rank486119FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20571094731:ℕ).primeCounting=906270906 := c4126 h0 h1
theorem rank486103FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20571771826:ℕ).primeCounting=906299399 := c4133 h0 h1
theorem rank486091FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20572279676:ℕ).primeCounting=906320731 := c4138 h0 h1
theorem rank486071FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20573126148:ℕ).primeCounting=906356280 := c4146 h0 h1
theorem rank486061FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20573549410:ℕ).primeCounting=906374139 := c4150 h0 h1
theorem rank486053FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20573888032:ℕ).primeCounting=906388499 := c4154 h0 h1
theorem rank486043FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20574311326:ℕ).primeCounting=906406354 := c4159 h0 h1
end ConfirmedCensus20160307200To20663623680
