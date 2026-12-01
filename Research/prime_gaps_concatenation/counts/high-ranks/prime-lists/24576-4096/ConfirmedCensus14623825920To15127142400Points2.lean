module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14623825920To15127142400Boundaries
import ConfirmedCensus14623825920To15127142400Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14623825920To15127142400
theorem c160 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637588480=654705762 :=
  positive_midpoint (a:=14634516480) (b:=14637588480) (c:=14640409581) (lo:=654574300) (mid:=654705762) (hi:=654826076) (u:=131462) (v:=120314) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635909791=654633796 :=
  positive_midpoint (a:=14634516480) (b:=14635909791) (c:=14637588480) (lo:=654574300) (mid:=654633796) (hi:=654705762) (u:=59496) (v:=71966) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635253760=654605581 :=
  positive_midpoint (a:=14634516480) (b:=14635253760) (c:=14635909791) (lo:=654574300) (mid:=654605581) (hi:=654633796) (u:=31281) (v:=28215) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14634881656=654589913 :=
  positive_midpoint (a:=14634516480) (b:=14634881656) (c:=14635253760) (lo:=654574300) (mid:=654589913) (hi:=654605581) (u:=15613) (v:=15668) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14634762240=654584792 :=
  positive_midpoint (a:=14634516480) (b:=14634762240) (c:=14634881656) (lo:=654574300) (mid:=654584792) (hi:=654589913) (u:=10492) (v:=5121) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14634639360=654579608 :=
  positive_midpoint (a:=14634516480) (b:=14634639360) (c:=14634762240) (lo:=654574300) (mid:=654579608) (hi:=654584792) (u:=5308) (v:=5184) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14634795984=654586266 :=
  positive_midpoint (a:=14634762240) (b:=14634795984) (c:=14634881656) (lo:=654584792) (mid:=654586266) (hi:=654589913) (u:=1474) (v:=3647) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635008000=654595201 :=
  positive_midpoint (a:=14634881656) (b:=14635008000) (c:=14635253760) (lo:=654589913) (mid:=654595201) (hi:=654605581) (u:=5288) (v:=10380) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14634885120=654590049 :=
  positive_midpoint (a:=14634881656) (b:=14634885120) (c:=14635008000) (lo:=654589913) (mid:=654590049) (hi:=654595201) (u:=136) (v:=5152) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635130880=654600361 :=
  positive_midpoint (a:=14635008000) (b:=14635130880) (c:=14635253760) (lo:=654595201) (mid:=654600361) (hi:=654605581) (u:=5160) (v:=5220) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635622400=654621584 :=
  positive_midpoint (a:=14635253760) (b:=14635622400) (c:=14635909791) (lo:=654605581) (mid:=654621584) (hi:=654633796) (u:=16003) (v:=12212) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635438544=654613586 :=
  positive_midpoint (a:=14635253760) (b:=14635438544) (c:=14635622400) (lo:=654605581) (mid:=654613586) (hi:=654621584) (u:=8005) (v:=7998) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635376640=654610852 :=
  positive_midpoint (a:=14635253760) (b:=14635376640) (c:=14635438544) (lo:=654605581) (mid:=654610852) (hi:=654613586) (u:=5271) (v:=2734) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635499520=654616216 :=
  positive_midpoint (a:=14635438544) (b:=14635499520) (c:=14635622400) (lo:=654613586) (mid:=654616216) (hi:=654621584) (u:=2630) (v:=5368) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635781266=654628354 :=
  positive_midpoint (a:=14635622400) (b:=14635781266) (c:=14635909791) (lo:=654621584) (mid:=654628354) (hi:=654633796) (u:=6770) (v:=5442) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635745280=654626873 :=
  positive_midpoint (a:=14635622400) (b:=14635745280) (c:=14635781266) (lo:=654621584) (mid:=654626873) (hi:=654628354) (u:=5289) (v:=1481) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635868160=654632047 :=
  positive_midpoint (a:=14635781266) (b:=14635868160) (c:=14635909791) (lo:=654628354) (mid:=654632047) (hi:=654633796) (u:=3693) (v:=1749) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636728320=654668921 :=
  positive_midpoint (a:=14635909791) (b:=14636728320) (c:=14637588480) (lo:=654633796) (mid:=654668921) (hi:=654705762) (u:=35125) (v:=36841) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636338223=654652240 :=
  positive_midpoint (a:=14635909791) (b:=14636338223) (c:=14636728320) (lo:=654633796) (mid:=654652240) (hi:=654668921) (u:=18444) (v:=16681) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636113920=654642573 :=
  positive_midpoint (a:=14635909791) (b:=14636113920) (c:=14636338223) (lo:=654633796) (mid:=654642573) (hi:=654652240) (u:=8777) (v:=9667) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14635991040=654637335 :=
  positive_midpoint (a:=14635909791) (b:=14635991040) (c:=14636113920) (lo:=654633796) (mid:=654637335) (hi:=654642573) (u:=3539) (v:=5238) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636236800=654647882 :=
  positive_midpoint (a:=14636113920) (b:=14636236800) (c:=14636338223) (lo:=654642573) (mid:=654647882) (hi:=654652240) (u:=5309) (v:=4358) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636482560=654658390 :=
  positive_midpoint (a:=14636338223) (b:=14636482560) (c:=14636728320) (lo:=654652240) (mid:=654658390) (hi:=654668921) (u:=6150) (v:=10531) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636359680=654653203 :=
  positive_midpoint (a:=14636338223) (b:=14636359680) (c:=14636482560) (lo:=654652240) (mid:=654653203) (hi:=654658390) (u:=963) (v:=5187) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636605440=654663693 :=
  positive_midpoint (a:=14636482560) (b:=14636605440) (c:=14636728320) (lo:=654658390) (mid:=654663693) (hi:=654668921) (u:=5303) (v:=5228) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637096960=654684765 :=
  positive_midpoint (a:=14636728320) (b:=14637096960) (c:=14637588480) (lo:=654668921) (mid:=654684765) (hi:=654705762) (u:=15844) (v:=20997) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636974080=654679433 :=
  positive_midpoint (a:=14636728320) (b:=14636974080) (c:=14637096960) (lo:=654668921) (mid:=654679433) (hi:=654684765) (u:=10512) (v:=5332) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636851200=654674155 :=
  positive_midpoint (a:=14636728320) (b:=14636851200) (c:=14636974080) (lo:=654668921) (mid:=654674155) (hi:=654679433) (u:=5234) (v:=5278) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14636980918=654679752 :=
  positive_midpoint (a:=14636974080) (b:=14636980918) (c:=14637096960) (lo:=654679433) (mid:=654679752) (hi:=654684765) (u:=319) (v:=5013) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637342720=654695253 :=
  positive_midpoint (a:=14637096960) (b:=14637342720) (c:=14637588480) (lo:=654684765) (mid:=654695253) (hi:=654705762) (u:=10488) (v:=10509) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637219840=654689972 :=
  positive_midpoint (a:=14637096960) (b:=14637219840) (c:=14637342720) (lo:=654684765) (mid:=654689972) (hi:=654695253) (u:=5207) (v:=5281) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637465600=654700549 :=
  positive_midpoint (a:=14637342720) (b:=14637465600) (c:=14637588480) (lo:=654695253) (mid:=654700549) (hi:=654705762) (u:=5296) (v:=5213) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638940160=654763577 :=
  positive_midpoint (a:=14637588480) (b:=14638940160) (c:=14640409581) (lo:=654705762) (mid:=654763577) (hi:=654826076) (u:=57815) (v:=62499) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638223623=654732889 :=
  positive_midpoint (a:=14637588480) (b:=14638223623) (c:=14638940160) (lo:=654705762) (mid:=654732889) (hi:=654763577) (u:=27127) (v:=30688) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637957120=654721546 :=
  positive_midpoint (a:=14637588480) (b:=14637957120) (c:=14638223623) (lo:=654705762) (mid:=654721546) (hi:=654732889) (u:=15784) (v:=11343) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637834240=654716341 :=
  positive_midpoint (a:=14637588480) (b:=14637834240) (c:=14637957120) (lo:=654705762) (mid:=654716341) (hi:=654721546) (u:=10579) (v:=5205) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637711360=654711094 :=
  positive_midpoint (a:=14637588480) (b:=14637711360) (c:=14637834240) (lo:=654705762) (mid:=654711094) (hi:=654716341) (u:=5332) (v:=5247) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14637880787=654718316 :=
  positive_midpoint (a:=14637834240) (b:=14637880787) (c:=14637957120) (lo:=654716341) (mid:=654718316) (hi:=654721546) (u:=1975) (v:=3230) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638095057=654727385 :=
  positive_midpoint (a:=14637957120) (b:=14638095057) (c:=14638223623) (lo:=654721546) (mid:=654727385) (hi:=654732889) (u:=5839) (v:=5504) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638080000=654726717 :=
  positive_midpoint (a:=14637957120) (b:=14638080000) (c:=14638095057) (lo:=654721546) (mid:=654726717) (hi:=654727385) (u:=5171) (v:=668) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638202880=654732017 :=
  positive_midpoint (a:=14638095057) (b:=14638202880) (c:=14638223623) (lo:=654727385) (mid:=654732017) (hi:=654732889) (u:=4632) (v:=872) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638571520=654747771 :=
  positive_midpoint (a:=14638223623) (b:=14638571520) (c:=14638940160) (lo:=654732889) (mid:=654747771) (hi:=654763577) (u:=14882) (v:=15806) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638448640=654742541 :=
  positive_midpoint (a:=14638223623) (b:=14638448640) (c:=14638571520) (lo:=654732889) (mid:=654742541) (hi:=654747771) (u:=9652) (v:=5230) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638325760=654737241 :=
  positive_midpoint (a:=14638223623) (b:=14638325760) (c:=14638448640) (lo:=654732889) (mid:=654737241) (hi:=654742541) (u:=4352) (v:=5300) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638523618=654745716 :=
  positive_midpoint (a:=14638448640) (b:=14638523618) (c:=14638571520) (lo:=654742541) (mid:=654745716) (hi:=654747771) (u:=3175) (v:=2055) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638737907=654754873 :=
  positive_midpoint (a:=14638571520) (b:=14638737907) (c:=14638940160) (lo:=654747771) (mid:=654754873) (hi:=654763577) (u:=7102) (v:=8704) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638694400=654753033 :=
  positive_midpoint (a:=14638571520) (b:=14638694400) (c:=14638737907) (lo:=654747771) (mid:=654753033) (hi:=654754873) (u:=5262) (v:=1840) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14638817280=654758285 :=
  positive_midpoint (a:=14638737907) (b:=14638817280) (c:=14638940160) (lo:=654754873) (mid:=654758285) (hi:=654763577) (u:=3412) (v:=5292) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639677440=654795070 :=
  positive_midpoint (a:=14638940160) (b:=14639677440) (c:=14640409581) (lo:=654763577) (mid:=654795070) (hi:=654826076) (u:=31493) (v:=31006) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639423676=654784203 :=
  positive_midpoint (a:=14638940160) (b:=14639423676) (c:=14639677440) (lo:=654763577) (mid:=654784203) (hi:=654795070) (u:=20626) (v:=10867) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639185920=654774091 :=
  positive_midpoint (a:=14638940160) (b:=14639185920) (c:=14639423676) (lo:=654763577) (mid:=654774091) (hi:=654784203) (u:=10514) (v:=10112) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639063040=654768775 :=
  positive_midpoint (a:=14638940160) (b:=14639063040) (c:=14639185920) (lo:=654763577) (mid:=654768775) (hi:=654774091) (u:=5198) (v:=5316) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639308800=654779262 :=
  positive_midpoint (a:=14639185920) (b:=14639308800) (c:=14639423676) (lo:=654774091) (mid:=654779262) (hi:=654784203) (u:=5171) (v:=4941) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639509401=654787872 :=
  positive_midpoint (a:=14639423676) (b:=14639509401) (c:=14639677440) (lo:=654784203) (mid:=654787872) (hi:=654795070) (u:=3669) (v:=7198) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639431680=654784540 :=
  positive_midpoint (a:=14639423676) (b:=14639431680) (c:=14639509401) (lo:=654784203) (mid:=654784540) (hi:=654787872) (u:=337) (v:=3332) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639554560=654789792 :=
  positive_midpoint (a:=14639509401) (b:=14639554560) (c:=14639677440) (lo:=654787872) (mid:=654789792) (hi:=654795070) (u:=1920) (v:=5278) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640046080=654810650 :=
  positive_midpoint (a:=14639677440) (b:=14640046080) (c:=14640409581) (lo:=654795070) (mid:=654810650) (hi:=654826076) (u:=15580) (v:=15426) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639800320=654800246 :=
  positive_midpoint (a:=14639677440) (b:=14639800320) (c:=14640046080) (lo:=654795070) (mid:=654800246) (hi:=654810650) (u:=5176) (v:=10404) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639766584=654798764 :=
  positive_midpoint (a:=14639677440) (b:=14639766584) (c:=14639800320) (lo:=654795070) (mid:=654798764) (hi:=654800246) (u:=3694) (v:=1482) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14639923200=654805430 :=
  positive_midpoint (a:=14639800320) (b:=14639923200) (c:=14640046080) (lo:=654800246) (mid:=654805430) (hi:=654810650) (u:=5184) (v:=5220) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640280977=654820580 :=
  positive_midpoint (a:=14640046080) (b:=14640280977) (c:=14640409581) (lo:=654810650) (mid:=654820580) (hi:=654826076) (u:=9930) (v:=5496) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640168960=654815845 :=
  positive_midpoint (a:=14640046080) (b:=14640168960) (c:=14640280977) (lo:=654810650) (mid:=654815845) (hi:=654820580) (u:=5195) (v:=4735) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : Nat.count Nat.Prime 14640291840=654821015 :=
  positive_midpoint (a:=14640280977) (b:=14640291840) (c:=14640409581) (lo:=654820580) (mid:=654821015) (hi:=654826076) (u:=435) (v:=5061) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank683303FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14634795983:ℕ).primeCounting=654586266 := c131 h0 h1
