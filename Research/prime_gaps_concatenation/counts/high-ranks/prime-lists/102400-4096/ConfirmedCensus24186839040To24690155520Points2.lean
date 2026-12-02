module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24186839040To24690155520Boundaries
import ConfirmedCensus24186839040To24690155520Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem c160 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204288000=1058731649 :=
  positive_midpoint (a:=24200970240) (b:=24204288000) (c:=24207605760) (lo:=1058592893) (mid:=1058731649) (hi:=1058870590) (u:=138756) (v:=138941) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202567680=1058659775 :=
  positive_midpoint (a:=24200970240) (b:=24202567680) (c:=24204288000) (lo:=1058592893) (mid:=1058659775) (hi:=1058731649) (u:=66882) (v:=71874) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201707520=1058623816 :=
  positive_midpoint (a:=24200970240) (b:=24201707520) (c:=24202567680) (lo:=1058592893) (mid:=1058623816) (hi:=1058659775) (u:=30923) (v:=35959) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201338880=1058608360 :=
  positive_midpoint (a:=24200970240) (b:=24201338880) (c:=24201707520) (lo:=1058592893) (mid:=1058608360) (hi:=1058623816) (u:=15467) (v:=15456) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201216000=1058603206 :=
  positive_midpoint (a:=24200970240) (b:=24201216000) (c:=24201338880) (lo:=1058592893) (mid:=1058603206) (hi:=1058608360) (u:=10313) (v:=5154) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201093120=1058598073 :=
  positive_midpoint (a:=24200970240) (b:=24201093120) (c:=24201216000) (lo:=1058592893) (mid:=1058598073) (hi:=1058603206) (u:=5180) (v:=5133) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201296706=1058606600 :=
  positive_midpoint (a:=24201216000) (b:=24201296706) (c:=24201338880) (lo:=1058603206) (mid:=1058606600) (hi:=1058608360) (u:=3394) (v:=1760) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201530989=1058616437 :=
  positive_midpoint (a:=24201338880) (b:=24201530989) (c:=24201707520) (lo:=1058608360) (mid:=1058616437) (hi:=1058623816) (u:=8077) (v:=7379) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201461760=1058613528 :=
  positive_midpoint (a:=24201338880) (b:=24201461760) (c:=24201530989) (lo:=1058608360) (mid:=1058613528) (hi:=1058616437) (u:=5168) (v:=2909) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201584640=1058618681 :=
  positive_midpoint (a:=24201530989) (b:=24201584640) (c:=24201707520) (lo:=1058616437) (mid:=1058618681) (hi:=1058623816) (u:=2244) (v:=5135) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202199040=1058644282 :=
  positive_midpoint (a:=24201707520) (b:=24202199040) (c:=24202567680) (lo:=1058623816) (mid:=1058644282) (hi:=1058659775) (u:=20466) (v:=15493) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201953280=1058634103 :=
  positive_midpoint (a:=24201707520) (b:=24201953280) (c:=24202199040) (lo:=1058623816) (mid:=1058634103) (hi:=1058644282) (u:=10287) (v:=10179) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24201830400=1058628920 :=
  positive_midpoint (a:=24201707520) (b:=24201830400) (c:=24201953280) (lo:=1058623816) (mid:=1058628920) (hi:=1058634103) (u:=5104) (v:=5183) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202076160=1058639143 :=
  positive_midpoint (a:=24201953280) (b:=24202076160) (c:=24202199040) (lo:=1058634103) (mid:=1058639143) (hi:=1058644282) (u:=5040) (v:=5139) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202351017=1058650662 :=
  positive_midpoint (a:=24202199040) (b:=24202351017) (c:=24202567680) (lo:=1058644282) (mid:=1058650662) (hi:=1058659775) (u:=6380) (v:=9113) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202321920=1058649385 :=
  positive_midpoint (a:=24202199040) (b:=24202321920) (c:=24202351017) (lo:=1058644282) (mid:=1058649385) (hi:=1058650662) (u:=5103) (v:=1277) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202444800=1058654570 :=
  positive_midpoint (a:=24202351017) (b:=24202444800) (c:=24202567680) (lo:=1058650662) (mid:=1058654570) (hi:=1058659775) (u:=3908) (v:=5205) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203427840=1058695718 :=
  positive_midpoint (a:=24202567680) (b:=24203427840) (c:=24204288000) (lo:=1058659775) (mid:=1058695718) (hi:=1058731649) (u:=35943) (v:=35931) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203059200=1058680292 :=
  positive_midpoint (a:=24202567680) (b:=24203059200) (c:=24203427840) (lo:=1058659775) (mid:=1058680292) (hi:=1058695718) (u:=20517) (v:=15426) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202813440=1058669994 :=
  positive_midpoint (a:=24202567680) (b:=24202813440) (c:=24203059200) (lo:=1058659775) (mid:=1058669994) (hi:=1058680292) (u:=10219) (v:=10298) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202690560=1058664880 :=
  positive_midpoint (a:=24202567680) (b:=24202690560) (c:=24202813440) (lo:=1058659775) (mid:=1058664880) (hi:=1058669994) (u:=5105) (v:=5114) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24202936320=1058675119 :=
  positive_midpoint (a:=24202813440) (b:=24202936320) (c:=24203059200) (lo:=1058669994) (mid:=1058675119) (hi:=1058680292) (u:=5125) (v:=5173) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203288259=1058689924 :=
  positive_midpoint (a:=24203059200) (b:=24203288259) (c:=24203427840) (lo:=1058680292) (mid:=1058689924) (hi:=1058695718) (u:=9632) (v:=5794) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203182080=1058685513 :=
  positive_midpoint (a:=24203059200) (b:=24203182080) (c:=24203288259) (lo:=1058680292) (mid:=1058685513) (hi:=1058689924) (u:=5221) (v:=4411) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203304960=1058690584 :=
  positive_midpoint (a:=24203288259) (b:=24203304960) (c:=24203427840) (lo:=1058689924) (mid:=1058690584) (hi:=1058695718) (u:=660) (v:=5134) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203796480=1058711073 :=
  positive_midpoint (a:=24203427840) (b:=24203796480) (c:=24204288000) (lo:=1058695718) (mid:=1058711073) (hi:=1058731649) (u:=15355) (v:=20576) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203673600=1058705929 :=
  positive_midpoint (a:=24203427840) (b:=24203673600) (c:=24203796480) (lo:=1058695718) (mid:=1058705929) (hi:=1058711073) (u:=10211) (v:=5144) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203550720=1058700829 :=
  positive_midpoint (a:=24203427840) (b:=24203550720) (c:=24203673600) (lo:=1058695718) (mid:=1058700829) (hi:=1058705929) (u:=5111) (v:=5100) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203756908=1058709425 :=
  positive_midpoint (a:=24203673600) (b:=24203756908) (c:=24203796480) (lo:=1058705929) (mid:=1058709425) (hi:=1058711073) (u:=3496) (v:=1648) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204042240=1058721417 :=
  positive_midpoint (a:=24203796480) (b:=24204042240) (c:=24204288000) (lo:=1058711073) (mid:=1058721417) (hi:=1058731649) (u:=10344) (v:=10232) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24203919360=1058716263 :=
  positive_midpoint (a:=24203796480) (b:=24203919360) (c:=24204042240) (lo:=1058711073) (mid:=1058716263) (hi:=1058721417) (u:=5190) (v:=5154) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204165120=1058726532 :=
  positive_midpoint (a:=24204042240) (b:=24204165120) (c:=24204288000) (lo:=1058721417) (mid:=1058726532) (hi:=1058731649) (u:=5115) (v:=5117) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205885440=1058798309 :=
  positive_midpoint (a:=24204288000) (b:=24205885440) (c:=24207605760) (lo:=1058731649) (mid:=1058798309) (hi:=1058870590) (u:=66660) (v:=72281) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205025280=1058762413 :=
  positive_midpoint (a:=24204288000) (b:=24205025280) (c:=24205885440) (lo:=1058731649) (mid:=1058762413) (hi:=1058798309) (u:=30764) (v:=35896) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204694259=1058748582 :=
  positive_midpoint (a:=24204288000) (b:=24204694259) (c:=24205025280) (lo:=1058731649) (mid:=1058748582) (hi:=1058762413) (u:=16933) (v:=13831) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204533760=1058741812 :=
  positive_midpoint (a:=24204288000) (b:=24204533760) (c:=24204694259) (lo:=1058731649) (mid:=1058741812) (hi:=1058748582) (u:=10163) (v:=6770) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204410880=1058736744 :=
  positive_midpoint (a:=24204288000) (b:=24204410880) (c:=24204533760) (lo:=1058731649) (mid:=1058736744) (hi:=1058741812) (u:=5095) (v:=5068) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204656640=1058746949 :=
  positive_midpoint (a:=24204533760) (b:=24204656640) (c:=24204694259) (lo:=1058741812) (mid:=1058746949) (hi:=1058748582) (u:=5137) (v:=1633) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204811433=1058753478 :=
  positive_midpoint (a:=24204694259) (b:=24204811433) (c:=24205025280) (lo:=1058748582) (mid:=1058753478) (hi:=1058762413) (u:=4896) (v:=8935) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204779520=1058752144 :=
  positive_midpoint (a:=24204694259) (b:=24204779520) (c:=24204811433) (lo:=1058748582) (mid:=1058752144) (hi:=1058753478) (u:=3562) (v:=1334) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24204902400=1058757233 :=
  positive_midpoint (a:=24204811433) (b:=24204902400) (c:=24205025280) (lo:=1058753478) (mid:=1058757233) (hi:=1058762413) (u:=3755) (v:=5180) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205514501=1058782758 :=
  positive_midpoint (a:=24205025280) (b:=24205514501) (c:=24205885440) (lo:=1058762413) (mid:=1058782758) (hi:=1058798309) (u:=20345) (v:=15551) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205271040=1058772667 :=
  positive_midpoint (a:=24205025280) (b:=24205271040) (c:=24205514501) (lo:=1058762413) (mid:=1058772667) (hi:=1058782758) (u:=10254) (v:=10091) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205148160=1058767544 :=
  positive_midpoint (a:=24205025280) (b:=24205148160) (c:=24205271040) (lo:=1058762413) (mid:=1058767544) (hi:=1058772667) (u:=5131) (v:=5123) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205393920=1058777781 :=
  positive_midpoint (a:=24205271040) (b:=24205393920) (c:=24205514501) (lo:=1058772667) (mid:=1058777781) (hi:=1058782758) (u:=5114) (v:=4977) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205639680=1058787894 :=
  positive_midpoint (a:=24205514501) (b:=24205639680) (c:=24205885440) (lo:=1058782758) (mid:=1058787894) (hi:=1058798309) (u:=5136) (v:=10415) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205516800=1058782861 :=
  positive_midpoint (a:=24205514501) (b:=24205516800) (c:=24205639680) (lo:=1058782758) (mid:=1058782861) (hi:=1058787894) (u:=103) (v:=5033) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24205762560=1058793100 :=
  positive_midpoint (a:=24205639680) (b:=24205762560) (c:=24205885440) (lo:=1058787894) (mid:=1058793100) (hi:=1058798309) (u:=5206) (v:=5209) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206622720=1058829215 :=
  positive_midpoint (a:=24205885440) (b:=24206622720) (c:=24207605760) (lo:=1058798309) (mid:=1058829215) (hi:=1058870590) (u:=30906) (v:=41375) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206376960=1058818850 :=
  positive_midpoint (a:=24205885440) (b:=24206376960) (c:=24206622720) (lo:=1058798309) (mid:=1058818850) (hi:=1058829215) (u:=20541) (v:=10365) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206131200=1058808597 :=
  positive_midpoint (a:=24205885440) (b:=24206131200) (c:=24206376960) (lo:=1058798309) (mid:=1058808597) (hi:=1058818850) (u:=10288) (v:=10253) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206008320=1058803456 :=
  positive_midpoint (a:=24205885440) (b:=24206008320) (c:=24206131200) (lo:=1058798309) (mid:=1058803456) (hi:=1058808597) (u:=5147) (v:=5141) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206254080=1058813707 :=
  positive_midpoint (a:=24206131200) (b:=24206254080) (c:=24206376960) (lo:=1058808597) (mid:=1058813707) (hi:=1058818850) (u:=5110) (v:=5143) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206499840=1058824034 :=
  positive_midpoint (a:=24206376960) (b:=24206499840) (c:=24206622720) (lo:=1058818850) (mid:=1058824034) (hi:=1058829215) (u:=5184) (v:=5181) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206451988=1058822021 :=
  positive_midpoint (a:=24206376960) (b:=24206451988) (c:=24206499840) (lo:=1058818850) (mid:=1058822021) (hi:=1058824034) (u:=3171) (v:=2013) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206569179=1058827001 :=
  positive_midpoint (a:=24206499840) (b:=24206569179) (c:=24206622720) (lo:=1058824034) (mid:=1058827001) (hi:=1058829215) (u:=2967) (v:=2214) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207114240=1058849830 :=
  positive_midpoint (a:=24206622720) (b:=24207114240) (c:=24207605760) (lo:=1058829215) (mid:=1058849830) (hi:=1058870590) (u:=20615) (v:=20760) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206868480=1058839494 :=
  positive_midpoint (a:=24206622720) (b:=24206868480) (c:=24207114240) (lo:=1058829215) (mid:=1058839494) (hi:=1058849830) (u:=10279) (v:=10336) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206745600=1058834371 :=
  positive_midpoint (a:=24206622720) (b:=24206745600) (c:=24206868480) (lo:=1058829215) (mid:=1058834371) (hi:=1058839494) (u:=5156) (v:=5123) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24206991360=1058844657 :=
  positive_midpoint (a:=24206868480) (b:=24206991360) (c:=24207114240) (lo:=1058839494) (mid:=1058844657) (hi:=1058849830) (u:=5163) (v:=5173) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207360000=1058860195 :=
  positive_midpoint (a:=24207114240) (b:=24207360000) (c:=24207605760) (lo:=1058849830) (mid:=1058860195) (hi:=1058870590) (u:=10365) (v:=10395) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207237120=1058854982 :=
  positive_midpoint (a:=24207114240) (b:=24207237120) (c:=24207360000) (lo:=1058849830) (mid:=1058854982) (hi:=1058860195) (u:=5152) (v:=5213) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207482880=1058865294 :=
  positive_midpoint (a:=24207360000) (b:=24207482880) (c:=24207605760) (lo:=1058860195) (mid:=1058865294) (hi:=1058870590) (u:=5099) (v:=5296) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank413201FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24201296705:ℕ).primeCounting=1058606600 := c131 h0 h1
theorem rank413197FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24201530988:ℕ).primeCounting=1058616437 := c134 h0 h1
theorem rank413183FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24202351016:ℕ).primeCounting=1058650662 := c142 h0 h1
theorem rank413167FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24203288258:ℕ).primeCounting=1058689924 := c150 h0 h1
theorem rank413159FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24203756907:ℕ).primeCounting=1058709425 := c155 h0 h1
theorem rank413143FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24204694258:ℕ).primeCounting=1058748582 := c164 h0 h1
theorem rank413141FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24204811432:ℕ).primeCounting=1058753478 := c166 h0 h1
theorem rank413129FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24205514500:ℕ).primeCounting=1058782758 := c172 h0 h1
theorem rank413113FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24206451987:ℕ).primeCounting=1058822021 := c181 h0 h1
theorem rank413111FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24206569178:ℕ).primeCounting=1058827001 := c183 h0 h1
end ConfirmedCensus24186839040To24690155520
