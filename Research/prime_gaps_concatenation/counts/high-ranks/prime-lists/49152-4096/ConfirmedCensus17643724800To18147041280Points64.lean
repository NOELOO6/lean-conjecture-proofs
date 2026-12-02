module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c4128 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037063680=799272565 :=
  positive_midpoint (a:=18033991680) (b:=18037063680) (c:=18040504320) (lo:=799142237) (mid:=799272565) (hi:=799418644) (u:=130328) (v:=146079) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035712000=799215089 :=
  positive_midpoint (a:=18033991680) (b:=18035712000) (c:=18037063680) (lo:=799142237) (mid:=799215089) (hi:=799272565) (u:=72852) (v:=57476) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034851840=799178567 :=
  positive_midpoint (a:=18033991680) (b:=18034851840) (c:=18035712000) (lo:=799142237) (mid:=799178567) (hi:=799215089) (u:=36330) (v:=36522) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034360320=799157943 :=
  positive_midpoint (a:=18033991680) (b:=18034360320) (c:=18034851840) (lo:=799142237) (mid:=799157943) (hi:=799178567) (u:=15706) (v:=20624) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034167534=799149812 :=
  positive_midpoint (a:=18033991680) (b:=18034167534) (c:=18034360320) (lo:=799142237) (mid:=799149812) (hi:=799157943) (u:=7575) (v:=8131) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034114560=799147560 :=
  positive_midpoint (a:=18033991680) (b:=18034114560) (c:=18034167534) (lo:=799142237) (mid:=799147560) (hi:=799149812) (u:=5323) (v:=2252) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034237440=799152780 :=
  positive_midpoint (a:=18034167534) (b:=18034237440) (c:=18034360320) (lo:=799149812) (mid:=799152780) (hi:=799157943) (u:=2968) (v:=5163) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034606080=799168294 :=
  positive_midpoint (a:=18034360320) (b:=18034606080) (c:=18034851840) (lo:=799157943) (mid:=799168294) (hi:=799178567) (u:=10351) (v:=10273) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034483200=799163180 :=
  positive_midpoint (a:=18034360320) (b:=18034483200) (c:=18034606080) (lo:=799157943) (mid:=799163180) (hi:=799168294) (u:=5237) (v:=5114) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034728960=799173465 :=
  positive_midpoint (a:=18034606080) (b:=18034728960) (c:=18034851840) (lo:=799168294) (mid:=799173465) (hi:=799178567) (u:=5171) (v:=5102) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035338443=799199262 :=
  positive_midpoint (a:=18034851840) (b:=18035338443) (c:=18035712000) (lo:=799178567) (mid:=799199262) (hi:=799215089) (u:=20695) (v:=15827) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035097600=799189036 :=
  positive_midpoint (a:=18034851840) (b:=18035097600) (c:=18035338443) (lo:=799178567) (mid:=799189036) (hi:=799199262) (u:=10469) (v:=10226) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18034974720=799183803 :=
  positive_midpoint (a:=18034851840) (b:=18034974720) (c:=18035097600) (lo:=799178567) (mid:=799183803) (hi:=799189036) (u:=5236) (v:=5233) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035220480=799194267 :=
  positive_midpoint (a:=18035097600) (b:=18035220480) (c:=18035338443) (lo:=799189036) (mid:=799194267) (hi:=799199262) (u:=5231) (v:=4995) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035466240=799204709 :=
  positive_midpoint (a:=18035338443) (b:=18035466240) (c:=18035712000) (lo:=799199262) (mid:=799204709) (hi:=799215089) (u:=5447) (v:=10380) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035343360=799199469 :=
  positive_midpoint (a:=18035338443) (b:=18035343360) (c:=18035466240) (lo:=799199262) (mid:=799199469) (hi:=799204709) (u:=207) (v:=5240) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035589120=799209887 :=
  positive_midpoint (a:=18035466240) (b:=18035589120) (c:=18035712000) (lo:=799204709) (mid:=799209887) (hi:=799215089) (u:=5178) (v:=5202) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036449280=799246329 :=
  positive_midpoint (a:=18035712000) (b:=18036449280) (c:=18037063680) (lo:=799215089) (mid:=799246329) (hi:=799272565) (u:=31240) (v:=26236) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035989013=799226870 :=
  positive_midpoint (a:=18035712000) (b:=18035989013) (c:=18036449280) (lo:=799215089) (mid:=799226870) (hi:=799246329) (u:=11781) (v:=19459) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035834880=799220318 :=
  positive_midpoint (a:=18035712000) (b:=18035834880) (c:=18035989013) (lo:=799215089) (mid:=799220318) (hi:=799226870) (u:=5229) (v:=6552) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035793837=799218587 :=
  positive_midpoint (a:=18035712000) (b:=18035793837) (c:=18035834880) (lo:=799215089) (mid:=799218587) (hi:=799220318) (u:=3498) (v:=1731) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18035957760=799225551 :=
  positive_midpoint (a:=18035834880) (b:=18035957760) (c:=18035989013) (lo:=799220318) (mid:=799225551) (hi:=799226870) (u:=5233) (v:=1319) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036203520=799235965 :=
  positive_midpoint (a:=18035989013) (b:=18036203520) (c:=18036449280) (lo:=799226870) (mid:=799235965) (hi:=799246329) (u:=9095) (v:=10364) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036080640=799230755 :=
  positive_midpoint (a:=18035989013) (b:=18036080640) (c:=18036203520) (lo:=799226870) (mid:=799230755) (hi:=799235965) (u:=3885) (v:=5210) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036326400=799241177 :=
  positive_midpoint (a:=18036203520) (b:=18036326400) (c:=18036449280) (lo:=799235965) (mid:=799241177) (hi:=799246329) (u:=5212) (v:=5152) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036817920=799262125 :=
  positive_midpoint (a:=18036449280) (b:=18036817920) (c:=18037063680) (lo:=799246329) (mid:=799262125) (hi:=799272565) (u:=15796) (v:=10440) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036572160=799251568 :=
  positive_midpoint (a:=18036449280) (b:=18036572160) (c:=18036817920) (lo:=799246329) (mid:=799251568) (hi:=799262125) (u:=5239) (v:=10557) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036509503=799248886 :=
  positive_midpoint (a:=18036449280) (b:=18036509503) (c:=18036572160) (lo:=799246329) (mid:=799248886) (hi:=799251568) (u:=2557) (v:=2682) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036695040=799256822 :=
  positive_midpoint (a:=18036572160) (b:=18036695040) (c:=18036817920) (lo:=799251568) (mid:=799256822) (hi:=799262125) (u:=5254) (v:=5303) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036940800=799267386 :=
  positive_midpoint (a:=18036817920) (b:=18036940800) (c:=18037063680) (lo:=799262125) (mid:=799267386) (hi:=799272565) (u:=5261) (v:=5179) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036899890=799265673 :=
  positive_midpoint (a:=18036817920) (b:=18036899890) (c:=18036940800) (lo:=799262125) (mid:=799265673) (hi:=799267386) (u:=3548) (v:=1713) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18036964956=799268372 :=
  positive_midpoint (a:=18036940800) (b:=18036964956) (c:=18037063680) (lo:=799267386) (mid:=799268372) (hi:=799272565) (u:=986) (v:=4193) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038784000=799345746 :=
  positive_midpoint (a:=18037063680) (b:=18038784000) (c:=18040504320) (lo:=799272565) (mid:=799345746) (hi:=799418644) (u:=73181) (v:=72898) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038046720=799314410 :=
  positive_midpoint (a:=18037063680) (b:=18038046720) (c:=18038784000) (lo:=799272565) (mid:=799314410) (hi:=799345746) (u:=41845) (v:=31336) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037555200=799293470 :=
  positive_midpoint (a:=18037063680) (b:=18037555200) (c:=18038046720) (lo:=799272565) (mid:=799293470) (hi:=799314410) (u:=20905) (v:=20940) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037309440=799283027 :=
  positive_midpoint (a:=18037063680) (b:=18037309440) (c:=18037555200) (lo:=799272565) (mid:=799283027) (hi:=799293470) (u:=10462) (v:=10443) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037186560=799277772 :=
  positive_midpoint (a:=18037063680) (b:=18037186560) (c:=18037309440) (lo:=799272565) (mid:=799277772) (hi:=799283027) (u:=5207) (v:=5255) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037432320=799288263 :=
  positive_midpoint (a:=18037309440) (b:=18037432320) (c:=18037555200) (lo:=799283027) (mid:=799288263) (hi:=799293470) (u:=5236) (v:=5207) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037800960=799303937 :=
  positive_midpoint (a:=18037555200) (b:=18037800960) (c:=18038046720) (lo:=799293470) (mid:=799303937) (hi:=799314410) (u:=10467) (v:=10473) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037678080=799298740 :=
  positive_midpoint (a:=18037555200) (b:=18037678080) (c:=18037800960) (lo:=799293470) (mid:=799298740) (hi:=799303937) (u:=5270) (v:=5197) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18037923840=799309225 :=
  positive_midpoint (a:=18037800960) (b:=18037923840) (c:=18038046720) (lo:=799303937) (mid:=799309225) (hi:=799314410) (u:=5288) (v:=5185) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038292480=799324840 :=
  positive_midpoint (a:=18038046720) (b:=18038292480) (c:=18038784000) (lo:=799314410) (mid:=799324840) (hi:=799345746) (u:=10430) (v:=20906) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038169600=799319610 :=
  positive_midpoint (a:=18038046720) (b:=18038169600) (c:=18038292480) (lo:=799314410) (mid:=799319610) (hi:=799324840) (u:=5200) (v:=5230) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038071153=799315430 :=
  positive_midpoint (a:=18038046720) (b:=18038071153) (c:=18038169600) (lo:=799314410) (mid:=799315430) (hi:=799319610) (u:=1020) (v:=4180) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038266379=799323718 :=
  positive_midpoint (a:=18038169600) (b:=18038266379) (c:=18038292480) (lo:=799319610) (mid:=799323718) (hi:=799324840) (u:=4108) (v:=1122) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038538240=799335261 :=
  positive_midpoint (a:=18038292480) (b:=18038538240) (c:=18038784000) (lo:=799324840) (mid:=799335261) (hi:=799345746) (u:=10421) (v:=10485) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038415360=799330019 :=
  positive_midpoint (a:=18038292480) (b:=18038415360) (c:=18038538240) (lo:=799324840) (mid:=799330019) (hi:=799335261) (u:=5179) (v:=5242) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038661120=799340593 :=
  positive_midpoint (a:=18038538240) (b:=18038661120) (c:=18038784000) (lo:=799335261) (mid:=799340593) (hi:=799345746) (u:=5332) (v:=5153) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039644160=799382326 :=
  positive_midpoint (a:=18038784000) (b:=18039644160) (c:=18040504320) (lo:=799345746) (mid:=799382326) (hi:=799418644) (u:=36580) (v:=36318) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039242569=799365177 :=
  positive_midpoint (a:=18038784000) (b:=18039242569) (c:=18039644160) (lo:=799345746) (mid:=799365177) (hi:=799382326) (u:=19431) (v:=17149) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039029760=799356160 :=
  positive_midpoint (a:=18038784000) (b:=18039029760) (c:=18039242569) (lo:=799345746) (mid:=799356160) (hi:=799365177) (u:=10414) (v:=9017) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18038906880=799350954 :=
  positive_midpoint (a:=18038784000) (b:=18038906880) (c:=18039029760) (lo:=799345746) (mid:=799350954) (hi:=799356160) (u:=5208) (v:=5206) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039152640=799361390 :=
  positive_midpoint (a:=18039029760) (b:=18039152640) (c:=18039242569) (lo:=799356160) (mid:=799361390) (hi:=799365177) (u:=5230) (v:=3787) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039398400=799371828 :=
  positive_midpoint (a:=18039242569) (b:=18039398400) (c:=18039644160) (lo:=799365177) (mid:=799371828) (hi:=799382326) (u:=6651) (v:=10498) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039275520=799366572 :=
  positive_midpoint (a:=18039242569) (b:=18039275520) (c:=18039398400) (lo:=799365177) (mid:=799366572) (hi:=799371828) (u:=1395) (v:=5256) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039521280=799377089 :=
  positive_midpoint (a:=18039398400) (b:=18039521280) (c:=18039644160) (lo:=799371828) (mid:=799377089) (hi:=799382326) (u:=5261) (v:=5237) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18040135680=799403091 :=
  positive_midpoint (a:=18039644160) (b:=18040135680) (c:=18040504320) (lo:=799382326) (mid:=799403091) (hi:=799418644) (u:=20765) (v:=15553) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039889920=799392715 :=
  positive_midpoint (a:=18039644160) (b:=18039889920) (c:=18040135680) (lo:=799382326) (mid:=799392715) (hi:=799403091) (u:=10389) (v:=10376) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18039767040=799387478 :=
  positive_midpoint (a:=18039644160) (b:=18039767040) (c:=18039889920) (lo:=799382326) (mid:=799387478) (hi:=799392715) (u:=5152) (v:=5237) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18040012800=799397871 :=
  positive_midpoint (a:=18039889920) (b:=18040012800) (c:=18040135680) (lo:=799392715) (mid:=799397871) (hi:=799403091) (u:=5156) (v:=5220) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18040258560=799408300 :=
  positive_midpoint (a:=18040135680) (b:=18040258560) (c:=18040504320) (lo:=799403091) (mid:=799408300) (hi:=799418644) (u:=5209) (v:=10344) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18040218864=799406646 :=
  positive_midpoint (a:=18040135680) (b:=18040218864) (c:=18040258560) (lo:=799403091) (mid:=799406646) (hi:=799408300) (u:=3555) (v:=1654) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 18040381440=799413500 :=
  positive_midpoint (a:=18040258560) (b:=18040381440) (c:=18040504320) (lo:=799408300) (mid:=799413500) (hi:=799418644) (u:=5200) (v:=5144) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank554503FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18034167533:ℕ).primeCounting=799149812 := c4098 h0 h1
theorem rank554467FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18035338442:ℕ).primeCounting=799199262 := c4108 h0 h1
theorem rank554453FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18035793836:ℕ).primeCounting=799218587 := c4113 h0 h1
theorem rank554447FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18035989012:ℕ).primeCounting=799226870 := c4116 h0 h1
theorem rank554431FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18036509502:ℕ).primeCounting=799248886 := c4121 h0 h1
theorem rank554419FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18036899889:ℕ).primeCounting=799265673 := c4125 h0 h1
theorem rank554417FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18036964955:ℕ).primeCounting=799268372 := c4127 h0 h1
theorem rank554383FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18038071152:ℕ).primeCounting=799315430 := c4137 h0 h1
theorem rank554377FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18038266378:ℕ).primeCounting=799323718 := c4139 h0 h1
theorem rank554347FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18039242568:ℕ).primeCounting=799365177 := c4148 h0 h1
theorem rank554317FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (18040218863:ℕ).primeCounting=799406646 := c4157 h0 h1
end ConfirmedCensus17643724800To18147041280
