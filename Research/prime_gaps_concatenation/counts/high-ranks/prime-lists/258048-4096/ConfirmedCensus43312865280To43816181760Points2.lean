module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Boundaries
import ConfirmedCensus43312865280To43816181760Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem c160 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331498967=1848194737 :=
  positive_midpoint (a:=43327610880) (b:=43331498967) (c:=43334878945) (lo:=1848036177) (mid:=1848194737) (hi:=1848332922) (u:=158560) (v:=138185) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329576960=1848116208 :=
  positive_midpoint (a:=43327610880) (b:=43329576960) (c:=43331498967) (lo:=1848036177) (mid:=1848116208) (hi:=1848194737) (u:=80031) (v:=78529) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328593920=1848076184 :=
  positive_midpoint (a:=43327610880) (b:=43328593920) (c:=43329576960) (lo:=1848036177) (mid:=1848076184) (hi:=1848116208) (u:=40007) (v:=40024) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328102400=1848056154 :=
  positive_midpoint (a:=43327610880) (b:=43328102400) (c:=43328593920) (lo:=1848036177) (mid:=1848056154) (hi:=1848076184) (u:=19977) (v:=20030) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327856640=1848046133 :=
  positive_midpoint (a:=43327610880) (b:=43327856640) (c:=43328102400) (lo:=1848036177) (mid:=1848046133) (hi:=1848056154) (u:=9956) (v:=10021) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327733760=1848041209 :=
  positive_midpoint (a:=43327610880) (b:=43327733760) (c:=43327856640) (lo:=1848036177) (mid:=1848041209) (hi:=1848046133) (u:=5032) (v:=4924) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43327979520=1848051105 :=
  positive_midpoint (a:=43327856640) (b:=43327979520) (c:=43328102400) (lo:=1848046133) (mid:=1848051105) (hi:=1848056154) (u:=4972) (v:=5049) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328348160=1848066191 :=
  positive_midpoint (a:=43328102400) (b:=43328348160) (c:=43328593920) (lo:=1848056154) (mid:=1848066191) (hi:=1848076184) (u:=10037) (v:=9993) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328225280=1848061171 :=
  positive_midpoint (a:=43328102400) (b:=43328225280) (c:=43328348160) (lo:=1848056154) (mid:=1848061171) (hi:=1848066191) (u:=5017) (v:=5020) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328471040=1848071168 :=
  positive_midpoint (a:=43328348160) (b:=43328471040) (c:=43328593920) (lo:=1848066191) (mid:=1848071168) (hi:=1848076184) (u:=4977) (v:=5016) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329085440=1848096135 :=
  positive_midpoint (a:=43328593920) (b:=43329085440) (c:=43329576960) (lo:=1848076184) (mid:=1848096135) (hi:=1848116208) (u:=19951) (v:=20073) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328839680=1848086189 :=
  positive_midpoint (a:=43328593920) (b:=43328839680) (c:=43329085440) (lo:=1848076184) (mid:=1848086189) (hi:=1848096135) (u:=10005) (v:=9946) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328716800=1848081090 :=
  positive_midpoint (a:=43328593920) (b:=43328716800) (c:=43328839680) (lo:=1848076184) (mid:=1848081090) (hi:=1848086189) (u:=4906) (v:=5099) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43328962560=1848091153 :=
  positive_midpoint (a:=43328839680) (b:=43328962560) (c:=43329085440) (lo:=1848086189) (mid:=1848091153) (hi:=1848096135) (u:=4964) (v:=4982) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329331200=1848106244 :=
  positive_midpoint (a:=43329085440) (b:=43329331200) (c:=43329576960) (lo:=1848096135) (mid:=1848106244) (hi:=1848116208) (u:=10109) (v:=9964) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329208320=1848101201 :=
  positive_midpoint (a:=43329085440) (b:=43329208320) (c:=43329331200) (lo:=1848096135) (mid:=1848101201) (hi:=1848106244) (u:=5066) (v:=5043) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329454080=1848111263 :=
  positive_midpoint (a:=43329331200) (b:=43329454080) (c:=43329576960) (lo:=1848106244) (mid:=1848111263) (hi:=1848116208) (u:=5019) (v:=4945) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330560000=1848156295 :=
  positive_midpoint (a:=43329576960) (b:=43330560000) (c:=43331498967) (lo:=1848116208) (mid:=1848156295) (hi:=1848194737) (u:=40087) (v:=38442) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330068480=1848136241 :=
  positive_midpoint (a:=43329576960) (b:=43330068480) (c:=43330560000) (lo:=1848116208) (mid:=1848136241) (hi:=1848156295) (u:=20033) (v:=20054) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329822720=1848126188 :=
  positive_midpoint (a:=43329576960) (b:=43329822720) (c:=43330068480) (lo:=1848116208) (mid:=1848126188) (hi:=1848136241) (u:=9980) (v:=10053) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329699840=1848121147 :=
  positive_midpoint (a:=43329576960) (b:=43329699840) (c:=43329822720) (lo:=1848116208) (mid:=1848121147) (hi:=1848126188) (u:=4939) (v:=5041) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43329945600=1848131320 :=
  positive_midpoint (a:=43329822720) (b:=43329945600) (c:=43330068480) (lo:=1848126188) (mid:=1848131320) (hi:=1848136241) (u:=5132) (v:=4921) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330314240=1848146260 :=
  positive_midpoint (a:=43330068480) (b:=43330314240) (c:=43330560000) (lo:=1848136241) (mid:=1848146260) (hi:=1848156295) (u:=10019) (v:=10035) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330191360=1848141199 :=
  positive_midpoint (a:=43330068480) (b:=43330191360) (c:=43330314240) (lo:=1848136241) (mid:=1848141199) (hi:=1848146260) (u:=4958) (v:=5061) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330437120=1848151244 :=
  positive_midpoint (a:=43330314240) (b:=43330437120) (c:=43330560000) (lo:=1848146260) (mid:=1848151244) (hi:=1848156295) (u:=4984) (v:=5051) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331051520=1848176499 :=
  positive_midpoint (a:=43330560000) (b:=43331051520) (c:=43331498967) (lo:=1848156295) (mid:=1848176499) (hi:=1848194737) (u:=20204) (v:=18238) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330805760=1848166395 :=
  positive_midpoint (a:=43330560000) (b:=43330805760) (c:=43331051520) (lo:=1848156295) (mid:=1848166395) (hi:=1848176499) (u:=10100) (v:=10104) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330682880=1848161410 :=
  positive_midpoint (a:=43330560000) (b:=43330682880) (c:=43330805760) (lo:=1848156295) (mid:=1848161410) (hi:=1848166395) (u:=5115) (v:=4985) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43330928640=1848171479 :=
  positive_midpoint (a:=43330805760) (b:=43330928640) (c:=43331051520) (lo:=1848166395) (mid:=1848171479) (hi:=1848176499) (u:=5084) (v:=5020) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331297280=1848186492 :=
  positive_midpoint (a:=43331051520) (b:=43331297280) (c:=43331498967) (lo:=1848176499) (mid:=1848186492) (hi:=1848194737) (u:=9993) (v:=8245) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331174400=1848181518 :=
  positive_midpoint (a:=43331051520) (b:=43331174400) (c:=43331297280) (lo:=1848176499) (mid:=1848181518) (hi:=1848186492) (u:=5019) (v:=4974) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331420160=1848191534 :=
  positive_midpoint (a:=43331297280) (b:=43331420160) (c:=43331498967) (lo:=1848186492) (mid:=1848191534) (hi:=1848194737) (u:=5042) (v:=3203) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333140480=1848261740 :=
  positive_midpoint (a:=43331498967) (b:=43333140480) (c:=43334878945) (lo:=1848194737) (mid:=1848261740) (hi:=1848332922) (u:=67003) (v:=71182) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332403200=1848231613 :=
  positive_midpoint (a:=43331498967) (b:=43332403200) (c:=43333140480) (lo:=1848194737) (mid:=1848231613) (hi:=1848261740) (u:=36876) (v:=30127) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331911680=1848211547 :=
  positive_midpoint (a:=43331498967) (b:=43331911680) (c:=43332403200) (lo:=1848194737) (mid:=1848211547) (hi:=1848231613) (u:=16810) (v:=20066) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331665920=1848201606 :=
  positive_midpoint (a:=43331498967) (b:=43331665920) (c:=43331911680) (lo:=1848194737) (mid:=1848201606) (hi:=1848211547) (u:=6869) (v:=9941) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331543040=1848196526 :=
  positive_midpoint (a:=43331498967) (b:=43331543040) (c:=43331665920) (lo:=1848194737) (mid:=1848196526) (hi:=1848201606) (u:=1789) (v:=5080) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43331788800=1848206550 :=
  positive_midpoint (a:=43331665920) (b:=43331788800) (c:=43331911680) (lo:=1848201606) (mid:=1848206550) (hi:=1848211547) (u:=4944) (v:=4997) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332157440=1848221523 :=
  positive_midpoint (a:=43331911680) (b:=43332157440) (c:=43332403200) (lo:=1848211547) (mid:=1848221523) (hi:=1848231613) (u:=9976) (v:=10090) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332034560=1848216494 :=
  positive_midpoint (a:=43331911680) (b:=43332034560) (c:=43332157440) (lo:=1848211547) (mid:=1848216494) (hi:=1848221523) (u:=4947) (v:=5029) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332280320=1848226597 :=
  positive_midpoint (a:=43332157440) (b:=43332280320) (c:=43332403200) (lo:=1848221523) (mid:=1848226597) (hi:=1848231613) (u:=5074) (v:=5016) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332771840=1848246705 :=
  positive_midpoint (a:=43332403200) (b:=43332771840) (c:=43333140480) (lo:=1848231613) (mid:=1848246705) (hi:=1848261740) (u:=15092) (v:=15035) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332625568=1848240680 :=
  positive_midpoint (a:=43332403200) (b:=43332625568) (c:=43332771840) (lo:=1848231613) (mid:=1848240680) (hi:=1848246705) (u:=9067) (v:=6025) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332526080=1848236564 :=
  positive_midpoint (a:=43332403200) (b:=43332526080) (c:=43332625568) (lo:=1848231613) (mid:=1848236564) (hi:=1848240680) (u:=4951) (v:=4116) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332648960=1848241653 :=
  positive_midpoint (a:=43332625568) (b:=43332648960) (c:=43332771840) (lo:=1848240680) (mid:=1848241653) (hi:=1848246705) (u:=973) (v:=5052) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333001114=1848256040 :=
  positive_midpoint (a:=43332771840) (b:=43333001114) (c:=43333140480) (lo:=1848246705) (mid:=1848256040) (hi:=1848261740) (u:=9335) (v:=5700) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43332894720=1848251660 :=
  positive_midpoint (a:=43332771840) (b:=43332894720) (c:=43333001114) (lo:=1848246705) (mid:=1848251660) (hi:=1848256040) (u:=4955) (v:=4380) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333017600=1848256707 :=
  positive_midpoint (a:=43333001114) (b:=43333017600) (c:=43333140480) (lo:=1848256040) (mid:=1848256707) (hi:=1848261740) (u:=667) (v:=5033) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334000640=1848296939 :=
  positive_midpoint (a:=43333140480) (b:=43334000640) (c:=43334878945) (lo:=1848261740) (mid:=1848296939) (hi:=1848332922) (u:=35199) (v:=35983) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333632000=1848281820 :=
  positive_midpoint (a:=43333140480) (b:=43333632000) (c:=43334000640) (lo:=1848261740) (mid:=1848281820) (hi:=1848296939) (u:=20080) (v:=15119) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333386240=1848271806 :=
  positive_midpoint (a:=43333140480) (b:=43333386240) (c:=43333632000) (lo:=1848261740) (mid:=1848271806) (hi:=1848281820) (u:=10066) (v:=10014) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333263360=1848266835 :=
  positive_midpoint (a:=43333140480) (b:=43333263360) (c:=43333386240) (lo:=1848261740) (mid:=1848266835) (hi:=1848271806) (u:=5095) (v:=4971) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333509120=1848276883 :=
  positive_midpoint (a:=43333386240) (b:=43333509120) (c:=43333632000) (lo:=1848271806) (mid:=1848276883) (hi:=1848281820) (u:=5077) (v:=4937) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333754880=1848286860 :=
  positive_midpoint (a:=43333632000) (b:=43333754880) (c:=43334000640) (lo:=1848281820) (mid:=1848286860) (hi:=1848296939) (u:=5040) (v:=10079) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333752227=1848286745 :=
  positive_midpoint (a:=43333632000) (b:=43333752227) (c:=43333754880) (lo:=1848281820) (mid:=1848286745) (hi:=1848286860) (u:=4925) (v:=115) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43333877760=1848291895 :=
  positive_midpoint (a:=43333754880) (b:=43333877760) (c:=43334000640) (lo:=1848286860) (mid:=1848291895) (hi:=1848296939) (u:=5035) (v:=5044) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334492160=1848317034 :=
  positive_midpoint (a:=43334000640) (b:=43334492160) (c:=43334878945) (lo:=1848296939) (mid:=1848317034) (hi:=1848332922) (u:=20095) (v:=15888) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334246400=1848306948 :=
  positive_midpoint (a:=43334000640) (b:=43334246400) (c:=43334492160) (lo:=1848296939) (mid:=1848306948) (hi:=1848317034) (u:=10009) (v:=10086) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334123520=1848301939 :=
  positive_midpoint (a:=43334000640) (b:=43334123520) (c:=43334246400) (lo:=1848296939) (mid:=1848301939) (hi:=1848306948) (u:=5000) (v:=5009) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334369280=1848312044 :=
  positive_midpoint (a:=43334246400) (b:=43334369280) (c:=43334492160) (lo:=1848306948) (mid:=1848312044) (hi:=1848317034) (u:=5096) (v:=4990) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334737920=1848327125 :=
  positive_midpoint (a:=43334492160) (b:=43334737920) (c:=43334878945) (lo:=1848317034) (mid:=1848327125) (hi:=1848332922) (u:=10091) (v:=5797) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334615040=1848322087 :=
  positive_midpoint (a:=43334492160) (b:=43334615040) (c:=43334737920) (lo:=1848317034) (mid:=1848322087) (hi:=1848327125) (u:=5053) (v:=5038) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334860800=1848332173 :=
  positive_midpoint (a:=43334737920) (b:=43334860800) (c:=43334878945) (lo:=1848327125) (mid:=1848332173) (hi:=1848332922) (u:=5048) (v:=749) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank230779FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43331498966:ℕ).primeCounting=1848194737 := c160 h0 h1
theorem rank230773FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43332625567:ℕ).primeCounting=1848240680 := c170 h0 h1
theorem rank230771FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43333001113:ℕ).primeCounting=1848256040 := c174 h0 h1
theorem rank230767FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43333752226:ℕ).primeCounting=1848286745 := c181 h0 h1
end ConfirmedCensus43312865280To43816181760
