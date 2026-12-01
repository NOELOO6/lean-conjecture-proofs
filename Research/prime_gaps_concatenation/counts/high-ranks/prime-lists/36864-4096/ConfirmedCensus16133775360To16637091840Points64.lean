module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c4128 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509911040=734486285 :=
  positive_midpoint (a:=16506593280) (b:=16509911040) (c:=16512737280) (lo:=734345478) (mid:=734486285) (hi:=734606563) (u:=140807) (v:=120278) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508190720=734413149 :=
  positive_midpoint (a:=16506593280) (b:=16508190720) (c:=16509911040) (lo:=734345478) (mid:=734413149) (hi:=734486285) (u:=67671) (v:=73136) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507397791=734379578 :=
  positive_midpoint (a:=16506593280) (b:=16507397791) (c:=16508190720) (lo:=734345478) (mid:=734379578) (hi:=734413149) (u:=34100) (v:=33571) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16506961920=734361076 :=
  positive_midpoint (a:=16506593280) (b:=16506961920) (c:=16507397791) (lo:=734345478) (mid:=734361076) (hi:=734379578) (u:=15598) (v:=18502) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16506839040=734355821 :=
  positive_midpoint (a:=16506593280) (b:=16506839040) (c:=16506961920) (lo:=734345478) (mid:=734355821) (hi:=734361076) (u:=10343) (v:=5255) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16506716160=734350578 :=
  positive_midpoint (a:=16506593280) (b:=16506716160) (c:=16506839040) (lo:=734345478) (mid:=734350578) (hi:=734355821) (u:=5100) (v:=5243) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16506852820=734356411 :=
  positive_midpoint (a:=16506839040) (b:=16506852820) (c:=16506961920) (lo:=734355821) (mid:=734356411) (hi:=734361076) (u:=590) (v:=4665) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507207680=734371504 :=
  positive_midpoint (a:=16506961920) (b:=16507207680) (c:=16507397791) (lo:=734361076) (mid:=734371504) (hi:=734379578) (u:=10428) (v:=8074) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507084800=734366269 :=
  positive_midpoint (a:=16506961920) (b:=16507084800) (c:=16507207680) (lo:=734361076) (mid:=734366269) (hi:=734371504) (u:=5193) (v:=5235) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507330560=734376717 :=
  positive_midpoint (a:=16507207680) (b:=16507330560) (c:=16507397791) (lo:=734371504) (mid:=734376717) (hi:=734379578) (u:=5213) (v:=2861) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507699200=734392373 :=
  positive_midpoint (a:=16507397791) (b:=16507699200) (c:=16508190720) (lo:=734379578) (mid:=734392373) (hi:=734413149) (u:=12795) (v:=20776) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507576320=734387119 :=
  positive_midpoint (a:=16507397791) (b:=16507576320) (c:=16507699200) (lo:=734379578) (mid:=734387119) (hi:=734392373) (u:=7541) (v:=5254) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507453440=734381936 :=
  positive_midpoint (a:=16507397791) (b:=16507453440) (c:=16507576320) (lo:=734379578) (mid:=734381936) (hi:=734387119) (u:=2358) (v:=5183) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507670289=734391130 :=
  positive_midpoint (a:=16507576320) (b:=16507670289) (c:=16507699200) (lo:=734387119) (mid:=734391130) (hi:=734392373) (u:=4011) (v:=1243) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507944960=734402869 :=
  positive_midpoint (a:=16507699200) (b:=16507944960) (c:=16508190720) (lo:=734392373) (mid:=734402869) (hi:=734413149) (u:=10496) (v:=10280) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16507822080=734397603 :=
  positive_midpoint (a:=16507699200) (b:=16507822080) (c:=16507944960) (lo:=734392373) (mid:=734397603) (hi:=734402869) (u:=5230) (v:=5266) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508067840=734408025 :=
  positive_midpoint (a:=16507944960) (b:=16508067840) (c:=16508190720) (lo:=734402869) (mid:=734408025) (hi:=734413149) (u:=5156) (v:=5124) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509173760=734455072 :=
  positive_midpoint (a:=16508190720) (b:=16509173760) (c:=16509911040) (lo:=734413149) (mid:=734455072) (hi:=734486285) (u:=41923) (v:=31213) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508682240=734434148 :=
  positive_midpoint (a:=16508190720) (b:=16508682240) (c:=16509173760) (lo:=734413149) (mid:=734434148) (hi:=734455072) (u:=20999) (v:=20924) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508436480=734423677 :=
  positive_midpoint (a:=16508190720) (b:=16508436480) (c:=16508682240) (lo:=734413149) (mid:=734423677) (hi:=734434148) (u:=10528) (v:=10471) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508313600=734418375 :=
  positive_midpoint (a:=16508190720) (b:=16508313600) (c:=16508436480) (lo:=734413149) (mid:=734418375) (hi:=734423677) (u:=5226) (v:=5302) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508559360=734428899 :=
  positive_midpoint (a:=16508436480) (b:=16508559360) (c:=16508682240) (lo:=734423677) (mid:=734428899) (hi:=734434148) (u:=5222) (v:=5249) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508928000=734444678 :=
  positive_midpoint (a:=16508682240) (b:=16508928000) (c:=16509173760) (lo:=734434148) (mid:=734444678) (hi:=734455072) (u:=10530) (v:=10394) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16508805120=734439344 :=
  positive_midpoint (a:=16508682240) (b:=16508805120) (c:=16508928000) (lo:=734434148) (mid:=734439344) (hi:=734444678) (u:=5196) (v:=5334) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509050880=734449878 :=
  positive_midpoint (a:=16508928000) (b:=16509050880) (c:=16509173760) (lo:=734444678) (mid:=734449878) (hi:=734455072) (u:=5200) (v:=5194) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509542400=734470706 :=
  positive_midpoint (a:=16509173760) (b:=16509542400) (c:=16509911040) (lo:=734455072) (mid:=734470706) (hi:=734486285) (u:=15634) (v:=15579) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509305471=734460641 :=
  positive_midpoint (a:=16509173760) (b:=16509305471) (c:=16509542400) (lo:=734455072) (mid:=734460641) (hi:=734470706) (u:=5569) (v:=10065) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509296640=734460278 :=
  positive_midpoint (a:=16509173760) (b:=16509296640) (c:=16509305471) (lo:=734455072) (mid:=734460278) (hi:=734460641) (u:=5206) (v:=363) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509419520=734465458 :=
  positive_midpoint (a:=16509305471) (b:=16509419520) (c:=16509542400) (lo:=734460641) (mid:=734465458) (hi:=734470706) (u:=4817) (v:=5248) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509665280=734475870 :=
  positive_midpoint (a:=16509542400) (b:=16509665280) (c:=16509911040) (lo:=734470706) (mid:=734475870) (hi:=734486285) (u:=5164) (v:=10415) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509632546=734474492 :=
  positive_midpoint (a:=16509542400) (b:=16509632546) (c:=16509665280) (lo:=734470706) (mid:=734474492) (hi:=734475870) (u:=3786) (v:=1378) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16509788160=734481044 :=
  positive_midpoint (a:=16509665280) (b:=16509788160) (c:=16509911040) (lo:=734475870) (mid:=734481044) (hi:=734486285) (u:=5174) (v:=5241) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511508480=734554403 :=
  positive_midpoint (a:=16509911040) (b:=16511508480) (c:=16512737280) (lo:=734486285) (mid:=734554403) (hi:=734606563) (u:=68118) (v:=52160) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510771200=734522887 :=
  positive_midpoint (a:=16509911040) (b:=16510771200) (c:=16511508480) (lo:=734486285) (mid:=734522887) (hi:=734554403) (u:=36602) (v:=31516) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510279680=734501928 :=
  positive_midpoint (a:=16509911040) (b:=16510279680) (c:=16510771200) (lo:=734486285) (mid:=734501928) (hi:=734522887) (u:=15643) (v:=20959) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510156800=734496704 :=
  positive_midpoint (a:=16509911040) (b:=16510156800) (c:=16510279680) (lo:=734486285) (mid:=734496704) (hi:=734501928) (u:=10419) (v:=5224) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510033920=734491524 :=
  positive_midpoint (a:=16509911040) (b:=16510033920) (c:=16510156800) (lo:=734486285) (mid:=734491524) (hi:=734496704) (u:=5239) (v:=5180) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510177700=734497624 :=
  positive_midpoint (a:=16510156800) (b:=16510177700) (c:=16510279680) (lo:=734496704) (mid:=734497624) (hi:=734501928) (u:=920) (v:=4304) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510525440=734512406 :=
  positive_midpoint (a:=16510279680) (b:=16510525440) (c:=16510771200) (lo:=734501928) (mid:=734512406) (hi:=734522887) (u:=10478) (v:=10481) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510402560=734507143 :=
  positive_midpoint (a:=16510279680) (b:=16510402560) (c:=16510525440) (lo:=734501928) (mid:=734507143) (hi:=734512406) (u:=5215) (v:=5263) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510648320=734517639 :=
  positive_midpoint (a:=16510525440) (b:=16510648320) (c:=16510771200) (lo:=734512406) (mid:=734517639) (hi:=734522887) (u:=5233) (v:=5248) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511262720=734543891 :=
  positive_midpoint (a:=16510771200) (b:=16511262720) (c:=16511508480) (lo:=734522887) (mid:=734543891) (hi:=734554403) (u:=21004) (v:=10512) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511016960=734533374 :=
  positive_midpoint (a:=16510771200) (b:=16511016960) (c:=16511262720) (lo:=734522887) (mid:=734533374) (hi:=734543891) (u:=10487) (v:=10517) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16510894080=734528151 :=
  positive_midpoint (a:=16510771200) (b:=16510894080) (c:=16511016960) (lo:=734522887) (mid:=734528151) (hi:=734533374) (u:=5264) (v:=5223) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511139840=734538742 :=
  positive_midpoint (a:=16511016960) (b:=16511139840) (c:=16511262720) (lo:=734533374) (mid:=734538742) (hi:=734543891) (u:=5368) (v:=5149) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511431690=734551112 :=
  positive_midpoint (a:=16511262720) (b:=16511431690) (c:=16511508480) (lo:=734543891) (mid:=734551112) (hi:=734554403) (u:=7221) (v:=3291) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511385600=734549140 :=
  positive_midpoint (a:=16511262720) (b:=16511385600) (c:=16511431690) (lo:=734543891) (mid:=734549140) (hi:=734551112) (u:=5249) (v:=1972) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511486216=734553417 :=
  positive_midpoint (a:=16511431690) (b:=16511486216) (c:=16511508480) (lo:=734551112) (mid:=734553417) (hi:=734554403) (u:=2305) (v:=986) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512245760=734585729 :=
  positive_midpoint (a:=16511508480) (b:=16512245760) (c:=16512737280) (lo:=734554403) (mid:=734585729) (hi:=734606563) (u:=31326) (v:=20834) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511877120=734570002 :=
  positive_midpoint (a:=16511508480) (b:=16511877120) (c:=16512245760) (lo:=734554403) (mid:=734570002) (hi:=734585729) (u:=15599) (v:=15727) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511754240=734564743 :=
  positive_midpoint (a:=16511508480) (b:=16511754240) (c:=16511877120) (lo:=734554403) (mid:=734564743) (hi:=734570002) (u:=10340) (v:=5259) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511631360=734559593 :=
  positive_midpoint (a:=16511508480) (b:=16511631360) (c:=16511754240) (lo:=734554403) (mid:=734559593) (hi:=734564743) (u:=5190) (v:=5150) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16511758850=734564951 :=
  positive_midpoint (a:=16511754240) (b:=16511758850) (c:=16511877120) (lo:=734564743) (mid:=734564951) (hi:=734570002) (u:=208) (v:=5051) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512086022=734578935 :=
  positive_midpoint (a:=16511877120) (b:=16512086022) (c:=16512245760) (lo:=734570002) (mid:=734578935) (hi:=734585729) (u:=8933) (v:=6794) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512000000=734575210 :=
  positive_midpoint (a:=16511877120) (b:=16512000000) (c:=16512086022) (lo:=734570002) (mid:=734575210) (hi:=734578935) (u:=5208) (v:=3725) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512122880=734580476 :=
  positive_midpoint (a:=16512086022) (b:=16512122880) (c:=16512245760) (lo:=734578935) (mid:=734580476) (hi:=734585729) (u:=1541) (v:=5253) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512491520=734596197 :=
  positive_midpoint (a:=16512245760) (b:=16512491520) (c:=16512737280) (lo:=734585729) (mid:=734596197) (hi:=734606563) (u:=10468) (v:=10366) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512368640=734590964 :=
  positive_midpoint (a:=16512245760) (b:=16512368640) (c:=16512491520) (lo:=734585729) (mid:=734590964) (hi:=734596197) (u:=5235) (v:=5233) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512304144=734588227 :=
  positive_midpoint (a:=16512245760) (b:=16512304144) (c:=16512368640) (lo:=734585729) (mid:=734588227) (hi:=734590964) (u:=2498) (v:=2737) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512467739=734595178 :=
  positive_midpoint (a:=16512368640) (b:=16512467739) (c:=16512491520) (lo:=734590964) (mid:=734595178) (hi:=734596197) (u:=4214) (v:=1019) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512614400=734601316 :=
  positive_midpoint (a:=16512491520) (b:=16512614400) (c:=16512737280) (lo:=734596197) (mid:=734601316) (hi:=734606563) (u:=5119) (v:=5247) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512576805=734599748 :=
  positive_midpoint (a:=16512491520) (b:=16512576805) (c:=16512614400) (lo:=734596197) (mid:=734599748) (hi:=734601316) (u:=3551) (v:=1568) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16512631338=734602034 :=
  positive_midpoint (a:=16512614400) (b:=16512631338) (c:=16512737280) (lo:=734601316) (mid:=734602034) (hi:=734606563) (u:=718) (v:=4529) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank605809FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16506852819:ℕ).primeCounting=734356411 := c4099 h0 h1
