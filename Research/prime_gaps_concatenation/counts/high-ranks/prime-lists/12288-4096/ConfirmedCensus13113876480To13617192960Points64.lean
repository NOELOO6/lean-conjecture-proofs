module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c4128 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450076160=603882588 :=
  positive_midpoint (a:=13447059599) (b:=13450076160) (c:=13453138012) (lo:=603753087) (mid:=603882588) (hi:=604013845) (u:=129501) (v:=131257) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448578687=603818246 :=
  positive_midpoint (a:=13447059599) (b:=13448578687) (c:=13450076160) (lo:=603753087) (mid:=603818246) (hi:=603882588) (u:=65159) (v:=64342) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447927608=603790316 :=
  positive_midpoint (a:=13447059599) (b:=13447927608) (c:=13448578687) (lo:=603753087) (mid:=603790316) (hi:=603818246) (u:=37229) (v:=27930) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447495680=603771753 :=
  positive_midpoint (a:=13447059599) (b:=13447495680) (c:=13447927608) (lo:=603753087) (mid:=603771753) (hi:=603790316) (u:=18666) (v:=18563) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447249920=603761215 :=
  positive_midpoint (a:=13447059599) (b:=13447249920) (c:=13447495680) (lo:=603753087) (mid:=603761215) (hi:=603771753) (u:=8128) (v:=10538) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447127040=603756038 :=
  positive_midpoint (a:=13447059599) (b:=13447127040) (c:=13447249920) (lo:=603753087) (mid:=603756038) (hi:=603761215) (u:=2951) (v:=5177) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447372800=603766523 :=
  positive_midpoint (a:=13447249920) (b:=13447372800) (c:=13447495680) (lo:=603761215) (mid:=603766523) (hi:=603771753) (u:=5308) (v:=5230) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447741440=603782351 :=
  positive_midpoint (a:=13447495680) (b:=13447741440) (c:=13447927608) (lo:=603771753) (mid:=603782351) (hi:=603790316) (u:=10598) (v:=7965) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447618560=603777022 :=
  positive_midpoint (a:=13447495680) (b:=13447618560) (c:=13447741440) (lo:=603771753) (mid:=603777022) (hi:=603782351) (u:=5269) (v:=5329) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447864320=603787619 :=
  positive_midpoint (a:=13447741440) (b:=13447864320) (c:=13447927608) (lo:=603782351) (mid:=603787619) (hi:=603790316) (u:=5268) (v:=2697) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448253140=603804300 :=
  positive_midpoint (a:=13447927608) (b:=13448253140) (c:=13448578687) (lo:=603790316) (mid:=603804300) (hi:=603818246) (u:=13984) (v:=13946) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448110080=603798140 :=
  positive_midpoint (a:=13447927608) (b:=13448110080) (c:=13448253140) (lo:=603790316) (mid:=603798140) (hi:=603804300) (u:=7824) (v:=6160) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13447987200=603792894 :=
  positive_midpoint (a:=13447927608) (b:=13447987200) (c:=13448110080) (lo:=603790316) (mid:=603792894) (hi:=603798140) (u:=2578) (v:=5246) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448232960=603803405 :=
  positive_midpoint (a:=13448110080) (b:=13448232960) (c:=13448253140) (lo:=603798140) (mid:=603803405) (hi:=603804300) (u:=5265) (v:=895) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448470170=603813559 :=
  positive_midpoint (a:=13448253140) (b:=13448470170) (c:=13448578687) (lo:=603804300) (mid:=603813559) (hi:=603818246) (u:=9259) (v:=4687) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448355840=603808746 :=
  positive_midpoint (a:=13448253140) (b:=13448355840) (c:=13448470170) (lo:=603804300) (mid:=603808746) (hi:=603813559) (u:=4446) (v:=4813) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448478720=603813951 :=
  positive_midpoint (a:=13448470170) (b:=13448478720) (c:=13448578687) (lo:=603813559) (mid:=603813951) (hi:=603818246) (u:=392) (v:=4295) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449216000=603845713 :=
  positive_midpoint (a:=13448578687) (b:=13449216000) (c:=13450076160) (lo:=603818246) (mid:=603845713) (hi:=603882588) (u:=27467) (v:=36875) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448970240=603835151 :=
  positive_midpoint (a:=13448578687) (b:=13448970240) (c:=13449216000) (lo:=603818246) (mid:=603835151) (hi:=603845713) (u:=16905) (v:=10562) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448724480=603824534 :=
  positive_midpoint (a:=13448578687) (b:=13448724480) (c:=13448970240) (lo:=603818246) (mid:=603824534) (hi:=603835151) (u:=6288) (v:=10617) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448601600=603819237 :=
  positive_midpoint (a:=13448578687) (b:=13448601600) (c:=13448724480) (lo:=603818246) (mid:=603819237) (hi:=603824534) (u:=991) (v:=5297) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448847360=603829848 :=
  positive_midpoint (a:=13448724480) (b:=13448847360) (c:=13448970240) (lo:=603824534) (mid:=603829848) (hi:=603835151) (u:=5314) (v:=5303) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449012776=603836983 :=
  positive_midpoint (a:=13448970240) (b:=13449012776) (c:=13449216000) (lo:=603835151) (mid:=603836983) (hi:=603845713) (u:=1832) (v:=8730) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13448976601=603835440 :=
  positive_midpoint (a:=13448970240) (b:=13448976601) (c:=13449012776) (lo:=603835151) (mid:=603835440) (hi:=603836983) (u:=289) (v:=1543) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449093120=603840423 :=
  positive_midpoint (a:=13449012776) (b:=13449093120) (c:=13449216000) (lo:=603836983) (mid:=603840423) (hi:=603845713) (u:=3440) (v:=5290) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449707520=603866745 :=
  positive_midpoint (a:=13449216000) (b:=13449707520) (c:=13450076160) (lo:=603845713) (mid:=603866745) (hi:=603882588) (u:=21032) (v:=15843) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449461760=603856133 :=
  positive_midpoint (a:=13449216000) (b:=13449461760) (c:=13449707520) (lo:=603845713) (mid:=603856133) (hi:=603866745) (u:=10420) (v:=10612) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449338880=603850916 :=
  positive_midpoint (a:=13449216000) (b:=13449338880) (c:=13449461760) (lo:=603845713) (mid:=603850916) (hi:=603856133) (u:=5203) (v:=5217) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449584640=603861445 :=
  positive_midpoint (a:=13449461760) (b:=13449584640) (c:=13449707520) (lo:=603856133) (mid:=603861445) (hi:=603866745) (u:=5312) (v:=5300) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449830400=603872020 :=
  positive_midpoint (a:=13449707520) (b:=13449830400) (c:=13450076160) (lo:=603866745) (mid:=603872020) (hi:=603882588) (u:=5275) (v:=10568) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449772498=603869546 :=
  positive_midpoint (a:=13449707520) (b:=13449772498) (c:=13449830400) (lo:=603866745) (mid:=603869546) (hi:=603872020) (u:=2801) (v:=2474) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13449953280=603877280 :=
  positive_midpoint (a:=13449830400) (b:=13449953280) (c:=13450076160) (lo:=603872020) (mid:=603877280) (hi:=603882588) (u:=5260) (v:=5308) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451690273=603951820 :=
  positive_midpoint (a:=13450076160) (b:=13451690273) (c:=13453138012) (lo:=603882588) (mid:=603951820) (hi:=604013845) (u:=69232) (v:=62025) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450936320=603919580 :=
  positive_midpoint (a:=13450076160) (b:=13450936320) (c:=13451690273) (lo:=603882588) (mid:=603919580) (hi:=603951820) (u:=36992) (v:=32240) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450567680=603903763 :=
  positive_midpoint (a:=13450076160) (b:=13450567680) (c:=13450936320) (lo:=603882588) (mid:=603903763) (hi:=603919580) (u:=21175) (v:=15817) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450321920=603893185 :=
  positive_midpoint (a:=13450076160) (b:=13450321920) (c:=13450567680) (lo:=603882588) (mid:=603893185) (hi:=603903763) (u:=10597) (v:=10578) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450199040=603887881 :=
  positive_midpoint (a:=13450076160) (b:=13450199040) (c:=13450321920) (lo:=603882588) (mid:=603887881) (hi:=603893185) (u:=5293) (v:=5304) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450444800=603898498 :=
  positive_midpoint (a:=13450321920) (b:=13450444800) (c:=13450567680) (lo:=603893185) (mid:=603898498) (hi:=603903763) (u:=5313) (v:=5265) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450813440=603914288 :=
  positive_midpoint (a:=13450567680) (b:=13450813440) (c:=13450936320) (lo:=603903763) (mid:=603914288) (hi:=603919580) (u:=10525) (v:=5292) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450690560=603909003 :=
  positive_midpoint (a:=13450567680) (b:=13450690560) (c:=13450813440) (lo:=603903763) (mid:=603909003) (hi:=603914288) (u:=5240) (v:=5285) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13450857963=603916198 :=
  positive_midpoint (a:=13450813440) (b:=13450857963) (c:=13450936320) (lo:=603914288) (mid:=603916198) (hi:=603919580) (u:=1910) (v:=3382) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451304960=603935401 :=
  positive_midpoint (a:=13450936320) (b:=13451304960) (c:=13451690273) (lo:=603919580) (mid:=603935401) (hi:=603951820) (u:=15821) (v:=16419) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451182080=603930103 :=
  positive_midpoint (a:=13450936320) (b:=13451182080) (c:=13451304960) (lo:=603919580) (mid:=603930103) (hi:=603935401) (u:=10523) (v:=5298) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451059200=603924888 :=
  positive_midpoint (a:=13450936320) (b:=13451059200) (c:=13451182080) (lo:=603919580) (mid:=603924888) (hi:=603930103) (u:=5308) (v:=5215) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451292199=603934864 :=
  positive_midpoint (a:=13451182080) (b:=13451292199) (c:=13451304960) (lo:=603930103) (mid:=603934864) (hi:=603935401) (u:=4761) (v:=537) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451550720=603945887 :=
  positive_midpoint (a:=13451304960) (b:=13451550720) (c:=13451690273) (lo:=603935401) (mid:=603945887) (hi:=603951820) (u:=10486) (v:=5933) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451427840=603940640 :=
  positive_midpoint (a:=13451304960) (b:=13451427840) (c:=13451550720) (lo:=603935401) (mid:=603940640) (hi:=603945887) (u:=5239) (v:=5247) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451673600=603951099 :=
  positive_midpoint (a:=13451550720) (b:=13451673600) (c:=13451690273) (lo:=603945887) (mid:=603951099) (hi:=603951820) (u:=5212) (v:=721) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452410880=603982724 :=
  positive_midpoint (a:=13451690273) (b:=13452410880) (c:=13453138012) (lo:=603951820) (mid:=603982724) (hi:=604013845) (u:=30904) (v:=31121) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452124562=603970487 :=
  positive_midpoint (a:=13451690273) (b:=13452124562) (c:=13452410880) (lo:=603951820) (mid:=603970487) (hi:=603982724) (u:=18667) (v:=12237) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451919360=603961625 :=
  positive_midpoint (a:=13451690273) (b:=13451919360) (c:=13452124562) (lo:=603951820) (mid:=603961625) (hi:=603970487) (u:=9805) (v:=8862) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13451796480=603956416 :=
  positive_midpoint (a:=13451690273) (b:=13451796480) (c:=13451919360) (lo:=603951820) (mid:=603956416) (hi:=603961625) (u:=4596) (v:=5209) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452042240=603966999 :=
  positive_midpoint (a:=13451919360) (b:=13452042240) (c:=13452124562) (lo:=603961625) (mid:=603966999) (hi:=603970487) (u:=5374) (v:=3488) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452288000=603977499 :=
  positive_midpoint (a:=13452124562) (b:=13452288000) (c:=13452410880) (lo:=603970487) (mid:=603977499) (hi:=603982724) (u:=7012) (v:=5225) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452165120=603972245 :=
  positive_midpoint (a:=13452124562) (b:=13452165120) (c:=13452288000) (lo:=603970487) (mid:=603972245) (hi:=603977499) (u:=1758) (v:=5254) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452377910=603981311 :=
  positive_midpoint (a:=13452288000) (b:=13452377910) (c:=13452410880) (lo:=603977499) (mid:=603981311) (hi:=603982724) (u:=3812) (v:=1413) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452812244=603999808 :=
  positive_midpoint (a:=13452410880) (b:=13452812244) (c:=13453138012) (lo:=603982724) (mid:=603999808) (hi:=604013845) (u:=17084) (v:=14037) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452656640=603993194 :=
  positive_midpoint (a:=13452410880) (b:=13452656640) (c:=13452812244) (lo:=603982724) (mid:=603993194) (hi:=603999808) (u:=10470) (v:=6614) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452533760=603987932 :=
  positive_midpoint (a:=13452410880) (b:=13452533760) (c:=13452656640) (lo:=603982724) (mid:=603987932) (hi:=603993194) (u:=5208) (v:=5262) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452779520=603998418 :=
  positive_midpoint (a:=13452656640) (b:=13452779520) (c:=13452812244) (lo:=603993194) (mid:=603998418) (hi:=603999808) (u:=5224) (v:=1390) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452920831=604004482 :=
  positive_midpoint (a:=13452812244) (b:=13452920831) (c:=13453138012) (lo:=603999808) (mid:=604004482) (hi:=604013845) (u:=4674) (v:=9363) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13452902400=604003695 :=
  positive_midpoint (a:=13452812244) (b:=13452902400) (c:=13452920831) (lo:=603999808) (mid:=604003695) (hi:=604004482) (u:=3887) (v:=787) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13453025280=604009027 :=
  positive_midpoint (a:=13452920831) (b:=13453025280) (c:=13453138012) (lo:=604004482) (mid:=604009027) (hi:=604013845) (u:=4545) (v:=4818) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank743657FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13447059598:ℕ).primeCounting=603753087 := c4096 h0 h1
