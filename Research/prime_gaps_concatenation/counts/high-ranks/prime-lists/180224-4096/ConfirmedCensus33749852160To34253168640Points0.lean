module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33749852160To34253168640Boundaries
import ConfirmedCensus33749852160To34253168640Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem c32 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753292800=1455199856 :=
  positive_midpoint (a:=33749852160) (b:=33753292800) (c:=33756755571) (lo:=1455057637) (mid:=1455199856) (hi:=1455342272) (u:=142219) (v:=142416) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751695360=1455133788 :=
  positive_midpoint (a:=33749852160) (b:=33751695360) (c:=33753292800) (lo:=1455057637) (mid:=1455133788) (hi:=1455199856) (u:=76151) (v:=66068) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750835200=1455098403 :=
  positive_midpoint (a:=33749852160) (b:=33750835200) (c:=33751695360) (lo:=1455057637) (mid:=1455098403) (hi:=1455133788) (u:=40766) (v:=35385) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750343680=1455078182 :=
  positive_midpoint (a:=33749852160) (b:=33750343680) (c:=33750835200) (lo:=1455057637) (mid:=1455078182) (hi:=1455098403) (u:=20545) (v:=20221) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750097920=1455067821 :=
  positive_midpoint (a:=33749852160) (b:=33750097920) (c:=33750343680) (lo:=1455057637) (mid:=1455067821) (hi:=1455078182) (u:=10184) (v:=10361) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33749975040=1455062775 :=
  positive_midpoint (a:=33749852160) (b:=33749975040) (c:=33750097920) (lo:=1455057637) (mid:=1455062775) (hi:=1455067821) (u:=5138) (v:=5046) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750220800=1455073052 :=
  positive_midpoint (a:=33750097920) (b:=33750220800) (c:=33750343680) (lo:=1455067821) (mid:=1455073052) (hi:=1455078182) (u:=5231) (v:=5130) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750589440=1455088267 :=
  positive_midpoint (a:=33750343680) (b:=33750589440) (c:=33750835200) (lo:=1455078182) (mid:=1455088267) (hi:=1455098403) (u:=10085) (v:=10136) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750466560=1455083182 :=
  positive_midpoint (a:=33750343680) (b:=33750466560) (c:=33750589440) (lo:=1455078182) (mid:=1455083182) (hi:=1455088267) (u:=5000) (v:=5085) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750712320=1455093330 :=
  positive_midpoint (a:=33750589440) (b:=33750712320) (c:=33750835200) (lo:=1455088267) (mid:=1455093330) (hi:=1455098403) (u:=5063) (v:=5073) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751203840=1455113523 :=
  positive_midpoint (a:=33750835200) (b:=33751203840) (c:=33751695360) (lo:=1455098403) (mid:=1455113523) (hi:=1455133788) (u:=15120) (v:=20265) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751058940=1455107555 :=
  positive_midpoint (a:=33750835200) (b:=33751058940) (c:=33751203840) (lo:=1455098403) (mid:=1455107555) (hi:=1455113523) (u:=9152) (v:=5968) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33750958080=1455103416 :=
  positive_midpoint (a:=33750835200) (b:=33750958080) (c:=33751058940) (lo:=1455098403) (mid:=1455103416) (hi:=1455107555) (u:=5013) (v:=4139) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751080960=1455108500 :=
  positive_midpoint (a:=33751058940) (b:=33751080960) (c:=33751203840) (lo:=1455107555) (mid:=1455108500) (hi:=1455113523) (u:=945) (v:=5023) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751449600=1455123635 :=
  positive_midpoint (a:=33751203840) (b:=33751449600) (c:=33751695360) (lo:=1455113523) (mid:=1455123635) (hi:=1455133788) (u:=10112) (v:=10153) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751326720=1455118600 :=
  positive_midpoint (a:=33751203840) (b:=33751326720) (c:=33751449600) (lo:=1455113523) (mid:=1455118600) (hi:=1455123635) (u:=5077) (v:=5035) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751572480=1455128646 :=
  positive_midpoint (a:=33751449600) (b:=33751572480) (c:=33751695360) (lo:=1455123635) (mid:=1455128646) (hi:=1455133788) (u:=5011) (v:=5142) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752555520=1455169339 :=
  positive_midpoint (a:=33751695360) (b:=33752555520) (c:=33753292800) (lo:=1455133788) (mid:=1455169339) (hi:=1455199856) (u:=35551) (v:=30517) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752064000=1455149040 :=
  positive_midpoint (a:=33751695360) (b:=33752064000) (c:=33752555520) (lo:=1455133788) (mid:=1455149040) (hi:=1455169339) (u:=15252) (v:=20299) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751941120=1455143955 :=
  positive_midpoint (a:=33751695360) (b:=33751941120) (c:=33752064000) (lo:=1455133788) (mid:=1455143955) (hi:=1455149040) (u:=10167) (v:=5085) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751818240=1455138898 :=
  positive_midpoint (a:=33751695360) (b:=33751818240) (c:=33751941120) (lo:=1455133788) (mid:=1455138898) (hi:=1455143955) (u:=5110) (v:=5057) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33751970272=1455145146 :=
  positive_midpoint (a:=33751941120) (b:=33751970272) (c:=33752064000) (lo:=1455143955) (mid:=1455145146) (hi:=1455149040) (u:=1191) (v:=3894) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752309760=1455159170 :=
  positive_midpoint (a:=33752064000) (b:=33752309760) (c:=33752555520) (lo:=1455149040) (mid:=1455159170) (hi:=1455169339) (u:=10130) (v:=10169) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752186880=1455154125 :=
  positive_midpoint (a:=33752064000) (b:=33752186880) (c:=33752309760) (lo:=1455149040) (mid:=1455154125) (hi:=1455159170) (u:=5085) (v:=5045) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752432640=1455164272 :=
  positive_midpoint (a:=33752309760) (b:=33752432640) (c:=33752555520) (lo:=1455159170) (mid:=1455164272) (hi:=1455169339) (u:=5102) (v:=5067) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752924160=1455184577 :=
  positive_midpoint (a:=33752555520) (b:=33752924160) (c:=33753292800) (lo:=1455169339) (mid:=1455184577) (hi:=1455199856) (u:=15238) (v:=15279) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752678400=1455174454 :=
  positive_midpoint (a:=33752555520) (b:=33752678400) (c:=33752924160) (lo:=1455169339) (mid:=1455174454) (hi:=1455184577) (u:=5115) (v:=10123) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752653803=1455173435 :=
  positive_midpoint (a:=33752555520) (b:=33752653803) (c:=33752678400) (lo:=1455169339) (mid:=1455173435) (hi:=1455174454) (u:=4096) (v:=1019) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33752801280=1455179531 :=
  positive_midpoint (a:=33752678400) (b:=33752801280) (c:=33752924160) (lo:=1455174454) (mid:=1455179531) (hi:=1455184577) (u:=5077) (v:=5046) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753109506=1455192191 :=
  positive_midpoint (a:=33752924160) (b:=33753109506) (c:=33753292800) (lo:=1455184577) (mid:=1455192191) (hi:=1455199856) (u:=7614) (v:=7665) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753047040=1455189713 :=
  positive_midpoint (a:=33752924160) (b:=33753047040) (c:=33753109506) (lo:=1455184577) (mid:=1455189713) (hi:=1455192191) (u:=5136) (v:=2478) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753169920=1455194758 :=
  positive_midpoint (a:=33753109506) (b:=33753169920) (c:=33753292800) (lo:=1455192191) (mid:=1455194758) (hi:=1455199856) (u:=2567) (v:=5098) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755160321=1455276543 :=
  positive_midpoint (a:=33753292800) (b:=33755160321) (c:=33756755571) (lo:=1455199856) (mid:=1455276543) (hi:=1455342272) (u:=76687) (v:=65729) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754275840=1455240276 :=
  positive_midpoint (a:=33753292800) (b:=33754275840) (c:=33755160321) (lo:=1455199856) (mid:=1455240276) (hi:=1455276543) (u:=40420) (v:=36267) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753784320=1455220301 :=
  positive_midpoint (a:=33753292800) (b:=33753784320) (c:=33754275840) (lo:=1455199856) (mid:=1455220301) (hi:=1455240276) (u:=20445) (v:=19975) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753538560=1455210050 :=
  positive_midpoint (a:=33753292800) (b:=33753538560) (c:=33753784320) (lo:=1455199856) (mid:=1455210050) (hi:=1455220301) (u:=10194) (v:=10251) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753415680=1455204987 :=
  positive_midpoint (a:=33753292800) (b:=33753415680) (c:=33753538560) (lo:=1455199856) (mid:=1455204987) (hi:=1455210050) (u:=5131) (v:=5063) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753661440=1455215165 :=
  positive_midpoint (a:=33753538560) (b:=33753661440) (c:=33753784320) (lo:=1455210050) (mid:=1455215165) (hi:=1455220301) (u:=5115) (v:=5136) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754030080=1455230295 :=
  positive_midpoint (a:=33753784320) (b:=33754030080) (c:=33754275840) (lo:=1455220301) (mid:=1455230295) (hi:=1455240276) (u:=9994) (v:=9981) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33753907200=1455225296 :=
  positive_midpoint (a:=33753784320) (b:=33753907200) (c:=33754030080) (lo:=1455220301) (mid:=1455225296) (hi:=1455230295) (u:=4995) (v:=4999) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754152960=1455235337 :=
  positive_midpoint (a:=33754030080) (b:=33754152960) (c:=33754275840) (lo:=1455230295) (mid:=1455235337) (hi:=1455240276) (u:=5042) (v:=4939) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754767360=1455260431 :=
  positive_midpoint (a:=33754275840) (b:=33754767360) (c:=33755160321) (lo:=1455240276) (mid:=1455260431) (hi:=1455276543) (u:=20155) (v:=16112) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754521600=1455250348 :=
  positive_midpoint (a:=33754275840) (b:=33754521600) (c:=33754767360) (lo:=1455240276) (mid:=1455250348) (hi:=1455260431) (u:=10072) (v:=10083) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754398720=1455245323 :=
  positive_midpoint (a:=33754275840) (b:=33754398720) (c:=33754521600) (lo:=1455240276) (mid:=1455245323) (hi:=1455250348) (u:=5047) (v:=5025) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754644480=1455255373 :=
  positive_midpoint (a:=33754521600) (b:=33754644480) (c:=33754767360) (lo:=1455250348) (mid:=1455255373) (hi:=1455260431) (u:=5025) (v:=5058) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755013120=1455270507 :=
  positive_midpoint (a:=33754767360) (b:=33755013120) (c:=33755160321) (lo:=1455260431) (mid:=1455270507) (hi:=1455276543) (u:=10076) (v:=6036) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33754890240=1455265479 :=
  positive_midpoint (a:=33754767360) (b:=33754890240) (c:=33755013120) (lo:=1455260431) (mid:=1455265479) (hi:=1455270507) (u:=5048) (v:=5028) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755136000=1455275517 :=
  positive_midpoint (a:=33755013120) (b:=33755136000) (c:=33755160321) (lo:=1455270507) (mid:=1455275517) (hi:=1455276543) (u:=5010) (v:=1026) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755996160=1455310978 :=
  positive_midpoint (a:=33755160321) (b:=33755996160) (c:=33756755571) (lo:=1455276543) (mid:=1455310978) (hi:=1455342272) (u:=34435) (v:=31294) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755504640=1455290682 :=
  positive_midpoint (a:=33755160321) (b:=33755504640) (c:=33755996160) (lo:=1455276543) (mid:=1455290682) (hi:=1455310978) (u:=14139) (v:=20296) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755381760=1455285624 :=
  positive_midpoint (a:=33755160321) (b:=33755381760) (c:=33755504640) (lo:=1455276543) (mid:=1455285624) (hi:=1455290682) (u:=9081) (v:=5058) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755258880=1455280589 :=
  positive_midpoint (a:=33755160321) (b:=33755258880) (c:=33755381760) (lo:=1455276543) (mid:=1455280589) (hi:=1455285624) (u:=4046) (v:=5035) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755388204=1455285897 :=
  positive_midpoint (a:=33755381760) (b:=33755388204) (c:=33755504640) (lo:=1455285624) (mid:=1455285897) (hi:=1455290682) (u:=273) (v:=4785) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755750400=1455300886 :=
  positive_midpoint (a:=33755504640) (b:=33755750400) (c:=33755996160) (lo:=1455290682) (mid:=1455300886) (hi:=1455310978) (u:=10204) (v:=10092) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755627520=1455295798 :=
  positive_midpoint (a:=33755504640) (b:=33755627520) (c:=33755750400) (lo:=1455290682) (mid:=1455295798) (hi:=1455300886) (u:=5116) (v:=5088) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33755873280=1455305948 :=
  positive_midpoint (a:=33755750400) (b:=33755873280) (c:=33755996160) (lo:=1455300886) (mid:=1455305948) (hi:=1455310978) (u:=5062) (v:=5030) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756364800=1455326158 :=
  positive_midpoint (a:=33755996160) (b:=33756364800) (c:=33756755571) (lo:=1455310978) (mid:=1455326158) (hi:=1455342272) (u:=15180) (v:=16114) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756119040=1455316010 :=
  positive_midpoint (a:=33755996160) (b:=33756119040) (c:=33756364800) (lo:=1455310978) (mid:=1455316010) (hi:=1455326158) (u:=5032) (v:=10148) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756071874=1455314079 :=
  positive_midpoint (a:=33755996160) (b:=33756071874) (c:=33756119040) (lo:=1455310978) (mid:=1455314079) (hi:=1455316010) (u:=3101) (v:=1931) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756241920=1455321085 :=
  positive_midpoint (a:=33756119040) (b:=33756241920) (c:=33756364800) (lo:=1455316010) (mid:=1455321085) (hi:=1455326158) (u:=5075) (v:=5073) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756610560=1455336226 :=
  positive_midpoint (a:=33756364800) (b:=33756610560) (c:=33756755571) (lo:=1455326158) (mid:=1455336226) (hi:=1455342272) (u:=10068) (v:=6046) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756487680=1455331176 :=
  positive_midpoint (a:=33756364800) (b:=33756487680) (c:=33756610560) (lo:=1455326158) (mid:=1455331176) (hi:=1455336226) (u:=5018) (v:=5050) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33756733440=1455341316 :=
  positive_midpoint (a:=33756610560) (b:=33756733440) (c:=33756755571) (lo:=1455336226) (mid:=1455341316) (hi:=1455342272) (u:=5090) (v:=956) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank296287FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33751058939:ℕ).primeCounting=1455107555 := c10 h0 h1
theorem rank296279FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33751970271:ℕ).primeCounting=1455145146 := c19 h0 h1
theorem rank296273FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33752653802:ℕ).primeCounting=1455173435 := c25 h0 h1
theorem rank296269FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33753109505:ℕ).primeCounting=1455192191 := c30 h0 h1
theorem rank296251FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33755160320:ℕ).primeCounting=1455276543 := c48 h0 h1
theorem rank296249FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33755388203:ℕ).primeCounting=1455285897 := c51 h0 h1
theorem rank296243FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33756071873:ℕ).primeCounting=1455314079 := c57 h0 h1
end ConfirmedCensus33749852160To34253168640
