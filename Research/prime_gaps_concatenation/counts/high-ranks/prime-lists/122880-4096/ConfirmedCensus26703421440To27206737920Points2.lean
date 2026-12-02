module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26703421440To27206737920Boundaries
import ConfirmedCensus26703421440To27206737920Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26703421440To27206737920
theorem c160 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720892265=1163763272 :=
  positive_midpoint (a:=26717184000) (b:=26720892265) (c:=26724462772) (lo:=1163608411) (mid:=1163763272) (hi:=1163911884) (u:=154861) (v:=148612) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719027200=1163685279 :=
  positive_midpoint (a:=26717184000) (b:=26719027200) (c:=26720892265) (lo:=1163608411) (mid:=1163685279) (hi:=1163763272) (u:=76868) (v:=77993) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718044160=1163644420 :=
  positive_midpoint (a:=26717184000) (b:=26718044160) (c:=26719027200) (lo:=1163608411) (mid:=1163644420) (hi:=1163685279) (u:=36009) (v:=40859) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717552640=1163623856 :=
  positive_midpoint (a:=26717184000) (b:=26717552640) (c:=26718044160) (lo:=1163608411) (mid:=1163623856) (hi:=1163644420) (u:=15445) (v:=20564) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717429760=1163618700 :=
  positive_midpoint (a:=26717184000) (b:=26717429760) (c:=26717552640) (lo:=1163608411) (mid:=1163618700) (hi:=1163623856) (u:=10289) (v:=5156) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717306880=1163613556 :=
  positive_midpoint (a:=26717184000) (b:=26717306880) (c:=26717429760) (lo:=1163608411) (mid:=1163613556) (hi:=1163618700) (u:=5145) (v:=5144) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717465475=1163620204 :=
  positive_midpoint (a:=26717429760) (b:=26717465475) (c:=26717552640) (lo:=1163618700) (mid:=1163620204) (hi:=1163623856) (u:=1504) (v:=3652) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717798400=1163634038 :=
  positive_midpoint (a:=26717552640) (b:=26717798400) (c:=26718044160) (lo:=1163623856) (mid:=1163634038) (hi:=1163644420) (u:=10182) (v:=10382) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717675520=1163628929 :=
  positive_midpoint (a:=26717552640) (b:=26717675520) (c:=26717798400) (lo:=1163623856) (mid:=1163628929) (hi:=1163634038) (u:=5073) (v:=5109) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26717921280=1163639249 :=
  positive_midpoint (a:=26717798400) (b:=26717921280) (c:=26718044160) (lo:=1163634038) (mid:=1163639249) (hi:=1163644420) (u:=5211) (v:=5171) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718535680=1163664556 :=
  positive_midpoint (a:=26718044160) (b:=26718535680) (c:=26719027200) (lo:=1163644420) (mid:=1163664556) (hi:=1163685279) (u:=20136) (v:=20723) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718289920=1163654472 :=
  positive_midpoint (a:=26718044160) (b:=26718289920) (c:=26718535680) (lo:=1163644420) (mid:=1163654472) (hi:=1163664556) (u:=10052) (v:=10084) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718167040=1163649455 :=
  positive_midpoint (a:=26718044160) (b:=26718167040) (c:=26718289920) (lo:=1163644420) (mid:=1163649455) (hi:=1163654472) (u:=5035) (v:=5017) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718412800=1163659551 :=
  positive_midpoint (a:=26718289920) (b:=26718412800) (c:=26718535680) (lo:=1163654472) (mid:=1163659551) (hi:=1163664556) (u:=5079) (v:=5005) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718781440=1163674987 :=
  positive_midpoint (a:=26718535680) (b:=26718781440) (c:=26719027200) (lo:=1163664556) (mid:=1163674987) (hi:=1163685279) (u:=10431) (v:=10292) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718658560=1163669792 :=
  positive_midpoint (a:=26718535680) (b:=26718658560) (c:=26718781440) (lo:=1163664556) (mid:=1163669792) (hi:=1163674987) (u:=5236) (v:=5195) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26718904320=1163680139 :=
  positive_midpoint (a:=26718781440) (b:=26718904320) (c:=26719027200) (lo:=1163674987) (mid:=1163680139) (hi:=1163685279) (u:=5152) (v:=5140) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720010240=1163726453 :=
  positive_midpoint (a:=26719027200) (b:=26720010240) (c:=26720892265) (lo:=1163685279) (mid:=1163726453) (hi:=1163763272) (u:=41174) (v:=36819) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719518720=1163705904 :=
  positive_midpoint (a:=26719027200) (b:=26719518720) (c:=26720010240) (lo:=1163685279) (mid:=1163705904) (hi:=1163726453) (u:=20625) (v:=20549) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719272960=1163695512 :=
  positive_midpoint (a:=26719027200) (b:=26719272960) (c:=26719518720) (lo:=1163685279) (mid:=1163695512) (hi:=1163705904) (u:=10233) (v:=10392) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719150080=1163690448 :=
  positive_midpoint (a:=26719027200) (b:=26719150080) (c:=26719272960) (lo:=1163685279) (mid:=1163690448) (hi:=1163695512) (u:=5169) (v:=5064) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719395840=1163700743 :=
  positive_midpoint (a:=26719272960) (b:=26719395840) (c:=26719518720) (lo:=1163695512) (mid:=1163700743) (hi:=1163705904) (u:=5231) (v:=5161) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719764480=1163716143 :=
  positive_midpoint (a:=26719518720) (b:=26719764480) (c:=26720010240) (lo:=1163705904) (mid:=1163716143) (hi:=1163726453) (u:=10239) (v:=10310) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719641600=1163710916 :=
  positive_midpoint (a:=26719518720) (b:=26719641600) (c:=26719764480) (lo:=1163705904) (mid:=1163710916) (hi:=1163716143) (u:=5012) (v:=5227) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26719887360=1163721215 :=
  positive_midpoint (a:=26719764480) (b:=26719887360) (c:=26720010240) (lo:=1163716143) (mid:=1163721215) (hi:=1163726453) (u:=5072) (v:=5238) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720501760=1163746960 :=
  positive_midpoint (a:=26720010240) (b:=26720501760) (c:=26720892265) (lo:=1163726453) (mid:=1163746960) (hi:=1163763272) (u:=20507) (v:=16312) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720256000=1163736664 :=
  positive_midpoint (a:=26720010240) (b:=26720256000) (c:=26720501760) (lo:=1163726453) (mid:=1163736664) (hi:=1163746960) (u:=10211) (v:=10296) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720133120=1163731566 :=
  positive_midpoint (a:=26720010240) (b:=26720133120) (c:=26720256000) (lo:=1163726453) (mid:=1163731566) (hi:=1163736664) (u:=5113) (v:=5098) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720378880=1163741747 :=
  positive_midpoint (a:=26720256000) (b:=26720378880) (c:=26720501760) (lo:=1163736664) (mid:=1163741747) (hi:=1163746960) (u:=5083) (v:=5213) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720747520=1163757257 :=
  positive_midpoint (a:=26720501760) (b:=26720747520) (c:=26720892265) (lo:=1163746960) (mid:=1163757257) (hi:=1163763272) (u:=10297) (v:=6015) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720624640=1163752092 :=
  positive_midpoint (a:=26720501760) (b:=26720624640) (c:=26720747520) (lo:=1163746960) (mid:=1163752092) (hi:=1163757257) (u:=5132) (v:=5165) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720870400=1163762350 :=
  positive_midpoint (a:=26720747520) (b:=26720870400) (c:=26720892265) (lo:=1163757257) (mid:=1163762350) (hi:=1163763272) (u:=5093) (v:=922) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722713600=1163839081 :=
  positive_midpoint (a:=26720892265) (b:=26722713600) (c:=26724462772) (lo:=1163763272) (mid:=1163839081) (hi:=1163911884) (u:=75809) (v:=72803) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721853440=1163803260 :=
  positive_midpoint (a:=26720892265) (b:=26721853440) (c:=26722713600) (lo:=1163763272) (mid:=1163803260) (hi:=1163839081) (u:=39988) (v:=35821) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721361920=1163782826 :=
  positive_midpoint (a:=26720892265) (b:=26721361920) (c:=26721853440) (lo:=1163763272) (mid:=1163782826) (hi:=1163803260) (u:=19554) (v:=20434) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721116160=1163772699 :=
  positive_midpoint (a:=26720892265) (b:=26721116160) (c:=26721361920) (lo:=1163763272) (mid:=1163772699) (hi:=1163782826) (u:=9427) (v:=10127) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26720993280=1163767556 :=
  positive_midpoint (a:=26720892265) (b:=26720993280) (c:=26721116160) (lo:=1163763272) (mid:=1163767556) (hi:=1163772699) (u:=4284) (v:=5143) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721239040=1163777727 :=
  positive_midpoint (a:=26721116160) (b:=26721239040) (c:=26721361920) (lo:=1163772699) (mid:=1163777727) (hi:=1163782826) (u:=5028) (v:=5099) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721607680=1163793050 :=
  positive_midpoint (a:=26721361920) (b:=26721607680) (c:=26721853440) (lo:=1163782826) (mid:=1163793050) (hi:=1163803260) (u:=10224) (v:=10210) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721484800=1163787926 :=
  positive_midpoint (a:=26721361920) (b:=26721484800) (c:=26721607680) (lo:=1163782826) (mid:=1163787926) (hi:=1163793050) (u:=5100) (v:=5124) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721730560=1163798178 :=
  positive_midpoint (a:=26721607680) (b:=26721730560) (c:=26721853440) (lo:=1163793050) (mid:=1163798178) (hi:=1163803260) (u:=5128) (v:=5082) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722320353=1163822749 :=
  positive_midpoint (a:=26721853440) (b:=26722320353) (c:=26722713600) (lo:=1163803260) (mid:=1163822749) (hi:=1163839081) (u:=19489) (v:=16332) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722099200=1163813520 :=
  positive_midpoint (a:=26721853440) (b:=26722099200) (c:=26722320353) (lo:=1163803260) (mid:=1163813520) (hi:=1163822749) (u:=10260) (v:=9229) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26721976320=1163808402 :=
  positive_midpoint (a:=26721853440) (b:=26721976320) (c:=26722099200) (lo:=1163803260) (mid:=1163808402) (hi:=1163813520) (u:=5142) (v:=5118) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722222080=1163818668 :=
  positive_midpoint (a:=26722099200) (b:=26722222080) (c:=26722320353) (lo:=1163813520) (mid:=1163818668) (hi:=1163822749) (u:=5148) (v:=4081) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722467840=1163828858 :=
  positive_midpoint (a:=26722320353) (b:=26722467840) (c:=26722713600) (lo:=1163822749) (mid:=1163828858) (hi:=1163839081) (u:=6109) (v:=10223) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722344960=1163823735 :=
  positive_midpoint (a:=26722320353) (b:=26722344960) (c:=26722467840) (lo:=1163822749) (mid:=1163823735) (hi:=1163828858) (u:=986) (v:=5123) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722590720=1163833960 :=
  positive_midpoint (a:=26722467840) (b:=26722590720) (c:=26722713600) (lo:=1163828858) (mid:=1163833960) (hi:=1163839081) (u:=5102) (v:=5121) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723573760=1163874876 :=
  positive_midpoint (a:=26722713600) (b:=26723573760) (c:=26724462772) (lo:=1163839081) (mid:=1163874876) (hi:=1163911884) (u:=35795) (v:=37008) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723205120=1163859425 :=
  positive_midpoint (a:=26722713600) (b:=26723205120) (c:=26723573760) (lo:=1163839081) (mid:=1163859425) (hi:=1163874876) (u:=20344) (v:=15451) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722959360=1163849303 :=
  positive_midpoint (a:=26722713600) (b:=26722959360) (c:=26723205120) (lo:=1163839081) (mid:=1163849303) (hi:=1163859425) (u:=10222) (v:=10122) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26722836480=1163844173 :=
  positive_midpoint (a:=26722713600) (b:=26722836480) (c:=26722959360) (lo:=1163839081) (mid:=1163844173) (hi:=1163849303) (u:=5092) (v:=5130) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723082240=1163854414 :=
  positive_midpoint (a:=26722959360) (b:=26723082240) (c:=26723205120) (lo:=1163849303) (mid:=1163854414) (hi:=1163859425) (u:=5111) (v:=5011) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723450880=1163869678 :=
  positive_midpoint (a:=26723205120) (b:=26723450880) (c:=26723573760) (lo:=1163859425) (mid:=1163869678) (hi:=1163874876) (u:=10253) (v:=5198) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723328000=1163864578 :=
  positive_midpoint (a:=26723205120) (b:=26723328000) (c:=26723450880) (lo:=1163859425) (mid:=1163864578) (hi:=1163869678) (u:=5153) (v:=5100) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723462934=1163870192 :=
  positive_midpoint (a:=26723450880) (b:=26723462934) (c:=26723573760) (lo:=1163869678) (mid:=1163870192) (hi:=1163874876) (u:=514) (v:=4684) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724065280=1163895327 :=
  positive_midpoint (a:=26723573760) (b:=26724065280) (c:=26724462772) (lo:=1163874876) (mid:=1163895327) (hi:=1163911884) (u:=20451) (v:=16557) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723819520=1163885072 :=
  positive_midpoint (a:=26723573760) (b:=26723819520) (c:=26724065280) (lo:=1163874876) (mid:=1163885072) (hi:=1163895327) (u:=10196) (v:=10255) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723696640=1163880000 :=
  positive_midpoint (a:=26723573760) (b:=26723696640) (c:=26723819520) (lo:=1163874876) (mid:=1163880000) (hi:=1163885072) (u:=5124) (v:=5072) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26723942400=1163890173 :=
  positive_midpoint (a:=26723819520) (b:=26723942400) (c:=26724065280) (lo:=1163885072) (mid:=1163890173) (hi:=1163895327) (u:=5101) (v:=5154) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724311040=1163905603 :=
  positive_midpoint (a:=26724065280) (b:=26724311040) (c:=26724462772) (lo:=1163895327) (mid:=1163905603) (hi:=1163911884) (u:=10276) (v:=6281) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724188160=1163900458 :=
  positive_midpoint (a:=26724065280) (b:=26724188160) (c:=26724311040) (lo:=1163895327) (mid:=1163900458) (hi:=1163905603) (u:=5131) (v:=5145) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : Nat.count Nat.Prime 26724433920=1163910691 :=
  positive_midpoint (a:=26724311040) (b:=26724433920) (c:=26724462772) (lo:=1163905603) (mid:=1163910691) (hi:=1163911884) (u:=5088) (v:=1193) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank374287FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26717465474:ℕ).primeCounting=1163620204 := c131 h0 h1
theorem rank374239FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26720892264:ℕ).primeCounting=1163763272 := c160 h0 h1
theorem rank374219FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26722320352:ℕ).primeCounting=1163822749 := c172 h0 h1
theorem rank374203FromCounts (h0 : Nat.count Nat.Prime 26703421440=1163035551) (h1 : Nat.count Nat.Prime 27206737920=1183991532) : (26723462933:ℕ).primeCounting=1163870192 := c183 h0 h1
end ConfirmedCensus26703421440To27206737920
