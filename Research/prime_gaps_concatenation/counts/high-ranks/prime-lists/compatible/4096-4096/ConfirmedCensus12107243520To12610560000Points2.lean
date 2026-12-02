module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12107243520To12610560000Boundaries
import ConfirmedCensus12107243520To12610560000Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12107243520To12610560000
theorem c160 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119285760=546694594 :=
  positive_midpoint (a:=12116951040) (b:=12119285760) (c:=12121491283) (lo:=546594254) (mid:=546694594) (hi:=546789717) (u:=100340) (v:=95123) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117934080=546636541 :=
  positive_midpoint (a:=12116951040) (b:=12117934080) (c:=12119285760) (lo:=546594254) (mid:=546636541) (hi:=546694594) (u:=42287) (v:=58053) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117407990=546613993 :=
  positive_midpoint (a:=12116951040) (b:=12117407990) (c:=12117934080) (lo:=546594254) (mid:=546613993) (hi:=546636541) (u:=19739) (v:=22548) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117084969=546600051 :=
  positive_midpoint (a:=12116951040) (b:=12117084969) (c:=12117407990) (lo:=546594254) (mid:=546600051) (hi:=546613993) (u:=5797) (v:=13942) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117055604=546598772 :=
  positive_midpoint (a:=12116951040) (b:=12117055604) (c:=12117084969) (lo:=546594254) (mid:=546598772) (hi:=546600051) (u:=4518) (v:=1279) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12116996876=546596244 :=
  positive_midpoint (a:=12116951040) (b:=12116996876) (c:=12117055604) (lo:=546594254) (mid:=546596244) (hi:=546598772) (u:=1990) (v:=2528) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117073920=546599563 :=
  positive_midpoint (a:=12117055604) (b:=12117073920) (c:=12117084969) (lo:=546598772) (mid:=546599563) (hi:=546600051) (u:=791) (v:=488) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117196800=546604948 :=
  positive_midpoint (a:=12117084969) (b:=12117196800) (c:=12117407990) (lo:=546600051) (mid:=546604948) (hi:=546613993) (u:=4897) (v:=9045) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117143699=546602653 :=
  positive_midpoint (a:=12117084969) (b:=12117143699) (c:=12117196800) (lo:=546600051) (mid:=546602653) (hi:=546604948) (u:=2602) (v:=2295) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117319680=546610234 :=
  positive_midpoint (a:=12117196800) (b:=12117319680) (c:=12117407990) (lo:=546604948) (mid:=546610234) (hi:=546613993) (u:=5286) (v:=3759) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117672293=546625378 :=
  positive_midpoint (a:=12117407990) (b:=12117672293) (c:=12117934080) (lo:=546613993) (mid:=546625378) (hi:=546636541) (u:=11385) (v:=11163) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117565440=546620714 :=
  positive_midpoint (a:=12117407990) (b:=12117565440) (c:=12117672293) (lo:=546613993) (mid:=546620714) (hi:=546625378) (u:=6721) (v:=4664) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117442560=546615436 :=
  positive_midpoint (a:=12117407990) (b:=12117442560) (c:=12117565440) (lo:=546613993) (mid:=546615436) (hi:=546620714) (u:=1443) (v:=5278) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117584190=546621514 :=
  positive_midpoint (a:=12117565440) (b:=12117584190) (c:=12117672293) (lo:=546620714) (mid:=546621514) (hi:=546625378) (u:=800) (v:=3864) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117811200=546631268 :=
  positive_midpoint (a:=12117672293) (b:=12117811200) (c:=12117934080) (lo:=546625378) (mid:=546631268) (hi:=546636541) (u:=5890) (v:=5273) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117688320=546626029 :=
  positive_midpoint (a:=12117672293) (b:=12117688320) (c:=12117811200) (lo:=546625378) (mid:=546626029) (hi:=546631268) (u:=651) (v:=5239) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12117848501=546632845 :=
  positive_midpoint (a:=12117811200) (b:=12117848501) (c:=12117934080) (lo:=546631268) (mid:=546632845) (hi:=546636541) (u:=1577) (v:=3696) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118425600=546657721 :=
  positive_midpoint (a:=12117934080) (b:=12118425600) (c:=12119285760) (lo:=546636541) (mid:=546657721) (hi:=546694594) (u:=21180) (v:=36873) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118289044=546651814 :=
  positive_midpoint (a:=12117934080) (b:=12118289044) (c:=12118425600) (lo:=546636541) (mid:=546651814) (hi:=546657721) (u:=15273) (v:=5907) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118179840=546647088 :=
  positive_midpoint (a:=12117934080) (b:=12118179840) (c:=12118289044) (lo:=546636541) (mid:=546647088) (hi:=546651814) (u:=10547) (v:=4726) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118056960=546641750 :=
  positive_midpoint (a:=12117934080) (b:=12118056960) (c:=12118179840) (lo:=546636541) (mid:=546641750) (hi:=546647088) (u:=5209) (v:=5338) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118230303=546649271 :=
  positive_midpoint (a:=12118179840) (b:=12118230303) (c:=12118289044) (lo:=546647088) (mid:=546649271) (hi:=546651814) (u:=2183) (v:=2543) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118377156=546655625 :=
  positive_midpoint (a:=12118289044) (b:=12118377156) (c:=12118425600) (lo:=546651814) (mid:=546655625) (hi:=546657721) (u:=3811) (v:=2096) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118302720=546652405 :=
  positive_midpoint (a:=12118289044) (b:=12118302720) (c:=12118377156) (lo:=546651814) (mid:=546652405) (hi:=546655625) (u:=591) (v:=3220) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118406527=546656886 :=
  positive_midpoint (a:=12118377156) (b:=12118406527) (c:=12118425600) (lo:=546655625) (mid:=546656886) (hi:=546657721) (u:=1261) (v:=835) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118847110=546675849 :=
  positive_midpoint (a:=12118425600) (b:=12118847110) (c:=12119285760) (lo:=546657721) (mid:=546675849) (hi:=546694594) (u:=18128) (v:=18745) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118671360=546668255 :=
  positive_midpoint (a:=12118425600) (b:=12118671360) (c:=12118847110) (lo:=546657721) (mid:=546668255) (hi:=546675849) (u:=10534) (v:=7594) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118548480=546662981 :=
  positive_midpoint (a:=12118425600) (b:=12118548480) (c:=12118671360) (lo:=546657721) (mid:=546662981) (hi:=546668255) (u:=5260) (v:=5274) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118794240=546673583 :=
  positive_midpoint (a:=12118671360) (b:=12118794240) (c:=12118847110) (lo:=546668255) (mid:=546673583) (hi:=546675849) (u:=5328) (v:=2266) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119040000=546684097 :=
  positive_midpoint (a:=12118847110) (b:=12119040000) (c:=12119285760) (lo:=546675849) (mid:=546684097) (hi:=546694594) (u:=8248) (v:=10497) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12118917120=546678842 :=
  positive_midpoint (a:=12118847110) (b:=12118917120) (c:=12119040000) (lo:=546675849) (mid:=546678842) (hi:=546684097) (u:=2993) (v:=5255) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119162880=546689344 :=
  positive_midpoint (a:=12119040000) (b:=12119162880) (c:=12119285760) (lo:=546684097) (mid:=546689344) (hi:=546694594) (u:=5247) (v:=5250) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120391680=546742199 :=
  positive_midpoint (a:=12119285760) (b:=12120391680) (c:=12121491283) (lo:=546694594) (mid:=546742199) (hi:=546789717) (u:=47605) (v:=47518) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119777280=546715717 :=
  positive_midpoint (a:=12119285760) (b:=12119777280) (c:=12120391680) (lo:=546694594) (mid:=546715717) (hi:=546742199) (u:=21123) (v:=26482) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119610864=546708512 :=
  positive_midpoint (a:=12119285760) (b:=12119610864) (c:=12119777280) (lo:=546694594) (mid:=546708512) (hi:=546715717) (u:=13918) (v:=7205) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119408640=546699902 :=
  positive_midpoint (a:=12119285760) (b:=12119408640) (c:=12119610864) (lo:=546694594) (mid:=546699902) (hi:=546708512) (u:=5308) (v:=8610) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119287726=546694691 :=
  positive_midpoint (a:=12119285760) (b:=12119287726) (c:=12119408640) (lo:=546694594) (mid:=546694691) (hi:=546699902) (u:=97) (v:=5211) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119531520=546705149 :=
  positive_midpoint (a:=12119408640) (b:=12119531520) (c:=12119610864) (lo:=546699902) (mid:=546705149) (hi:=546708512) (u:=5247) (v:=3363) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119654400=546710417 :=
  positive_midpoint (a:=12119610864) (b:=12119654400) (c:=12119777280) (lo:=546708512) (mid:=546710417) (hi:=546715717) (u:=1905) (v:=5300) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119640241=546709776 :=
  positive_midpoint (a:=12119610864) (b:=12119640241) (c:=12119654400) (lo:=546708512) (mid:=546709776) (hi:=546710417) (u:=1264) (v:=641) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119728373=546713601 :=
  positive_midpoint (a:=12119654400) (b:=12119728373) (c:=12119777280) (lo:=546710417) (mid:=546713601) (hi:=546715717) (u:=3184) (v:=2116) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120145920=546731540 :=
  positive_midpoint (a:=12119777280) (b:=12120145920) (c:=12120391680) (lo:=546715717) (mid:=546731540) (hi:=546742199) (u:=15823) (v:=10659) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120023040=546726196 :=
  positive_midpoint (a:=12119777280) (b:=12120023040) (c:=12120145920) (lo:=546715717) (mid:=546726196) (hi:=546731540) (u:=10479) (v:=5344) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12119900160=546720933 :=
  positive_midpoint (a:=12119777280) (b:=12119900160) (c:=12120023040) (lo:=546715717) (mid:=546720933) (hi:=546726196) (u:=5216) (v:=5263) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120139673=546731281 :=
  positive_midpoint (a:=12120023040) (b:=12120139673) (c:=12120145920) (lo:=546726196) (mid:=546731281) (hi:=546731540) (u:=5085) (v:=259) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120268800=546736886 :=
  positive_midpoint (a:=12120145920) (b:=12120268800) (c:=12120391680) (lo:=546731540) (mid:=546736886) (hi:=546742199) (u:=5346) (v:=5313) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120227812=546735059 :=
  positive_midpoint (a:=12120145920) (b:=12120227812) (c:=12120268800) (lo:=546731540) (mid:=546735059) (hi:=546736886) (u:=3519) (v:=1827) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120345333=546740179 :=
  positive_midpoint (a:=12120268800) (b:=12120345333) (c:=12120391680) (lo:=546736886) (mid:=546740179) (hi:=546742199) (u:=3293) (v:=2020) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120962356=546766816 :=
  positive_midpoint (a:=12120391680) (b:=12120962356) (c:=12121491283) (lo:=546742199) (mid:=546766816) (hi:=546789717) (u:=24617) (v:=22901) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120637440=546752673 :=
  positive_midpoint (a:=12120391680) (b:=12120637440) (c:=12120962356) (lo:=546742199) (mid:=546752673) (hi:=546766816) (u:=10474) (v:=14143) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120514560=546747403 :=
  positive_midpoint (a:=12120391680) (b:=12120514560) (c:=12120637440) (lo:=546742199) (mid:=546747403) (hi:=546752673) (u:=5204) (v:=5270) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120492238=546746440 :=
  positive_midpoint (a:=12120391680) (b:=12120492238) (c:=12120514560) (lo:=546742199) (mid:=546746440) (hi:=546747403) (u:=4241) (v:=963) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120521619=546747709 :=
  positive_midpoint (a:=12120514560) (b:=12120521619) (c:=12120637440) (lo:=546747403) (mid:=546747709) (hi:=546752673) (u:=306) (v:=4964) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120786058=546759131 :=
  positive_midpoint (a:=12120637440) (b:=12120786058) (c:=12120962356) (lo:=546752673) (mid:=546759131) (hi:=546766816) (u:=6458) (v:=7685) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120760320=546757970 :=
  positive_midpoint (a:=12120637440) (b:=12120760320) (c:=12120786058) (lo:=546752673) (mid:=546757970) (hi:=546759131) (u:=5297) (v:=1161) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12120883200=546763412 :=
  positive_midpoint (a:=12120786058) (b:=12120883200) (c:=12120962356) (lo:=546759131) (mid:=546763412) (hi:=546766816) (u:=4281) (v:=3404) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121197429=546777009 :=
  positive_midpoint (a:=12120962356) (b:=12121197429) (c:=12121491283) (lo:=546766816) (mid:=546777009) (hi:=546789717) (u:=10193) (v:=12708) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121109276=546773237 :=
  positive_midpoint (a:=12120962356) (b:=12121109276) (c:=12121197429) (lo:=546766816) (mid:=546773237) (hi:=546777009) (u:=6421) (v:=3772) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121006080=546768731 :=
  positive_midpoint (a:=12120962356) (b:=12121006080) (c:=12121109276) (lo:=546766816) (mid:=546768731) (hi:=546773237) (u:=1915) (v:=4506) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121128960=546774088 :=
  positive_midpoint (a:=12121109276) (b:=12121128960) (c:=12121197429) (lo:=546773237) (mid:=546774088) (hi:=546777009) (u:=851) (v:=2921) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121374720=546784723 :=
  positive_midpoint (a:=12121197429) (b:=12121374720) (c:=12121491283) (lo:=546777009) (mid:=546784723) (hi:=546789717) (u:=7714) (v:=4994) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121251840=546779431 :=
  positive_midpoint (a:=12121197429) (b:=12121251840) (c:=12121374720) (lo:=546777009) (mid:=546779431) (hi:=546784723) (u:=2422) (v:=5292) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : Nat.count Nat.Prime 12121461897=546788464 :=
  positive_midpoint (a:=12121374720) (b:=12121461897) (c:=12121491283) (lo:=546784723) (mid:=546788464) (hi:=546789717) (u:=3741) (v:=1253) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank825287FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12116996875:ℕ).primeCounting=546596244 := c129 h0 h1
