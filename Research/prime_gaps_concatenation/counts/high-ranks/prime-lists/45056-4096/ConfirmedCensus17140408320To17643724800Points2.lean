module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c160 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155153920=761890173 :=
  positive_midpoint (a:=17152276193) (b:=17155153920) (c:=17158279986) (lo:=761767587) (mid:=761890173) (hi:=762022408) (u:=122586) (v:=132235) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153679360=761827361 :=
  positive_midpoint (a:=17152276193) (b:=17153679360) (c:=17155153920) (lo:=761767587) (mid:=761827361) (hi:=761890173) (u:=59774) (v:=62812) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153064960=761801212 :=
  positive_midpoint (a:=17152276193) (b:=17153064960) (c:=17153679360) (lo:=761767587) (mid:=761801212) (hi:=761827361) (u:=33625) (v:=26149) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152573440=761780224 :=
  positive_midpoint (a:=17152276193) (b:=17152573440) (c:=17153064960) (lo:=761767587) (mid:=761780224) (hi:=761801212) (u:=12637) (v:=20988) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152450560=761774991 :=
  positive_midpoint (a:=17152276193) (b:=17152450560) (c:=17152573440) (lo:=761767587) (mid:=761774991) (hi:=761780224) (u:=7404) (v:=5233) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152327680=761769730 :=
  positive_midpoint (a:=17152276193) (b:=17152327680) (c:=17152450560) (lo:=761767587) (mid:=761769730) (hi:=761774991) (u:=2143) (v:=5261) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152452715=761775079 :=
  positive_midpoint (a:=17152450560) (b:=17152452715) (c:=17152573440) (lo:=761774991) (mid:=761775079) (hi:=761780224) (u:=88) (v:=5145) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152819200=761790608 :=
  positive_midpoint (a:=17152573440) (b:=17152819200) (c:=17153064960) (lo:=761780224) (mid:=761790608) (hi:=761801212) (u:=10384) (v:=10604) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152696320=761785391 :=
  positive_midpoint (a:=17152573440) (b:=17152696320) (c:=17152819200) (lo:=761780224) (mid:=761785391) (hi:=761790608) (u:=5167) (v:=5217) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17152942080=761795868 :=
  positive_midpoint (a:=17152819200) (b:=17152942080) (c:=17153064960) (lo:=761790608) (mid:=761795868) (hi:=761801212) (u:=5260) (v:=5344) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153433600=761816850 :=
  positive_midpoint (a:=17153064960) (b:=17153433600) (c:=17153679360) (lo:=761801212) (mid:=761816850) (hi:=761827361) (u:=15638) (v:=10511) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153187840=761806413 :=
  positive_midpoint (a:=17153064960) (b:=17153187840) (c:=17153433600) (lo:=761801212) (mid:=761806413) (hi:=761816850) (u:=5201) (v:=10437) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153158840=761805183 :=
  positive_midpoint (a:=17153064960) (b:=17153158840) (c:=17153187840) (lo:=761801212) (mid:=761805183) (hi:=761806413) (u:=3971) (v:=1230) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153310720=761811624 :=
  positive_midpoint (a:=17153187840) (b:=17153310720) (c:=17153433600) (lo:=761806413) (mid:=761811624) (hi:=761816850) (u:=5211) (v:=5226) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153511925=761820199 :=
  positive_midpoint (a:=17153433600) (b:=17153511925) (c:=17153679360) (lo:=761816850) (mid:=761820199) (hi:=761827361) (u:=3349) (v:=7162) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153453076=761817666 :=
  positive_midpoint (a:=17153433600) (b:=17153453076) (c:=17153511925) (lo:=761816850) (mid:=761817666) (hi:=761820199) (u:=816) (v:=2533) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153556480=761822119 :=
  positive_midpoint (a:=17153511925) (b:=17153556480) (c:=17153679360) (lo:=761820199) (mid:=761822119) (hi:=761827361) (u:=1920) (v:=5242) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154416640=761858852 :=
  positive_midpoint (a:=17153679360) (b:=17154416640) (c:=17155153920) (lo:=761827361) (mid:=761858852) (hi:=761890173) (u:=31491) (v:=31321) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154048000=761843167 :=
  positive_midpoint (a:=17153679360) (b:=17154048000) (c:=17154416640) (lo:=761827361) (mid:=761843167) (hi:=761858852) (u:=15806) (v:=15685) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153806173=761832694 :=
  positive_midpoint (a:=17153679360) (b:=17153806173) (c:=17154048000) (lo:=761827361) (mid:=761832694) (hi:=761843167) (u:=5333) (v:=10473) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153802240=761832521 :=
  positive_midpoint (a:=17153679360) (b:=17153802240) (c:=17153806173) (lo:=761827361) (mid:=761832521) (hi:=761832694) (u:=5160) (v:=173) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17153925120=761837951 :=
  positive_midpoint (a:=17153806173) (b:=17153925120) (c:=17154048000) (lo:=761832694) (mid:=761837951) (hi:=761843167) (u:=5257) (v:=5216) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154170880=761848423 :=
  positive_midpoint (a:=17154048000) (b:=17154170880) (c:=17154416640) (lo:=761843167) (mid:=761848423) (hi:=761858852) (u:=5256) (v:=10429) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154159284=761847923 :=
  positive_midpoint (a:=17154048000) (b:=17154159284) (c:=17154170880) (lo:=761843167) (mid:=761847923) (hi:=761848423) (u:=4756) (v:=500) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154293760=761853639 :=
  positive_midpoint (a:=17154170880) (b:=17154293760) (c:=17154416640) (lo:=761848423) (mid:=761853639) (hi:=761858852) (u:=5216) (v:=5213) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154688977=761870388 :=
  positive_midpoint (a:=17154416640) (b:=17154688977) (c:=17155153920) (lo:=761858852) (mid:=761870388) (hi:=761890173) (u:=11536) (v:=19785) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154539520=761864065 :=
  positive_midpoint (a:=17154416640) (b:=17154539520) (c:=17154688977) (lo:=761858852) (mid:=761864065) (hi:=761870388) (u:=5213) (v:=6323) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154512409=761862914 :=
  positive_midpoint (a:=17154416640) (b:=17154512409) (c:=17154539520) (lo:=761858852) (mid:=761862914) (hi:=761864065) (u:=4062) (v:=1151) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154662400=761869299 :=
  positive_midpoint (a:=17154539520) (b:=17154662400) (c:=17154688977) (lo:=761864065) (mid:=761869299) (hi:=761870388) (u:=5234) (v:=1089) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154908160=761879691 :=
  positive_midpoint (a:=17154688977) (b:=17154908160) (c:=17155153920) (lo:=761870388) (mid:=761879691) (hi:=761890173) (u:=9303) (v:=10482) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17154785280=761874480 :=
  positive_midpoint (a:=17154688977) (b:=17154785280) (c:=17154908160) (lo:=761870388) (mid:=761874480) (hi:=761879691) (u:=4092) (v:=5211) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155031040=761884982 :=
  positive_midpoint (a:=17154908160) (b:=17155031040) (c:=17155153920) (lo:=761879691) (mid:=761884982) (hi:=761890173) (u:=5291) (v:=5191) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156808079=761960257 :=
  positive_midpoint (a:=17155153920) (b:=17156808079) (c:=17158279986) (lo:=761890173) (mid:=761960257) (hi:=762022408) (u:=70084) (v:=62151) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155983922=761925391 :=
  positive_midpoint (a:=17155153920) (b:=17155983922) (c:=17156808079) (lo:=761890173) (mid:=761925391) (hi:=761960257) (u:=35218) (v:=34866) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155630736=761910258 :=
  positive_midpoint (a:=17155153920) (b:=17155630736) (c:=17155983922) (lo:=761890173) (mid:=761910258) (hi:=761925391) (u:=20085) (v:=15133) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155399680=761900657 :=
  positive_midpoint (a:=17155153920) (b:=17155399680) (c:=17155630736) (lo:=761890173) (mid:=761900657) (hi:=761910258) (u:=10484) (v:=9601) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155276800=761895414 :=
  positive_midpoint (a:=17155153920) (b:=17155276800) (c:=17155399680) (lo:=761890173) (mid:=761895414) (hi:=761900657) (u:=5241) (v:=5243) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155522560=761905789 :=
  positive_midpoint (a:=17155399680) (b:=17155522560) (c:=17155630736) (lo:=761900657) (mid:=761905789) (hi:=761910258) (u:=5132) (v:=4469) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155768320=761916181 :=
  positive_midpoint (a:=17155630736) (b:=17155768320) (c:=17155983922) (lo:=761910258) (mid:=761916181) (hi:=761925391) (u:=5923) (v:=9210) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155645440=761910908 :=
  positive_midpoint (a:=17155630736) (b:=17155645440) (c:=17155768320) (lo:=761910258) (mid:=761910908) (hi:=761916181) (u:=650) (v:=5273) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17155891200=761921391 :=
  positive_midpoint (a:=17155768320) (b:=17155891200) (c:=17155983922) (lo:=761916181) (mid:=761921391) (hi:=761925391) (u:=5210) (v:=4000) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156382720=761942365 :=
  positive_midpoint (a:=17155983922) (b:=17156382720) (c:=17156808079) (lo:=761925391) (mid:=761942365) (hi:=761960257) (u:=16974) (v:=17892) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156136960=761931903 :=
  positive_midpoint (a:=17155983922) (b:=17156136960) (c:=17156382720) (lo:=761925391) (mid:=761931903) (hi:=761942365) (u:=6512) (v:=10462) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156014080=761926661 :=
  positive_midpoint (a:=17155983922) (b:=17156014080) (c:=17156136960) (lo:=761925391) (mid:=761926661) (hi:=761931903) (u:=1270) (v:=5242) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156259840=761937052 :=
  positive_midpoint (a:=17156136960) (b:=17156259840) (c:=17156382720) (lo:=761931903) (mid:=761937052) (hi:=761942365) (u:=5149) (v:=5313) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156628480=761952733 :=
  positive_midpoint (a:=17156382720) (b:=17156628480) (c:=17156808079) (lo:=761942365) (mid:=761952733) (hi:=761960257) (u:=10368) (v:=7524) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156505600=761947520 :=
  positive_midpoint (a:=17156382720) (b:=17156505600) (c:=17156628480) (lo:=761942365) (mid:=761947520) (hi:=761952733) (u:=5155) (v:=5213) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156751360=761957879 :=
  positive_midpoint (a:=17156628480) (b:=17156751360) (c:=17156808079) (lo:=761952733) (mid:=761957879) (hi:=761960257) (u:=5146) (v:=2378) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157488640=761989097 :=
  positive_midpoint (a:=17156808079) (b:=17157488640) (c:=17158279986) (lo:=761960257) (mid:=761989097) (hi:=762022408) (u:=28840) (v:=33311) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157043567=761970259 :=
  positive_midpoint (a:=17156808079) (b:=17157043567) (c:=17157488640) (lo:=761960257) (mid:=761970259) (hi:=761989097) (u:=10002) (v:=18838) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156984695=761967802 :=
  positive_midpoint (a:=17156808079) (b:=17156984695) (c:=17157043567) (lo:=761960257) (mid:=761967802) (hi:=761970259) (u:=7545) (v:=2457) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156874240=761963047 :=
  positive_midpoint (a:=17156808079) (b:=17156874240) (c:=17156984695) (lo:=761960257) (mid:=761963047) (hi:=761967802) (u:=2790) (v:=4755) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17156997120=761968327 :=
  positive_midpoint (a:=17156984695) (b:=17156997120) (c:=17157043567) (lo:=761967802) (mid:=761968327) (hi:=761970259) (u:=525) (v:=1932) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157242880=761978749 :=
  positive_midpoint (a:=17157043567) (b:=17157242880) (c:=17157488640) (lo:=761970259) (mid:=761978749) (hi:=761989097) (u:=8490) (v:=10348) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157120000=761973486 :=
  positive_midpoint (a:=17157043567) (b:=17157120000) (c:=17157242880) (lo:=761970259) (mid:=761973486) (hi:=761978749) (u:=3227) (v:=5263) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157365760=761983952 :=
  positive_midpoint (a:=17157242880) (b:=17157365760) (c:=17157488640) (lo:=761978749) (mid:=761983952) (hi:=761989097) (u:=5203) (v:=5145) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157926705=762007583 :=
  positive_midpoint (a:=17157488640) (b:=17157926705) (c:=17158279986) (lo:=761989097) (mid:=762007583) (hi:=762022408) (u:=18486) (v:=14825) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157734400=761999433 :=
  positive_midpoint (a:=17157488640) (b:=17157734400) (c:=17157926705) (lo:=761989097) (mid:=761999433) (hi:=762007583) (u:=10336) (v:=8150) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157611520=761994279 :=
  positive_midpoint (a:=17157488640) (b:=17157611520) (c:=17157734400) (lo:=761989097) (mid:=761994279) (hi:=761999433) (u:=5182) (v:=5154) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157857280=762004608 :=
  positive_midpoint (a:=17157734400) (b:=17157857280) (c:=17157926705) (lo:=761999433) (mid:=762004608) (hi:=762007583) (u:=5175) (v:=2975) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158103040=762014986 :=
  positive_midpoint (a:=17157926705) (b:=17158103040) (c:=17158279986) (lo:=762007583) (mid:=762014986) (hi:=762022408) (u:=7403) (v:=7422) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17157980160=762009822 :=
  positive_midpoint (a:=17157926705) (b:=17157980160) (c:=17158103040) (lo:=762007583) (mid:=762009822) (hi:=762014986) (u:=2239) (v:=5164) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17158225920=762020156 :=
  positive_midpoint (a:=17158103040) (b:=17158225920) (c:=17158279986) (lo:=762014986) (mid:=762020156) (hi:=762022408) (u:=5170) (v:=2252) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank583013FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17152276192:ℕ).primeCounting=761767587 := c128 h0 h1
