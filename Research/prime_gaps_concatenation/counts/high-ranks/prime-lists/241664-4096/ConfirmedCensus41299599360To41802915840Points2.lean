module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Boundaries
import ConfirmedCensus41299599360To41802915840Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem c160 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318277120=1765917314 :=
  positive_midpoint (a:=41314344960) (b:=41318277120) (c:=41322086400) (lo:=1765756387) (mid:=1765917314) (hi:=1766073425) (u:=160927) (v:=156111) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316311040=1765837116 :=
  positive_midpoint (a:=41314344960) (b:=41316311040) (c:=41318277120) (lo:=1765756387) (mid:=1765837116) (hi:=1765917314) (u:=80729) (v:=80198) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315328000=1765796780 :=
  positive_midpoint (a:=41314344960) (b:=41315328000) (c:=41316311040) (lo:=1765756387) (mid:=1765796780) (hi:=1765837116) (u:=40393) (v:=40336) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314836480=1765776609 :=
  positive_midpoint (a:=41314344960) (b:=41314836480) (c:=41315328000) (lo:=1765756387) (mid:=1765776609) (hi:=1765796780) (u:=20222) (v:=20171) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314590720=1765766501 :=
  positive_midpoint (a:=41314344960) (b:=41314590720) (c:=41314836480) (lo:=1765756387) (mid:=1765766501) (hi:=1765776609) (u:=10114) (v:=10108) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314467840=1765761443 :=
  positive_midpoint (a:=41314344960) (b:=41314467840) (c:=41314590720) (lo:=1765756387) (mid:=1765761443) (hi:=1765766501) (u:=5056) (v:=5058) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314713600=1765771605 :=
  positive_midpoint (a:=41314590720) (b:=41314713600) (c:=41314836480) (lo:=1765766501) (mid:=1765771605) (hi:=1765776609) (u:=5104) (v:=5004) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315082240=1765786696 :=
  positive_midpoint (a:=41314836480) (b:=41315082240) (c:=41315328000) (lo:=1765776609) (mid:=1765786696) (hi:=1765796780) (u:=10087) (v:=10084) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41314959360=1765781682 :=
  positive_midpoint (a:=41314836480) (b:=41314959360) (c:=41315082240) (lo:=1765776609) (mid:=1765781682) (hi:=1765786696) (u:=5073) (v:=5014) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315205120=1765791742 :=
  positive_midpoint (a:=41315082240) (b:=41315205120) (c:=41315328000) (lo:=1765786696) (mid:=1765791742) (hi:=1765796780) (u:=5046) (v:=5038) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315819520=1765817061 :=
  positive_midpoint (a:=41315328000) (b:=41315819520) (c:=41316311040) (lo:=1765796780) (mid:=1765817061) (hi:=1765837116) (u:=20281) (v:=20055) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315573760=1765806869 :=
  positive_midpoint (a:=41315328000) (b:=41315573760) (c:=41315819520) (lo:=1765796780) (mid:=1765806869) (hi:=1765817061) (u:=10089) (v:=10192) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315450880=1765801830 :=
  positive_midpoint (a:=41315328000) (b:=41315450880) (c:=41315573760) (lo:=1765796780) (mid:=1765801830) (hi:=1765806869) (u:=5050) (v:=5039) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315696640=1765811935 :=
  positive_midpoint (a:=41315573760) (b:=41315696640) (c:=41315819520) (lo:=1765806869) (mid:=1765811935) (hi:=1765817061) (u:=5066) (v:=5126) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316065280=1765827179 :=
  positive_midpoint (a:=41315819520) (b:=41316065280) (c:=41316311040) (lo:=1765817061) (mid:=1765827179) (hi:=1765837116) (u:=10118) (v:=9937) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41315942400=1765822089 :=
  positive_midpoint (a:=41315819520) (b:=41315942400) (c:=41316065280) (lo:=1765817061) (mid:=1765822089) (hi:=1765827179) (u:=5028) (v:=5090) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316188160=1765832193 :=
  positive_midpoint (a:=41316065280) (b:=41316188160) (c:=41316311040) (lo:=1765827179) (mid:=1765832193) (hi:=1765837116) (u:=5014) (v:=4923) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317294080=1765877037 :=
  positive_midpoint (a:=41316311040) (b:=41317294080) (c:=41318277120) (lo:=1765837116) (mid:=1765877037) (hi:=1765917314) (u:=39921) (v:=40277) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316802560=1765857119 :=
  positive_midpoint (a:=41316311040) (b:=41316802560) (c:=41317294080) (lo:=1765837116) (mid:=1765857119) (hi:=1765877037) (u:=20003) (v:=19918) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316556800=1765847102 :=
  positive_midpoint (a:=41316311040) (b:=41316556800) (c:=41316802560) (lo:=1765837116) (mid:=1765847102) (hi:=1765857119) (u:=9986) (v:=10017) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316433920=1765842138 :=
  positive_midpoint (a:=41316311040) (b:=41316433920) (c:=41316556800) (lo:=1765837116) (mid:=1765842138) (hi:=1765847102) (u:=5022) (v:=4964) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316679680=1765852154 :=
  positive_midpoint (a:=41316556800) (b:=41316679680) (c:=41316802560) (lo:=1765847102) (mid:=1765852154) (hi:=1765857119) (u:=5052) (v:=4965) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317048320=1765867027 :=
  positive_midpoint (a:=41316802560) (b:=41317048320) (c:=41317294080) (lo:=1765857119) (mid:=1765867027) (hi:=1765877037) (u:=9908) (v:=10010) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41316925440=1765862029 :=
  positive_midpoint (a:=41316802560) (b:=41316925440) (c:=41317048320) (lo:=1765857119) (mid:=1765862029) (hi:=1765867027) (u:=4910) (v:=4998) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317171200=1765872011 :=
  positive_midpoint (a:=41317048320) (b:=41317171200) (c:=41317294080) (lo:=1765867027) (mid:=1765872011) (hi:=1765877037) (u:=4984) (v:=5026) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317785600=1765897172 :=
  positive_midpoint (a:=41317294080) (b:=41317785600) (c:=41318277120) (lo:=1765877037) (mid:=1765897172) (hi:=1765917314) (u:=20135) (v:=20142) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317539840=1765887139 :=
  positive_midpoint (a:=41317294080) (b:=41317539840) (c:=41317785600) (lo:=1765877037) (mid:=1765887139) (hi:=1765897172) (u:=10102) (v:=10033) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317416960=1765882024 :=
  positive_midpoint (a:=41317294080) (b:=41317416960) (c:=41317539840) (lo:=1765877037) (mid:=1765882024) (hi:=1765887139) (u:=4987) (v:=5115) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317662720=1765892089 :=
  positive_midpoint (a:=41317539840) (b:=41317662720) (c:=41317785600) (lo:=1765887139) (mid:=1765892089) (hi:=1765897172) (u:=4950) (v:=5083) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318031360=1765907220 :=
  positive_midpoint (a:=41317785600) (b:=41318031360) (c:=41318277120) (lo:=1765897172) (mid:=1765907220) (hi:=1765917314) (u:=10048) (v:=10094) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41317908480=1765902194 :=
  positive_midpoint (a:=41317785600) (b:=41317908480) (c:=41318031360) (lo:=1765897172) (mid:=1765902194) (hi:=1765907220) (u:=5022) (v:=5026) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318154240=1765912339 :=
  positive_midpoint (a:=41318031360) (b:=41318154240) (c:=41318277120) (lo:=1765907220) (mid:=1765912339) (hi:=1765917314) (u:=5119) (v:=4975) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320243200=1765997827 :=
  positive_midpoint (a:=41318277120) (b:=41320243200) (c:=41322086400) (lo:=1765917314) (mid:=1765997827) (hi:=1766073425) (u:=80513) (v:=75598) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319260160=1765957507 :=
  positive_midpoint (a:=41318277120) (b:=41319260160) (c:=41320243200) (lo:=1765917314) (mid:=1765957507) (hi:=1765997827) (u:=40193) (v:=40320) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318768640=1765937329 :=
  positive_midpoint (a:=41318277120) (b:=41318768640) (c:=41319260160) (lo:=1765917314) (mid:=1765937329) (hi:=1765957507) (u:=20015) (v:=20178) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318522880=1765927331 :=
  positive_midpoint (a:=41318277120) (b:=41318522880) (c:=41318768640) (lo:=1765917314) (mid:=1765927331) (hi:=1765937329) (u:=10017) (v:=9998) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318400000=1765922337 :=
  positive_midpoint (a:=41318277120) (b:=41318400000) (c:=41318522880) (lo:=1765917314) (mid:=1765922337) (hi:=1765927331) (u:=5023) (v:=4994) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318645760=1765932283 :=
  positive_midpoint (a:=41318522880) (b:=41318645760) (c:=41318768640) (lo:=1765927331) (mid:=1765932283) (hi:=1765937329) (u:=4952) (v:=5046) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319014400=1765947445 :=
  positive_midpoint (a:=41318768640) (b:=41319014400) (c:=41319260160) (lo:=1765937329) (mid:=1765947445) (hi:=1765957507) (u:=10116) (v:=10062) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41318891520=1765942426 :=
  positive_midpoint (a:=41318768640) (b:=41318891520) (c:=41319014400) (lo:=1765937329) (mid:=1765942426) (hi:=1765947445) (u:=5097) (v:=5019) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319137280=1765952501 :=
  positive_midpoint (a:=41319014400) (b:=41319137280) (c:=41319260160) (lo:=1765947445) (mid:=1765952501) (hi:=1765957507) (u:=5056) (v:=5006) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319751680=1765977691 :=
  positive_midpoint (a:=41319260160) (b:=41319751680) (c:=41320243200) (lo:=1765957507) (mid:=1765977691) (hi:=1765997827) (u:=20184) (v:=20136) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319505920=1765967575 :=
  positive_midpoint (a:=41319260160) (b:=41319505920) (c:=41319751680) (lo:=1765957507) (mid:=1765967575) (hi:=1765977691) (u:=10068) (v:=10116) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319383040=1765962509 :=
  positive_midpoint (a:=41319260160) (b:=41319383040) (c:=41319505920) (lo:=1765957507) (mid:=1765962509) (hi:=1765967575) (u:=5002) (v:=5066) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319628800=1765972600 :=
  positive_midpoint (a:=41319505920) (b:=41319628800) (c:=41319751680) (lo:=1765967575) (mid:=1765972600) (hi:=1765977691) (u:=5025) (v:=5091) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319997440=1765987762 :=
  positive_midpoint (a:=41319751680) (b:=41319997440) (c:=41320243200) (lo:=1765977691) (mid:=1765987762) (hi:=1765997827) (u:=10071) (v:=10065) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41319874560=1765982734 :=
  positive_midpoint (a:=41319751680) (b:=41319874560) (c:=41319997440) (lo:=1765977691) (mid:=1765982734) (hi:=1765987762) (u:=5043) (v:=5028) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320120320=1765992792 :=
  positive_midpoint (a:=41319997440) (b:=41320120320) (c:=41320243200) (lo:=1765987762) (mid:=1765992792) (hi:=1765997827) (u:=5030) (v:=5035) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321103360=1766033097 :=
  positive_midpoint (a:=41320243200) (b:=41321103360) (c:=41322086400) (lo:=1765997827) (mid:=1766033097) (hi:=1766073425) (u:=35270) (v:=40328) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320734720=1766018139 :=
  positive_midpoint (a:=41320243200) (b:=41320734720) (c:=41321103360) (lo:=1765997827) (mid:=1766018139) (hi:=1766033097) (u:=20312) (v:=14958) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320488960=1766007997 :=
  positive_midpoint (a:=41320243200) (b:=41320488960) (c:=41320734720) (lo:=1765997827) (mid:=1766007997) (hi:=1766018139) (u:=10170) (v:=10142) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320366080=1766002879 :=
  positive_midpoint (a:=41320243200) (b:=41320366080) (c:=41320488960) (lo:=1765997827) (mid:=1766002879) (hi:=1766007997) (u:=5052) (v:=5118) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320611840=1766013050 :=
  positive_midpoint (a:=41320488960) (b:=41320611840) (c:=41320734720) (lo:=1766007997) (mid:=1766013050) (hi:=1766018139) (u:=5053) (v:=5089) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320857600=1766023136 :=
  positive_midpoint (a:=41320734720) (b:=41320857600) (c:=41321103360) (lo:=1766018139) (mid:=1766023136) (hi:=1766033097) (u:=4997) (v:=9961) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320777327=1766019872 :=
  positive_midpoint (a:=41320734720) (b:=41320777327) (c:=41320857600) (lo:=1766018139) (mid:=1766019872) (hi:=1766023136) (u:=1733) (v:=3264) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41320980480=1766028104 :=
  positive_midpoint (a:=41320857600) (b:=41320980480) (c:=41321103360) (lo:=1766023136) (mid:=1766028104) (hi:=1766033097) (u:=4968) (v:=4993) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321594880=1766053277 :=
  positive_midpoint (a:=41321103360) (b:=41321594880) (c:=41322086400) (lo:=1766033097) (mid:=1766053277) (hi:=1766073425) (u:=20180) (v:=20148) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321349120=1766043215 :=
  positive_midpoint (a:=41321103360) (b:=41321349120) (c:=41321594880) (lo:=1766033097) (mid:=1766043215) (hi:=1766053277) (u:=10118) (v:=10062) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321226240=1766038135 :=
  positive_midpoint (a:=41321103360) (b:=41321226240) (c:=41321349120) (lo:=1766033097) (mid:=1766038135) (hi:=1766043215) (u:=5038) (v:=5080) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321472000=1766048266 :=
  positive_midpoint (a:=41321349120) (b:=41321472000) (c:=41321594880) (lo:=1766043215) (mid:=1766048266) (hi:=1766053277) (u:=5051) (v:=5011) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321840640=1766063380 :=
  positive_midpoint (a:=41321594880) (b:=41321840640) (c:=41322086400) (lo:=1766053277) (mid:=1766063380) (hi:=1766073425) (u:=10103) (v:=10045) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321717760=1766058331 :=
  positive_midpoint (a:=41321594880) (b:=41321717760) (c:=41321840640) (lo:=1766053277) (mid:=1766058331) (hi:=1766063380) (u:=5054) (v:=5049) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41321963520=1766068445 :=
  positive_midpoint (a:=41321840640) (b:=41321963520) (c:=41322086400) (lo:=1766063380) (mid:=1766068445) (hi:=1766073425) (u:=5065) (v:=4980) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank242009FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41320777326:ℕ).primeCounting=1766019872 := c181 h0 h1
end ConfirmedCensus41299599360To41802915840