theorem rank683299FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14634881655:ℕ).primeCounting=654589913 := c132 h0 h1
theorem rank683273FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14635438543:ℕ).primeCounting=654613586 := c138 h0 h1
theorem rank683257FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14635781265:ℕ).primeCounting=654628354 := c142 h0 h1
theorem rank683251FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14635909790:ℕ).primeCounting=654633796 := c144 h0 h1
theorem rank683231FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14636338222:ℕ).primeCounting=654652240 := c148 h0 h1
theorem rank683201FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14636980917:ℕ).primeCounting=654679752 := c155 h0 h1
theorem rank683159FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14637880786:ℕ).primeCounting=654718316 := c163 h0 h1
theorem rank683149FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14638095056:ℕ).primeCounting=654727385 := c166 h0 h1
theorem rank683143FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14638223622:ℕ).primeCounting=654732889 := c168 h0 h1
theorem rank683129FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14638523617:ℕ).primeCounting=654745716 := c171 h0 h1
theorem rank683119FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14638737906:ℕ).primeCounting=654754873 := c174 h0 h1
theorem rank683087FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14639423675:ℕ).primeCounting=654784203 := c180 h0 h1
theorem rank683083FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14639509400:ℕ).primeCounting=654787872 := c182 h0 h1
theorem rank683071FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14639766583:ℕ).primeCounting=654798764 := c185 h0 h1
theorem rank683047FromCounts (h0 : Nat.count Nat.Prime 14623825920=654117226) (h1 : Nat.count Nat.Prime 15127142400=675606633) : (14640280976:ℕ).primeCounting=654820580 := c190 h0 h1
end ConfirmedCensus14623825920To15127142400
