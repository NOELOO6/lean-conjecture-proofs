module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c160 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651837440=740518400 :=
  positive_midpoint (a:=16648765440) (b:=16651837440) (c:=16654786560) (lo:=740387837) (mid:=740518400) (hi:=740644003) (u:=130563) (v:=125603) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650240000=740450482 :=
  positive_midpoint (a:=16648765440) (b:=16650240000) (c:=16651837440) (lo:=740387837) (mid:=740450482) (hi:=740518400) (u:=62645) (v:=67918) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649379840=740413990 :=
  positive_midpoint (a:=16648765440) (b:=16649379840) (c:=16650240000) (lo:=740387837) (mid:=740413990) (hi:=740450482) (u:=26153) (v:=36492) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649134080=740403544 :=
  positive_midpoint (a:=16648765440) (b:=16649134080) (c:=16649379840) (lo:=740387837) (mid:=740403544) (hi:=740413990) (u:=15707) (v:=10446) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648888320=740393048 :=
  positive_midpoint (a:=16648765440) (b:=16648888320) (c:=16649134080) (lo:=740387837) (mid:=740393048) (hi:=740403544) (u:=5211) (v:=10496) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16648880114=740392708 :=
  positive_midpoint (a:=16648765440) (b:=16648880114) (c:=16648888320) (lo:=740387837) (mid:=740392708) (hi:=740393048) (u:=4871) (v:=340) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649011200=740398332 :=
  positive_midpoint (a:=16648888320) (b:=16649011200) (c:=16649134080) (lo:=740393048) (mid:=740398332) (hi:=740403544) (u:=5284) (v:=5212) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649256960=740408791 :=
  positive_midpoint (a:=16649134080) (b:=16649256960) (c:=16649379840) (lo:=740403544) (mid:=740408791) (hi:=740413990) (u:=5247) (v:=5199) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649157303=740404525 :=
  positive_midpoint (a:=16649134080) (b:=16649157303) (c:=16649256960) (lo:=740403544) (mid:=740404525) (hi:=740408791) (u:=981) (v:=4266) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649379062=740413960 :=
  positive_midpoint (a:=16649256960) (b:=16649379062) (c:=16649379840) (lo:=740408791) (mid:=740413960) (hi:=740413990) (u:=5169) (v:=30) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649871360=740434920 :=
  positive_midpoint (a:=16649379840) (b:=16649871360) (c:=16650240000) (lo:=740413990) (mid:=740434920) (hi:=740450482) (u:=20930) (v:=15562) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649625600=740424437 :=
  positive_midpoint (a:=16649379840) (b:=16649625600) (c:=16649871360) (lo:=740413990) (mid:=740424437) (hi:=740434920) (u:=10447) (v:=10483) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649502720=740419221 :=
  positive_midpoint (a:=16649379840) (b:=16649502720) (c:=16649625600) (lo:=740413990) (mid:=740419221) (hi:=740424437) (u:=5231) (v:=5216) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649748480=740429710 :=
  positive_midpoint (a:=16649625600) (b:=16649748480) (c:=16649871360) (lo:=740424437) (mid:=740429710) (hi:=740434920) (u:=5273) (v:=5210) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649994240=740440146 :=
  positive_midpoint (a:=16649871360) (b:=16649994240) (c:=16650240000) (lo:=740434920) (mid:=740440146) (hi:=740450482) (u:=5226) (v:=10336) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16649988928=740439933 :=
  positive_midpoint (a:=16649871360) (b:=16649988928) (c:=16649994240) (lo:=740434920) (mid:=740439933) (hi:=740440146) (u:=5013) (v:=213) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650117120=740445315 :=
  positive_midpoint (a:=16649994240) (b:=16650117120) (c:=16650240000) (lo:=740440146) (mid:=740445315) (hi:=740450482) (u:=5169) (v:=5167) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650977280=740482007 :=
  positive_midpoint (a:=16650240000) (b:=16650977280) (c:=16651837440) (lo:=740450482) (mid:=740482007) (hi:=740518400) (u:=31525) (v:=36393) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650654288=740468130 :=
  positive_midpoint (a:=16650240000) (b:=16650654288) (c:=16650977280) (lo:=740450482) (mid:=740468130) (hi:=740482007) (u:=17648) (v:=13877) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650485760=740460902 :=
  positive_midpoint (a:=16650240000) (b:=16650485760) (c:=16650654288) (lo:=740450482) (mid:=740460902) (hi:=740468130) (u:=10420) (v:=7228) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650362880=740455663 :=
  positive_midpoint (a:=16650240000) (b:=16650362880) (c:=16650485760) (lo:=740450482) (mid:=740455663) (hi:=740460902) (u:=5181) (v:=5239) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650608640=740466158 :=
  positive_midpoint (a:=16650485760) (b:=16650608640) (c:=16650654288) (lo:=740460902) (mid:=740466158) (hi:=740468130) (u:=5256) (v:=1972) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650854400=740476810 :=
  positive_midpoint (a:=16650654288) (b:=16650854400) (c:=16650977280) (lo:=740468130) (mid:=740476810) (hi:=740482007) (u:=8680) (v:=5197) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650731520=740471521 :=
  positive_midpoint (a:=16650654288) (b:=16650731520) (c:=16650854400) (lo:=740468130) (mid:=740471521) (hi:=740476810) (u:=3391) (v:=5289) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16650876086=740477730 :=
  positive_midpoint (a:=16650854400) (b:=16650876086) (c:=16650977280) (lo:=740476810) (mid:=740477730) (hi:=740482007) (u:=920) (v:=4277) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651345920=740497555 :=
  positive_midpoint (a:=16650977280) (b:=16651345920) (c:=16651837440) (lo:=740482007) (mid:=740497555) (hi:=740518400) (u:=15548) (v:=20845) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651208795=740491734 :=
  positive_midpoint (a:=16650977280) (b:=16651208795) (c:=16651345920) (lo:=740482007) (mid:=740491734) (hi:=740497555) (u:=9727) (v:=5821) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651100160=740487198 :=
  positive_midpoint (a:=16650977280) (b:=16651100160) (c:=16651208795) (lo:=740482007) (mid:=740487198) (hi:=740491734) (u:=5191) (v:=4536) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651223040=740492354 :=
  positive_midpoint (a:=16651208795) (b:=16651223040) (c:=16651345920) (lo:=740491734) (mid:=740492354) (hi:=740497555) (u:=620) (v:=5201) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651591680=740507929 :=
  positive_midpoint (a:=16651345920) (b:=16651591680) (c:=16651837440) (lo:=740497555) (mid:=740507929) (hi:=740518400) (u:=10374) (v:=10471) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651468800=740502776 :=
  positive_midpoint (a:=16651345920) (b:=16651468800) (c:=16651591680) (lo:=740497555) (mid:=740502776) (hi:=740507929) (u:=5221) (v:=5153) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651714560=740513136 :=
  positive_midpoint (a:=16651591680) (b:=16651714560) (c:=16651837440) (lo:=740507929) (mid:=740513136) (hi:=740518400) (u:=5207) (v:=5264) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653434880=740586436 :=
  positive_midpoint (a:=16651837440) (b:=16653434880) (c:=16654786560) (lo:=740518400) (mid:=740586436) (hi:=740644003) (u:=68036) (v:=57567) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652574720=740549838 :=
  positive_midpoint (a:=16651837440) (b:=16652574720) (c:=16653434880) (lo:=740518400) (mid:=740549838) (hi:=740586436) (u:=31438) (v:=36598) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652206080=740534108 :=
  positive_midpoint (a:=16651837440) (b:=16652206080) (c:=16652574720) (lo:=740518400) (mid:=740534108) (hi:=740549838) (u:=15708) (v:=15730) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651985167=740524640 :=
  positive_midpoint (a:=16651837440) (b:=16651985167) (c:=16652206080) (lo:=740518400) (mid:=740524640) (hi:=740534108) (u:=6240) (v:=9468) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16651960320=740523582 :=
  positive_midpoint (a:=16651837440) (b:=16651960320) (c:=16651985167) (lo:=740518400) (mid:=740523582) (hi:=740524640) (u:=5182) (v:=1058) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652083200=740528819 :=
  positive_midpoint (a:=16651985167) (b:=16652083200) (c:=16652206080) (lo:=740524640) (mid:=740528819) (hi:=740534108) (u:=4179) (v:=5289) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652328960=740539426 :=
  positive_midpoint (a:=16652206080) (b:=16652328960) (c:=16652574720) (lo:=740534108) (mid:=740539426) (hi:=740549838) (u:=5318) (v:=10412) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652317920=740538923 :=
  positive_midpoint (a:=16652206080) (b:=16652317920) (c:=16652328960) (lo:=740534108) (mid:=740538923) (hi:=740539426) (u:=4815) (v:=503) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652451840=740544581 :=
  positive_midpoint (a:=16652328960) (b:=16652451840) (c:=16652574720) (lo:=740539426) (mid:=740544581) (hi:=740549838) (u:=5155) (v:=5257) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653066240=740570740 :=
  positive_midpoint (a:=16652574720) (b:=16653066240) (c:=16653434880) (lo:=740549838) (mid:=740570740) (hi:=740586436) (u:=20902) (v:=15696) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652820480=740560272 :=
  positive_midpoint (a:=16652574720) (b:=16652820480) (c:=16653066240) (lo:=740549838) (mid:=740560272) (hi:=740570740) (u:=10434) (v:=10468) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652697600=740555076 :=
  positive_midpoint (a:=16652574720) (b:=16652697600) (c:=16652820480) (lo:=740549838) (mid:=740555076) (hi:=740560272) (u:=5238) (v:=5196) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16652943360=740565570 :=
  positive_midpoint (a:=16652820480) (b:=16652943360) (c:=16653066240) (lo:=740560272) (mid:=740565570) (hi:=740570740) (u:=5298) (v:=5170) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653189120=740575994 :=
  positive_midpoint (a:=16653066240) (b:=16653189120) (c:=16653434880) (lo:=740570740) (mid:=740575994) (hi:=740586436) (u:=5254) (v:=10442) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653149861=740574327 :=
  positive_midpoint (a:=16653066240) (b:=16653149861) (c:=16653189120) (lo:=740570740) (mid:=740574327) (hi:=740575994) (u:=3587) (v:=1667) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653312000=740581176 :=
  positive_midpoint (a:=16653189120) (b:=16653312000) (c:=16653434880) (lo:=740575994) (mid:=740581176) (hi:=740586436) (u:=5182) (v:=5260) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654148299=740616889 :=
  positive_midpoint (a:=16653434880) (b:=16654148299) (c:=16654786560) (lo:=740586436) (mid:=740616889) (hi:=740644003) (u:=30453) (v:=27114) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653803520=740602142 :=
  positive_midpoint (a:=16653434880) (b:=16653803520) (c:=16654148299) (lo:=740586436) (mid:=740602142) (hi:=740616889) (u:=15706) (v:=14747) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653649065=740595634 :=
  positive_midpoint (a:=16653434880) (b:=16653649065) (c:=16653803520) (lo:=740586436) (mid:=740595634) (hi:=740602142) (u:=9198) (v:=6508) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653557760=740591706 :=
  positive_midpoint (a:=16653434880) (b:=16653557760) (c:=16653649065) (lo:=740586436) (mid:=740591706) (hi:=740595634) (u:=5270) (v:=3928) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653680640=740596967 :=
  positive_midpoint (a:=16653649065) (b:=16653680640) (c:=16653803520) (lo:=740595634) (mid:=740596967) (hi:=740602142) (u:=1333) (v:=5175) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653926400=740607407 :=
  positive_midpoint (a:=16653803520) (b:=16653926400) (c:=16654148299) (lo:=740602142) (mid:=740607407) (hi:=740616889) (u:=5265) (v:=9482) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16653815473=740602645 :=
  positive_midpoint (a:=16653803520) (b:=16653815473) (c:=16653926400) (lo:=740602142) (mid:=740602645) (hi:=740607407) (u:=503) (v:=4762) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654049280=740612620 :=
  positive_midpoint (a:=16653926400) (b:=16654049280) (c:=16654148299) (lo:=740607407) (mid:=740612620) (hi:=740616889) (u:=5213) (v:=4269) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654417920=740628340 :=
  positive_midpoint (a:=16654148299) (b:=16654417920) (c:=16654786560) (lo:=740616889) (mid:=740628340) (hi:=740644003) (u:=11451) (v:=15663) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654203771=740619203 :=
  positive_midpoint (a:=16654148299) (b:=16654203771) (c:=16654417920) (lo:=740616889) (mid:=740619203) (hi:=740628340) (u:=2314) (v:=9137) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654172160=740617857 :=
  positive_midpoint (a:=16654148299) (b:=16654172160) (c:=16654203771) (lo:=740616889) (mid:=740617857) (hi:=740619203) (u:=968) (v:=1346) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654295040=740623112 :=
  positive_midpoint (a:=16654203771) (b:=16654295040) (c:=16654417920) (lo:=740619203) (mid:=740623112) (hi:=740628340) (u:=3909) (v:=5228) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654647563=740638066 :=
  positive_midpoint (a:=16654417920) (b:=16654647563) (c:=16654786560) (lo:=740628340) (mid:=740638066) (hi:=740644003) (u:=9726) (v:=5937) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654540800=740633506 :=
  positive_midpoint (a:=16654417920) (b:=16654540800) (c:=16654647563) (lo:=740628340) (mid:=740633506) (hi:=740638066) (u:=5166) (v:=4560) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16654663680=740638742 :=
  positive_midpoint (a:=16654647563) (b:=16654663680) (c:=16654786560) (lo:=740638066) (mid:=740638742) (hi:=740644003) (u:=676) (v:=5261) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank600641FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16648880113:ℕ).primeCounting=740392708 := c129 h0 h1