theorem rank743609FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13447927607:ℕ).primeCounting=603790316 := c4104 h0 h1
theorem rank743591FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13448253139:ℕ).primeCounting=603804300 := c4108 h0 h1
theorem rank743579FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13448470169:ℕ).primeCounting=603813559 := c4110 h0 h1
theorem rank743573FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13448578686:ℕ).primeCounting=603818246 := c4112 h0 h1
theorem rank743551FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13448976600:ℕ).primeCounting=603835440 := c4117 h0 h1
theorem rank743549FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13449012775:ℕ).primeCounting=603836983 := c4118 h0 h1
theorem rank743507FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13449772497:ℕ).primeCounting=603869546 := c4125 h0 h1
theorem rank743447FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13450857962:ℕ).primeCounting=603916198 := c4135 h0 h1
theorem rank743423FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13451292198:ℕ).primeCounting=603934864 := c4139 h0 h1
theorem rank743401FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13451690272:ℕ).primeCounting=603951820 := c4144 h0 h1
theorem rank743377FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13452124561:ℕ).primeCounting=603970487 := c4148 h0 h1
theorem rank743363FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13452377909:ℕ).primeCounting=603981311 := c4151 h0 h1
theorem rank743339FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13452812243:ℕ).primeCounting=603999808 := c4156 h0 h1
theorem rank743333FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13452920830:ℕ).primeCounting=604004482 := c4158 h0 h1
end ConfirmedCensus13113876480To13617192960
