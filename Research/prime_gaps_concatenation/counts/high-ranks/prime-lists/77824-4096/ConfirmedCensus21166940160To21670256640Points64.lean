module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c4128 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584732160=948912996 :=
  positive_midpoint (a:=21581783040) (b:=21584732160) (c:=21587927040) (lo:=948789172) (mid:=948912996) (hi:=949047600) (u:=123824) (v:=134604) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583380480=948856101 :=
  positive_midpoint (a:=21581783040) (b:=21583380480) (c:=21584732160) (lo:=948789172) (mid:=948856101) (hi:=948912996) (u:=66929) (v:=56895) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582520320=948820120 :=
  positive_midpoint (a:=21581783040) (b:=21582520320) (c:=21583380480) (lo:=948789172) (mid:=948820120) (hi:=948856101) (u:=30948) (v:=35981) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582274560=948809820 :=
  positive_midpoint (a:=21581783040) (b:=21582274560) (c:=21582520320) (lo:=948789172) (mid:=948809820) (hi:=948820120) (u:=20648) (v:=10300) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582028800=948799543 :=
  positive_midpoint (a:=21581783040) (b:=21582028800) (c:=21582274560) (lo:=948789172) (mid:=948799543) (hi:=948809820) (u:=10371) (v:=10277) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21581905920=948794357 :=
  positive_midpoint (a:=21581783040) (b:=21581905920) (c:=21582028800) (lo:=948789172) (mid:=948794357) (hi:=948799543) (u:=5185) (v:=5186) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582151680=948804713 :=
  positive_midpoint (a:=21582028800) (b:=21582151680) (c:=21582274560) (lo:=948799543) (mid:=948804713) (hi:=948809820) (u:=5170) (v:=5107) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582397440=948814962 :=
  positive_midpoint (a:=21582274560) (b:=21582397440) (c:=21582520320) (lo:=948809820) (mid:=948814962) (hi:=948820120) (u:=5142) (v:=5158) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582283536=948810222 :=
  positive_midpoint (a:=21582274560) (b:=21582283536) (c:=21582397440) (lo:=948809820) (mid:=948810222) (hi:=948814962) (u:=402) (v:=4740) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582469855=948818022 :=
  positive_midpoint (a:=21582397440) (b:=21582469855) (c:=21582520320) (lo:=948814962) (mid:=948818022) (hi:=948820120) (u:=3060) (v:=2098) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583011840=948840722 :=
  positive_midpoint (a:=21582520320) (b:=21583011840) (c:=21583380480) (lo:=948820120) (mid:=948840722) (hi:=948856101) (u:=20602) (v:=15379) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582766080=948830459 :=
  positive_midpoint (a:=21582520320) (b:=21582766080) (c:=21583011840) (lo:=948820120) (mid:=948830459) (hi:=948840722) (u:=10339) (v:=10263) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582643200=948825330 :=
  positive_midpoint (a:=21582520320) (b:=21582643200) (c:=21582766080) (lo:=948820120) (mid:=948825330) (hi:=948830459) (u:=5210) (v:=5129) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21582888960=948835573 :=
  positive_midpoint (a:=21582766080) (b:=21582888960) (c:=21583011840) (lo:=948830459) (mid:=948835573) (hi:=948840722) (u:=5114) (v:=5149) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583257600=948851047 :=
  positive_midpoint (a:=21583011840) (b:=21583257600) (c:=21583380480) (lo:=948840722) (mid:=948851047) (hi:=948856101) (u:=10325) (v:=5054) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583134720=948845886 :=
  positive_midpoint (a:=21583011840) (b:=21583134720) (c:=21583257600) (lo:=948840722) (mid:=948845886) (hi:=948851047) (u:=5164) (v:=5161) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583308333=948853144 :=
  positive_midpoint (a:=21583257600) (b:=21583308333) (c:=21583380480) (lo:=948851047) (mid:=948853144) (hi:=948856101) (u:=2097) (v:=2957) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584117760=948887090 :=
  positive_midpoint (a:=21583380480) (b:=21584117760) (c:=21584732160) (lo:=948856101) (mid:=948887090) (hi:=948912996) (u:=30989) (v:=25906) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583681011=948868704 :=
  positive_midpoint (a:=21583380480) (b:=21583681011) (c:=21584117760) (lo:=948856101) (mid:=948868704) (hi:=948887090) (u:=12603) (v:=18386) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583503360=948861262 :=
  positive_midpoint (a:=21583380480) (b:=21583503360) (c:=21583681011) (lo:=948856101) (mid:=948861262) (hi:=948868704) (u:=5161) (v:=7442) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583401501=948857002 :=
  positive_midpoint (a:=21583380480) (b:=21583401501) (c:=21583503360) (lo:=948856101) (mid:=948857002) (hi:=948861262) (u:=901) (v:=4260) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583626240=948866369 :=
  positive_midpoint (a:=21583503360) (b:=21583626240) (c:=21583681011) (lo:=948861262) (mid:=948866369) (hi:=948868704) (u:=5107) (v:=2335) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583872000=948876784 :=
  positive_midpoint (a:=21583681011) (b:=21583872000) (c:=21584117760) (lo:=948868704) (mid:=948876784) (hi:=948887090) (u:=8080) (v:=10306) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583749120=948871541 :=
  positive_midpoint (a:=21583681011) (b:=21583749120) (c:=21583872000) (lo:=948868704) (mid:=948871541) (hi:=948876784) (u:=2837) (v:=5243) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21583994880=948881953 :=
  positive_midpoint (a:=21583872000) (b:=21583994880) (c:=21584117760) (lo:=948876784) (mid:=948881953) (hi:=948887090) (u:=5169) (v:=5137) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584426405=948900071 :=
  positive_midpoint (a:=21584117760) (b:=21584426405) (c:=21584732160) (lo:=948887090) (mid:=948900071) (hi:=948912996) (u:=12981) (v:=12925) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584240640=948892288 :=
  positive_midpoint (a:=21584117760) (b:=21584240640) (c:=21584426405) (lo:=948887090) (mid:=948892288) (hi:=948900071) (u:=5198) (v:=7783) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584146876=948888326 :=
  positive_midpoint (a:=21584117760) (b:=21584146876) (c:=21584240640) (lo:=948887090) (mid:=948888326) (hi:=948892288) (u:=1236) (v:=3962) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584363520=948897439 :=
  positive_midpoint (a:=21584240640) (b:=21584363520) (c:=21584426405) (lo:=948892288) (mid:=948897439) (hi:=948900071) (u:=5151) (v:=2632) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584609280=948907802 :=
  positive_midpoint (a:=21584426405) (b:=21584609280) (c:=21584732160) (lo:=948900071) (mid:=948907802) (hi:=948912996) (u:=7731) (v:=5194) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584486400=948902660 :=
  positive_midpoint (a:=21584426405) (b:=21584486400) (c:=21584609280) (lo:=948900071) (mid:=948902660) (hi:=948907802) (u:=2589) (v:=5142) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584705941=948911893 :=
  positive_midpoint (a:=21584609280) (b:=21584705941) (c:=21584732160) (lo:=948907802) (mid:=948911893) (hi:=948912996) (u:=4091) (v:=1103) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586452480=948985269 :=
  positive_midpoint (a:=21584732160) (b:=21586452480) (c:=21587927040) (lo:=948912996) (mid:=948985269) (hi:=949047600) (u:=72273) (v:=62331) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585592320=948948994 :=
  positive_midpoint (a:=21584732160) (b:=21585592320) (c:=21586452480) (lo:=948912996) (mid:=948948994) (hi:=948985269) (u:=35998) (v:=36275) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585100800=948928439 :=
  positive_midpoint (a:=21584732160) (b:=21585100800) (c:=21585592320) (lo:=948912996) (mid:=948928439) (hi:=948948994) (u:=15443) (v:=20555) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584977920=948923248 :=
  positive_midpoint (a:=21584732160) (b:=21584977920) (c:=21585100800) (lo:=948912996) (mid:=948923248) (hi:=948928439) (u:=10252) (v:=5191) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21584855040=948918105 :=
  positive_midpoint (a:=21584732160) (b:=21584855040) (c:=21584977920) (lo:=948912996) (mid:=948918105) (hi:=948923248) (u:=5109) (v:=5143) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585078667=948927511 :=
  positive_midpoint (a:=21584977920) (b:=21585078667) (c:=21585100800) (lo:=948923248) (mid:=948927511) (hi:=948928439) (u:=4263) (v:=928) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585346560=948938712 :=
  positive_midpoint (a:=21585100800) (b:=21585346560) (c:=21585592320) (lo:=948928439) (mid:=948938712) (hi:=948948994) (u:=10273) (v:=10282) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585223680=948933568 :=
  positive_midpoint (a:=21585100800) (b:=21585223680) (c:=21585346560) (lo:=948928439) (mid:=948933568) (hi:=948938712) (u:=5129) (v:=5144) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585469440=948943838 :=
  positive_midpoint (a:=21585346560) (b:=21585469440) (c:=21585592320) (lo:=948938712) (mid:=948943838) (hi:=948948994) (u:=5126) (v:=5156) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586083840=948969663 :=
  positive_midpoint (a:=21585592320) (b:=21586083840) (c:=21586452480) (lo:=948948994) (mid:=948969663) (hi:=948985269) (u:=20669) (v:=15606) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585838080=948959350 :=
  positive_midpoint (a:=21585592320) (b:=21585838080) (c:=21586083840) (lo:=948948994) (mid:=948959350) (hi:=948969663) (u:=10356) (v:=10313) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585715200=948954214 :=
  positive_midpoint (a:=21585592320) (b:=21585715200) (c:=21585838080) (lo:=948948994) (mid:=948954214) (hi:=948959350) (u:=5220) (v:=5136) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21585960960=948964527 :=
  positive_midpoint (a:=21585838080) (b:=21585960960) (c:=21586083840) (lo:=948959350) (mid:=948964527) (hi:=948969663) (u:=5177) (v:=5136) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586206720=948974830 :=
  positive_midpoint (a:=21586083840) (b:=21586206720) (c:=21586452480) (lo:=948969663) (mid:=948974830) (hi:=948985269) (u:=5167) (v:=10439) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586103730=948970500 :=
  positive_midpoint (a:=21586083840) (b:=21586103730) (c:=21586206720) (lo:=948969663) (mid:=948970500) (hi:=948974830) (u:=837) (v:=4330) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586329600=948979987 :=
  positive_midpoint (a:=21586206720) (b:=21586329600) (c:=21586452480) (lo:=948974830) (mid:=948979987) (hi:=948985269) (u:=5157) (v:=5282) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587189760=949016450 :=
  positive_midpoint (a:=21586452480) (b:=21587189760) (c:=21587927040) (lo:=948985269) (mid:=949016450) (hi:=949047600) (u:=31181) (v:=31150) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586756094=948998022 :=
  positive_midpoint (a:=21586452480) (b:=21586756094) (c:=21587189760) (lo:=948985269) (mid:=948998022) (hi:=949016450) (u:=12753) (v:=18428) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586662897=948994142 :=
  positive_midpoint (a:=21586452480) (b:=21586662897) (c:=21586756094) (lo:=948985269) (mid:=948994142) (hi:=948998022) (u:=8873) (v:=3880) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586575360=948990507 :=
  positive_midpoint (a:=21586452480) (b:=21586575360) (c:=21586662897) (lo:=948985269) (mid:=948990507) (hi:=948994142) (u:=5238) (v:=3635) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586698240=948995585 :=
  positive_midpoint (a:=21586662897) (b:=21586698240) (c:=21586756094) (lo:=948994142) (mid:=948995585) (hi:=948998022) (u:=1443) (v:=2437) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586944000=949006029 :=
  positive_midpoint (a:=21586756094) (b:=21586944000) (c:=21587189760) (lo:=948998022) (mid:=949006029) (hi:=949016450) (u:=8007) (v:=10421) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21586821120=949000795 :=
  positive_midpoint (a:=21586756094) (b:=21586821120) (c:=21586944000) (lo:=948998022) (mid:=949000795) (hi:=949006029) (u:=2773) (v:=5234) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587066880=949011204 :=
  positive_midpoint (a:=21586944000) (b:=21587066880) (c:=21587189760) (lo:=949006029) (mid:=949011204) (hi:=949016450) (u:=5175) (v:=5246) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587501701=949029679 :=
  positive_midpoint (a:=21587189760) (b:=21587501701) (c:=21587927040) (lo:=949016450) (mid:=949029679) (hi:=949047600) (u:=13229) (v:=17921) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587312640=949021633 :=
  positive_midpoint (a:=21587189760) (b:=21587312640) (c:=21587501701) (lo:=949016450) (mid:=949021633) (hi:=949029679) (u:=5183) (v:=8046) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587222092=949017813 :=
  positive_midpoint (a:=21587189760) (b:=21587222092) (c:=21587312640) (lo:=949016450) (mid:=949017813) (hi:=949021633) (u:=1363) (v:=3820) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587435520=949026865 :=
  positive_midpoint (a:=21587312640) (b:=21587435520) (c:=21587501701) (lo:=949021633) (mid:=949026865) (hi:=949029679) (u:=5232) (v:=2814) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587681280=949037275 :=
  positive_midpoint (a:=21587501701) (b:=21587681280) (c:=21587927040) (lo:=949029679) (mid:=949037275) (hi:=949047600) (u:=7596) (v:=10325) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587558400=949032039 :=
  positive_midpoint (a:=21587501701) (b:=21587558400) (c:=21587681280) (lo:=949029679) (mid:=949032039) (hi:=949037275) (u:=2360) (v:=5236) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21587804160=949042498 :=
  positive_midpoint (a:=21587681280) (b:=21587804160) (c:=21587927040) (lo:=949037275) (mid:=949042498) (hi:=949047600) (u:=5223) (v:=5102) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank463343FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21582283535:ℕ).primeCounting=948810222 := c4101 h0 h1
