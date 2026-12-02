module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c160 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658716160=783244426 :=
  positive_midpoint (a:=17655398400) (b:=17658716160) (c:=17661911040) (lo:=783103802) (mid:=783244426) (hi:=783380015) (u:=140624) (v:=135589) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657019460=783172575 :=
  positive_midpoint (a:=17655398400) (b:=17657019460) (c:=17658716160) (lo:=783103802) (mid:=783172575) (hi:=783244426) (u:=68773) (v:=71851) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656135680=783135117 :=
  positive_midpoint (a:=17655398400) (b:=17656135680) (c:=17657019460) (lo:=783103802) (mid:=783135117) (hi:=783172575) (u:=31315) (v:=37458) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655767040=783119404 :=
  positive_midpoint (a:=17655398400) (b:=17655767040) (c:=17656135680) (lo:=783103802) (mid:=783119404) (hi:=783135117) (u:=15602) (v:=15713) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655585433=783111729 :=
  positive_midpoint (a:=17655398400) (b:=17655585433) (c:=17655767040) (lo:=783103802) (mid:=783111729) (hi:=783119404) (u:=7927) (v:=7675) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655521280=783108971 :=
  positive_midpoint (a:=17655398400) (b:=17655521280) (c:=17655585433) (lo:=783103802) (mid:=783108971) (hi:=783111729) (u:=5169) (v:=2758) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655644160=783114182 :=
  positive_midpoint (a:=17655585433) (b:=17655644160) (c:=17655767040) (lo:=783111729) (mid:=783114182) (hi:=783119404) (u:=2453) (v:=5222) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655889920=783124642 :=
  positive_midpoint (a:=17655767040) (b:=17655889920) (c:=17656135680) (lo:=783119404) (mid:=783124642) (hi:=783135117) (u:=5238) (v:=10475) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17655772467=783119641 :=
  positive_midpoint (a:=17655767040) (b:=17655772467) (c:=17655889920) (lo:=783119404) (mid:=783119641) (hi:=783124642) (u:=237) (v:=5001) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656012800=783129785 :=
  positive_midpoint (a:=17655889920) (b:=17656012800) (c:=17656135680) (lo:=783124642) (mid:=783129785) (hi:=783135117) (u:=5143) (v:=5332) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656627200=783155925 :=
  positive_midpoint (a:=17656135680) (b:=17656627200) (c:=17657019460) (lo:=783135117) (mid:=783155925) (hi:=783172575) (u:=20808) (v:=16650) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656381440=783145527 :=
  positive_midpoint (a:=17656135680) (b:=17656381440) (c:=17656627200) (lo:=783135117) (mid:=783145527) (hi:=783155925) (u:=10410) (v:=10398) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656258560=783140321 :=
  positive_midpoint (a:=17656135680) (b:=17656258560) (c:=17656381440) (lo:=783135117) (mid:=783140321) (hi:=783145527) (u:=5204) (v:=5206) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656504320=783150686 :=
  positive_midpoint (a:=17656381440) (b:=17656504320) (c:=17656627200) (lo:=783145527) (mid:=783150686) (hi:=783155925) (u:=5159) (v:=5239) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656872960=783166344 :=
  positive_midpoint (a:=17656627200) (b:=17656872960) (c:=17657019460) (lo:=783155925) (mid:=783166344) (hi:=783172575) (u:=10419) (v:=6231) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656750080=783161165 :=
  positive_midpoint (a:=17656627200) (b:=17656750080) (c:=17656872960) (lo:=783155925) (mid:=783161165) (hi:=783166344) (u:=5240) (v:=5179) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17656995840=783171541 :=
  positive_midpoint (a:=17656872960) (b:=17656995840) (c:=17657019460) (lo:=783166344) (mid:=783171541) (hi:=783172575) (u:=5197) (v:=1034) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657856000=783207951 :=
  positive_midpoint (a:=17657019460) (b:=17657856000) (c:=17658716160) (lo:=783172575) (mid:=783207951) (hi:=783244426) (u:=35376) (v:=36475) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657487360=783192354 :=
  positive_midpoint (a:=17657019460) (b:=17657487360) (c:=17657856000) (lo:=783172575) (mid:=783192354) (hi:=783207951) (u:=19779) (v:=15597) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657241600=783181965 :=
  positive_midpoint (a:=17657019460) (b:=17657241600) (c:=17657487360) (lo:=783172575) (mid:=783181965) (hi:=783192354) (u:=9390) (v:=10389) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657118720=783176786 :=
  positive_midpoint (a:=17657019460) (b:=17657118720) (c:=17657241600) (lo:=783172575) (mid:=783176786) (hi:=783181965) (u:=4211) (v:=5179) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657364480=783187167 :=
  positive_midpoint (a:=17657241600) (b:=17657364480) (c:=17657487360) (lo:=783181965) (mid:=783187167) (hi:=783192354) (u:=5202) (v:=5187) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657733120=783202707 :=
  positive_midpoint (a:=17657487360) (b:=17657733120) (c:=17657856000) (lo:=783192354) (mid:=783202707) (hi:=783207951) (u:=10353) (v:=5244) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657610240=783197593 :=
  positive_midpoint (a:=17657487360) (b:=17657610240) (c:=17657733120) (lo:=783192354) (mid:=783197593) (hi:=783202707) (u:=5239) (v:=5114) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657767741=783204185 :=
  positive_midpoint (a:=17657733120) (b:=17657767741) (c:=17657856000) (lo:=783202707) (mid:=783204185) (hi:=783207951) (u:=1478) (v:=3766) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658224640=783223601 :=
  positive_midpoint (a:=17657856000) (b:=17658224640) (c:=17658716160) (lo:=783207951) (mid:=783223601) (hi:=783244426) (u:=15650) (v:=20825) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658101760=783218287 :=
  positive_midpoint (a:=17657856000) (b:=17658101760) (c:=17658224640) (lo:=783207951) (mid:=783218287) (hi:=783223601) (u:=10336) (v:=5314) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17657978880=783213094 :=
  positive_midpoint (a:=17657856000) (b:=17657978880) (c:=17658101760) (lo:=783207951) (mid:=783213094) (hi:=783218287) (u:=5143) (v:=5193) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658141905=783219983 :=
  positive_midpoint (a:=17658101760) (b:=17658141905) (c:=17658224640) (lo:=783218287) (mid:=783219983) (hi:=783223601) (u:=1696) (v:=3618) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658470400=783234082 :=
  positive_midpoint (a:=17658224640) (b:=17658470400) (c:=17658716160) (lo:=783223601) (mid:=783234082) (hi:=783244426) (u:=10481) (v:=10344) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658347520=783228806 :=
  positive_midpoint (a:=17658224640) (b:=17658347520) (c:=17658470400) (lo:=783223601) (mid:=783228806) (hi:=783234082) (u:=5205) (v:=5276) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658593280=783239312 :=
  positive_midpoint (a:=17658470400) (b:=17658593280) (c:=17658716160) (lo:=783234082) (mid:=783239312) (hi:=783244426) (u:=5230) (v:=5114) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660559360=783322454 :=
  positive_midpoint (a:=17658716160) (b:=17660559360) (c:=17661911040) (lo:=783244426) (mid:=783322454) (hi:=783380015) (u:=78028) (v:=57561) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659576320=783280927 :=
  positive_midpoint (a:=17658716160) (b:=17659576320) (c:=17660559360) (lo:=783244426) (mid:=783280927) (hi:=783322454) (u:=36501) (v:=41527) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659207680=783265175 :=
  positive_midpoint (a:=17658716160) (b:=17659207680) (c:=17659576320) (lo:=783244426) (mid:=783265175) (hi:=783280927) (u:=20749) (v:=15752) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658961920=783254796 :=
  positive_midpoint (a:=17658716160) (b:=17658961920) (c:=17659207680) (lo:=783244426) (mid:=783254796) (hi:=783265175) (u:=10370) (v:=10379) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17658839040=783249558 :=
  positive_midpoint (a:=17658716160) (b:=17658839040) (c:=17658961920) (lo:=783244426) (mid:=783249558) (hi:=783254796) (u:=5132) (v:=5238) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659084800=783259967 :=
  positive_midpoint (a:=17658961920) (b:=17659084800) (c:=17659207680) (lo:=783254796) (mid:=783259967) (hi:=783265175) (u:=5171) (v:=5208) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659330560=783270428 :=
  positive_midpoint (a:=17659207680) (b:=17659330560) (c:=17659576320) (lo:=783265175) (mid:=783270428) (hi:=783280927) (u:=5253) (v:=10499) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659326862=783270279 :=
  positive_midpoint (a:=17659207680) (b:=17659326862) (c:=17659330560) (lo:=783265175) (mid:=783270279) (hi:=783270428) (u:=5104) (v:=149) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659453440=783275654 :=
  positive_midpoint (a:=17659330560) (b:=17659453440) (c:=17659576320) (lo:=783270428) (mid:=783275654) (hi:=783280927) (u:=5226) (v:=5273) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660067840=783301635 :=
  positive_midpoint (a:=17659576320) (b:=17660067840) (c:=17660559360) (lo:=783280927) (mid:=783301635) (hi:=783322454) (u:=20708) (v:=20819) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659822080=783291279 :=
  positive_midpoint (a:=17659576320) (b:=17659822080) (c:=17660067840) (lo:=783280927) (mid:=783291279) (hi:=783301635) (u:=10352) (v:=10356) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659699200=783286066 :=
  positive_midpoint (a:=17659576320) (b:=17659699200) (c:=17659822080) (lo:=783280927) (mid:=783286066) (hi:=783291279) (u:=5139) (v:=5213) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17659944960=783296449 :=
  positive_midpoint (a:=17659822080) (b:=17659944960) (c:=17660067840) (lo:=783291279) (mid:=783296449) (hi:=783301635) (u:=5170) (v:=5186) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660313600=783312024 :=
  positive_midpoint (a:=17660067840) (b:=17660313600) (c:=17660559360) (lo:=783301635) (mid:=783312024) (hi:=783322454) (u:=10389) (v:=10430) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660190720=783306864 :=
  positive_midpoint (a:=17660067840) (b:=17660190720) (c:=17660313600) (lo:=783301635) (mid:=783306864) (hi:=783312024) (u:=5229) (v:=5160) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660436480=783317246 :=
  positive_midpoint (a:=17660313600) (b:=17660436480) (c:=17660559360) (lo:=783312024) (mid:=783317246) (hi:=783322454) (u:=5222) (v:=5208) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661173760=783348624 :=
  positive_midpoint (a:=17660559360) (b:=17661173760) (c:=17661911040) (lo:=783322454) (mid:=783348624) (hi:=783380015) (u:=26170) (v:=31391) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660761497=783331090 :=
  positive_midpoint (a:=17660559360) (b:=17660761497) (c:=17661173760) (lo:=783322454) (mid:=783331090) (hi:=783348624) (u:=8636) (v:=17534) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660636737=783325760 :=
  positive_midpoint (a:=17660559360) (b:=17660636737) (c:=17660761497) (lo:=783322454) (mid:=783325760) (hi:=783331090) (u:=3306) (v:=5330) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660574358=783323085 :=
  positive_midpoint (a:=17660559360) (b:=17660574358) (c:=17660636737) (lo:=783322454) (mid:=783323085) (hi:=783325760) (u:=631) (v:=2675) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660682240=783327683 :=
  positive_midpoint (a:=17660636737) (b:=17660682240) (c:=17660761497) (lo:=783325760) (mid:=783327683) (hi:=783331090) (u:=1923) (v:=3407) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660928000=783338182 :=
  positive_midpoint (a:=17660761497) (b:=17660928000) (c:=17661173760) (lo:=783331090) (mid:=783338182) (hi:=783348624) (u:=7092) (v:=10442) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17660805120=783332934 :=
  positive_midpoint (a:=17660761497) (b:=17660805120) (c:=17660928000) (lo:=783331090) (mid:=783332934) (hi:=783338182) (u:=1844) (v:=5248) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661050880=783343410 :=
  positive_midpoint (a:=17660928000) (b:=17661050880) (c:=17661173760) (lo:=783338182) (mid:=783343410) (hi:=783348624) (u:=5228) (v:=5214) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661542400=783364278 :=
  positive_midpoint (a:=17661173760) (b:=17661542400) (c:=17661911040) (lo:=783348624) (mid:=783364278) (hi:=783380015) (u:=15654) (v:=15737) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661296640=783353777 :=
  positive_midpoint (a:=17661173760) (b:=17661296640) (c:=17661542400) (lo:=783348624) (mid:=783353777) (hi:=783364278) (u:=5153) (v:=10501) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661198172=783349658 :=
  positive_midpoint (a:=17661173760) (b:=17661198172) (c:=17661296640) (lo:=783348624) (mid:=783349658) (hi:=783353777) (u:=1034) (v:=4119) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661419520=783358981 :=
  positive_midpoint (a:=17661296640) (b:=17661419520) (c:=17661542400) (lo:=783353777) (mid:=783358981) (hi:=783364278) (u:=5204) (v:=5297) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661665280=783369558 :=
  positive_midpoint (a:=17661542400) (b:=17661665280) (c:=17661911040) (lo:=783364278) (mid:=783369558) (hi:=783380015) (u:=5280) (v:=10457) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661572481=783365565 :=
  positive_midpoint (a:=17661542400) (b:=17661572481) (c:=17661665280) (lo:=783364278) (mid:=783365565) (hi:=783369558) (u:=1287) (v:=3993) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17661788160=783374802 :=
  positive_midpoint (a:=17661665280) (b:=17661788160) (c:=17661911040) (lo:=783369558) (mid:=783374802) (hi:=783380015) (u:=5244) (v:=5213) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank566393FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17655585432:ℕ).primeCounting=783111729 := c130 h0 h1
theorem rank566387FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17655772466:ℕ).primeCounting=783119641 := c133 h0 h1
theorem rank566347FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17657019459:ℕ).primeCounting=783172575 := c144 h0 h1
theorem rank566323FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17657767740:ℕ).primeCounting=783204185 := c151 h0 h1
theorem rank566311FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17658141904:ℕ).primeCounting=783219983 := c155 h0 h1
theorem rank566273FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17659326861:ℕ).primeCounting=783270279 := c165 h0 h1
theorem rank566233FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17660574357:ℕ).primeCounting=783323085 := c177 h0 h1
theorem rank566231FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17660636736:ℕ).primeCounting=783325760 := c178 h0 h1
theorem rank566227FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17660761496:ℕ).primeCounting=783331090 := c180 h0 h1
theorem rank566213FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17661198171:ℕ).primeCounting=783349658 := c185 h0 h1
theorem rank566201FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17661572480:ℕ).primeCounting=783365565 := c189 h0 h1
end ConfirmedCensus17643724800To18147041280
