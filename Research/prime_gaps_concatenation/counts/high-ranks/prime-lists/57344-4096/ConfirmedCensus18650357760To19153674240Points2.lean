module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c160 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665963520=825881836 :=
  positive_midpoint (a:=18662891520) (b:=18665963520) (c:=18669035520) (lo:=825752220) (mid:=825881836) (hi:=826011787) (u:=129616) (v:=129951) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664488960=825819679 :=
  positive_midpoint (a:=18662891520) (b:=18664488960) (c:=18665963520) (lo:=825752220) (mid:=825819679) (hi:=825881836) (u:=67459) (v:=62157) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663751680=825788489 :=
  positive_midpoint (a:=18662891520) (b:=18663751680) (c:=18664488960) (lo:=825752220) (mid:=825788489) (hi:=825819679) (u:=36269) (v:=31190) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663297320=825769349 :=
  positive_midpoint (a:=18662891520) (b:=18663297320) (c:=18663751680) (lo:=825752220) (mid:=825769349) (hi:=825788489) (u:=17129) (v:=19140) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663137280=825762556 :=
  positive_midpoint (a:=18662891520) (b:=18663137280) (c:=18663297320) (lo:=825752220) (mid:=825762556) (hi:=825769349) (u:=10336) (v:=6793) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663014400=825757430 :=
  positive_midpoint (a:=18662891520) (b:=18663014400) (c:=18663137280) (lo:=825752220) (mid:=825757430) (hi:=825762556) (u:=5210) (v:=5126) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663260160=825767778 :=
  positive_midpoint (a:=18663137280) (b:=18663260160) (c:=18663297320) (lo:=825762556) (mid:=825767778) (hi:=825769349) (u:=5222) (v:=1571) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663505920=825778064 :=
  positive_midpoint (a:=18663297320) (b:=18663505920) (c:=18663751680) (lo:=825769349) (mid:=825778064) (hi:=825788489) (u:=8715) (v:=10425) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663383040=825772932 :=
  positive_midpoint (a:=18663297320) (b:=18663383040) (c:=18663505920) (lo:=825769349) (mid:=825772932) (hi:=825778064) (u:=3583) (v:=5132) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663628800=825783272 :=
  positive_midpoint (a:=18663505920) (b:=18663628800) (c:=18663751680) (lo:=825778064) (mid:=825783272) (hi:=825788489) (u:=5208) (v:=5217) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664120320=825804021 :=
  positive_midpoint (a:=18663751680) (b:=18664120320) (c:=18664488960) (lo:=825788489) (mid:=825804021) (hi:=825819679) (u:=15532) (v:=15658) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663924315=825795747 :=
  positive_midpoint (a:=18663751680) (b:=18663924315) (c:=18664120320) (lo:=825788489) (mid:=825795747) (hi:=825804021) (u:=7258) (v:=8274) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663874560=825793683 :=
  positive_midpoint (a:=18663751680) (b:=18663874560) (c:=18663924315) (lo:=825788489) (mid:=825793683) (hi:=825795747) (u:=5194) (v:=2064) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18663997440=825798851 :=
  positive_midpoint (a:=18663924315) (b:=18663997440) (c:=18664120320) (lo:=825795747) (mid:=825798851) (hi:=825804021) (u:=3104) (v:=5170) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664272663=825810534 :=
  positive_midpoint (a:=18664120320) (b:=18664272663) (c:=18664488960) (lo:=825804021) (mid:=825810534) (hi:=825819679) (u:=6513) (v:=9145) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664243200=825809262 :=
  positive_midpoint (a:=18664120320) (b:=18664243200) (c:=18664272663) (lo:=825804021) (mid:=825809262) (hi:=825810534) (u:=5241) (v:=1272) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664366080=825814507 :=
  positive_midpoint (a:=18664272663) (b:=18664366080) (c:=18664488960) (lo:=825810534) (mid:=825814507) (hi:=825819679) (u:=3973) (v:=5172) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665226240=825850912 :=
  positive_midpoint (a:=18664488960) (b:=18665226240) (c:=18665963520) (lo:=825819679) (mid:=825850912) (hi:=825881836) (u:=31233) (v:=30924) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664857600=825835305 :=
  positive_midpoint (a:=18664488960) (b:=18664857600) (c:=18665226240) (lo:=825819679) (mid:=825835305) (hi:=825850912) (u:=15626) (v:=15607) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664690699=825828290 :=
  positive_midpoint (a:=18664488960) (b:=18664690699) (c:=18664857600) (lo:=825819679) (mid:=825828290) (hi:=825835305) (u:=8611) (v:=7015) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664611840=825824883 :=
  positive_midpoint (a:=18664488960) (b:=18664611840) (c:=18664690699) (lo:=825819679) (mid:=825824883) (hi:=825828290) (u:=5204) (v:=3407) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664734720=825830115 :=
  positive_midpoint (a:=18664690699) (b:=18664734720) (c:=18664857600) (lo:=825828290) (mid:=825830115) (hi:=825835305) (u:=1825) (v:=5190) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665103360=825845759 :=
  positive_midpoint (a:=18664857600) (b:=18665103360) (c:=18665226240) (lo:=825835305) (mid:=825845759) (hi:=825850912) (u:=10454) (v:=5153) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18664980480=825840591 :=
  positive_midpoint (a:=18664857600) (b:=18664980480) (c:=18665103360) (lo:=825835305) (mid:=825840591) (hi:=825845759) (u:=5286) (v:=5168) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665178430=825848883 :=
  positive_midpoint (a:=18665103360) (b:=18665178430) (c:=18665226240) (lo:=825845759) (mid:=825848883) (hi:=825850912) (u:=3124) (v:=2029) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665594880=825866435 :=
  positive_midpoint (a:=18665226240) (b:=18665594880) (c:=18665963520) (lo:=825850912) (mid:=825866435) (hi:=825881836) (u:=15523) (v:=15401) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665387466=825857655 :=
  positive_midpoint (a:=18665226240) (b:=18665387466) (c:=18665594880) (lo:=825850912) (mid:=825857655) (hi:=825866435) (u:=6743) (v:=8780) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665349120=825856065 :=
  positive_midpoint (a:=18665226240) (b:=18665349120) (c:=18665387466) (lo:=825850912) (mid:=825856065) (hi:=825857655) (u:=5153) (v:=1590) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665472000=825861282 :=
  positive_midpoint (a:=18665387466) (b:=18665472000) (c:=18665594880) (lo:=825857655) (mid:=825861282) (hi:=825866435) (u:=3627) (v:=5153) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665735869=825872336 :=
  positive_midpoint (a:=18665594880) (b:=18665735869) (c:=18665963520) (lo:=825866435) (mid:=825872336) (hi:=825881836) (u:=5901) (v:=9500) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665717760=825871560 :=
  positive_midpoint (a:=18665594880) (b:=18665717760) (c:=18665735869) (lo:=825866435) (mid:=825871560) (hi:=825872336) (u:=5125) (v:=776) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18665840640=825876698 :=
  positive_midpoint (a:=18665735869) (b:=18665840640) (c:=18665963520) (lo:=825872336) (mid:=825876698) (hi:=825881836) (u:=4362) (v:=5138) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667560960=825949484 :=
  positive_midpoint (a:=18665963520) (b:=18667560960) (c:=18669035520) (lo:=825881836) (mid:=825949484) (hi:=826011787) (u:=67648) (v:=62303) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666823680=825918304 :=
  positive_midpoint (a:=18665963520) (b:=18666823680) (c:=18667560960) (lo:=825881836) (mid:=825918304) (hi:=825949484) (u:=36468) (v:=31180) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666332160=825897523 :=
  positive_midpoint (a:=18665963520) (b:=18666332160) (c:=18666823680) (lo:=825881836) (mid:=825897523) (hi:=825918304) (u:=15687) (v:=20781) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666209280=825892346 :=
  positive_midpoint (a:=18665963520) (b:=18666209280) (c:=18666332160) (lo:=825881836) (mid:=825892346) (hi:=825897523) (u:=10510) (v:=5177) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666086400=825887090 :=
  positive_midpoint (a:=18665963520) (b:=18666086400) (c:=18666209280) (lo:=825881836) (mid:=825887090) (hi:=825892346) (u:=5254) (v:=5256) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666223655=825892945 :=
  positive_midpoint (a:=18666209280) (b:=18666223655) (c:=18666332160) (lo:=825892346) (mid:=825892945) (hi:=825897523) (u:=599) (v:=4578) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666577920=825907826 :=
  positive_midpoint (a:=18666332160) (b:=18666577920) (c:=18666823680) (lo:=825897523) (mid:=825907826) (hi:=825918304) (u:=10303) (v:=10478) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666455040=825902701 :=
  positive_midpoint (a:=18666332160) (b:=18666455040) (c:=18666577920) (lo:=825897523) (mid:=825902701) (hi:=825907826) (u:=5178) (v:=5125) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666700800=825913130 :=
  positive_midpoint (a:=18666577920) (b:=18666700800) (c:=18666823680) (lo:=825907826) (mid:=825913130) (hi:=825918304) (u:=5304) (v:=5174) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667192320=825933846 :=
  positive_midpoint (a:=18666823680) (b:=18667192320) (c:=18667560960) (lo:=825918304) (mid:=825933846) (hi:=825949484) (u:=15542) (v:=15638) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666946560=825923551 :=
  positive_midpoint (a:=18666823680) (b:=18666946560) (c:=18667192320) (lo:=825918304) (mid:=825923551) (hi:=825933846) (u:=5247) (v:=10295) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18666850847=825919461 :=
  positive_midpoint (a:=18666823680) (b:=18666850847) (c:=18666946560) (lo:=825918304) (mid:=825919461) (hi:=825923551) (u:=1157) (v:=4090) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667069440=825928694 :=
  positive_midpoint (a:=18666946560) (b:=18667069440) (c:=18667192320) (lo:=825923551) (mid:=825928694) (hi:=825933846) (u:=5143) (v:=5152) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667315200=825939075 :=
  positive_midpoint (a:=18667192320) (b:=18667315200) (c:=18667560960) (lo:=825933846) (mid:=825939075) (hi:=825949484) (u:=5229) (v:=10409) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667268998=825937119 :=
  positive_midpoint (a:=18667192320) (b:=18667268998) (c:=18667315200) (lo:=825933846) (mid:=825937119) (hi:=825939075) (u:=3273) (v:=1956) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667438080=825944263 :=
  positive_midpoint (a:=18667315200) (b:=18667438080) (c:=18667560960) (lo:=825939075) (mid:=825944263) (hi:=825949484) (u:=5188) (v:=5221) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668244756=825978432 :=
  positive_midpoint (a:=18667560960) (b:=18668244756) (c:=18669035520) (lo:=825949484) (mid:=825978432) (hi:=826011787) (u:=28948) (v:=33355) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667929600=825965167 :=
  positive_midpoint (a:=18667560960) (b:=18667929600) (c:=18668244756) (lo:=825949484) (mid:=825965167) (hi:=825978432) (u:=15683) (v:=13265) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667806720=825959943 :=
  positive_midpoint (a:=18667560960) (b:=18667806720) (c:=18667929600) (lo:=825949484) (mid:=825959943) (hi:=825965167) (u:=10459) (v:=5224) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667683840=825954761 :=
  positive_midpoint (a:=18667560960) (b:=18667683840) (c:=18667806720) (lo:=825949484) (mid:=825954761) (hi:=825959943) (u:=5277) (v:=5182) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18667896259=825963733 :=
  positive_midpoint (a:=18667806720) (b:=18667896259) (c:=18667929600) (lo:=825959943) (mid:=825963733) (hi:=825965167) (u:=3790) (v:=1434) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668105356=825972561 :=
  positive_midpoint (a:=18667929600) (b:=18668105356) (c:=18668244756) (lo:=825965167) (mid:=825972561) (hi:=825978432) (u:=7394) (v:=5871) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668052480=825970270 :=
  positive_midpoint (a:=18667929600) (b:=18668052480) (c:=18668105356) (lo:=825965167) (mid:=825970270) (hi:=825972561) (u:=5103) (v:=2291) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668175360=825975498 :=
  positive_midpoint (a:=18668105356) (b:=18668175360) (c:=18668244756) (lo:=825972561) (mid:=825975498) (hi:=825978432) (u:=2937) (v:=2934) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668544000=825990957 :=
  positive_midpoint (a:=18668244756) (b:=18668544000) (c:=18669035520) (lo:=825978432) (mid:=825990957) (hi:=826011787) (u:=12525) (v:=20830) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668421120=825985780 :=
  positive_midpoint (a:=18668244756) (b:=18668421120) (c:=18668544000) (lo:=825978432) (mid:=825985780) (hi:=825990957) (u:=7348) (v:=5177) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668298240=825980637 :=
  positive_midpoint (a:=18668244756) (b:=18668298240) (c:=18668421120) (lo:=825978432) (mid:=825980637) (hi:=825985780) (u:=2205) (v:=5143) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668453860=825987138 :=
  positive_midpoint (a:=18668421120) (b:=18668453860) (c:=18668544000) (lo:=825985780) (mid:=825987138) (hi:=825990957) (u:=1358) (v:=3819) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668789760=826001333 :=
  positive_midpoint (a:=18668544000) (b:=18668789760) (c:=18669035520) (lo:=825990957) (mid:=826001333) (hi:=826011787) (u:=10376) (v:=10454) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668666880=825996084 :=
  positive_midpoint (a:=18668544000) (b:=18668666880) (c:=18668789760) (lo:=825990957) (mid:=825996084) (hi:=826001333) (u:=5127) (v:=5249) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18668912640=826006576 :=
  positive_midpoint (a:=18668789760) (b:=18668912640) (c:=18669035520) (lo:=826001333) (mid:=826006576) (hi:=826011787) (u:=5243) (v:=5211) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank535811FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18663297319:ℕ).primeCounting=825769349 := c132 h0 h1