theorem rank600631FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16649157302:ℕ).primeCounting=740404525 := c133 h0 h1
theorem rank600623FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16649379061:ℕ).primeCounting=740413960 := c135 h0 h1
theorem rank600601FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16649988927:ℕ).primeCounting=740439933 := c141 h0 h1
theorem rank600577FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16650654287:ℕ).primeCounting=740468130 := c148 h0 h1
theorem rank600569FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16650876085:ℕ).primeCounting=740477730 := c151 h0 h1
theorem rank600557FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16651208794:ℕ).primeCounting=740491734 := c154 h0 h1
theorem rank600529FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16651985166:ℕ).primeCounting=740524640 := c162 h0 h1
theorem rank600517FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16652317919:ℕ).primeCounting=740538923 := c165 h0 h1
theorem rank600487FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16653149860:ℕ).primeCounting=740574327 := c173 h0 h1
theorem rank600469FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16653649064:ℕ).primeCounting=740595634 := c178 h0 h1
theorem rank600463FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16653815472:ℕ).primeCounting=740602645 := c181 h0 h1
theorem rank600451FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16654148298:ℕ).primeCounting=740616889 := c184 h0 h1
theorem rank600449FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16654203770:ℕ).primeCounting=740619203 := c186 h0 h1
theorem rank600433FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16654647562:ℕ).primeCounting=740638066 := c190 h0 h1
end ConfirmedCensus16637091840To17140408320
