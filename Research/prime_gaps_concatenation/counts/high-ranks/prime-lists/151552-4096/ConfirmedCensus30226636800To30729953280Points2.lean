module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c160 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244100133=1310124354 :=
  positive_midpoint (a:=30240645120) (b:=30244100133) (c:=30247526400) (lo:=1309981208) (mid:=1310124354) (hi:=1310266353) (u:=143146) (v:=141999) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242453752=1310056182 :=
  positive_midpoint (a:=30240645120) (b:=30242453752) (c:=30244100133) (lo:=1309981208) (mid:=1310056182) (hi:=1310124354) (u:=74974) (v:=68172) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241505280=1310016995 :=
  positive_midpoint (a:=30240645120) (b:=30241505280) (c:=30242453752) (lo:=1309981208) (mid:=1310016995) (hi:=1310056182) (u:=35787) (v:=39187) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241013760=1309996566 :=
  positive_midpoint (a:=30240645120) (b:=30241013760) (c:=30241505280) (lo:=1309981208) (mid:=1309996566) (hi:=1310016995) (u:=15358) (v:=20429) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240807551=1309987927 :=
  positive_midpoint (a:=30240645120) (b:=30240807551) (c:=30241013760) (lo:=1309981208) (mid:=1309987927) (hi:=1309996566) (u:=6719) (v:=8639) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240768000=1309986267 :=
  positive_midpoint (a:=30240645120) (b:=30240768000) (c:=30240807551) (lo:=1309981208) (mid:=1309986267) (hi:=1309987927) (u:=5059) (v:=1660) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30240890880=1309991423 :=
  positive_midpoint (a:=30240807551) (b:=30240890880) (c:=30241013760) (lo:=1309987927) (mid:=1309991423) (hi:=1309996566) (u:=3496) (v:=5143) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241259520=1310006838 :=
  positive_midpoint (a:=30241013760) (b:=30241259520) (c:=30241505280) (lo:=1309996566) (mid:=1310006838) (hi:=1310016995) (u:=10272) (v:=10157) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241136640=1310001732 :=
  positive_midpoint (a:=30241013760) (b:=30241136640) (c:=30241259520) (lo:=1309996566) (mid:=1310001732) (hi:=1310006838) (u:=5166) (v:=5106) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241382400=1310011974 :=
  positive_midpoint (a:=30241259520) (b:=30241382400) (c:=30241505280) (lo:=1310006838) (mid:=1310011974) (hi:=1310016995) (u:=5136) (v:=5021) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241996800=1310037383 :=
  positive_midpoint (a:=30241505280) (b:=30241996800) (c:=30242453752) (lo:=1310016995) (mid:=1310037383) (hi:=1310056182) (u:=20388) (v:=18799) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241751040=1310027278 :=
  positive_midpoint (a:=30241505280) (b:=30241751040) (c:=30241996800) (lo:=1310016995) (mid:=1310027278) (hi:=1310037383) (u:=10283) (v:=10105) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241628160=1310022124 :=
  positive_midpoint (a:=30241505280) (b:=30241628160) (c:=30241751040) (lo:=1310016995) (mid:=1310022124) (hi:=1310027278) (u:=5129) (v:=5154) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30241873920=1310032273 :=
  positive_midpoint (a:=30241751040) (b:=30241873920) (c:=30241996800) (lo:=1310027278) (mid:=1310032273) (hi:=1310037383) (u:=4995) (v:=5110) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242242560=1310047483 :=
  positive_midpoint (a:=30241996800) (b:=30242242560) (c:=30242453752) (lo:=1310037383) (mid:=1310047483) (hi:=1310056182) (u:=10100) (v:=8699) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242119680=1310042470 :=
  positive_midpoint (a:=30241996800) (b:=30242119680) (c:=30242242560) (lo:=1310037383) (mid:=1310042470) (hi:=1310047483) (u:=5087) (v:=5013) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242365440=1310052596 :=
  positive_midpoint (a:=30242242560) (b:=30242365440) (c:=30242453752) (lo:=1310047483) (mid:=1310052596) (hi:=1310056182) (u:=5113) (v:=3586) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243225600=1310088069 :=
  positive_midpoint (a:=30242453752) (b:=30243225600) (c:=30244100133) (lo:=1310056182) (mid:=1310088069) (hi:=1310124354) (u:=31887) (v:=36285) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242856960=1310072846 :=
  positive_midpoint (a:=30242453752) (b:=30242856960) (c:=30243225600) (lo:=1310056182) (mid:=1310072846) (hi:=1310088069) (u:=16664) (v:=15223) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242611200=1310062763 :=
  positive_midpoint (a:=30242453752) (b:=30242611200) (c:=30242856960) (lo:=1310056182) (mid:=1310062763) (hi:=1310072846) (u:=6581) (v:=10083) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242488320=1310057643 :=
  positive_midpoint (a:=30242453752) (b:=30242488320) (c:=30242611200) (lo:=1310056182) (mid:=1310057643) (hi:=1310062763) (u:=1461) (v:=5120) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242734080=1310067767 :=
  positive_midpoint (a:=30242611200) (b:=30242734080) (c:=30242856960) (lo:=1310062763) (mid:=1310067767) (hi:=1310072846) (u:=5004) (v:=5079) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243102720=1310083028 :=
  positive_midpoint (a:=30242856960) (b:=30243102720) (c:=30243225600) (lo:=1310072846) (mid:=1310083028) (hi:=1310088069) (u:=10182) (v:=5041) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30242979840=1310077928 :=
  positive_midpoint (a:=30242856960) (b:=30242979840) (c:=30243102720) (lo:=1310072846) (mid:=1310077928) (hi:=1310083028) (u:=5082) (v:=5100) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243185455=1310086434 :=
  positive_midpoint (a:=30243102720) (b:=30243185455) (c:=30243225600) (lo:=1310083028) (mid:=1310086434) (hi:=1310088069) (u:=3406) (v:=1635) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243717120=1310108474 :=
  positive_midpoint (a:=30243225600) (b:=30243717120) (c:=30244100133) (lo:=1310088069) (mid:=1310108474) (hi:=1310124354) (u:=20405) (v:=15880) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243471360=1310098287 :=
  positive_midpoint (a:=30243225600) (b:=30243471360) (c:=30243717120) (lo:=1310088069) (mid:=1310098287) (hi:=1310108474) (u:=10218) (v:=10187) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243348480=1310093170 :=
  positive_midpoint (a:=30243225600) (b:=30243348480) (c:=30243471360) (lo:=1310088069) (mid:=1310093170) (hi:=1310098287) (u:=5101) (v:=5117) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243594240=1310103395 :=
  positive_midpoint (a:=30243471360) (b:=30243594240) (c:=30243717120) (lo:=1310098287) (mid:=1310103395) (hi:=1310108474) (u:=5108) (v:=5079) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243962880=1310118671 :=
  positive_midpoint (a:=30243717120) (b:=30243962880) (c:=30244100133) (lo:=1310108474) (mid:=1310118671) (hi:=1310124354) (u:=10197) (v:=5683) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30243840000=1310113561 :=
  positive_midpoint (a:=30243717120) (b:=30243840000) (c:=30243962880) (lo:=1310108474) (mid:=1310113561) (hi:=1310118671) (u:=5087) (v:=5110) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244085760=1310123780 :=
  positive_midpoint (a:=30243962880) (b:=30244085760) (c:=30244100133) (lo:=1310118671) (mid:=1310123780) (hi:=1310124354) (u:=5109) (v:=574) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245928960=1310200144 :=
  positive_midpoint (a:=30244100133) (b:=30245928960) (c:=30247526400) (lo:=1310124354) (mid:=1310200144) (hi:=1310266353) (u:=75790) (v:=66209) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244945920=1310159375 :=
  positive_midpoint (a:=30244100133) (b:=30244945920) (c:=30245928960) (lo:=1310124354) (mid:=1310159375) (hi:=1310200144) (u:=35021) (v:=40769) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244454400=1310139091 :=
  positive_midpoint (a:=30244100133) (b:=30244454400) (c:=30244945920) (lo:=1310124354) (mid:=1310139091) (hi:=1310159375) (u:=14737) (v:=20284) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244283075=1310131944 :=
  positive_midpoint (a:=30244100133) (b:=30244283075) (c:=30244454400) (lo:=1310124354) (mid:=1310131944) (hi:=1310139091) (u:=7590) (v:=7147) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244208640=1310128869 :=
  positive_midpoint (a:=30244100133) (b:=30244208640) (c:=30244283075) (lo:=1310124354) (mid:=1310128869) (hi:=1310131944) (u:=4515) (v:=3075) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244331520=1310133990 :=
  positive_midpoint (a:=30244283075) (b:=30244331520) (c:=30244454400) (lo:=1310131944) (mid:=1310133990) (hi:=1310139091) (u:=2046) (v:=5101) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244700160=1310149225 :=
  positive_midpoint (a:=30244454400) (b:=30244700160) (c:=30244945920) (lo:=1310139091) (mid:=1310149225) (hi:=1310159375) (u:=10134) (v:=10150) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244577280=1310144123 :=
  positive_midpoint (a:=30244454400) (b:=30244577280) (c:=30244700160) (lo:=1310139091) (mid:=1310144123) (hi:=1310149225) (u:=5032) (v:=5102) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30244823040=1310154368 :=
  positive_midpoint (a:=30244700160) (b:=30244823040) (c:=30244945920) (lo:=1310149225) (mid:=1310154368) (hi:=1310159375) (u:=5143) (v:=5007) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245437440=1310179685 :=
  positive_midpoint (a:=30244945920) (b:=30245437440) (c:=30245928960) (lo:=1310159375) (mid:=1310179685) (hi:=1310200144) (u:=20310) (v:=20459) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245191680=1310169546 :=
  positive_midpoint (a:=30244945920) (b:=30245191680) (c:=30245437440) (lo:=1310159375) (mid:=1310169546) (hi:=1310179685) (u:=10171) (v:=10139) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245068800=1310164464 :=
  positive_midpoint (a:=30244945920) (b:=30245068800) (c:=30245191680) (lo:=1310159375) (mid:=1310164464) (hi:=1310169546) (u:=5089) (v:=5082) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245314560=1310174545 :=
  positive_midpoint (a:=30245191680) (b:=30245314560) (c:=30245437440) (lo:=1310169546) (mid:=1310174545) (hi:=1310179685) (u:=4999) (v:=5140) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245683200=1310189936 :=
  positive_midpoint (a:=30245437440) (b:=30245683200) (c:=30245928960) (lo:=1310179685) (mid:=1310189936) (hi:=1310200144) (u:=10251) (v:=10208) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245560320=1310184859 :=
  positive_midpoint (a:=30245437440) (b:=30245560320) (c:=30245683200) (lo:=1310179685) (mid:=1310184859) (hi:=1310189936) (u:=5174) (v:=5077) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245806080=1310195044 :=
  positive_midpoint (a:=30245683200) (b:=30245806080) (c:=30245928960) (lo:=1310189936) (mid:=1310195044) (hi:=1310200144) (u:=5108) (v:=5100) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246789120=1310235849 :=
  positive_midpoint (a:=30245928960) (b:=30246789120) (c:=30247526400) (lo:=1310200144) (mid:=1310235849) (hi:=1310266353) (u:=35705) (v:=30504) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246297600=1310215469 :=
  positive_midpoint (a:=30245928960) (b:=30246297600) (c:=30246789120) (lo:=1310200144) (mid:=1310215469) (hi:=1310235849) (u:=15325) (v:=20380) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246051840=1310205253 :=
  positive_midpoint (a:=30245928960) (b:=30246051840) (c:=30246297600) (lo:=1310200144) (mid:=1310205253) (hi:=1310215469) (u:=5109) (v:=10216) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30245929655=1310200173 :=
  positive_midpoint (a:=30245928960) (b:=30245929655) (c:=30246051840) (lo:=1310200144) (mid:=1310200173) (hi:=1310205253) (u:=29) (v:=5080) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246174720=1310210344 :=
  positive_midpoint (a:=30246051840) (b:=30246174720) (c:=30246297600) (lo:=1310205253) (mid:=1310210344) (hi:=1310215469) (u:=5091) (v:=5125) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246543360=1310225701 :=
  positive_midpoint (a:=30246297600) (b:=30246543360) (c:=30246789120) (lo:=1310215469) (mid:=1310225701) (hi:=1310235849) (u:=10232) (v:=10148) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246420480=1310220530 :=
  positive_midpoint (a:=30246297600) (b:=30246420480) (c:=30246543360) (lo:=1310215469) (mid:=1310220530) (hi:=1310225701) (u:=5061) (v:=5171) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246666240=1310230735 :=
  positive_midpoint (a:=30246543360) (b:=30246666240) (c:=30246789120) (lo:=1310225701) (mid:=1310230735) (hi:=1310235849) (u:=5034) (v:=5114) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247157760=1310251080 :=
  positive_midpoint (a:=30246789120) (b:=30247157760) (c:=30247526400) (lo:=1310235849) (mid:=1310251080) (hi:=1310266353) (u:=15231) (v:=15273) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247027474=1310245693 :=
  positive_midpoint (a:=30246789120) (b:=30247027474) (c:=30247157760) (lo:=1310235849) (mid:=1310245693) (hi:=1310251080) (u:=9844) (v:=5387) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30246912000=1310240911 :=
  positive_midpoint (a:=30246789120) (b:=30246912000) (c:=30247027474) (lo:=1310235849) (mid:=1310240911) (hi:=1310245693) (u:=5062) (v:=4782) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247034880=1310246004 :=
  positive_midpoint (a:=30247027474) (b:=30247034880) (c:=30247157760) (lo:=1310245693) (mid:=1310246004) (hi:=1310251080) (u:=311) (v:=5076) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247393431=1310260830 :=
  positive_midpoint (a:=30247157760) (b:=30247393431) (c:=30247526400) (lo:=1310251080) (mid:=1310260830) (hi:=1310266353) (u:=9750) (v:=5523) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247280640=1310256182 :=
  positive_midpoint (a:=30247157760) (b:=30247280640) (c:=30247393431) (lo:=1310251080) (mid:=1310256182) (hi:=1310260830) (u:=5102) (v:=4648) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247403520=1310261246 :=
  positive_midpoint (a:=30247393431) (b:=30247403520) (c:=30247526400) (lo:=1310260830) (mid:=1310261246) (hi:=1310266353) (u:=416) (v:=5107) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank330679FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30240807550:ℕ).primeCounting=1309987927 := c130 h0 h1
theorem rank330661FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30242453751:ℕ).primeCounting=1310056182 := c144 h0 h1
theorem rank330653FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30243185454:ℕ).primeCounting=1310086434 := c151 h0 h1
theorem rank330643FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30244100132:ℕ).primeCounting=1310124354 := c160 h0 h1
theorem rank330641FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30244283074:ℕ).primeCounting=1310131944 := c162 h0 h1
theorem rank330623FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30245929654:ℕ).primeCounting=1310200173 := c177 h0 h1
theorem rank330611FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30247027473:ℕ).primeCounting=1310245693 := c186 h0 h1
theorem rank330607FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30247393430:ℕ).primeCounting=1310260830 := c190 h0 h1
end ConfirmedCensus30226636800To30729953280
