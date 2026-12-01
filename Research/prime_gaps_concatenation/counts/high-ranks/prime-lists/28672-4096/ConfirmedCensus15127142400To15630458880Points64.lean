module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c4128 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491112960=691125896 :=
  positive_midpoint (a:=15488291626) (b:=15491112960) (c:=15493570560) (lo:=691005914) (mid:=691125896) (hi:=691230685) (u:=119982) (v:=104789) b4096_4128 b4128_4160 (c4096 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4112 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489638400=691063137 :=
  positive_midpoint (a:=15488291626) (b:=15489638400) (c:=15491112960) (lo:=691005914) (mid:=691063137) (hi:=691125896) (u:=57223) (v:=62759) b4096_4112 b4112_4128 (c4096 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4104 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488901120=691031813 :=
  positive_midpoint (a:=15488291626) (b:=15488901120) (c:=15489638400) (lo:=691005914) (mid:=691031813) (hi:=691063137) (u:=25899) (v:=31324) b4096_4104 b4104_4112 (c4096 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4100 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488532480=691016079 :=
  positive_midpoint (a:=15488291626) (b:=15488532480) (c:=15488901120) (lo:=691005914) (mid:=691016079) (hi:=691031813) (u:=10165) (v:=15734) b4096_4100 b4100_4104 (c4096 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4098 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488409600=691010871 :=
  positive_midpoint (a:=15488291626) (b:=15488409600) (c:=15488532480) (lo:=691005914) (mid:=691010871) (hi:=691016079) (u:=4957) (v:=5208) b4096_4098 b4098_4100 (c4096 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4097 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488339604=691007935 :=
  positive_midpoint (a:=15488291626) (b:=15488339604) (c:=15488409600) (lo:=691005914) (mid:=691007935) (hi:=691010871) (u:=2021) (v:=2936) delta4096 delta4097 (c4096 h0 h1) (c4098 h0 h1) (by decide) (by decide)
theorem c4099 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488483539=691013985 :=
  positive_midpoint (a:=15488409600) (b:=15488483539) (c:=15488532480) (lo:=691010871) (mid:=691013985) (hi:=691016079) (u:=3114) (v:=2094) delta4098 delta4099 (c4098 h0 h1) (c4100 h0 h1) (by decide) (by decide)
theorem c4102 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488771416=691026221 :=
  positive_midpoint (a:=15488532480) (b:=15488771416) (c:=15488901120) (lo:=691016079) (mid:=691026221) (hi:=691031813) (u:=10142) (v:=5592) b4100_4102 b4102_4104 (c4100 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4101 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488655360=691021238 :=
  positive_midpoint (a:=15488532480) (b:=15488655360) (c:=15488771416) (lo:=691016079) (mid:=691021238) (hi:=691026221) (u:=5159) (v:=4983) delta4100 delta4101 (c4100 h0 h1) (c4102 h0 h1) (by decide) (by decide)
theorem c4103 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15488778240=691026482 :=
  positive_midpoint (a:=15488771416) (b:=15488778240) (c:=15488901120) (lo:=691026221) (mid:=691026482) (hi:=691031813) (u:=261) (v:=5331) delta4102 delta4103 (c4102 h0 h1) (c4104 h0 h1) (by decide) (by decide)
theorem c4108 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489269760=691047482 :=
  positive_midpoint (a:=15488901120) (b:=15489269760) (c:=15489638400) (lo:=691031813) (mid:=691047482) (hi:=691063137) (u:=15669) (v:=15655) b4104_4108 b4108_4112 (c4104 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4106 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489146880=691042233 :=
  positive_midpoint (a:=15488901120) (b:=15489146880) (c:=15489269760) (lo:=691031813) (mid:=691042233) (hi:=691047482) (u:=10420) (v:=5249) b4104_4106 b4106_4108 (c4104 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4105 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489024000=691037040 :=
  positive_midpoint (a:=15488901120) (b:=15489024000) (c:=15489146880) (lo:=691031813) (mid:=691037040) (hi:=691042233) (u:=5227) (v:=5193) delta4104 delta4105 (c4104 h0 h1) (c4106 h0 h1) (by decide) (by decide)
theorem c4107 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489203251=691044610 :=
  positive_midpoint (a:=15489146880) (b:=15489203251) (c:=15489269760) (lo:=691042233) (mid:=691044610) (hi:=691047482) (u:=2377) (v:=2872) delta4106 delta4107 (c4106 h0 h1) (c4108 h0 h1) (by decide) (by decide)
theorem c4110 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489491155=691056980 :=
  positive_midpoint (a:=15489269760) (b:=15489491155) (c:=15489638400) (lo:=691047482) (mid:=691056980) (hi:=691063137) (u:=9498) (v:=6157) b4108_4110 b4110_4112 (c4108 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4109 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489392640=691052766 :=
  positive_midpoint (a:=15489269760) (b:=15489392640) (c:=15489491155) (lo:=691047482) (mid:=691052766) (hi:=691056980) (u:=5284) (v:=4214) delta4108 delta4109 (c4108 h0 h1) (c4110 h0 h1) (by decide) (by decide)
theorem c4111 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489515520=691057958 :=
  positive_midpoint (a:=15489491155) (b:=15489515520) (c:=15489638400) (lo:=691056980) (mid:=691057958) (hi:=691063137) (u:=978) (v:=5179) delta4110 delta4111 (c4110 h0 h1) (c4112 h0 h1) (by decide) (by decide)
theorem c4120 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490162973=691085527 :=
  positive_midpoint (a:=15489638400) (b:=15490162973) (c:=15491112960) (lo:=691063137) (mid:=691085527) (hi:=691125896) (u:=22390) (v:=40369) b4112_4120 b4120_4128 (c4112 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4116 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489923031=691075239 :=
  positive_midpoint (a:=15489638400) (b:=15489923031) (c:=15490162973) (lo:=691063137) (mid:=691075239) (hi:=691085527) (u:=12102) (v:=10288) b4112_4116 b4116_4120 (c4112 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4114 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489875044=691073175 :=
  positive_midpoint (a:=15489638400) (b:=15489875044) (c:=15489923031) (lo:=691063137) (mid:=691073175) (hi:=691075239) (u:=10038) (v:=2064) b4112_4114 b4114_4116 (c4112 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4113 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489761280=691068359 :=
  positive_midpoint (a:=15489638400) (b:=15489761280) (c:=15489875044) (lo:=691063137) (mid:=691068359) (hi:=691073175) (u:=5222) (v:=4816) delta4112 delta4113 (c4112 h0 h1) (c4114 h0 h1) (by decide) (by decide)
theorem c4115 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15489884160=691073568 :=
  positive_midpoint (a:=15489875044) (b:=15489884160) (c:=15489923031) (lo:=691073175) (mid:=691073568) (hi:=691075239) (u:=393) (v:=1671) delta4114 delta4115 (c4114 h0 h1) (c4116 h0 h1) (by decide) (by decide)
theorem c4118 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490019007=691079368 :=
  positive_midpoint (a:=15489923031) (b:=15490019007) (c:=15490162973) (lo:=691075239) (mid:=691079368) (hi:=691085527) (u:=4129) (v:=6159) b4116_4118 b4118_4120 (c4116 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4117 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490007040=691078841 :=
  positive_midpoint (a:=15489923031) (b:=15490007040) (c:=15490019007) (lo:=691075239) (mid:=691078841) (hi:=691079368) (u:=3602) (v:=527) delta4116 delta4117 (c4116 h0 h1) (c4118 h0 h1) (by decide) (by decide)
theorem c4119 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490129920=691084091 :=
  positive_midpoint (a:=15490019007) (b:=15490129920) (c:=15490162973) (lo:=691079368) (mid:=691084091) (hi:=691085527) (u:=4723) (v:=1436) delta4118 delta4119 (c4118 h0 h1) (c4120 h0 h1) (by decide) (by decide)
theorem c4124 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490621440=691104952 :=
  positive_midpoint (a:=15490162973) (b:=15490621440) (c:=15491112960) (lo:=691085527) (mid:=691104952) (hi:=691125896) (u:=19425) (v:=20944) b4120_4124 b4124_4128 (c4120 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4122 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490375680=691094569 :=
  positive_midpoint (a:=15490162973) (b:=15490375680) (c:=15490621440) (lo:=691085527) (mid:=691094569) (hi:=691104952) (u:=9042) (v:=10383) b4120_4122 b4122_4124 (c4120 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4121 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490252800=691089364 :=
  positive_midpoint (a:=15490162973) (b:=15490252800) (c:=15490375680) (lo:=691085527) (mid:=691089364) (hi:=691094569) (u:=3837) (v:=5205) delta4120 delta4121 (c4120 h0 h1) (c4122 h0 h1) (by decide) (by decide)
theorem c4123 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490498560=691099771 :=
  positive_midpoint (a:=15490375680) (b:=15490498560) (c:=15490621440) (lo:=691094569) (mid:=691099771) (hi:=691104952) (u:=5202) (v:=5181) delta4122 delta4123 (c4122 h0 h1) (c4124 h0 h1) (by decide) (by decide)
theorem c4126 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490867200=691115343 :=
  positive_midpoint (a:=15490621440) (b:=15490867200) (c:=15491112960) (lo:=691104952) (mid:=691115343) (hi:=691125896) (u:=10391) (v:=10553) b4124_4126 b4126_4128 (c4124 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4125 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490744320=691110120 :=
  positive_midpoint (a:=15490621440) (b:=15490744320) (c:=15490867200) (lo:=691104952) (mid:=691110120) (hi:=691115343) (u:=5168) (v:=5223) delta4124 delta4125 (c4124 h0 h1) (c4126 h0 h1) (by decide) (by decide)
theorem c4127 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15490990080=691120668 :=
  positive_midpoint (a:=15490867200) (b:=15490990080) (c:=15491112960) (lo:=691115343) (mid:=691120668) (hi:=691125896) (u:=5325) (v:=5228) delta4126 delta4127 (c4126 h0 h1) (c4128 h0 h1) (by decide) (by decide)
theorem c4144 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492218880=691173031 :=
  positive_midpoint (a:=15491112960) (b:=15492218880) (c:=15493570560) (lo:=691125896) (mid:=691173031) (hi:=691230685) (u:=47135) (v:=57654) b4128_4144 b4144_4160 (c4128 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4136 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491727360=691151990 :=
  positive_midpoint (a:=15491112960) (b:=15491727360) (c:=15492218880) (lo:=691125896) (mid:=691151990) (hi:=691173031) (u:=26094) (v:=21041) b4128_4136 b4136_4144 (c4128 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4132 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491358720=691136379 :=
  positive_midpoint (a:=15491112960) (b:=15491358720) (c:=15491727360) (lo:=691125896) (mid:=691136379) (hi:=691151990) (u:=10483) (v:=15611) b4128_4132 b4132_4136 (c4128 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4130 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491218803=691130436 :=
  positive_midpoint (a:=15491112960) (b:=15491218803) (c:=15491358720) (lo:=691125896) (mid:=691130436) (hi:=691136379) (u:=4540) (v:=5943) b4128_4130 b4130_4132 (c4128 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4129 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491170808=691128390 :=
  positive_midpoint (a:=15491112960) (b:=15491170808) (c:=15491218803) (lo:=691125896) (mid:=691128390) (hi:=691130436) (u:=2494) (v:=2046) delta4128 delta4129 (c4128 h0 h1) (c4130 h0 h1) (by decide) (by decide)
theorem c4131 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491235840=691131129 :=
  positive_midpoint (a:=15491218803) (b:=15491235840) (c:=15491358720) (lo:=691130436) (mid:=691131129) (hi:=691136379) (u:=693) (v:=5250) delta4130 delta4131 (c4130 h0 h1) (c4132 h0 h1) (by decide) (by decide)
theorem c4134 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491481600=691141616 :=
  positive_midpoint (a:=15491358720) (b:=15491481600) (c:=15491727360) (lo:=691136379) (mid:=691141616) (hi:=691151990) (u:=5237) (v:=10374) b4132_4134 b4134_4136 (c4132 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4133 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491362791=691136548 :=
  positive_midpoint (a:=15491358720) (b:=15491362791) (c:=15491481600) (lo:=691136379) (mid:=691136548) (hi:=691141616) (u:=169) (v:=5068) delta4132 delta4133 (c4132 h0 h1) (c4134 h0 h1) (by decide) (by decide)
theorem c4135 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491604480=691146837 :=
  positive_midpoint (a:=15491481600) (b:=15491604480) (c:=15491727360) (lo:=691141616) (mid:=691146837) (hi:=691151990) (u:=5221) (v:=5153) delta4134 delta4135 (c4134 h0 h1) (c4136 h0 h1) (by decide) (by decide)
theorem c4140 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491938770=691161098 :=
  positive_midpoint (a:=15491727360) (b:=15491938770) (c:=15492218880) (lo:=691151990) (mid:=691161098) (hi:=691173031) (u:=9108) (v:=11933) b4136_4140 b4140_4144 (c4136 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4138 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491850240=691157285 :=
  positive_midpoint (a:=15491727360) (b:=15491850240) (c:=15491938770) (lo:=691151990) (mid:=691157285) (hi:=691161098) (u:=5295) (v:=3813) b4136_4138 b4138_4140 (c4136 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4137 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491794771=691154886 :=
  positive_midpoint (a:=15491727360) (b:=15491794771) (c:=15491850240) (lo:=691151990) (mid:=691154886) (hi:=691157285) (u:=2896) (v:=2399) delta4136 delta4137 (c4136 h0 h1) (c4138 h0 h1) (by decide) (by decide)
theorem c4139 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491890770=691158996 :=
  positive_midpoint (a:=15491850240) (b:=15491890770) (c:=15491938770) (lo:=691157285) (mid:=691158996) (hi:=691161098) (u:=1711) (v:=2102) delta4138 delta4139 (c4138 h0 h1) (c4140 h0 h1) (by decide) (by decide)
theorem c4142 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492034771=691165149 :=
  positive_midpoint (a:=15491938770) (b:=15492034771) (c:=15492218880) (lo:=691161098) (mid:=691165149) (hi:=691173031) (u:=4051) (v:=7882) b4140_4142 b4142_4144 (c4140 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4141 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15491973120=691162512 :=
  positive_midpoint (a:=15491938770) (b:=15491973120) (c:=15492034771) (lo:=691161098) (mid:=691162512) (hi:=691165149) (u:=1414) (v:=2637) delta4140 delta4141 (c4140 h0 h1) (c4142 h0 h1) (by decide) (by decide)
theorem c4143 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492096000=691167747 :=
  positive_midpoint (a:=15492034771) (b:=15492096000) (c:=15492218880) (lo:=691165149) (mid:=691167747) (hi:=691173031) (u:=2598) (v:=5284) delta4142 delta4143 (c4142 h0 h1) (c4144 h0 h1) (by decide) (by decide)
theorem c4152 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492956160=691204451 :=
  positive_midpoint (a:=15492218880) (b:=15492956160) (c:=15493570560) (lo:=691173031) (mid:=691204451) (hi:=691230685) (u:=31420) (v:=26234) b4144_4152 b4152_4160 (c4144 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4148 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492587520=691188707 :=
  positive_midpoint (a:=15492218880) (b:=15492587520) (c:=15492956160) (lo:=691173031) (mid:=691188707) (hi:=691204451) (u:=15676) (v:=15744) b4144_4148 b4148_4152 (c4144 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4146 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492341760=691178196 :=
  positive_midpoint (a:=15492218880) (b:=15492341760) (c:=15492587520) (lo:=691173031) (mid:=691178196) (hi:=691188707) (u:=5165) (v:=10511) b4144_4146 b4146_4148 (c4144 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4145 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492322780=691177386 :=
  positive_midpoint (a:=15492218880) (b:=15492322780) (c:=15492341760) (lo:=691173031) (mid:=691177386) (hi:=691178196) (u:=4355) (v:=810) delta4144 delta4145 (c4144 h0 h1) (c4146 h0 h1) (by decide) (by decide)
theorem c4147 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492464640=691183530 :=
  positive_midpoint (a:=15492341760) (b:=15492464640) (c:=15492587520) (lo:=691178196) (mid:=691183530) (hi:=691188707) (u:=5334) (v:=5177) delta4146 delta4147 (c4146 h0 h1) (c4148 h0 h1) (by decide) (by decide)
theorem c4150 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492710400=691193977 :=
  positive_midpoint (a:=15492587520) (b:=15492710400) (c:=15492956160) (lo:=691188707) (mid:=691193977) (hi:=691204451) (u:=5270) (v:=10474) b4148_4150 b4150_4152 (c4148 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4149 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492658804=691191780 :=
  positive_midpoint (a:=15492587520) (b:=15492658804) (c:=15492710400) (lo:=691188707) (mid:=691191780) (hi:=691193977) (u:=3073) (v:=2197) delta4148 delta4149 (c4148 h0 h1) (c4150 h0 h1) (by decide) (by decide)
theorem c4151 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15492833280=691199203 :=
  positive_midpoint (a:=15492710400) (b:=15492833280) (c:=15492956160) (lo:=691193977) (mid:=691199203) (hi:=691204451) (u:=5226) (v:=5248) delta4150 delta4151 (c4150 h0 h1) (c4152 h0 h1) (by decide) (by decide)
theorem c4156 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493324800=691220124 :=
  positive_midpoint (a:=15492956160) (b:=15493324800) (c:=15493570560) (lo:=691204451) (mid:=691220124) (hi:=691230685) (u:=15673) (v:=10561) b4152_4156 b4156_4160 (c4152 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4154 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493201920=691214921 :=
  positive_midpoint (a:=15492956160) (b:=15493201920) (c:=15493324800) (lo:=691204451) (mid:=691214921) (hi:=691220124) (u:=10470) (v:=5203) b4152_4154 b4154_4156 (c4152 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4153 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493079040=691209720 :=
  positive_midpoint (a:=15492956160) (b:=15493079040) (c:=15493201920) (lo:=691204451) (mid:=691209720) (hi:=691214921) (u:=5269) (v:=5201) delta4152 delta4153 (c4152 h0 h1) (c4154 h0 h1) (by decide) (by decide)
theorem c4155 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493234879=691216324 :=
  positive_midpoint (a:=15493201920) (b:=15493234879) (c:=15493324800) (lo:=691214921) (mid:=691216324) (hi:=691220124) (u:=1403) (v:=3800) delta4154 delta4155 (c4154 h0 h1) (c4156 h0 h1) (by decide) (by decide)
theorem c4158 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493474924=691226537 :=
  positive_midpoint (a:=15493324800) (b:=15493474924) (c:=15493570560) (lo:=691220124) (mid:=691226537) (hi:=691230685) (u:=6413) (v:=4148) b4156_4158 b4158_4160 (c4156 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem c4157 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493447680=691225353 :=
  positive_midpoint (a:=15493324800) (b:=15493447680) (c:=15493474924) (lo:=691220124) (mid:=691225353) (hi:=691226537) (u:=5229) (v:=1184) delta4156 delta4157 (c4156 h0 h1) (c4158 h0 h1) (by decide) (by decide)
theorem c4159 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15493522933=691228612 :=
  positive_midpoint (a:=15493474924) (b:=15493522933) (c:=15493570560) (lo:=691226537) (mid:=691228612) (hi:=691230685) (u:=2075) (v:=2073) delta4158 delta4159 (c4158 h0 h1) (c4160 h0 h1) (by decide) (by decide)
theorem rank645649FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15488291625:ℕ).primeCounting=691005914 := c4096 h0 h1
theorem rank645647FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15488339603:ℕ).primeCounting=691007935 := c4097 h0 h1
theorem rank645641FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15488483538:ℕ).primeCounting=691013985 := c4099 h0 h1
theorem rank645629FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15488771415:ℕ).primeCounting=691026221 := c4102 h0 h1
theorem rank645611FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15489203250:ℕ).primeCounting=691044610 := c4107 h0 h1
theorem rank645599FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15489491154:ℕ).primeCounting=691056980 := c4110 h0 h1
theorem rank645583FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15489875043:ℕ).primeCounting=691073175 := c4114 h0 h1
theorem rank645581FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15489923030:ℕ).primeCounting=691075239 := c4116 h0 h1
theorem rank645577FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15490019006:ℕ).primeCounting=691079368 := c4118 h0 h1
theorem rank645571FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15490162972:ℕ).primeCounting=691085527 := c4120 h0 h1
theorem rank645529FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15491170807:ℕ).primeCounting=691128390 := c4129 h0 h1
theorem rank645527FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15491218802:ℕ).primeCounting=691130436 := c4130 h0 h1
theorem rank645521FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15491362790:ℕ).primeCounting=691136548 := c4133 h0 h1
theorem rank645503FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15491794770:ℕ).primeCounting=691154886 := c4137 h0 h1
theorem rank645499FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15491890769:ℕ).primeCounting=691158996 := c4139 h0 h1
theorem rank645497FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15491938769:ℕ).primeCounting=691161098 := c4140 h0 h1
theorem rank645493FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15492034770:ℕ).primeCounting=691165149 := c4142 h0 h1
theorem rank645481FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15492322779:ℕ).primeCounting=691177386 := c4145 h0 h1
theorem rank645467FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15492658803:ℕ).primeCounting=691191780 := c4149 h0 h1
theorem rank645443FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15493234878:ℕ).primeCounting=691216324 := c4155 h0 h1
theorem rank645433FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15493474923:ℕ).primeCounting=691226537 := c4158 h0 h1
theorem rank645431FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15493522932:ℕ).primeCounting=691228612 := c4159 h0 h1
end ConfirmedCensus15127142400To15630458880
