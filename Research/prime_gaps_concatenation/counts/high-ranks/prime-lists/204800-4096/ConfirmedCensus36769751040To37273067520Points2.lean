module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36769751040To37273067520Boundaries
import ConfirmedCensus36769751040To37273067520Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36769751040To37273067520
theorem c160 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787937280=1580158496 :=
  positive_midpoint (a:=36784496640) (b:=36787937280) (c:=36791623680) (lo:=1580017085) (mid:=1580158496) (hi:=1580310186) (u:=141411) (v:=151690) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786209586=1580087412 :=
  positive_midpoint (a:=36784496640) (b:=36786209586) (c:=36787937280) (lo:=1580017085) (mid:=1580087412) (hi:=1580158496) (u:=70327) (v:=71084) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785233920=1580047463 :=
  positive_midpoint (a:=36784496640) (b:=36785233920) (c:=36786209586) (lo:=1580017085) (mid:=1580047463) (hi:=1580087412) (u:=30378) (v:=39949) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36784865280=1580032281 :=
  positive_midpoint (a:=36784496640) (b:=36784865280) (c:=36785233920) (lo:=1580017085) (mid:=1580032281) (hi:=1580047463) (u:=15196) (v:=15182) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36784619520=1580022094 :=
  positive_midpoint (a:=36784496640) (b:=36784619520) (c:=36784865280) (lo:=1580017085) (mid:=1580022094) (hi:=1580032281) (u:=5009) (v:=10187) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36784585788=1580020719 :=
  positive_midpoint (a:=36784496640) (b:=36784585788) (c:=36784619520) (lo:=1580017085) (mid:=1580020719) (hi:=1580022094) (u:=3634) (v:=1375) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36784742400=1580027193 :=
  positive_midpoint (a:=36784619520) (b:=36784742400) (c:=36784865280) (lo:=1580022094) (mid:=1580027193) (hi:=1580032281) (u:=5099) (v:=5088) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785111040=1580042379 :=
  positive_midpoint (a:=36784865280) (b:=36785111040) (c:=36785233920) (lo:=1580032281) (mid:=1580042379) (hi:=1580047463) (u:=10098) (v:=5084) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36784988160=1580037297 :=
  positive_midpoint (a:=36784865280) (b:=36784988160) (c:=36785111040) (lo:=1580032281) (mid:=1580037297) (hi:=1580042379) (u:=5016) (v:=5082) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785127038=1580043047 :=
  positive_midpoint (a:=36785111040) (b:=36785127038) (c:=36785233920) (lo:=1580042379) (mid:=1580043047) (hi:=1580047463) (u:=668) (v:=4416) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785725440=1580067558 :=
  positive_midpoint (a:=36785233920) (b:=36785725440) (c:=36786209586) (lo:=1580047463) (mid:=1580067558) (hi:=1580087412) (u:=20095) (v:=19854) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785479680=1580057488 :=
  positive_midpoint (a:=36785233920) (b:=36785479680) (c:=36785725440) (lo:=1580047463) (mid:=1580057488) (hi:=1580067558) (u:=10025) (v:=10070) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785356800=1580052465 :=
  positive_midpoint (a:=36785233920) (b:=36785356800) (c:=36785479680) (lo:=1580047463) (mid:=1580052465) (hi:=1580057488) (u:=5002) (v:=5023) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785602560=1580062520 :=
  positive_midpoint (a:=36785479680) (b:=36785602560) (c:=36785725440) (lo:=1580057488) (mid:=1580062520) (hi:=1580067558) (u:=5032) (v:=5038) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785971200=1580077694 :=
  positive_midpoint (a:=36785725440) (b:=36785971200) (c:=36786209586) (lo:=1580067558) (mid:=1580077694) (hi:=1580087412) (u:=10136) (v:=9718) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36785848320=1580072584 :=
  positive_midpoint (a:=36785725440) (b:=36785848320) (c:=36785971200) (lo:=1580067558) (mid:=1580072584) (hi:=1580077694) (u:=5026) (v:=5110) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786094080=1580082713 :=
  positive_midpoint (a:=36785971200) (b:=36786094080) (c:=36786209586) (lo:=1580077694) (mid:=1580082713) (hi:=1580087412) (u:=5019) (v:=4699) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787077120=1580123021 :=
  positive_midpoint (a:=36786209586) (b:=36787077120) (c:=36787937280) (lo:=1580087412) (mid:=1580123021) (hi:=1580158496) (u:=35609) (v:=35475) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786585600=1580102752 :=
  positive_midpoint (a:=36786209586) (b:=36786585600) (c:=36787077120) (lo:=1580087412) (mid:=1580102752) (hi:=1580123021) (u:=15340) (v:=20269) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786339840=1580092713 :=
  positive_midpoint (a:=36786209586) (b:=36786339840) (c:=36786585600) (lo:=1580087412) (mid:=1580092713) (hi:=1580102752) (u:=5301) (v:=10039) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786216960=1580087713 :=
  positive_midpoint (a:=36786209586) (b:=36786216960) (c:=36786339840) (lo:=1580087412) (mid:=1580087713) (hi:=1580092713) (u:=301) (v:=5000) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786462720=1580097681 :=
  positive_midpoint (a:=36786339840) (b:=36786462720) (c:=36786585600) (lo:=1580092713) (mid:=1580097681) (hi:=1580102752) (u:=4968) (v:=5071) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786831360=1580112854 :=
  positive_midpoint (a:=36786585600) (b:=36786831360) (c:=36787077120) (lo:=1580102752) (mid:=1580112854) (hi:=1580123021) (u:=10102) (v:=10167) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786708480=1580107834 :=
  positive_midpoint (a:=36786585600) (b:=36786708480) (c:=36786831360) (lo:=1580102752) (mid:=1580107834) (hi:=1580112854) (u:=5082) (v:=5020) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36786954240=1580117988 :=
  positive_midpoint (a:=36786831360) (b:=36786954240) (c:=36787077120) (lo:=1580112854) (mid:=1580117988) (hi:=1580123021) (u:=5134) (v:=5033) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787568640=1580143322 :=
  positive_midpoint (a:=36787077120) (b:=36787568640) (c:=36787937280) (lo:=1580123021) (mid:=1580143322) (hi:=1580158496) (u:=20301) (v:=15174) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787322880=1580133165 :=
  positive_midpoint (a:=36787077120) (b:=36787322880) (c:=36787568640) (lo:=1580123021) (mid:=1580133165) (hi:=1580143322) (u:=10144) (v:=10157) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787200000=1580128073 :=
  positive_midpoint (a:=36787077120) (b:=36787200000) (c:=36787322880) (lo:=1580123021) (mid:=1580128073) (hi:=1580133165) (u:=5052) (v:=5092) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787445760=1580138283 :=
  positive_midpoint (a:=36787322880) (b:=36787445760) (c:=36787568640) (lo:=1580133165) (mid:=1580138283) (hi:=1580143322) (u:=5118) (v:=5039) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787814400=1580153454 :=
  positive_midpoint (a:=36787568640) (b:=36787814400) (c:=36787937280) (lo:=1580143322) (mid:=1580153454) (hi:=1580158496) (u:=10132) (v:=5042) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787691520=1580148367 :=
  positive_midpoint (a:=36787568640) (b:=36787691520) (c:=36787814400) (lo:=1580143322) (mid:=1580148367) (hi:=1580153454) (u:=5045) (v:=5087) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36787833528=1580154249 :=
  positive_midpoint (a:=36787814400) (b:=36787833528) (c:=36787937280) (lo:=1580153454) (mid:=1580154249) (hi:=1580158496) (u:=795) (v:=4247) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789903360=1580239487 :=
  positive_midpoint (a:=36787937280) (b:=36789903360) (c:=36791623680) (lo:=1580158496) (mid:=1580239487) (hi:=1580310186) (u:=80991) (v:=70699) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788920320=1580199117 :=
  positive_midpoint (a:=36787937280) (b:=36788920320) (c:=36789903360) (lo:=1580158496) (mid:=1580199117) (hi:=1580239487) (u:=40621) (v:=40370) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788428800=1580178784 :=
  positive_midpoint (a:=36787937280) (b:=36788428800) (c:=36788920320) (lo:=1580158496) (mid:=1580178784) (hi:=1580199117) (u:=20288) (v:=20333) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788183040=1580168661 :=
  positive_midpoint (a:=36787937280) (b:=36788183040) (c:=36788428800) (lo:=1580158496) (mid:=1580168661) (hi:=1580178784) (u:=10165) (v:=10123) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788060160=1580163661 :=
  positive_midpoint (a:=36787937280) (b:=36788060160) (c:=36788183040) (lo:=1580158496) (mid:=1580163661) (hi:=1580168661) (u:=5165) (v:=5000) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788305920=1580173731 :=
  positive_midpoint (a:=36788183040) (b:=36788305920) (c:=36788428800) (lo:=1580168661) (mid:=1580173731) (hi:=1580178784) (u:=5070) (v:=5053) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788674560=1580188945 :=
  positive_midpoint (a:=36788428800) (b:=36788674560) (c:=36788920320) (lo:=1580178784) (mid:=1580188945) (hi:=1580199117) (u:=10161) (v:=10172) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788551680=1580183806 :=
  positive_midpoint (a:=36788428800) (b:=36788551680) (c:=36788674560) (lo:=1580178784) (mid:=1580183806) (hi:=1580188945) (u:=5022) (v:=5139) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36788797440=1580194021 :=
  positive_midpoint (a:=36788674560) (b:=36788797440) (c:=36788920320) (lo:=1580188945) (mid:=1580194021) (hi:=1580199117) (u:=5076) (v:=5096) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789411840=1580219379 :=
  positive_midpoint (a:=36788920320) (b:=36789411840) (c:=36789903360) (lo:=1580199117) (mid:=1580219379) (hi:=1580239487) (u:=20262) (v:=20108) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789166080=1580209207 :=
  positive_midpoint (a:=36788920320) (b:=36789166080) (c:=36789411840) (lo:=1580199117) (mid:=1580209207) (hi:=1580219379) (u:=10090) (v:=10172) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789043200=1580204174 :=
  positive_midpoint (a:=36788920320) (b:=36789043200) (c:=36789166080) (lo:=1580199117) (mid:=1580204174) (hi:=1580209207) (u:=5057) (v:=5033) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789288960=1580214313 :=
  positive_midpoint (a:=36789166080) (b:=36789288960) (c:=36789411840) (lo:=1580209207) (mid:=1580214313) (hi:=1580219379) (u:=5106) (v:=5066) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789657600=1580229428 :=
  positive_midpoint (a:=36789411840) (b:=36789657600) (c:=36789903360) (lo:=1580219379) (mid:=1580229428) (hi:=1580239487) (u:=10049) (v:=10059) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789534720=1580224387 :=
  positive_midpoint (a:=36789411840) (b:=36789534720) (c:=36789657600) (lo:=1580219379) (mid:=1580224387) (hi:=1580229428) (u:=5008) (v:=5041) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36789780480=1580234450 :=
  positive_midpoint (a:=36789657600) (b:=36789780480) (c:=36789903360) (lo:=1580229428) (mid:=1580234450) (hi:=1580239487) (u:=5022) (v:=5037) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790763520=1580274776 :=
  positive_midpoint (a:=36789903360) (b:=36790763520) (c:=36791623680) (lo:=1580239487) (mid:=1580274776) (hi:=1580310186) (u:=35289) (v:=35410) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790272000=1580254554 :=
  positive_midpoint (a:=36789903360) (b:=36790272000) (c:=36790763520) (lo:=1580239487) (mid:=1580254554) (hi:=1580274776) (u:=15067) (v:=20222) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790149120=1580249471 :=
  positive_midpoint (a:=36789903360) (b:=36790149120) (c:=36790272000) (lo:=1580239487) (mid:=1580249471) (hi:=1580254554) (u:=9984) (v:=5083) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790026240=1580244540 :=
  positive_midpoint (a:=36789903360) (b:=36790026240) (c:=36790149120) (lo:=1580239487) (mid:=1580244540) (hi:=1580249471) (u:=5053) (v:=4931) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790269710=1580254472 :=
  positive_midpoint (a:=36790149120) (b:=36790269710) (c:=36790272000) (lo:=1580249471) (mid:=1580254472) (hi:=1580254554) (u:=5001) (v:=82) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790517760=1580264720 :=
  positive_midpoint (a:=36790272000) (b:=36790517760) (c:=36790763520) (lo:=1580254554) (mid:=1580264720) (hi:=1580274776) (u:=10166) (v:=10056) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790394880=1580259645 :=
  positive_midpoint (a:=36790272000) (b:=36790394880) (c:=36790517760) (lo:=1580254554) (mid:=1580259645) (hi:=1580264720) (u:=5091) (v:=5075) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790640640=1580269718 :=
  positive_midpoint (a:=36790517760) (b:=36790640640) (c:=36790763520) (lo:=1580264720) (mid:=1580269718) (hi:=1580274776) (u:=4998) (v:=5058) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791132160=1580290021 :=
  positive_midpoint (a:=36790763520) (b:=36791132160) (c:=36791623680) (lo:=1580274776) (mid:=1580290021) (hi:=1580310186) (u:=15245) (v:=20165) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790886400=1580279836 :=
  positive_midpoint (a:=36790763520) (b:=36790886400) (c:=36791132160) (lo:=1580274776) (mid:=1580279836) (hi:=1580290021) (u:=5060) (v:=10185) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36790811128=1580276713 :=
  positive_midpoint (a:=36790763520) (b:=36790811128) (c:=36790886400) (lo:=1580274776) (mid:=1580276713) (hi:=1580279836) (u:=1937) (v:=3123) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791009280=1580284937 :=
  positive_midpoint (a:=36790886400) (b:=36791009280) (c:=36791132160) (lo:=1580279836) (mid:=1580284937) (hi:=1580290021) (u:=5101) (v:=5084) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791377920=1580300101 :=
  positive_midpoint (a:=36791132160) (b:=36791377920) (c:=36791623680) (lo:=1580290021) (mid:=1580300101) (hi:=1580310186) (u:=10080) (v:=10085) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791255040=1580295094 :=
  positive_midpoint (a:=36791132160) (b:=36791255040) (c:=36791377920) (lo:=1580290021) (mid:=1580295094) (hi:=1580300101) (u:=5073) (v:=5007) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791500800=1580305115 :=
  positive_midpoint (a:=36791377920) (b:=36791500800) (c:=36791623680) (lo:=1580300101) (mid:=1580305115) (hi:=1580310186) (u:=5014) (v:=5071) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank271853FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36784585787:ℕ).primeCounting=1580020719 := c129 h0 h1
theorem rank271849FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36785127037:ℕ).primeCounting=1580043047 := c135 h0 h1
theorem rank271841FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36786209585:ℕ).primeCounting=1580087412 := c144 h0 h1
theorem rank271829FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36787833527:ℕ).primeCounting=1580154249 := c159 h0 h1
theorem rank271811FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36790269709:ℕ).primeCounting=1580254472 := c179 h0 h1
theorem rank271807FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36790811127:ℕ).primeCounting=1580276713 := c185 h0 h1
end ConfirmedCensus36769751040To37273067520
