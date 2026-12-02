module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus38783016960To39286333440Boundaries
import ConfirmedCensus38783016960To39286333440Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus38783016960To39286333440
theorem c160 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802063360=1662855099 :=
  positive_midpoint (a:=38798254080) (b:=38802063360) (c:=38805504000) (lo:=1662698563) (mid:=1662855099) (hi:=1662996089) (u:=156536) (v:=140990) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800144337=1662776164 :=
  positive_midpoint (a:=38798254080) (b:=38800144337) (c:=38802063360) (lo:=1662698563) (mid:=1662776164) (hi:=1662855099) (u:=77601) (v:=78935) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799237120=1662738889 :=
  positive_midpoint (a:=38798254080) (b:=38799237120) (c:=38800144337) (lo:=1662698563) (mid:=1662738889) (hi:=1662776164) (u:=40326) (v:=37275) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798745600=1662718835 :=
  positive_midpoint (a:=38798254080) (b:=38798745600) (c:=38799237120) (lo:=1662698563) (mid:=1662718835) (hi:=1662738889) (u:=20272) (v:=20054) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798499840=1662708653 :=
  positive_midpoint (a:=38798254080) (b:=38798499840) (c:=38798745600) (lo:=1662698563) (mid:=1662708653) (hi:=1662718835) (u:=10090) (v:=10182) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798376960=1662703620 :=
  positive_midpoint (a:=38798254080) (b:=38798376960) (c:=38798499840) (lo:=1662698563) (mid:=1662703620) (hi:=1662708653) (u:=5057) (v:=5033) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798622720=1662713746 :=
  positive_midpoint (a:=38798499840) (b:=38798622720) (c:=38798745600) (lo:=1662708653) (mid:=1662713746) (hi:=1662718835) (u:=5093) (v:=5089) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798991360=1662728791 :=
  positive_midpoint (a:=38798745600) (b:=38798991360) (c:=38799237120) (lo:=1662718835) (mid:=1662728791) (hi:=1662738889) (u:=9956) (v:=10098) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38798868480=1662723797 :=
  positive_midpoint (a:=38798745600) (b:=38798868480) (c:=38798991360) (lo:=1662718835) (mid:=1662723797) (hi:=1662728791) (u:=4962) (v:=4994) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799114240=1662733902 :=
  positive_midpoint (a:=38798991360) (b:=38799114240) (c:=38799237120) (lo:=1662728791) (mid:=1662733902) (hi:=1662738889) (u:=5111) (v:=4987) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799728640=1662759055 :=
  positive_midpoint (a:=38799237120) (b:=38799728640) (c:=38800144337) (lo:=1662738889) (mid:=1662759055) (hi:=1662776164) (u:=20166) (v:=17109) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799482880=1662748970 :=
  positive_midpoint (a:=38799237120) (b:=38799482880) (c:=38799728640) (lo:=1662738889) (mid:=1662748970) (hi:=1662759055) (u:=10081) (v:=10085) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799360000=1662743969 :=
  positive_midpoint (a:=38799237120) (b:=38799360000) (c:=38799482880) (lo:=1662738889) (mid:=1662743969) (hi:=1662748970) (u:=5080) (v:=5001) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799605760=1662754006 :=
  positive_midpoint (a:=38799482880) (b:=38799605760) (c:=38799728640) (lo:=1662748970) (mid:=1662754006) (hi:=1662759055) (u:=5036) (v:=5049) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799974400=1662769196 :=
  positive_midpoint (a:=38799728640) (b:=38799974400) (c:=38800144337) (lo:=1662759055) (mid:=1662769196) (hi:=1662776164) (u:=10141) (v:=6968) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38799851520=1662764100 :=
  positive_midpoint (a:=38799728640) (b:=38799851520) (c:=38799974400) (lo:=1662759055) (mid:=1662764100) (hi:=1662769196) (u:=5045) (v:=5096) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800097280=1662774231 :=
  positive_midpoint (a:=38799974400) (b:=38800097280) (c:=38800144337) (lo:=1662769196) (mid:=1662774231) (hi:=1662776164) (u:=5035) (v:=1933) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801080320=1662814665 :=
  positive_midpoint (a:=38800144337) (b:=38801080320) (c:=38802063360) (lo:=1662776164) (mid:=1662814665) (hi:=1662855099) (u:=38501) (v:=40434) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800588800=1662794403 :=
  positive_midpoint (a:=38800144337) (b:=38800588800) (c:=38801080320) (lo:=1662776164) (mid:=1662794403) (hi:=1662814665) (u:=18239) (v:=20262) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800343040=1662784360 :=
  positive_midpoint (a:=38800144337) (b:=38800343040) (c:=38800588800) (lo:=1662776164) (mid:=1662784360) (hi:=1662794403) (u:=8196) (v:=10043) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800220160=1662779289 :=
  positive_midpoint (a:=38800144337) (b:=38800220160) (c:=38800343040) (lo:=1662776164) (mid:=1662779289) (hi:=1662784360) (u:=3125) (v:=5071) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800465920=1662789366 :=
  positive_midpoint (a:=38800343040) (b:=38800465920) (c:=38800588800) (lo:=1662784360) (mid:=1662789366) (hi:=1662794403) (u:=5006) (v:=5037) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800834560=1662804512 :=
  positive_midpoint (a:=38800588800) (b:=38800834560) (c:=38801080320) (lo:=1662794403) (mid:=1662804512) (hi:=1662814665) (u:=10109) (v:=10153) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800711680=1662799369 :=
  positive_midpoint (a:=38800588800) (b:=38800711680) (c:=38800834560) (lo:=1662794403) (mid:=1662799369) (hi:=1662804512) (u:=4966) (v:=5143) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38800957440=1662809554 :=
  positive_midpoint (a:=38800834560) (b:=38800957440) (c:=38801080320) (lo:=1662804512) (mid:=1662809554) (hi:=1662814665) (u:=5042) (v:=5111) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801571840=1662834931 :=
  positive_midpoint (a:=38801080320) (b:=38801571840) (c:=38802063360) (lo:=1662814665) (mid:=1662834931) (hi:=1662855099) (u:=20266) (v:=20168) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801326080=1662824848 :=
  positive_midpoint (a:=38801080320) (b:=38801326080) (c:=38801571840) (lo:=1662814665) (mid:=1662824848) (hi:=1662834931) (u:=10183) (v:=10083) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801203200=1662819724 :=
  positive_midpoint (a:=38801080320) (b:=38801203200) (c:=38801326080) (lo:=1662814665) (mid:=1662819724) (hi:=1662824848) (u:=5059) (v:=5124) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801448960=1662829872 :=
  positive_midpoint (a:=38801326080) (b:=38801448960) (c:=38801571840) (lo:=1662824848) (mid:=1662829872) (hi:=1662834931) (u:=5024) (v:=5059) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801817600=1662845074 :=
  positive_midpoint (a:=38801571840) (b:=38801817600) (c:=38802063360) (lo:=1662834931) (mid:=1662845074) (hi:=1662855099) (u:=10143) (v:=10025) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801694720=1662840001 :=
  positive_midpoint (a:=38801571840) (b:=38801694720) (c:=38801817600) (lo:=1662834931) (mid:=1662840001) (hi:=1662845074) (u:=5070) (v:=5073) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38801940480=1662850098 :=
  positive_midpoint (a:=38801817600) (b:=38801940480) (c:=38802063360) (lo:=1662845074) (mid:=1662850098) (hi:=1662855099) (u:=5024) (v:=5001) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803660800=1662920355 :=
  positive_midpoint (a:=38802063360) (b:=38803660800) (c:=38805504000) (lo:=1662855099) (mid:=1662920355) (hi:=1662996089) (u:=65256) (v:=75734) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802854338=1662887238 :=
  positive_midpoint (a:=38802063360) (b:=38802854338) (c:=38803660800) (lo:=1662855099) (mid:=1662887238) (hi:=1662920355) (u:=32139) (v:=33117) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802432000=1662870083 :=
  positive_midpoint (a:=38802063360) (b:=38802432000) (c:=38802854338) (lo:=1662855099) (mid:=1662870083) (hi:=1662887238) (u:=14984) (v:=17155) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802252083=1662862880 :=
  positive_midpoint (a:=38802063360) (b:=38802252083) (c:=38802432000) (lo:=1662855099) (mid:=1662862880) (hi:=1662870083) (u:=7781) (v:=7203) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802186240=1662860182 :=
  positive_midpoint (a:=38802063360) (b:=38802186240) (c:=38802252083) (lo:=1662855099) (mid:=1662860182) (hi:=1662862880) (u:=5083) (v:=2698) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802309120=1662865171 :=
  positive_midpoint (a:=38802252083) (b:=38802309120) (c:=38802432000) (lo:=1662862880) (mid:=1662865171) (hi:=1662870083) (u:=2291) (v:=4912) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802677760=1662880059 :=
  positive_midpoint (a:=38802432000) (b:=38802677760) (c:=38802854338) (lo:=1662870083) (mid:=1662880059) (hi:=1662887238) (u:=9976) (v:=7179) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802554880=1662875096 :=
  positive_midpoint (a:=38802432000) (b:=38802554880) (c:=38802677760) (lo:=1662870083) (mid:=1662875096) (hi:=1662880059) (u:=5013) (v:=4963) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802800640=1662885105 :=
  positive_midpoint (a:=38802677760) (b:=38802800640) (c:=38802854338) (lo:=1662880059) (mid:=1662885105) (hi:=1662887238) (u:=5046) (v:=2133) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803169280=1662900368 :=
  positive_midpoint (a:=38802854338) (b:=38803169280) (c:=38803660800) (lo:=1662887238) (mid:=1662900368) (hi:=1662920355) (u:=13130) (v:=19987) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803046400=1662895242 :=
  positive_midpoint (a:=38802854338) (b:=38803046400) (c:=38803169280) (lo:=1662887238) (mid:=1662895242) (hi:=1662900368) (u:=8004) (v:=5126) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38802923520=1662890165 :=
  positive_midpoint (a:=38802854338) (b:=38802923520) (c:=38803046400) (lo:=1662887238) (mid:=1662890165) (hi:=1662895242) (u:=2927) (v:=5077) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803155473=1662899787 :=
  positive_midpoint (a:=38803046400) (b:=38803155473) (c:=38803169280) (lo:=1662895242) (mid:=1662899787) (hi:=1662900368) (u:=4545) (v:=581) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803415040=1662910298 :=
  positive_midpoint (a:=38803169280) (b:=38803415040) (c:=38803660800) (lo:=1662900368) (mid:=1662910298) (hi:=1662920355) (u:=9930) (v:=10057) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803292160=1662905287 :=
  positive_midpoint (a:=38803169280) (b:=38803292160) (c:=38803415040) (lo:=1662900368) (mid:=1662905287) (hi:=1662910298) (u:=4919) (v:=5011) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803537920=1662915349 :=
  positive_midpoint (a:=38803415040) (b:=38803537920) (c:=38803660800) (lo:=1662910298) (mid:=1662915349) (hi:=1662920355) (u:=5051) (v:=5006) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804520960=1662955789 :=
  positive_midpoint (a:=38803660800) (b:=38804520960) (c:=38805504000) (lo:=1662920355) (mid:=1662955789) (hi:=1662996089) (u:=35434) (v:=40300) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804029440=1662935529 :=
  positive_midpoint (a:=38803660800) (b:=38804029440) (c:=38804520960) (lo:=1662920355) (mid:=1662935529) (hi:=1662955789) (u:=15174) (v:=20260) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803783680=1662925416 :=
  positive_midpoint (a:=38803660800) (b:=38803783680) (c:=38804029440) (lo:=1662920355) (mid:=1662925416) (hi:=1662935529) (u:=5061) (v:=10113) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803757756=1662924292 :=
  positive_midpoint (a:=38803660800) (b:=38803757756) (c:=38803783680) (lo:=1662920355) (mid:=1662924292) (hi:=1662925416) (u:=3937) (v:=1124) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38803906560=1662930464 :=
  positive_midpoint (a:=38803783680) (b:=38803906560) (c:=38804029440) (lo:=1662925416) (mid:=1662930464) (hi:=1662935529) (u:=5048) (v:=5065) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804275200=1662945602 :=
  positive_midpoint (a:=38804029440) (b:=38804275200) (c:=38804520960) (lo:=1662935529) (mid:=1662945602) (hi:=1662955789) (u:=10073) (v:=10187) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804152320=1662940581 :=
  positive_midpoint (a:=38804029440) (b:=38804152320) (c:=38804275200) (lo:=1662935529) (mid:=1662940581) (hi:=1662945602) (u:=5052) (v:=5021) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804398080=1662950657 :=
  positive_midpoint (a:=38804275200) (b:=38804398080) (c:=38804520960) (lo:=1662945602) (mid:=1662950657) (hi:=1662955789) (u:=5055) (v:=5132) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38805012480=1662975950 :=
  positive_midpoint (a:=38804520960) (b:=38805012480) (c:=38805504000) (lo:=1662955789) (mid:=1662975950) (hi:=1662996089) (u:=20161) (v:=20139) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804766720=1662965828 :=
  positive_midpoint (a:=38804520960) (b:=38804766720) (c:=38805012480) (lo:=1662955789) (mid:=1662965828) (hi:=1662975950) (u:=10039) (v:=10122) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804643840=1662960805 :=
  positive_midpoint (a:=38804520960) (b:=38804643840) (c:=38804766720) (lo:=1662955789) (mid:=1662960805) (hi:=1662965828) (u:=5016) (v:=5023) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38804889600=1662970911 :=
  positive_midpoint (a:=38804766720) (b:=38804889600) (c:=38805012480) (lo:=1662965828) (mid:=1662970911) (hi:=1662975950) (u:=5083) (v:=5039) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38805258240=1662985975 :=
  positive_midpoint (a:=38805012480) (b:=38805258240) (c:=38805504000) (lo:=1662975950) (mid:=1662985975) (hi:=1662996089) (u:=10025) (v:=10114) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38805135360=1662980975 :=
  positive_midpoint (a:=38805012480) (b:=38805135360) (c:=38805258240) (lo:=1662975950) (mid:=1662980975) (hi:=1662985975) (u:=5025) (v:=5000) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : Nat.count Nat.Prime 38805381120=1662991022 :=
  positive_midpoint (a:=38805258240) (b:=38805381120) (c:=38805504000) (lo:=1662985975) (mid:=1662991022) (hi:=1662996089) (u:=5047) (v:=5067) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank257731FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38800144336:ℕ).primeCounting=1662776164 := c144 h0 h1
theorem rank257717FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38802252082:ℕ).primeCounting=1662862880 := c162 h0 h1
theorem rank257713FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38802854337:ℕ).primeCounting=1662887238 := c168 h0 h1
theorem rank257711FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38803155472:ℕ).primeCounting=1662899787 := c171 h0 h1
theorem rank257707FromCounts (h0 : Nat.count Nat.Prime 38783016960=1662073780) (h1 : Nat.count Nat.Prime 39286333440=1682709867) : (38803757755:ℕ).primeCounting=1662924292 := c177 h0 h1
end ConfirmedCensus38783016960To39286333440
