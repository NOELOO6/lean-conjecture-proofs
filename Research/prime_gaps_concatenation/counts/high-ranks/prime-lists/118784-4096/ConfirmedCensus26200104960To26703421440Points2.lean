module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c160 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217308160=1142777583 :=
  positive_midpoint (a:=26213867520) (b:=26217308160) (c:=26220625920) (lo:=1142633942) (mid:=1142777583) (hi:=1142915828) (u:=143641) (v:=138245) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215587840=1142705817 :=
  positive_midpoint (a:=26213867520) (b:=26215587840) (c:=26217308160) (lo:=1142633942) (mid:=1142705817) (hi:=1142777583) (u:=71875) (v:=71766) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214727680=1142669882 :=
  positive_midpoint (a:=26213867520) (b:=26214727680) (c:=26215587840) (lo:=1142633942) (mid:=1142669882) (hi:=1142705817) (u:=35940) (v:=35935) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214359040=1142654456 :=
  positive_midpoint (a:=26213867520) (b:=26214359040) (c:=26214727680) (lo:=1142633942) (mid:=1142654456) (hi:=1142669882) (u:=20514) (v:=15426) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214113280=1142644277 :=
  positive_midpoint (a:=26213867520) (b:=26214113280) (c:=26214359040) (lo:=1142633942) (mid:=1142644277) (hi:=1142654456) (u:=10335) (v:=10179) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26213990400=1142639075 :=
  positive_midpoint (a:=26213867520) (b:=26213990400) (c:=26214113280) (lo:=1142633942) (mid:=1142639075) (hi:=1142644277) (u:=5133) (v:=5202) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214236160=1142649368 :=
  positive_midpoint (a:=26214113280) (b:=26214236160) (c:=26214359040) (lo:=1142644277) (mid:=1142649368) (hi:=1142654456) (u:=5091) (v:=5088) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214587370=1142663983 :=
  positive_midpoint (a:=26214359040) (b:=26214587370) (c:=26214727680) (lo:=1142654456) (mid:=1142663983) (hi:=1142669882) (u:=9527) (v:=5899) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214481920=1142659533 :=
  positive_midpoint (a:=26214359040) (b:=26214481920) (c:=26214587370) (lo:=1142654456) (mid:=1142659533) (hi:=1142663983) (u:=5077) (v:=4450) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214604800=1142664703 :=
  positive_midpoint (a:=26214587370) (b:=26214604800) (c:=26214727680) (lo:=1142663983) (mid:=1142664703) (hi:=1142669882) (u:=720) (v:=5179) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215096320=1142685312 :=
  positive_midpoint (a:=26214727680) (b:=26215096320) (c:=26215587840) (lo:=1142669882) (mid:=1142685312) (hi:=1142705817) (u:=15430) (v:=20505) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214973440=1142680138 :=
  positive_midpoint (a:=26214727680) (b:=26214973440) (c:=26215096320) (lo:=1142669882) (mid:=1142680138) (hi:=1142685312) (u:=10256) (v:=5174) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214850560=1142675000 :=
  positive_midpoint (a:=26214727680) (b:=26214850560) (c:=26214973440) (lo:=1142669882) (mid:=1142675000) (hi:=1142680138) (u:=5118) (v:=5138) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26214999699=1142681244 :=
  positive_midpoint (a:=26214973440) (b:=26214999699) (c:=26215096320) (lo:=1142680138) (mid:=1142681244) (hi:=1142685312) (u:=1106) (v:=4068) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215342080=1142695543 :=
  positive_midpoint (a:=26215096320) (b:=26215342080) (c:=26215587840) (lo:=1142685312) (mid:=1142695543) (hi:=1142705817) (u:=10231) (v:=10274) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215219200=1142690425 :=
  positive_midpoint (a:=26215096320) (b:=26215219200) (c:=26215342080) (lo:=1142685312) (mid:=1142690425) (hi:=1142695543) (u:=5113) (v:=5118) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215464960=1142700672 :=
  positive_midpoint (a:=26215342080) (b:=26215464960) (c:=26215587840) (lo:=1142695543) (mid:=1142700672) (hi:=1142705817) (u:=5129) (v:=5145) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216448000=1142741730 :=
  positive_midpoint (a:=26215587840) (b:=26216448000) (c:=26217308160) (lo:=1142705817) (mid:=1142741730) (hi:=1142777583) (u:=35913) (v:=35853) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216079360=1142726371 :=
  positive_midpoint (a:=26215587840) (b:=26216079360) (c:=26216448000) (lo:=1142705817) (mid:=1142726371) (hi:=1142741730) (u:=20554) (v:=15359) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215833600=1142716090 :=
  positive_midpoint (a:=26215587840) (b:=26215833600) (c:=26216079360) (lo:=1142705817) (mid:=1142716090) (hi:=1142726371) (u:=10273) (v:=10281) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215710720=1142710985 :=
  positive_midpoint (a:=26215587840) (b:=26215710720) (c:=26215833600) (lo:=1142705817) (mid:=1142710985) (hi:=1142716090) (u:=5168) (v:=5105) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26215956480=1142721256 :=
  positive_midpoint (a:=26215833600) (b:=26215956480) (c:=26216079360) (lo:=1142716090) (mid:=1142721256) (hi:=1142726371) (u:=5166) (v:=5115) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216236765=1142732921 :=
  positive_midpoint (a:=26216079360) (b:=26216236765) (c:=26216448000) (lo:=1142726371) (mid:=1142732921) (hi:=1142741730) (u:=6550) (v:=8809) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216202240=1142731552 :=
  positive_midpoint (a:=26216079360) (b:=26216202240) (c:=26216236765) (lo:=1142726371) (mid:=1142731552) (hi:=1142732921) (u:=5181) (v:=1369) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216325120=1142736605 :=
  positive_midpoint (a:=26216236765) (b:=26216325120) (c:=26216448000) (lo:=1142732921) (mid:=1142736605) (hi:=1142741730) (u:=3684) (v:=5125) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216816640=1142757054 :=
  positive_midpoint (a:=26216448000) (b:=26216816640) (c:=26217308160) (lo:=1142741730) (mid:=1142757054) (hi:=1142777583) (u:=15324) (v:=20529) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216570880=1142746844 :=
  positive_midpoint (a:=26216448000) (b:=26216570880) (c:=26216816640) (lo:=1142741730) (mid:=1142746844) (hi:=1142757054) (u:=5114) (v:=10210) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216511684=1142744420 :=
  positive_midpoint (a:=26216448000) (b:=26216511684) (c:=26216570880) (lo:=1142741730) (mid:=1142744420) (hi:=1142746844) (u:=2690) (v:=2424) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216693760=1142751901 :=
  positive_midpoint (a:=26216570880) (b:=26216693760) (c:=26216816640) (lo:=1142746844) (mid:=1142751901) (hi:=1142757054) (u:=5057) (v:=5153) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217062400=1142767310 :=
  positive_midpoint (a:=26216816640) (b:=26217062400) (c:=26217308160) (lo:=1142757054) (mid:=1142767310) (hi:=1142777583) (u:=10256) (v:=10273) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26216939520=1142762214 :=
  positive_midpoint (a:=26216816640) (b:=26216939520) (c:=26217062400) (lo:=1142757054) (mid:=1142762214) (hi:=1142767310) (u:=5160) (v:=5096) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217185280=1142772424 :=
  positive_midpoint (a:=26217062400) (b:=26217185280) (c:=26217308160) (lo:=1142767310) (mid:=1142772424) (hi:=1142777583) (u:=5114) (v:=5159) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219028480=1142849139 :=
  positive_midpoint (a:=26217308160) (b:=26219028480) (c:=26220625920) (lo:=1142777583) (mid:=1142849139) (hi:=1142915828) (u:=71556) (v:=66689) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218168320=1142813468 :=
  positive_midpoint (a:=26217308160) (b:=26218168320) (c:=26219028480) (lo:=1142777583) (mid:=1142813468) (hi:=1142849139) (u:=35885) (v:=35671) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217799680=1142798150 :=
  positive_midpoint (a:=26217308160) (b:=26217799680) (c:=26218168320) (lo:=1142777583) (mid:=1142798150) (hi:=1142813468) (u:=20567) (v:=15318) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217553920=1142787810 :=
  positive_midpoint (a:=26217308160) (b:=26217553920) (c:=26217799680) (lo:=1142777583) (mid:=1142787810) (hi:=1142798150) (u:=10227) (v:=10340) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217431040=1142782674 :=
  positive_midpoint (a:=26217308160) (b:=26217431040) (c:=26217553920) (lo:=1142777583) (mid:=1142782674) (hi:=1142787810) (u:=5091) (v:=5136) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217676800=1142792969 :=
  positive_midpoint (a:=26217553920) (b:=26217676800) (c:=26217799680) (lo:=1142787810) (mid:=1142792969) (hi:=1142798150) (u:=5159) (v:=5181) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217922560=1142803165 :=
  positive_midpoint (a:=26217799680) (b:=26217922560) (c:=26218168320) (lo:=1142798150) (mid:=1142803165) (hi:=1142813468) (u:=5015) (v:=10303) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26217886367=1142801712 :=
  positive_midpoint (a:=26217799680) (b:=26217886367) (c:=26217922560) (lo:=1142798150) (mid:=1142801712) (hi:=1142803165) (u:=3562) (v:=1453) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218045440=1142808318 :=
  positive_midpoint (a:=26217922560) (b:=26218045440) (c:=26218168320) (lo:=1142803165) (mid:=1142808318) (hi:=1142813468) (u:=5153) (v:=5150) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218536960=1142828853 :=
  positive_midpoint (a:=26218168320) (b:=26218536960) (c:=26219028480) (lo:=1142813468) (mid:=1142828853) (hi:=1142849139) (u:=15385) (v:=20286) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218298800=1142818842 :=
  positive_midpoint (a:=26218168320) (b:=26218298800) (c:=26218536960) (lo:=1142813468) (mid:=1142818842) (hi:=1142828853) (u:=5374) (v:=10011) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218291200=1142818527 :=
  positive_midpoint (a:=26218168320) (b:=26218291200) (c:=26218298800) (lo:=1142813468) (mid:=1142818527) (hi:=1142818842) (u:=5059) (v:=315) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218414080=1142823687 :=
  positive_midpoint (a:=26218298800) (b:=26218414080) (c:=26218536960) (lo:=1142818842) (mid:=1142823687) (hi:=1142828853) (u:=4845) (v:=5166) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218782720=1142839048 :=
  positive_midpoint (a:=26218536960) (b:=26218782720) (c:=26219028480) (lo:=1142828853) (mid:=1142839048) (hi:=1142849139) (u:=10195) (v:=10091) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218659840=1142833929 :=
  positive_midpoint (a:=26218536960) (b:=26218659840) (c:=26218782720) (lo:=1142828853) (mid:=1142833929) (hi:=1142839048) (u:=5076) (v:=5119) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26218905600=1142844082 :=
  positive_midpoint (a:=26218782720) (b:=26218905600) (c:=26219028480) (lo:=1142839048) (mid:=1142844082) (hi:=1142849139) (u:=5034) (v:=5057) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219888640=1142884877 :=
  positive_midpoint (a:=26219028480) (b:=26219888640) (c:=26220625920) (lo:=1142849139) (mid:=1142884877) (hi:=1142915828) (u:=35738) (v:=30951) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219397120=1142864377 :=
  positive_midpoint (a:=26219028480) (b:=26219397120) (c:=26219888640) (lo:=1142849139) (mid:=1142864377) (hi:=1142884877) (u:=15238) (v:=20500) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219151360=1142854195 :=
  positive_midpoint (a:=26219028480) (b:=26219151360) (c:=26219397120) (lo:=1142849139) (mid:=1142854195) (hi:=1142864377) (u:=5056) (v:=10182) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219123705=1142853058 :=
  positive_midpoint (a:=26219028480) (b:=26219123705) (c:=26219151360) (lo:=1142849139) (mid:=1142853058) (hi:=1142854195) (u:=3919) (v:=1137) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219274240=1142859272 :=
  positive_midpoint (a:=26219151360) (b:=26219274240) (c:=26219397120) (lo:=1142854195) (mid:=1142859272) (hi:=1142864377) (u:=5077) (v:=5105) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219642880=1142874637 :=
  positive_midpoint (a:=26219397120) (b:=26219642880) (c:=26219888640) (lo:=1142864377) (mid:=1142874637) (hi:=1142884877) (u:=10260) (v:=10240) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219520000=1142869536 :=
  positive_midpoint (a:=26219397120) (b:=26219520000) (c:=26219642880) (lo:=1142864377) (mid:=1142869536) (hi:=1142874637) (u:=5159) (v:=5101) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219765760=1142879738 :=
  positive_midpoint (a:=26219642880) (b:=26219765760) (c:=26219888640) (lo:=1142874637) (mid:=1142879738) (hi:=1142884877) (u:=5101) (v:=5139) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220257280=1142900376 :=
  positive_midpoint (a:=26219888640) (b:=26220257280) (c:=26220625920) (lo:=1142884877) (mid:=1142900376) (hi:=1142915828) (u:=15499) (v:=15452) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220011520=1142890021 :=
  positive_midpoint (a:=26219888640) (b:=26220011520) (c:=26220257280) (lo:=1142884877) (mid:=1142890021) (hi:=1142900376) (u:=5144) (v:=10355) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26219948662=1142887353 :=
  positive_midpoint (a:=26219888640) (b:=26219948662) (c:=26220011520) (lo:=1142884877) (mid:=1142887353) (hi:=1142890021) (u:=2476) (v:=2668) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220134400=1142895213 :=
  positive_midpoint (a:=26220011520) (b:=26220134400) (c:=26220257280) (lo:=1142890021) (mid:=1142895213) (hi:=1142900376) (u:=5192) (v:=5163) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220380160=1142905554 :=
  positive_midpoint (a:=26220257280) (b:=26220380160) (c:=26220625920) (lo:=1142900376) (mid:=1142905554) (hi:=1142915828) (u:=5178) (v:=10274) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220361160=1142904782 :=
  positive_midpoint (a:=26220257280) (b:=26220361160) (c:=26220380160) (lo:=1142900376) (mid:=1142904782) (hi:=1142905554) (u:=4406) (v:=772) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26220503040=1142910695 :=
  positive_midpoint (a:=26220380160) (b:=26220503040) (c:=26220625920) (lo:=1142905554) (mid:=1142910695) (hi:=1142915828) (u:=5141) (v:=5133) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank381467FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26214587369:ℕ).primeCounting=1142663983 := c134 h0 h1
theorem rank381461FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26214999698:ℕ).primeCounting=1142681244 := c139 h0 h1
theorem rank381443FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26216236764:ℕ).primeCounting=1142732921 := c150 h0 h1
theorem rank381439FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26216511683:ℕ).primeCounting=1142744420 := c153 h0 h1
theorem rank381419FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26217886366:ℕ).primeCounting=1142801712 := c165 h0 h1
theorem rank381413FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26218298799:ℕ).primeCounting=1142818842 := c170 h0 h1
theorem rank381401FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26219123704:ℕ).primeCounting=1142853058 := c177 h0 h1
theorem rank381389FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26219948661:ℕ).primeCounting=1142887353 := c185 h0 h1
theorem rank381383FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26220361159:ℕ).primeCounting=1142904782 := c189 h0 h1
end ConfirmedCensus26200104960To26703421440