theorem rank583007FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17152452714:ℕ).primeCounting=761775079 := c131 h0 h1
theorem rank582983FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17153158839:ℕ).primeCounting=761805183 := c137 h0 h1
theorem rank582973FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17153453075:ℕ).primeCounting=761817666 := c141 h0 h1
theorem rank582971FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17153511924:ℕ).primeCounting=761820199 := c142 h0 h1
theorem rank582961FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17153806172:ℕ).primeCounting=761832694 := c146 h0 h1
theorem rank582949FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17154159283:ℕ).primeCounting=761847923 := c149 h0 h1
theorem rank582937FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17154512408:ℕ).primeCounting=761862914 := c153 h0 h1
theorem rank582931FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17154688976:ℕ).primeCounting=761870388 := c156 h0 h1
theorem rank582899FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17155630735:ℕ).primeCounting=761910258 := c164 h0 h1
theorem rank582887FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17155983921:ℕ).primeCounting=761925391 := c168 h0 h1
theorem rank582859FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17156808078:ℕ).primeCounting=761960257 := c176 h0 h1
theorem rank582853FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17156984694:ℕ).primeCounting=761967802 := c178 h0 h1
theorem rank582851FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17157043566:ℕ).primeCounting=761970259 := c180 h0 h1
theorem rank582821FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17157926704:ℕ).primeCounting=762007583 := c188 h0 h1
end ConfirmedCensus17140408320To17643724800