theorem rank605789FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16507397790:ℕ).primeCounting=734379578 := c4104 h0 h1
theorem rank605779FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16507670288:ℕ).primeCounting=734391130 := c4107 h0 h1
theorem rank605719FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16509305470:ℕ).primeCounting=734460641 := c4122 h0 h1
theorem rank605707FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16509632545:ℕ).primeCounting=734474492 := c4125 h0 h1
theorem rank605687FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16510177699:ℕ).primeCounting=734497624 := c4131 h0 h1
theorem rank605641FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16511431689:ℕ).primeCounting=734551112 := c4142 h0 h1
theorem rank605639FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16511486215:ℕ).primeCounting=734553417 := c4143 h0 h1
theorem rank605629FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16511758849:ℕ).primeCounting=734564951 := c4147 h0 h1
theorem rank605617FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16512086021:ℕ).primeCounting=734578935 := c4150 h0 h1
theorem rank605609FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16512304143:ℕ).primeCounting=734588227 := c4153 h0 h1
theorem rank605603FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16512467738:ℕ).primeCounting=734595178 := c4155 h0 h1
theorem rank605599FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16512576804:ℕ).primeCounting=734599748 := c4157 h0 h1
theorem rank605597FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16512631337:ℕ).primeCounting=734602034 := c4159 h0 h1
end ConfirmedCensus16133775360To16637091840