theorem rank535793FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18663924314:ℕ).primeCounting=825795747 := c138 h0 h1
theorem rank535783FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18664272662:ℕ).primeCounting=825810534 := c142 h0 h1
theorem rank535771FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18664690698:ℕ).primeCounting=825828290 := c146 h0 h1
theorem rank535757FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18665178429:ℕ).primeCounting=825848883 := c151 h0 h1
theorem rank535751FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18665387465:ℕ).primeCounting=825857655 := c154 h0 h1
theorem rank535741FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18665735868:ℕ).primeCounting=825872336 := c158 h0 h1
theorem rank535727FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18666223654:ℕ).primeCounting=825892945 := c163 h0 h1
theorem rank535709FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18666850846:ℕ).primeCounting=825919461 := c169 h0 h1
theorem rank535697FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18667268997:ℕ).primeCounting=825937119 := c173 h0 h1
theorem rank535679FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18667896258:ℕ).primeCounting=825963733 := c179 h0 h1
theorem rank535673FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18668105355:ℕ).primeCounting=825972561 := c182 h0 h1
theorem rank535669FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18668244755:ℕ).primeCounting=825978432 := c184 h0 h1
theorem rank535663FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18668453859:ℕ).primeCounting=825987138 := c187 h0 h1
end ConfirmedCensus18650357760To19153674240
