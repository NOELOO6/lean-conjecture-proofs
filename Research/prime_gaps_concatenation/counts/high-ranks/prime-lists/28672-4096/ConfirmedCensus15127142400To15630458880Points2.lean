module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15127142400To15630458880Boundaries
import ConfirmedCensus15127142400To15630458880Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15127142400To15630458880
theorem c160 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140659200=676183367 :=
  positive_midpoint (a:=15137955840) (b:=15140659200) (c:=15143553314) (lo:=676068186) (mid:=676183367) (hi:=676307053) (u:=115181) (v:=123686) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139307520=676125724 :=
  positive_midpoint (a:=15137955840) (b:=15139307520) (c:=15140659200) (lo:=676068186) (mid:=676125724) (hi:=676183367) (u:=57538) (v:=57643) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138693120=676099513 :=
  positive_midpoint (a:=15137955840) (b:=15138693120) (c:=15139307520) (lo:=676068186) (mid:=676099513) (hi:=676125724) (u:=31327) (v:=26211) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138324480=676083862 :=
  positive_midpoint (a:=15137955840) (b:=15138324480) (c:=15138693120) (lo:=676068186) (mid:=676083862) (hi:=676099513) (u:=15676) (v:=15651) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138078720=676073432 :=
  positive_midpoint (a:=15137955840) (b:=15138078720) (c:=15138324480) (lo:=676068186) (mid:=676073432) (hi:=676083862) (u:=5246) (v:=10430) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138005629=676070319 :=
  positive_midpoint (a:=15137955840) (b:=15138005629) (c:=15138078720) (lo:=676068186) (mid:=676070319) (hi:=676073432) (u:=2133) (v:=3113) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138201600=676078630 :=
  positive_midpoint (a:=15138078720) (b:=15138201600) (c:=15138324480) (lo:=676073432) (mid:=676078630) (hi:=676083862) (u:=5198) (v:=5232) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138570240=676094354 :=
  positive_midpoint (a:=15138324480) (b:=15138570240) (c:=15138693120) (lo:=676083862) (mid:=676094354) (hi:=676099513) (u:=10492) (v:=5159) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138447360=676089136 :=
  positive_midpoint (a:=15138324480) (b:=15138447360) (c:=15138570240) (lo:=676083862) (mid:=676089136) (hi:=676094354) (u:=5274) (v:=5218) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138601466=676095655 :=
  positive_midpoint (a:=15138570240) (b:=15138601466) (c:=15138693120) (lo:=676094354) (mid:=676095655) (hi:=676099513) (u:=1301) (v:=3858) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138938880=676109873 :=
  positive_midpoint (a:=15138693120) (b:=15138938880) (c:=15139307520) (lo:=676099513) (mid:=676109873) (hi:=676125724) (u:=10360) (v:=15851) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138738974=676101439 :=
  positive_midpoint (a:=15138693120) (b:=15138738974) (c:=15138938880) (lo:=676099513) (mid:=676101439) (hi:=676109873) (u:=1926) (v:=8434) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138693138=676099514 :=
  positive_midpoint (a:=15138693120) (b:=15138693138) (c:=15138738974) (lo:=676099513) (mid:=676099514) (hi:=676101439) (u:=1) (v:=1925) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138816000=676104657 :=
  positive_midpoint (a:=15138738974) (b:=15138816000) (c:=15138938880) (lo:=676101439) (mid:=676104657) (hi:=676109873) (u:=3218) (v:=5216) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139061760=676115165 :=
  positive_midpoint (a:=15138938880) (b:=15139061760) (c:=15139307520) (lo:=676109873) (mid:=676115165) (hi:=676125724) (u:=5292) (v:=10559) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15138968159=676111096 :=
  positive_midpoint (a:=15138938880) (b:=15138968159) (c:=15139061760) (lo:=676109873) (mid:=676111096) (hi:=676115165) (u:=1223) (v:=4069) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139184640=676120421 :=
  positive_midpoint (a:=15139061760) (b:=15139184640) (c:=15139307520) (lo:=676115165) (mid:=676120421) (hi:=676125724) (u:=5256) (v:=5303) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139921920=676151935 :=
  positive_midpoint (a:=15139307520) (b:=15139921920) (c:=15140659200) (lo:=676125724) (mid:=676151935) (hi:=676183367) (u:=26211) (v:=31432) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139564072=676136631 :=
  positive_midpoint (a:=15139307520) (b:=15139564072) (c:=15139921920) (lo:=676125724) (mid:=676136631) (hi:=676151935) (u:=10907) (v:=15304) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139430400=676130953 :=
  positive_midpoint (a:=15139307520) (b:=15139430400) (c:=15139564072) (lo:=676125724) (mid:=676130953) (hi:=676136631) (u:=5229) (v:=5678) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139380709=676128802 :=
  positive_midpoint (a:=15139307520) (b:=15139380709) (c:=15139430400) (lo:=676125724) (mid:=676128802) (hi:=676130953) (u:=3078) (v:=2151) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139553280=676136176 :=
  positive_midpoint (a:=15139430400) (b:=15139553280) (c:=15139564072) (lo:=676130953) (mid:=676136176) (hi:=676136631) (u:=5223) (v:=455) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139799040=676146652 :=
  positive_midpoint (a:=15139564072) (b:=15139799040) (c:=15139921920) (lo:=676136631) (mid:=676146652) (hi:=676151935) (u:=10021) (v:=5283) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139676160=676141403 :=
  positive_midpoint (a:=15139564072) (b:=15139676160) (c:=15139799040) (lo:=676136631) (mid:=676141403) (hi:=676146652) (u:=4772) (v:=5249) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139839125=676148371 :=
  positive_midpoint (a:=15139799040) (b:=15139839125) (c:=15139921920) (lo:=676146652) (mid:=676148371) (hi:=676151935) (u:=1719) (v:=3564) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140205877=676164035 :=
  positive_midpoint (a:=15139921920) (b:=15140205877) (c:=15140659200) (lo:=676151935) (mid:=676164035) (hi:=676183367) (u:=12100) (v:=19332) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140044800=676157140 :=
  positive_midpoint (a:=15139921920) (b:=15140044800) (c:=15140205877) (lo:=676151935) (mid:=676157140) (hi:=676164035) (u:=5205) (v:=6895) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15139976655=676154304 :=
  positive_midpoint (a:=15139921920) (b:=15139976655) (c:=15140044800) (lo:=676151935) (mid:=676154304) (hi:=676157140) (u:=2369) (v:=2836) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140167680=676162361 :=
  positive_midpoint (a:=15140044800) (b:=15140167680) (c:=15140205877) (lo:=676157140) (mid:=676162361) (hi:=676164035) (u:=5221) (v:=1674) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140413440=676172835 :=
  positive_midpoint (a:=15140205877) (b:=15140413440) (c:=15140659200) (lo:=676164035) (mid:=676172835) (hi:=676183367) (u:=8800) (v:=10532) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140290560=676167607 :=
  positive_midpoint (a:=15140205877) (b:=15140290560) (c:=15140413440) (lo:=676164035) (mid:=676167607) (hi:=676172835) (u:=3572) (v:=5228) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140536320=676178113 :=
  positive_midpoint (a:=15140413440) (b:=15140536320) (c:=15140659200) (lo:=676172835) (mid:=676178113) (hi:=676183367) (u:=5278) (v:=5254) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142269191=676252229 :=
  positive_midpoint (a:=15140659200) (b:=15142269191) (c:=15143553314) (lo:=676183367) (mid:=676252229) (hi:=676307053) (u:=68862) (v:=54824) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141519360=676220207 :=
  positive_midpoint (a:=15140659200) (b:=15141519360) (c:=15142269191) (lo:=676183367) (mid:=676220207) (hi:=676252229) (u:=36840) (v:=32022) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141150720=676204411 :=
  positive_midpoint (a:=15140659200) (b:=15141150720) (c:=15141519360) (lo:=676183367) (mid:=676204411) (hi:=676220207) (u:=21044) (v:=15796) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140904960=676193953 :=
  positive_midpoint (a:=15140659200) (b:=15140904960) (c:=15141150720) (lo:=676183367) (mid:=676193953) (hi:=676204411) (u:=10586) (v:=10458) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15140782080=676188658 :=
  positive_midpoint (a:=15140659200) (b:=15140782080) (c:=15140904960) (lo:=676183367) (mid:=676188658) (hi:=676193953) (u:=5291) (v:=5295) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141027840=676199202 :=
  positive_midpoint (a:=15140904960) (b:=15141027840) (c:=15141150720) (lo:=676193953) (mid:=676199202) (hi:=676204411) (u:=5249) (v:=5209) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141273600=676209679 :=
  positive_midpoint (a:=15141150720) (b:=15141273600) (c:=15141519360) (lo:=676204411) (mid:=676209679) (hi:=676220207) (u:=5268) (v:=10528) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141214538=676207184 :=
  positive_midpoint (a:=15141150720) (b:=15141214538) (c:=15141273600) (lo:=676204411) (mid:=676207184) (hi:=676209679) (u:=2773) (v:=2495) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141396480=676214919 :=
  positive_midpoint (a:=15141273600) (b:=15141396480) (c:=15141519360) (lo:=676209679) (mid:=676214919) (hi:=676220207) (u:=5240) (v:=5288) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142010880=676241208 :=
  positive_midpoint (a:=15141519360) (b:=15142010880) (c:=15142269191) (lo:=676220207) (mid:=676241208) (hi:=676252229) (u:=21001) (v:=11021) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141765120=676230796 :=
  positive_midpoint (a:=15141519360) (b:=15141765120) (c:=15142010880) (lo:=676220207) (mid:=676230796) (hi:=676241208) (u:=10589) (v:=10412) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141642240=676225495 :=
  positive_midpoint (a:=15141519360) (b:=15141642240) (c:=15141765120) (lo:=676220207) (mid:=676225495) (hi:=676230796) (u:=5288) (v:=5301) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15141888000=676235999 :=
  positive_midpoint (a:=15141765120) (b:=15141888000) (c:=15142010880) (lo:=676230796) (mid:=676235999) (hi:=676241208) (u:=5203) (v:=5209) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142133760=676246471 :=
  positive_midpoint (a:=15142010880) (b:=15142133760) (c:=15142269191) (lo:=676241208) (mid:=676246471) (hi:=676252229) (u:=5263) (v:=5758) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142131619=676246390 :=
  positive_midpoint (a:=15142010880) (b:=15142131619) (c:=15142133760) (lo:=676241208) (mid:=676246390) (hi:=676246471) (u:=5182) (v:=81) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142256640=676251697 :=
  positive_midpoint (a:=15142133760) (b:=15142256640) (c:=15142269191) (lo:=676246471) (mid:=676251697) (hi:=676252229) (u:=5226) (v:=532) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142871040=676277816 :=
  positive_midpoint (a:=15142269191) (b:=15142871040) (c:=15143553314) (lo:=676252229) (mid:=676277816) (hi:=676307053) (u:=25587) (v:=29237) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142625280=676267366 :=
  positive_midpoint (a:=15142269191) (b:=15142625280) (c:=15142871040) (lo:=676252229) (mid:=676267366) (hi:=676277816) (u:=15137) (v:=10450) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142502400=676262195 :=
  positive_midpoint (a:=15142269191) (b:=15142502400) (c:=15142625280) (lo:=676252229) (mid:=676262195) (hi:=676267366) (u:=9966) (v:=5171) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142379520=676256957 :=
  positive_midpoint (a:=15142269191) (b:=15142379520) (c:=15142502400) (lo:=676252229) (mid:=676256957) (hi:=676262195) (u:=4728) (v:=5238) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142544342=676263898 :=
  positive_midpoint (a:=15142502400) (b:=15142544342) (c:=15142625280) (lo:=676262195) (mid:=676263898) (hi:=676267366) (u:=1703) (v:=3468) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142819503=676275597 :=
  positive_midpoint (a:=15142625280) (b:=15142819503) (c:=15142871040) (lo:=676267366) (mid:=676275597) (hi:=676277816) (u:=8231) (v:=2219) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142748160=676272561 :=
  positive_midpoint (a:=15142625280) (b:=15142748160) (c:=15142819503) (lo:=676267366) (mid:=676272561) (hi:=676275597) (u:=5195) (v:=3036) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142865364=676277572 :=
  positive_midpoint (a:=15142819503) (b:=15142865364) (c:=15142871040) (lo:=676275597) (mid:=676277572) (hi:=676277816) (u:=1975) (v:=244) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143239680=676293707 :=
  positive_midpoint (a:=15142871040) (b:=15143239680) (c:=15143553314) (lo:=676277816) (mid:=676293707) (hi:=676307053) (u:=15891) (v:=13346) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143094674=676287444 :=
  positive_midpoint (a:=15142871040) (b:=15143094674) (c:=15143239680) (lo:=676277816) (mid:=676287444) (hi:=676293707) (u:=9628) (v:=6263) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15142993920=676283156 :=
  positive_midpoint (a:=15142871040) (b:=15142993920) (c:=15143094674) (lo:=676277816) (mid:=676283156) (hi:=676287444) (u:=5340) (v:=4288) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143116800=676288373 :=
  positive_midpoint (a:=15143094674) (b:=15143116800) (c:=15143239680) (lo:=676287444) (mid:=676288373) (hi:=676293707) (u:=929) (v:=5334) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143485440=676304152 :=
  positive_midpoint (a:=15143239680) (b:=15143485440) (c:=15143553314) (lo:=676293707) (mid:=676304152) (hi:=676307053) (u:=10445) (v:=2901) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143362560=676298974 :=
  positive_midpoint (a:=15143239680) (b:=15143362560) (c:=15143485440) (lo:=676293707) (mid:=676298974) (hi:=676304152) (u:=5267) (v:=5178) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : Nat.count Nat.Prime 15143507449=676305112 :=
  positive_midpoint (a:=15143485440) (b:=15143507449) (c:=15143553314) (lo:=676304152) (mid:=676305112) (hi:=676307053) (u:=960) (v:=1941) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank660589FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15138005628:ℕ).primeCounting=676070319 := c129 h0 h1