theorem rank825283FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117055603:ℕ).primeCounting=546598772 := c130 h0 h1
theorem rank825281FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117084968:ℕ).primeCounting=546600051 := c132 h0 h1
theorem rank825277FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117143698:ℕ).primeCounting=546602653 := c133 h0 h1
theorem rank825259FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117407989:ℕ).primeCounting=546613993 := c136 h0 h1
theorem rank825247FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117584189:ℕ).primeCounting=546621514 := c139 h0 h1
theorem rank825241FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117672292:ℕ).primeCounting=546625378 := c140 h0 h1
theorem rank825229FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12117848500:ℕ).primeCounting=546632845 := c143 h0 h1
theorem rank825203FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12118230302:ℕ).primeCounting=546649271 := c147 h0 h1
theorem rank825199FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12118289043:ℕ).primeCounting=546651814 := c148 h0 h1
theorem rank825193FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12118377155:ℕ).primeCounting=546655625 := c150 h0 h1
theorem rank825191FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12118406526:ℕ).primeCounting=546656886 := c151 h0 h1
theorem rank825161FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12118847109:ℕ).primeCounting=546675849 := c156 h0 h1
theorem rank825131FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12119287725:ℕ).primeCounting=546694691 := c161 h0 h1
theorem rank825109FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12119610863:ℕ).primeCounting=546708512 := c164 h0 h1
theorem rank825107FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12119640240:ℕ).primeCounting=546709776 := c165 h0 h1
theorem rank825101FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12119728372:ℕ).primeCounting=546713601 := c167 h0 h1
theorem rank825073FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120139672:ℕ).primeCounting=546731281 := c171 h0 h1
theorem rank825067FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120227811:ℕ).primeCounting=546735059 := c173 h0 h1
theorem rank825059FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120345332:ℕ).primeCounting=546740179 := c175 h0 h1
theorem rank825049FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120492237:ℕ).primeCounting=546746440 := c177 h0 h1
theorem rank825047FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120521618:ℕ).primeCounting=546747709 := c179 h0 h1
theorem rank825029FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120786057:ℕ).primeCounting=546759131 := c182 h0 h1
theorem rank825017FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12120962355:ℕ).primeCounting=546766816 := c184 h0 h1
theorem rank825007FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12121109275:ℕ).primeCounting=546773237 := c186 h0 h1
theorem rank825001FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12121197428:ℕ).primeCounting=546777009 := c188 h0 h1
theorem rank824983FromCounts (h0 : Nat.count Nat.Prime 12107243520=546176346) (h1 : Nat.count Nat.Prime 12610560000=567836508) : (12121461896:ℕ).primeCounting=546788464 := c191 h0 h1
end ConfirmedCensus12107243520To12610560000
