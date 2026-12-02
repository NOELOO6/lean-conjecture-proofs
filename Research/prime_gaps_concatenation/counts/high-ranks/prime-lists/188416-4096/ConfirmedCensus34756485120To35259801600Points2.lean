module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus34756485120To35259801600Boundaries
import ConfirmedCensus34756485120To35259801600Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus34756485120To35259801600
theorem c160 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775040000=1497321645 :=
  positive_midpoint (a:=34771230720) (b:=34775040000) (c:=34778603520) (lo:=1497164944) (mid:=1497321645) (hi:=1497468525) (u:=156701) (v:=146880) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773073920=1497240733 :=
  positive_midpoint (a:=34771230720) (b:=34773073920) (c:=34775040000) (lo:=1497164944) (mid:=1497240733) (hi:=1497321645) (u:=75789) (v:=80912) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772213760=1497205335 :=
  positive_midpoint (a:=34771230720) (b:=34772213760) (c:=34773073920) (lo:=1497164944) (mid:=1497205335) (hi:=1497240733) (u:=40391) (v:=35398) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771722240=1497185086 :=
  positive_midpoint (a:=34771230720) (b:=34771722240) (c:=34772213760) (lo:=1497164944) (mid:=1497185086) (hi:=1497205335) (u:=20142) (v:=20249) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771476480=1497175018 :=
  positive_midpoint (a:=34771230720) (b:=34771476480) (c:=34771722240) (lo:=1497164944) (mid:=1497175018) (hi:=1497185086) (u:=10074) (v:=10068) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771353600=1497169939 :=
  positive_midpoint (a:=34771230720) (b:=34771353600) (c:=34771476480) (lo:=1497164944) (mid:=1497169939) (hi:=1497175018) (u:=4995) (v:=5079) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771599360=1497180076 :=
  positive_midpoint (a:=34771476480) (b:=34771599360) (c:=34771722240) (lo:=1497175018) (mid:=1497180076) (hi:=1497185086) (u:=5058) (v:=5010) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771968000=1497195261 :=
  positive_midpoint (a:=34771722240) (b:=34771968000) (c:=34772213760) (lo:=1497185086) (mid:=1497195261) (hi:=1497205335) (u:=10175) (v:=10074) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34771845120=1497190171 :=
  positive_midpoint (a:=34771722240) (b:=34771845120) (c:=34771968000) (lo:=1497185086) (mid:=1497190171) (hi:=1497195261) (u:=5085) (v:=5090) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772090880=1497200281 :=
  positive_midpoint (a:=34771968000) (b:=34772090880) (c:=34772213760) (lo:=1497195261) (mid:=1497200281) (hi:=1497205335) (u:=5020) (v:=5054) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772705280=1497225518 :=
  positive_midpoint (a:=34772213760) (b:=34772705280) (c:=34773073920) (lo:=1497205335) (mid:=1497225518) (hi:=1497240733) (u:=20183) (v:=15215) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772459520=1497215483 :=
  positive_midpoint (a:=34772213760) (b:=34772459520) (c:=34772705280) (lo:=1497205335) (mid:=1497215483) (hi:=1497225518) (u:=10148) (v:=10035) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772336640=1497210449 :=
  positive_midpoint (a:=34772213760) (b:=34772336640) (c:=34772459520) (lo:=1497205335) (mid:=1497210449) (hi:=1497215483) (u:=5114) (v:=5034) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772582400=1497220528 :=
  positive_midpoint (a:=34772459520) (b:=34772582400) (c:=34772705280) (lo:=1497215483) (mid:=1497220528) (hi:=1497225518) (u:=5045) (v:=4990) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772951040=1497235629 :=
  positive_midpoint (a:=34772705280) (b:=34772951040) (c:=34773073920) (lo:=1497225518) (mid:=1497235629) (hi:=1497240733) (u:=10111) (v:=5104) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34772828160=1497230540 :=
  positive_midpoint (a:=34772705280) (b:=34772828160) (c:=34772951040) (lo:=1497225518) (mid:=1497230540) (hi:=1497235629) (u:=5022) (v:=5089) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773053666=1497239889 :=
  positive_midpoint (a:=34772951040) (b:=34773053666) (c:=34773073920) (lo:=1497235629) (mid:=1497239889) (hi:=1497240733) (u:=4260) (v:=844) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774056960=1497281328 :=
  positive_midpoint (a:=34773073920) (b:=34774056960) (c:=34775040000) (lo:=1497240733) (mid:=1497281328) (hi:=1497321645) (u:=40595) (v:=40317) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773565440=1497261154 :=
  positive_midpoint (a:=34773073920) (b:=34773565440) (c:=34774056960) (lo:=1497240733) (mid:=1497261154) (hi:=1497281328) (u:=20421) (v:=20174) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773319680=1497250932 :=
  positive_midpoint (a:=34773073920) (b:=34773319680) (c:=34773565440) (lo:=1497240733) (mid:=1497250932) (hi:=1497261154) (u:=10199) (v:=10222) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773196800=1497245882 :=
  positive_midpoint (a:=34773073920) (b:=34773196800) (c:=34773319680) (lo:=1497240733) (mid:=1497245882) (hi:=1497250932) (u:=5149) (v:=5050) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773442560=1497255992 :=
  positive_midpoint (a:=34773319680) (b:=34773442560) (c:=34773565440) (lo:=1497250932) (mid:=1497255992) (hi:=1497261154) (u:=5060) (v:=5162) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773811200=1497271206 :=
  positive_midpoint (a:=34773565440) (b:=34773811200) (c:=34774056960) (lo:=1497261154) (mid:=1497271206) (hi:=1497281328) (u:=10052) (v:=10122) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773688320=1497266179 :=
  positive_midpoint (a:=34773565440) (b:=34773688320) (c:=34773811200) (lo:=1497261154) (mid:=1497266179) (hi:=1497271206) (u:=5025) (v:=5027) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34773934080=1497276303 :=
  positive_midpoint (a:=34773811200) (b:=34773934080) (c:=34774056960) (lo:=1497271206) (mid:=1497276303) (hi:=1497281328) (u:=5097) (v:=5025) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774548480=1497301535 :=
  positive_midpoint (a:=34774056960) (b:=34774548480) (c:=34775040000) (lo:=1497281328) (mid:=1497301535) (hi:=1497321645) (u:=20207) (v:=20110) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774302720=1497291454 :=
  positive_midpoint (a:=34774056960) (b:=34774302720) (c:=34774548480) (lo:=1497281328) (mid:=1497291454) (hi:=1497301535) (u:=10126) (v:=10081) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774179840=1497286395 :=
  positive_midpoint (a:=34774056960) (b:=34774179840) (c:=34774302720) (lo:=1497281328) (mid:=1497286395) (hi:=1497291454) (u:=5067) (v:=5059) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774425600=1497296546 :=
  positive_midpoint (a:=34774302720) (b:=34774425600) (c:=34774548480) (lo:=1497291454) (mid:=1497296546) (hi:=1497301535) (u:=5092) (v:=4989) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774794240=1497311581 :=
  positive_midpoint (a:=34774548480) (b:=34774794240) (c:=34775040000) (lo:=1497301535) (mid:=1497311581) (hi:=1497321645) (u:=10046) (v:=10064) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774671360=1497306566 :=
  positive_midpoint (a:=34774548480) (b:=34774671360) (c:=34774794240) (lo:=1497301535) (mid:=1497306566) (hi:=1497311581) (u:=5031) (v:=5015) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34774917120=1497316613 :=
  positive_midpoint (a:=34774794240) (b:=34774917120) (c:=34775040000) (lo:=1497311581) (mid:=1497316613) (hi:=1497321645) (u:=5032) (v:=5032) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776760320=1497392596 :=
  positive_midpoint (a:=34775040000) (b:=34776760320) (c:=34778603520) (lo:=1497321645) (mid:=1497392596) (hi:=1497468525) (u:=70951) (v:=75929) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775900160=1497357160 :=
  positive_midpoint (a:=34775040000) (b:=34775900160) (c:=34776760320) (lo:=1497321645) (mid:=1497357160) (hi:=1497392596) (u:=35515) (v:=35436) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775531520=1497342007 :=
  positive_midpoint (a:=34775040000) (b:=34775531520) (c:=34775900160) (lo:=1497321645) (mid:=1497342007) (hi:=1497357160) (u:=20362) (v:=15153) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775285760=1497331772 :=
  positive_midpoint (a:=34775040000) (b:=34775285760) (c:=34775531520) (lo:=1497321645) (mid:=1497331772) (hi:=1497342007) (u:=10127) (v:=10235) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775162880=1497326686 :=
  positive_midpoint (a:=34775040000) (b:=34775162880) (c:=34775285760) (lo:=1497321645) (mid:=1497326686) (hi:=1497331772) (u:=5041) (v:=5086) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775408640=1497336876 :=
  positive_midpoint (a:=34775285760) (b:=34775408640) (c:=34775531520) (lo:=1497331772) (mid:=1497336876) (hi:=1497342007) (u:=5104) (v:=5131) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775714033=1497349571 :=
  positive_midpoint (a:=34775531520) (b:=34775714033) (c:=34775900160) (lo:=1497342007) (mid:=1497349571) (hi:=1497357160) (u:=7564) (v:=7589) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775654400=1497347149 :=
  positive_midpoint (a:=34775531520) (b:=34775654400) (c:=34775714033) (lo:=1497342007) (mid:=1497347149) (hi:=1497349571) (u:=5142) (v:=2422) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34775777280=1497352155 :=
  positive_midpoint (a:=34775714033) (b:=34775777280) (c:=34775900160) (lo:=1497349571) (mid:=1497352155) (hi:=1497357160) (u:=2584) (v:=5005) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776391680=1497377435 :=
  positive_midpoint (a:=34775900160) (b:=34776391680) (c:=34776760320) (lo:=1497357160) (mid:=1497377435) (hi:=1497392596) (u:=20275) (v:=15161) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776145920=1497367318 :=
  positive_midpoint (a:=34775900160) (b:=34776145920) (c:=34776391680) (lo:=1497357160) (mid:=1497367318) (hi:=1497377435) (u:=10158) (v:=10117) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776023040=1497362264 :=
  positive_midpoint (a:=34775900160) (b:=34776023040) (c:=34776145920) (lo:=1497357160) (mid:=1497362264) (hi:=1497367318) (u:=5104) (v:=5054) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776268800=1497372376 :=
  positive_midpoint (a:=34776145920) (b:=34776268800) (c:=34776391680) (lo:=1497367318) (mid:=1497372376) (hi:=1497377435) (u:=5058) (v:=5059) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776637440=1497387497 :=
  positive_midpoint (a:=34776391680) (b:=34776637440) (c:=34776760320) (lo:=1497377435) (mid:=1497387497) (hi:=1497392596) (u:=10062) (v:=5099) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776514560=1497382480 :=
  positive_midpoint (a:=34776391680) (b:=34776514560) (c:=34776637440) (lo:=1497377435) (mid:=1497382480) (hi:=1497387497) (u:=5045) (v:=5017) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776681540=1497389327 :=
  positive_midpoint (a:=34776637440) (b:=34776681540) (c:=34776760320) (lo:=1497387497) (mid:=1497389327) (hi:=1497392596) (u:=1830) (v:=3269) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777743360=1497433189 :=
  positive_midpoint (a:=34776760320) (b:=34777743360) (c:=34778603520) (lo:=1497392596) (mid:=1497433189) (hi:=1497468525) (u:=40593) (v:=35336) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777251840=1497412928 :=
  positive_midpoint (a:=34776760320) (b:=34777251840) (c:=34777743360) (lo:=1497392596) (mid:=1497412928) (hi:=1497433189) (u:=20332) (v:=20261) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777006080=1497402729 :=
  positive_midpoint (a:=34776760320) (b:=34777006080) (c:=34777251840) (lo:=1497392596) (mid:=1497402729) (hi:=1497412928) (u:=10133) (v:=10199) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34776883200=1497397684 :=
  positive_midpoint (a:=34776760320) (b:=34776883200) (c:=34777006080) (lo:=1497392596) (mid:=1497397684) (hi:=1497402729) (u:=5088) (v:=5045) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777128960=1497407835 :=
  positive_midpoint (a:=34777006080) (b:=34777128960) (c:=34777251840) (lo:=1497402729) (mid:=1497407835) (hi:=1497412928) (u:=5106) (v:=5093) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777497600=1497422924 :=
  positive_midpoint (a:=34777251840) (b:=34777497600) (c:=34777743360) (lo:=1497412928) (mid:=1497422924) (hi:=1497433189) (u:=9996) (v:=10265) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777374720=1497417905 :=
  positive_midpoint (a:=34777251840) (b:=34777374720) (c:=34777497600) (lo:=1497412928) (mid:=1497417905) (hi:=1497422924) (u:=4977) (v:=5019) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777620480=1497428125 :=
  positive_midpoint (a:=34777497600) (b:=34777620480) (c:=34777743360) (lo:=1497422924) (mid:=1497428125) (hi:=1497433189) (u:=5201) (v:=5064) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778132902=1497449196 :=
  positive_midpoint (a:=34777743360) (b:=34778132902) (c:=34778603520) (lo:=1497433189) (mid:=1497449196) (hi:=1497468525) (u:=16007) (v:=19329) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777989120=1497443291 :=
  positive_midpoint (a:=34777743360) (b:=34777989120) (c:=34778132902) (lo:=1497433189) (mid:=1497443291) (hi:=1497449196) (u:=10102) (v:=5905) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34777866240=1497438260 :=
  positive_midpoint (a:=34777743360) (b:=34777866240) (c:=34777989120) (lo:=1497433189) (mid:=1497438260) (hi:=1497443291) (u:=5071) (v:=5031) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778112000=1497448326 :=
  positive_midpoint (a:=34777989120) (b:=34778112000) (c:=34778132902) (lo:=1497443291) (mid:=1497448326) (hi:=1497449196) (u:=5035) (v:=870) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778357760=1497458444 :=
  positive_midpoint (a:=34778132902) (b:=34778357760) (c:=34778603520) (lo:=1497449196) (mid:=1497458444) (hi:=1497468525) (u:=9248) (v:=10081) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778234880=1497453396 :=
  positive_midpoint (a:=34778132902) (b:=34778234880) (c:=34778357760) (lo:=1497449196) (mid:=1497453396) (hi:=1497458444) (u:=4200) (v:=5048) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : Nat.count Nat.Prime 34778480640=1497463407 :=
  positive_midpoint (a:=34778357760) (b:=34778480640) (c:=34778603520) (lo:=1497458444) (mid:=1497463407) (hi:=1497468525) (u:=4963) (v:=5118) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank287579FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34773053665:ℕ).primeCounting=1497239889 := c143 h0 h1
theorem rank287557FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34775714032:ℕ).primeCounting=1497349571 := c166 h0 h1
theorem rank287549FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34776681539:ℕ).primeCounting=1497389327 := c175 h0 h1
theorem rank287537FromCounts (h0 : Nat.count Nat.Prime 34756485120=1496557423) (h1 : Nat.count Nat.Prime 35259801600=1517288072) : (34778132901:ℕ).primeCounting=1497449196 := c188 h0 h1
end ConfirmedCensus34756485120To35259801600
