module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c4128 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004378799=712986165 :=
  positive_midpoint (a:=16001064960) (b:=16004378799) (c:=16006991855) (lo:=712845063) (mid:=712986165) (hi:=713097267) (u:=141102) (v:=111102) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002908160=712923495 :=
  positive_midpoint (a:=16001064960) (b:=16002908160) (c:=16004378799) (lo:=712845063) (mid:=712923495) (hi:=712986165) (u:=78432) (v:=62670) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002048000=712886911 :=
  positive_midpoint (a:=16001064960) (b:=16002048000) (c:=16002908160) (lo:=712845063) (mid:=712886911) (hi:=712923495) (u:=41848) (v:=36584) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001556480=712865934 :=
  positive_midpoint (a:=16001064960) (b:=16001556480) (c:=16002048000) (lo:=712845063) (mid:=712865934) (hi:=712886911) (u:=20871) (v:=20977) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001310720=712855518 :=
  positive_midpoint (a:=16001064960) (b:=16001310720) (c:=16001556480) (lo:=712845063) (mid:=712855518) (hi:=712865934) (u:=10455) (v:=10416) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001187840=712850335 :=
  positive_midpoint (a:=16001064960) (b:=16001187840) (c:=16001310720) (lo:=712845063) (mid:=712850335) (hi:=712855518) (u:=5272) (v:=5183) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001433600=712860718 :=
  positive_midpoint (a:=16001310720) (b:=16001433600) (c:=16001556480) (lo:=712855518) (mid:=712860718) (hi:=712865934) (u:=5200) (v:=5216) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001802240=712876410 :=
  positive_midpoint (a:=16001556480) (b:=16001802240) (c:=16002048000) (lo:=712865934) (mid:=712876410) (hi:=712886911) (u:=10476) (v:=10501) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001679360=712871142 :=
  positive_midpoint (a:=16001556480) (b:=16001679360) (c:=16001802240) (lo:=712865934) (mid:=712871142) (hi:=712876410) (u:=5208) (v:=5268) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16001925120=712881696 :=
  positive_midpoint (a:=16001802240) (b:=16001925120) (c:=16002048000) (lo:=712876410) (mid:=712881696) (hi:=712886911) (u:=5286) (v:=5215) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002416640=712902595 :=
  positive_midpoint (a:=16002048000) (b:=16002416640) (c:=16002908160) (lo:=712886911) (mid:=712902595) (hi:=712923495) (u:=15684) (v:=20900) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002170880=712892093 :=
  positive_midpoint (a:=16002048000) (b:=16002170880) (c:=16002416640) (lo:=712886911) (mid:=712892093) (hi:=712902595) (u:=5182) (v:=10502) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002125083=712890174 :=
  positive_midpoint (a:=16002048000) (b:=16002125083) (c:=16002170880) (lo:=712886911) (mid:=712890174) (hi:=712892093) (u:=3263) (v:=1919) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002293760=712897340 :=
  positive_midpoint (a:=16002170880) (b:=16002293760) (c:=16002416640) (lo:=712892093) (mid:=712897340) (hi:=712902595) (u:=5247) (v:=5255) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002662400=712913043 :=
  positive_midpoint (a:=16002416640) (b:=16002662400) (c:=16002908160) (lo:=712902595) (mid:=712913043) (hi:=712923495) (u:=10448) (v:=10452) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002539520=712907817 :=
  positive_midpoint (a:=16002416640) (b:=16002539520) (c:=16002662400) (lo:=712902595) (mid:=712907817) (hi:=712913043) (u:=5222) (v:=5226) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16002785280=712918238 :=
  positive_midpoint (a:=16002662400) (b:=16002785280) (c:=16002908160) (lo:=712913043) (mid:=712918238) (hi:=712923495) (u:=5195) (v:=5257) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003768320=712960006 :=
  positive_midpoint (a:=16002908160) (b:=16003768320) (c:=16004378799) (lo:=712923495) (mid:=712960006) (hi:=712986165) (u:=36511) (v:=26159) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003399680=712944351 :=
  positive_midpoint (a:=16002908160) (b:=16003399680) (c:=16003768320) (lo:=712923495) (mid:=712944351) (hi:=712960006) (u:=20856) (v:=15655) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003153920=712933915 :=
  positive_midpoint (a:=16002908160) (b:=16003153920) (c:=16003399680) (lo:=712923495) (mid:=712933915) (hi:=712944351) (u:=10420) (v:=10436) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003031040=712928782 :=
  positive_midpoint (a:=16002908160) (b:=16003031040) (c:=16003153920) (lo:=712923495) (mid:=712928782) (hi:=712933915) (u:=5287) (v:=5133) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003276800=712939122 :=
  positive_midpoint (a:=16003153920) (b:=16003276800) (c:=16003399680) (lo:=712933915) (mid:=712939122) (hi:=712944351) (u:=5207) (v:=5229) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003610415=712953330 :=
  positive_midpoint (a:=16003399680) (b:=16003610415) (c:=16003768320) (lo:=712944351) (mid:=712953330) (hi:=712960006) (u:=8979) (v:=6676) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003522560=712949563 :=
  positive_midpoint (a:=16003399680) (b:=16003522560) (c:=16003610415) (lo:=712944351) (mid:=712949563) (hi:=712953330) (u:=5212) (v:=3767) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003645440=712954821 :=
  positive_midpoint (a:=16003610415) (b:=16003645440) (c:=16003768320) (lo:=712953330) (mid:=712954821) (hi:=712960006) (u:=1491) (v:=5185) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004014080=712970522 :=
  positive_midpoint (a:=16003768320) (b:=16004014080) (c:=16004378799) (lo:=712960006) (mid:=712970522) (hi:=712986165) (u:=10516) (v:=15643) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003891200=712965388 :=
  positive_midpoint (a:=16003768320) (b:=16003891200) (c:=16004014080) (lo:=712960006) (mid:=712965388) (hi:=712970522) (u:=5382) (v:=5134) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003815310=712962066 :=
  positive_midpoint (a:=16003768320) (b:=16003815310) (c:=16003891200) (lo:=712960006) (mid:=712962066) (hi:=712965388) (u:=2060) (v:=3322) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16003917760=712966478 :=
  positive_midpoint (a:=16003891200) (b:=16003917760) (c:=16004014080) (lo:=712965388) (mid:=712966478) (hi:=712970522) (u:=1090) (v:=4044) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004136960=712975823 :=
  positive_midpoint (a:=16004014080) (b:=16004136960) (c:=16004378799) (lo:=712970522) (mid:=712975823) (hi:=712986165) (u:=5301) (v:=10342) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004122662=712975219 :=
  positive_midpoint (a:=16004014080) (b:=16004122662) (c:=16004136960) (lo:=712970522) (mid:=712975219) (hi:=712975823) (u:=4697) (v:=604) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004259840=712981074 :=
  positive_midpoint (a:=16004136960) (b:=16004259840) (c:=16004378799) (lo:=712975823) (mid:=712981074) (hi:=712986165) (u:=5251) (v:=5091) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005611520=713038649 :=
  positive_midpoint (a:=16004378799) (b:=16005611520) (c:=16006991855) (lo:=712986165) (mid:=713038649) (hi:=713097267) (u:=52484) (v:=58618) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005044791=713014481 :=
  positive_midpoint (a:=16004378799) (b:=16005044791) (c:=16005611520) (lo:=712986165) (mid:=713014481) (hi:=713038649) (u:=28316) (v:=24168) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004751360=713001962 :=
  positive_midpoint (a:=16004378799) (b:=16004751360) (c:=16005044791) (lo:=712986165) (mid:=713001962) (hi:=713014481) (u:=15797) (v:=12519) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004505600=712991588 :=
  positive_midpoint (a:=16004378799) (b:=16004505600) (c:=16004751360) (lo:=712986165) (mid:=712991588) (hi:=713001962) (u:=5423) (v:=10374) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004382720=712986339 :=
  positive_midpoint (a:=16004378799) (b:=16004382720) (c:=16004505600) (lo:=712986165) (mid:=712986339) (hi:=712991588) (u:=174) (v:=5249) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004628480=712996848 :=
  positive_midpoint (a:=16004505600) (b:=16004628480) (c:=16004751360) (lo:=712991588) (mid:=712996848) (hi:=713001962) (u:=5260) (v:=5114) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004891095=713007861 :=
  positive_midpoint (a:=16004751360) (b:=16004891095) (c:=16005044791) (lo:=713001962) (mid:=713007861) (hi:=713014481) (u:=5899) (v:=6620) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004874240=713007142 :=
  positive_midpoint (a:=16004751360) (b:=16004874240) (c:=16004891095) (lo:=713001962) (mid:=713007142) (hi:=713007861) (u:=5180) (v:=719) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16004997120=713012425 :=
  positive_midpoint (a:=16004891095) (b:=16004997120) (c:=16005044791) (lo:=713007861) (mid:=713012425) (hi:=713014481) (u:=4564) (v:=2056) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005352190=713027562 :=
  positive_midpoint (a:=16005044791) (b:=16005352190) (c:=16005611520) (lo:=713014481) (mid:=713027562) (hi:=713038649) (u:=13081) (v:=11087) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005198489=713021002 :=
  positive_midpoint (a:=16005044791) (b:=16005198489) (c:=16005352190) (lo:=713014481) (mid:=713021002) (hi:=713027562) (u:=6521) (v:=6560) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005120000=713017654 :=
  positive_midpoint (a:=16005044791) (b:=16005120000) (c:=16005198489) (lo:=713014481) (mid:=713017654) (hi:=713021002) (u:=3173) (v:=3348) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005242880=713022902 :=
  positive_midpoint (a:=16005198489) (b:=16005242880) (c:=16005352190) (lo:=713021002) (mid:=713022902) (hi:=713027562) (u:=1900) (v:=4660) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005454659=713031933 :=
  positive_midpoint (a:=16005352190) (b:=16005454659) (c:=16005611520) (lo:=713027562) (mid:=713031933) (hi:=713038649) (u:=4371) (v:=6716) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005365760=713028125 :=
  positive_midpoint (a:=16005352190) (b:=16005365760) (c:=16005454659) (lo:=713027562) (mid:=713028125) (hi:=713031933) (u:=563) (v:=3808) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005488640=713033375 :=
  positive_midpoint (a:=16005454659) (b:=16005488640) (c:=16005611520) (lo:=713031933) (mid:=713033375) (hi:=713038649) (u:=1442) (v:=5274) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006348800=713069945 :=
  positive_midpoint (a:=16005611520) (b:=16006348800) (c:=16006991855) (lo:=713038649) (mid:=713069945) (hi:=713097267) (u:=31296) (v:=27322) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005980160=713054306 :=
  positive_midpoint (a:=16005611520) (b:=16005980160) (c:=16006348800) (lo:=713038649) (mid:=713054306) (hi:=713069945) (u:=15657) (v:=15639) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005857280=713049088 :=
  positive_midpoint (a:=16005611520) (b:=16005857280) (c:=16005980160) (lo:=713038649) (mid:=713049088) (hi:=713054306) (u:=10439) (v:=5218) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005734400=713043896 :=
  positive_midpoint (a:=16005611520) (b:=16005734400) (c:=16005857280) (lo:=713038649) (mid:=713043896) (hi:=713049088) (u:=5247) (v:=5192) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16005915787=713051609 :=
  positive_midpoint (a:=16005857280) (b:=16005915787) (c:=16005980160) (lo:=713049088) (mid:=713051609) (hi:=713054306) (u:=2521) (v:=2697) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006103040=713059500 :=
  positive_midpoint (a:=16005980160) (b:=16006103040) (c:=16006348800) (lo:=713054306) (mid:=713059500) (hi:=713069945) (u:=5194) (v:=10445) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006069502=713058114 :=
  positive_midpoint (a:=16005980160) (b:=16006069502) (c:=16006103040) (lo:=713054306) (mid:=713058114) (hi:=713059500) (u:=3808) (v:=1386) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006225920=713064762 :=
  positive_midpoint (a:=16006103040) (b:=16006225920) (c:=16006348800) (lo:=713059500) (mid:=713064762) (hi:=713069945) (u:=5262) (v:=5183) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006735635=713086430 :=
  positive_midpoint (a:=16006348800) (b:=16006735635) (c:=16006991855) (lo:=713069945) (mid:=713086430) (hi:=713097267) (u:=16485) (v:=10837) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006594560=713080376 :=
  positive_midpoint (a:=16006348800) (b:=16006594560) (c:=16006735635) (lo:=713069945) (mid:=713080376) (hi:=713086430) (u:=10431) (v:=6054) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006471680=713075140 :=
  positive_midpoint (a:=16006348800) (b:=16006471680) (c:=16006594560) (lo:=713069945) (mid:=713075140) (hi:=713080376) (u:=5195) (v:=5236) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006717440=713085650 :=
  positive_midpoint (a:=16006594560) (b:=16006717440) (c:=16006735635) (lo:=713080376) (mid:=713085650) (hi:=713086430) (u:=5274) (v:=780) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006889366=713093028 :=
  positive_midpoint (a:=16006735635) (b:=16006889366) (c:=16006991855) (lo:=713086430) (mid:=713093028) (hi:=713097267) (u:=6598) (v:=4239) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006840320=713090920 :=
  positive_midpoint (a:=16006735635) (b:=16006840320) (c:=16006889366) (lo:=713086430) (mid:=713090920) (hi:=713093028) (u:=4490) (v:=2108) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 16006963200=713096084 :=
  positive_midpoint (a:=16006889366) (b:=16006963200) (c:=16006991855) (lo:=713093028) (mid:=713096084) (hi:=713097267) (u:=3056) (v:=1183) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank624917FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16002125082:ℕ).primeCounting=712890174 := c4105 h0 h1
