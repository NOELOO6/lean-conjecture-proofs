module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c32 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136553975=718610864 :=
  positive_midpoint (a:=16133775360) (b:=16136553975) (c:=16139366659) (lo:=718492777) (mid:=718610864) (hi:=718730513) (u:=118087) (v:=119649) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135127040=718550470 :=
  positive_midpoint (a:=16133775360) (b:=16135127040) (c:=16136553975) (lo:=718492777) (mid:=718550470) (hi:=718610864) (u:=57693) (v:=60394) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134389760=718518957 :=
  positive_midpoint (a:=16133775360) (b:=16134389760) (c:=16135127040) (lo:=718492777) (mid:=718518957) (hi:=718550470) (u:=26180) (v:=31513) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134021120=718503234 :=
  positive_midpoint (a:=16133775360) (b:=16134021120) (c:=16134389760) (lo:=718492777) (mid:=718503234) (hi:=718518957) (u:=10457) (v:=15723) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16133898451=718498028 :=
  positive_midpoint (a:=16133775360) (b:=16133898451) (c:=16134021120) (lo:=718492777) (mid:=718498028) (hi:=718503234) (u:=5251) (v:=5206) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16133898240=718498020 :=
  positive_midpoint (a:=16133775360) (b:=16133898240) (c:=16133898451) (lo:=718492777) (mid:=718498020) (hi:=718498028) (u:=5243) (v:=8) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16133950511=718500286 :=
  positive_midpoint (a:=16133898451) (b:=16133950511) (c:=16134021120) (lo:=718498028) (mid:=718500286) (hi:=718503234) (u:=2258) (v:=2948) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134144000=718508461 :=
  positive_midpoint (a:=16134021120) (b:=16134144000) (c:=16134389760) (lo:=718503234) (mid:=718508461) (hi:=718518957) (u:=5227) (v:=10496) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134054634=718504684 :=
  positive_midpoint (a:=16134021120) (b:=16134054634) (c:=16134144000) (lo:=718503234) (mid:=718504684) (hi:=718508461) (u:=1450) (v:=3777) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134266880=718513741 :=
  positive_midpoint (a:=16134144000) (b:=16134266880) (c:=16134389760) (lo:=718508461) (mid:=718513741) (hi:=718518957) (u:=5280) (v:=5216) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134758400=718534753 :=
  positive_midpoint (a:=16134389760) (b:=16134758400) (c:=16135127040) (lo:=718518957) (mid:=718534753) (hi:=718550470) (u:=15796) (v:=15717) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134512640=718524202 :=
  positive_midpoint (a:=16134389760) (b:=16134512640) (c:=16134758400) (lo:=718518957) (mid:=718524202) (hi:=718534753) (u:=5245) (v:=10551) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134419073=718520179 :=
  positive_midpoint (a:=16134389760) (b:=16134419073) (c:=16134512640) (lo:=718518957) (mid:=718520179) (hi:=718524202) (u:=1222) (v:=4023) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134635520=718529437 :=
  positive_midpoint (a:=16134512640) (b:=16134635520) (c:=16134758400) (lo:=718524202) (mid:=718529437) (hi:=718534753) (u:=5235) (v:=5316) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134991796=718544720 :=
  positive_midpoint (a:=16134758400) (b:=16134991796) (c:=16135127040) (lo:=718534753) (mid:=718544720) (hi:=718550470) (u:=9967) (v:=5750) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16134881280=718539968 :=
  positive_midpoint (a:=16134758400) (b:=16134881280) (c:=16134991796) (lo:=718534753) (mid:=718539968) (hi:=718544720) (u:=5215) (v:=4752) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135004160=718545261 :=
  positive_midpoint (a:=16134991796) (b:=16135004160) (c:=16135127040) (lo:=718544720) (mid:=718545261) (hi:=718550470) (u:=541) (v:=5209) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135772848=718577755 :=
  positive_midpoint (a:=16135127040) (b:=16135772848) (c:=16136553975) (lo:=718550470) (mid:=718577755) (hi:=718610864) (u:=27285) (v:=33109) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135460418=718564514 :=
  positive_midpoint (a:=16135127040) (b:=16135460418) (c:=16135772848) (lo:=718550470) (mid:=718564514) (hi:=718577755) (u:=14044) (v:=13241) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135249920=718555692 :=
  positive_midpoint (a:=16135127040) (b:=16135249920) (c:=16135460418) (lo:=718550470) (mid:=718555692) (hi:=718564514) (u:=5222) (v:=8822) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135200069=718553555 :=
  positive_midpoint (a:=16135127040) (b:=16135200069) (c:=16135249920) (lo:=718550470) (mid:=718553555) (hi:=718555692) (u:=3085) (v:=2137) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135372800=718560816 :=
  positive_midpoint (a:=16135249920) (b:=16135372800) (c:=16135460418) (lo:=718555692) (mid:=718560816) (hi:=718564514) (u:=5124) (v:=3698) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135618560=718571162 :=
  positive_midpoint (a:=16135460418) (b:=16135618560) (c:=16135772848) (lo:=718564514) (mid:=718571162) (hi:=718577755) (u:=6648) (v:=6593) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135495680=718565942 :=
  positive_midpoint (a:=16135460418) (b:=16135495680) (c:=16135618560) (lo:=718564514) (mid:=718565942) (hi:=718571162) (u:=1428) (v:=5220) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135741440=718576417 :=
  positive_midpoint (a:=16135618560) (b:=16135741440) (c:=16135772848) (lo:=718571162) (mid:=718576417) (hi:=718577755) (u:=5255) (v:=1338) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136110080=718592071 :=
  positive_midpoint (a:=16135772848) (b:=16136110080) (c:=16136553975) (lo:=718577755) (mid:=718592071) (hi:=718610864) (u:=14316) (v:=18793) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135864320=718581576 :=
  positive_midpoint (a:=16135772848) (b:=16135864320) (c:=16136110080) (lo:=718577755) (mid:=718581576) (hi:=718592071) (u:=3821) (v:=10495) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135824920=718579915 :=
  positive_midpoint (a:=16135772848) (b:=16135824920) (c:=16135864320) (lo:=718577755) (mid:=718579915) (hi:=718581576) (u:=2160) (v:=1661) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16135987200=718586843 :=
  positive_midpoint (a:=16135864320) (b:=16135987200) (c:=16136110080) (lo:=718581576) (mid:=718586843) (hi:=718592071) (u:=5267) (v:=5228) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136355840=718602463 :=
  positive_midpoint (a:=16136110080) (b:=16136355840) (c:=16136553975) (lo:=718592071) (mid:=718602463) (hi:=718610864) (u:=10392) (v:=8401) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136232960=718597275 :=
  positive_midpoint (a:=16136110080) (b:=16136232960) (c:=16136355840) (lo:=718592071) (mid:=718597275) (hi:=718602463) (u:=5204) (v:=5188) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136478720=718607684 :=
  positive_midpoint (a:=16136355840) (b:=16136478720) (c:=16136553975) (lo:=718602463) (mid:=718607684) (hi:=718610864) (u:=5221) (v:=3180) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137953280=718670396 :=
  positive_midpoint (a:=16136553975) (b:=16137953280) (c:=16139366659) (lo:=718610864) (mid:=718670396) (hi:=718730513) (u:=59532) (v:=60117) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137216000=718639038 :=
  positive_midpoint (a:=16136553975) (b:=16137216000) (c:=16137953280) (lo:=718610864) (mid:=718639038) (hi:=718670396) (u:=28174) (v:=31358) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136970240=718628466 :=
  positive_midpoint (a:=16136553975) (b:=16136970240) (c:=16137216000) (lo:=718610864) (mid:=718628466) (hi:=718639038) (u:=17602) (v:=10572) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136724480=718618025 :=
  positive_midpoint (a:=16136553975) (b:=16136724480) (c:=16136970240) (lo:=718610864) (mid:=718618025) (hi:=718628466) (u:=7161) (v:=10441) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136601600=718612871 :=
  positive_midpoint (a:=16136553975) (b:=16136601600) (c:=16136724480) (lo:=718610864) (mid:=718612871) (hi:=718618025) (u:=2007) (v:=5154) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16136847360=718623302 :=
  positive_midpoint (a:=16136724480) (b:=16136847360) (c:=16136970240) (lo:=718618025) (mid:=718623302) (hi:=718628466) (u:=5277) (v:=5164) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137093120=718633742 :=
  positive_midpoint (a:=16136970240) (b:=16137093120) (c:=16137216000) (lo:=718628466) (mid:=718633742) (hi:=718639038) (u:=5276) (v:=5296) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137022688=718630734 :=
  positive_midpoint (a:=16136970240) (b:=16137022688) (c:=16137093120) (lo:=718628466) (mid:=718630734) (hi:=718633742) (u:=2268) (v:=3008) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137178931=718637424 :=
  positive_midpoint (a:=16137093120) (b:=16137178931) (c:=16137216000) (lo:=718633742) (mid:=718637424) (hi:=718639038) (u:=3682) (v:=1614) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137584640=718654832 :=
  positive_midpoint (a:=16137216000) (b:=16137584640) (c:=16137953280) (lo:=718639038) (mid:=718654832) (hi:=718670396) (u:=15794) (v:=15564) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137338880=718644372 :=
  positive_midpoint (a:=16137216000) (b:=16137338880) (c:=16137584640) (lo:=718639038) (mid:=718644372) (hi:=718654832) (u:=5334) (v:=10460) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137335178=718644202 :=
  positive_midpoint (a:=16137216000) (b:=16137335178) (c:=16137338880) (lo:=718639038) (mid:=718644202) (hi:=718644372) (u:=5164) (v:=170) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137461760=718649612 :=
  positive_midpoint (a:=16137338880) (b:=16137461760) (c:=16137584640) (lo:=718644372) (mid:=718649612) (hi:=718654832) (u:=5240) (v:=5220) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137707520=718660055 :=
  positive_midpoint (a:=16137584640) (b:=16137707520) (c:=16137953280) (lo:=718654832) (mid:=718660055) (hi:=718670396) (u:=5223) (v:=10341) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137647680=718657470 :=
  positive_midpoint (a:=16137584640) (b:=16137647680) (c:=16137707520) (lo:=718654832) (mid:=718657470) (hi:=718660055) (u:=2638) (v:=2585) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137830400=718665201 :=
  positive_midpoint (a:=16137707520) (b:=16137830400) (c:=16137953280) (lo:=718660055) (mid:=718665201) (hi:=718670396) (u:=5146) (v:=5195) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138813440=718706824 :=
  positive_midpoint (a:=16137953280) (b:=16138813440) (c:=16139366659) (lo:=718670396) (mid:=718706824) (hi:=718730513) (u:=36428) (v:=23689) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138321920=718685964 :=
  positive_midpoint (a:=16137953280) (b:=16138321920) (c:=16138813440) (lo:=718670396) (mid:=718685964) (hi:=718706824) (u:=15568) (v:=20860) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138076160=718675540 :=
  positive_midpoint (a:=16137953280) (b:=16138076160) (c:=16138321920) (lo:=718670396) (mid:=718675540) (hi:=718685964) (u:=5144) (v:=10424) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16137960195=718670680 :=
  positive_midpoint (a:=16137953280) (b:=16137960195) (c:=16138076160) (lo:=718670396) (mid:=718670680) (hi:=718675540) (u:=284) (v:=4860) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138199040=718680732 :=
  positive_midpoint (a:=16138076160) (b:=16138199040) (c:=16138321920) (lo:=718675540) (mid:=718680732) (hi:=718685964) (u:=5192) (v:=5232) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138567680=718696459 :=
  positive_midpoint (a:=16138321920) (b:=16138567680) (c:=16138813440) (lo:=718685964) (mid:=718696459) (hi:=718706824) (u:=10495) (v:=10365) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138444800=718691226 :=
  positive_midpoint (a:=16138321920) (b:=16138444800) (c:=16138567680) (lo:=718685964) (mid:=718691226) (hi:=718696459) (u:=5262) (v:=5233) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138690560=718701702 :=
  positive_midpoint (a:=16138567680) (b:=16138690560) (c:=16138813440) (lo:=718696459) (mid:=718701702) (hi:=718706824) (u:=5243) (v:=5122) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139106185=718719357 :=
  positive_midpoint (a:=16138813440) (b:=16139106185) (c:=16139366659) (lo:=718706824) (mid:=718719357) (hi:=718730513) (u:=12533) (v:=11156) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138936320=718712059 :=
  positive_midpoint (a:=16138813440) (b:=16138936320) (c:=16139106185) (lo:=718706824) (mid:=718712059) (hi:=718719357) (u:=5235) (v:=7298) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16138897811=718710415 :=
  positive_midpoint (a:=16138813440) (b:=16138897811) (c:=16138936320) (lo:=718706824) (mid:=718710415) (hi:=718712059) (u:=3591) (v:=1644) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139059200=718717354 :=
  positive_midpoint (a:=16138936320) (b:=16139059200) (c:=16139106185) (lo:=718712059) (mid:=718717354) (hi:=718719357) (u:=5295) (v:=2003) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139262468=718726084 :=
  positive_midpoint (a:=16139106185) (b:=16139262468) (c:=16139366659) (lo:=718719357) (mid:=718726084) (hi:=718730513) (u:=6727) (v:=4429) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139182080=718722664 :=
  positive_midpoint (a:=16139106185) (b:=16139182080) (c:=16139262468) (lo:=718719357) (mid:=718722664) (hi:=718726084) (u:=3307) (v:=3420) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139304960=718727853 :=
  positive_midpoint (a:=16139262468) (b:=16139304960) (c:=16139366659) (lo:=718726084) (mid:=718727853) (hi:=718730513) (u:=1769) (v:=2660) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank619813FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16133898450:ℕ).primeCounting=718498028 := c2 h0 h1