theorem rank463339FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21582469854:ℕ).primeCounting=948818022 := c4103 h0 h1
theorem rank463321FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21583308332:ℕ).primeCounting=948853144 := c4111 h0 h1
theorem rank463319FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21583401500:ℕ).primeCounting=948857002 := c4113 h0 h1
theorem rank463313FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21583681010:ℕ).primeCounting=948868704 := c4116 h0 h1
theorem rank463303FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21584146875:ℕ).primeCounting=948888326 := c4121 h0 h1
theorem rank463297FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21584426404:ℕ).primeCounting=948900071 := c4124 h0 h1
theorem rank463291FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21584705940:ℕ).primeCounting=948911893 := c4127 h0 h1
theorem rank463283FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21585078666:ℕ).primeCounting=948927511 := c4131 h0 h1
theorem rank463261FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21586103729:ℕ).primeCounting=948970500 := c4141 h0 h1
theorem rank463249FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21586662896:ℕ).primeCounting=948994142 := c4146 h0 h1
theorem rank463247FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21586756093:ℕ).primeCounting=948998022 := c4148 h0 h1
theorem rank463237FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21587222091:ℕ).primeCounting=949017813 := c4153 h0 h1
theorem rank463231FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21587501700:ℕ).primeCounting=949029679 := c4156 h0 h1
end ConfirmedCensus21166940160To21670256640