theorem rank660563FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15138601465:ℕ).primeCounting=676095655 := c135 h0 h1
theorem rank660559FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15138693137:ℕ).primeCounting=676099514 := c137 h0 h1
theorem rank660557FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15138738973:ℕ).primeCounting=676101439 := c138 h0 h1
theorem rank660547FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15138968158:ℕ).primeCounting=676111096 := c141 h0 h1
theorem rank660529FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15139380708:ℕ).primeCounting=676128802 := c145 h0 h1
theorem rank660521FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15139564071:ℕ).primeCounting=676136631 := c148 h0 h1
theorem rank660509FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15139839124:ℕ).primeCounting=676148371 := c151 h0 h1
theorem rank660503FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15139976654:ℕ).primeCounting=676154304 := c153 h0 h1
theorem rank660493FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15140205876:ℕ).primeCounting=676164035 := c156 h0 h1
theorem rank660449FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15141214537:ℕ).primeCounting=676207184 := c165 h0 h1
theorem rank660409FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15142131618:ℕ).primeCounting=676246390 := c173 h0 h1
theorem rank660403FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15142269190:ℕ).primeCounting=676252229 := c176 h0 h1
theorem rank660391FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15142544341:ℕ).primeCounting=676263898 := c179 h0 h1
theorem rank660379FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15142819502:ℕ).primeCounting=676275597 := c182 h0 h1
theorem rank660377FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15142865363:ℕ).primeCounting=676277572 := c183 h0 h1
theorem rank660367FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15143094673:ℕ).primeCounting=676287444 := c186 h0 h1
theorem rank660349FromCounts (h0 : Nat.count Nat.Prime 15127142400=675606633) (h1 : Nat.count Nat.Prime 15630458880=697065115) : (15143507448:ℕ).primeCounting=676305112 := c191 h0 h1
end ConfirmedCensus15127142400To15630458880