theorem rank619811FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16133950510:ℕ).primeCounting=718500286 := c3 h0 h1
theorem rank619807FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16134054633:ℕ).primeCounting=718504684 := c5 h0 h1
theorem rank619793FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16134419072:ℕ).primeCounting=718520179 := c9 h0 h1
theorem rank619771FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16134991795:ℕ).primeCounting=718544720 := c14 h0 h1
theorem rank619763FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16135200068:ℕ).primeCounting=718553555 := c17 h0 h1
theorem rank619753FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16135460417:ℕ).primeCounting=718564514 := c20 h0 h1
theorem rank619741FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16135772847:ℕ).primeCounting=718577755 := c24 h0 h1
theorem rank619739FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16135824919:ℕ).primeCounting=718579915 := c25 h0 h1
theorem rank619711FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16136553974:ℕ).primeCounting=718610864 := c32 h0 h1
theorem rank619693FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16137022687:ℕ).primeCounting=718630734 := c37 h0 h1
theorem rank619687FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16137178930:ℕ).primeCounting=718637424 := c39 h0 h1
theorem rank619681FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16137335177:ℕ).primeCounting=718644202 := c41 h0 h1
theorem rank619669FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16137647679:ℕ).primeCounting=718657470 := c45 h0 h1
theorem rank619657FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16137960194:ℕ).primeCounting=718670680 := c49 h0 h1
theorem rank619621FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16138897810:ℕ).primeCounting=718710415 := c57 h0 h1
theorem rank619613FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16139106184:ℕ).primeCounting=718719357 := c60 h0 h1
theorem rank619607FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16139262467:ℕ).primeCounting=718726084 := c62 h0 h1
end ConfirmedCensus16133775360To16637091840