theorem rank624859FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16003610414:ℕ).primeCounting=712953330 := c4118 h0 h1
theorem rank624851FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16003815309:ℕ).primeCounting=712962066 := c4121 h0 h1
theorem rank624847FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16003917759:ℕ).primeCounting=712966478 := c4123 h0 h1
theorem rank624839FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16004122661:ℕ).primeCounting=712975219 := c4125 h0 h1
theorem rank624829FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16004378798:ℕ).primeCounting=712986165 := c4128 h0 h1
theorem rank624809FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16004891094:ℕ).primeCounting=713007861 := c4134 h0 h1
theorem rank624803FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16005044790:ℕ).primeCounting=713014481 := c4136 h0 h1
theorem rank624797FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16005198488:ℕ).primeCounting=713021002 := c4138 h0 h1
theorem rank624791FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16005352189:ℕ).primeCounting=713027562 := c4140 h0 h1
theorem rank624787FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16005454658:ℕ).primeCounting=713031933 := c4142 h0 h1
theorem rank624769FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16005915786:ℕ).primeCounting=713051609 := c4147 h0 h1
theorem rank624763FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16006069501:ℕ).primeCounting=713058114 := c4149 h0 h1
theorem rank624737FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16006735634:ℕ).primeCounting=713086430 := c4156 h0 h1
theorem rank624731FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (16006889365:ℕ).primeCounting=713093028 := c4158 h0 h1
end ConfirmedCensus15630458880To16133775360
