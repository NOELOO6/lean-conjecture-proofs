module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24690155520To25193472000Boundaries
import ConfirmedCensus24690155520To25193472000Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24690155520To25193472000
theorem c160 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707604480=1079771755 :=
  positive_midpoint (a:=24704040960) (b:=24707604480) (c:=24711168000) (lo:=1079622871) (mid:=1079771755) (hi:=1079920565) (u:=148884) (v:=148810) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705638400=1079689480 :=
  positive_midpoint (a:=24704040960) (b:=24705638400) (c:=24707604480) (lo:=1079622871) (mid:=1079689480) (hi:=1079771755) (u:=66609) (v:=82275) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704838937=1079656190 :=
  positive_midpoint (a:=24704040960) (b:=24704838937) (c:=24705638400) (lo:=1079622871) (mid:=1079656190) (hi:=1079689480) (u:=33319) (v:=33290) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704532480=1079643481 :=
  positive_midpoint (a:=24704040960) (b:=24704532480) (c:=24704838937) (lo:=1079622871) (mid:=1079643481) (hi:=1079656190) (u:=20610) (v:=12709) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704286720=1079633202 :=
  positive_midpoint (a:=24704040960) (b:=24704286720) (c:=24704532480) (lo:=1079622871) (mid:=1079633202) (hi:=1079643481) (u:=10331) (v:=10279) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704163840=1079628028 :=
  positive_midpoint (a:=24704040960) (b:=24704163840) (c:=24704286720) (lo:=1079622871) (mid:=1079628028) (hi:=1079633202) (u:=5157) (v:=5174) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704409600=1079638386 :=
  positive_midpoint (a:=24704286720) (b:=24704409600) (c:=24704532480) (lo:=1079633202) (mid:=1079638386) (hi:=1079643481) (u:=5184) (v:=5095) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704655360=1079648555 :=
  positive_midpoint (a:=24704532480) (b:=24704655360) (c:=24704838937) (lo:=1079643481) (mid:=1079648555) (hi:=1079656190) (u:=5074) (v:=7635) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704594808=1079646071 :=
  positive_midpoint (a:=24704532480) (b:=24704594808) (c:=24704655360) (lo:=1079643481) (mid:=1079646071) (hi:=1079648555) (u:=2590) (v:=2484) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704778240=1079653687 :=
  positive_midpoint (a:=24704655360) (b:=24704778240) (c:=24704838937) (lo:=1079648555) (mid:=1079653687) (hi:=1079656190) (u:=5132) (v:=2503) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705205140=1079671477 :=
  positive_midpoint (a:=24704838937) (b:=24705205140) (c:=24705638400) (lo:=1079656190) (mid:=1079671477) (hi:=1079689480) (u:=15287) (v:=18003) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705024000=1079663898 :=
  positive_midpoint (a:=24704838937) (b:=24705024000) (c:=24705205140) (lo:=1079656190) (mid:=1079663898) (hi:=1079671477) (u:=7708) (v:=7579) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24704901120=1079658839 :=
  positive_midpoint (a:=24704838937) (b:=24704901120) (c:=24705024000) (lo:=1079656190) (mid:=1079658839) (hi:=1079663898) (u:=2649) (v:=5059) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705146880=1079669046 :=
  positive_midpoint (a:=24705024000) (b:=24705146880) (c:=24705205140) (lo:=1079663898) (mid:=1079669046) (hi:=1079671477) (u:=5148) (v:=2431) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705392640=1079679261 :=
  positive_midpoint (a:=24705205140) (b:=24705392640) (c:=24705638400) (lo:=1079671477) (mid:=1079679261) (hi:=1079689480) (u:=7784) (v:=10219) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705269760=1079674137 :=
  positive_midpoint (a:=24705205140) (b:=24705269760) (c:=24705392640) (lo:=1079671477) (mid:=1079674137) (hi:=1079679261) (u:=2660) (v:=5124) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705515520=1079684379 :=
  positive_midpoint (a:=24705392640) (b:=24705515520) (c:=24705638400) (lo:=1079679261) (mid:=1079684379) (hi:=1079689480) (u:=5118) (v:=5101) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706621440=1079730654 :=
  positive_midpoint (a:=24705638400) (b:=24706621440) (c:=24707604480) (lo:=1079689480) (mid:=1079730654) (hi:=1079771755) (u:=41174) (v:=41101) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706129920=1079710044 :=
  positive_midpoint (a:=24705638400) (b:=24706129920) (c:=24706621440) (lo:=1079689480) (mid:=1079710044) (hi:=1079730654) (u:=20564) (v:=20610) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705884160=1079699771 :=
  positive_midpoint (a:=24705638400) (b:=24705884160) (c:=24706129920) (lo:=1079689480) (mid:=1079699771) (hi:=1079710044) (u:=10291) (v:=10273) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24705761280=1079694624 :=
  positive_midpoint (a:=24705638400) (b:=24705761280) (c:=24705884160) (lo:=1079689480) (mid:=1079694624) (hi:=1079699771) (u:=5144) (v:=5147) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706007040=1079704928 :=
  positive_midpoint (a:=24705884160) (b:=24706007040) (c:=24706129920) (lo:=1079699771) (mid:=1079704928) (hi:=1079710044) (u:=5157) (v:=5116) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706375680=1079720290 :=
  positive_midpoint (a:=24706129920) (b:=24706375680) (c:=24706621440) (lo:=1079710044) (mid:=1079720290) (hi:=1079730654) (u:=10246) (v:=10364) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706252800=1079715165 :=
  positive_midpoint (a:=24706129920) (b:=24706252800) (c:=24706375680) (lo:=1079710044) (mid:=1079715165) (hi:=1079720290) (u:=5121) (v:=5125) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706498560=1079725487 :=
  positive_midpoint (a:=24706375680) (b:=24706498560) (c:=24706621440) (lo:=1079720290) (mid:=1079725487) (hi:=1079730654) (u:=5197) (v:=5167) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707112960=1079751103 :=
  positive_midpoint (a:=24706621440) (b:=24707112960) (c:=24707604480) (lo:=1079730654) (mid:=1079751103) (hi:=1079771755) (u:=20449) (v:=20652) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706867200=1079740890 :=
  positive_midpoint (a:=24706621440) (b:=24706867200) (c:=24707112960) (lo:=1079730654) (mid:=1079740890) (hi:=1079751103) (u:=10236) (v:=10213) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706744320=1079735765 :=
  positive_midpoint (a:=24706621440) (b:=24706744320) (c:=24706867200) (lo:=1079730654) (mid:=1079735765) (hi:=1079740890) (u:=5111) (v:=5125) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24706990080=1079745960 :=
  positive_midpoint (a:=24706867200) (b:=24706990080) (c:=24707112960) (lo:=1079740890) (mid:=1079745960) (hi:=1079751103) (u:=5070) (v:=5143) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707358720=1079761363 :=
  positive_midpoint (a:=24707112960) (b:=24707358720) (c:=24707604480) (lo:=1079751103) (mid:=1079761363) (hi:=1079771755) (u:=10260) (v:=10392) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707235840=1079756249 :=
  positive_midpoint (a:=24707112960) (b:=24707235840) (c:=24707358720) (lo:=1079751103) (mid:=1079756249) (hi:=1079761363) (u:=5146) (v:=5114) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707481600=1079766604 :=
  positive_midpoint (a:=24707358720) (b:=24707481600) (c:=24707604480) (lo:=1079761363) (mid:=1079766604) (hi:=1079771755) (u:=5241) (v:=5151) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709447680=1079848691 :=
  positive_midpoint (a:=24707604480) (b:=24709447680) (c:=24711168000) (lo:=1079771755) (mid:=1079848691) (hi:=1079920565) (u:=76936) (v:=71874) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708587520=1079812657 :=
  positive_midpoint (a:=24707604480) (b:=24708587520) (c:=24709447680) (lo:=1079771755) (mid:=1079812657) (hi:=1079848691) (u:=40902) (v:=36034) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708096000=1079792143 :=
  positive_midpoint (a:=24707604480) (b:=24708096000) (c:=24708587520) (lo:=1079771755) (mid:=1079792143) (hi:=1079812657) (u:=20388) (v:=20514) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707850240=1079781904 :=
  positive_midpoint (a:=24707604480) (b:=24707850240) (c:=24708096000) (lo:=1079771755) (mid:=1079781904) (hi:=1079792143) (u:=10149) (v:=10239) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707727360=1079776817 :=
  positive_midpoint (a:=24707604480) (b:=24707727360) (c:=24707850240) (lo:=1079771755) (mid:=1079776817) (hi:=1079781904) (u:=5062) (v:=5087) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24707973120=1079787034 :=
  positive_midpoint (a:=24707850240) (b:=24707973120) (c:=24708096000) (lo:=1079781904) (mid:=1079787034) (hi:=1079792143) (u:=5130) (v:=5109) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708341760=1079802380 :=
  positive_midpoint (a:=24708096000) (b:=24708341760) (c:=24708587520) (lo:=1079792143) (mid:=1079802380) (hi:=1079812657) (u:=10237) (v:=10277) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708218880=1079797237 :=
  positive_midpoint (a:=24708096000) (b:=24708218880) (c:=24708341760) (lo:=1079792143) (mid:=1079797237) (hi:=1079802380) (u:=5094) (v:=5143) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708464640=1079807520 :=
  positive_midpoint (a:=24708341760) (b:=24708464640) (c:=24708587520) (lo:=1079802380) (mid:=1079807520) (hi:=1079812657) (u:=5140) (v:=5137) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708956160=1079828080 :=
  positive_midpoint (a:=24708587520) (b:=24708956160) (c:=24709447680) (lo:=1079812657) (mid:=1079828080) (hi:=1079848691) (u:=15423) (v:=20611) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708833280=1079822902 :=
  positive_midpoint (a:=24708587520) (b:=24708833280) (c:=24708956160) (lo:=1079812657) (mid:=1079822902) (hi:=1079828080) (u:=10245) (v:=5178) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708710400=1079817793 :=
  positive_midpoint (a:=24708587520) (b:=24708710400) (c:=24708833280) (lo:=1079812657) (mid:=1079817793) (hi:=1079822902) (u:=5136) (v:=5109) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24708867766=1079824373 :=
  positive_midpoint (a:=24708833280) (b:=24708867766) (c:=24708956160) (lo:=1079822902) (mid:=1079824373) (hi:=1079828080) (u:=1471) (v:=3707) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709201920=1079838469 :=
  positive_midpoint (a:=24708956160) (b:=24709201920) (c:=24709447680) (lo:=1079828080) (mid:=1079838469) (hi:=1079848691) (u:=10389) (v:=10222) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709079040=1079833292 :=
  positive_midpoint (a:=24708956160) (b:=24709079040) (c:=24709201920) (lo:=1079828080) (mid:=1079833292) (hi:=1079838469) (u:=5212) (v:=5177) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709324800=1079843553 :=
  positive_midpoint (a:=24709201920) (b:=24709324800) (c:=24709447680) (lo:=1079838469) (mid:=1079843553) (hi:=1079848691) (u:=5084) (v:=5138) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710184960=1079879608 :=
  positive_midpoint (a:=24709447680) (b:=24710184960) (c:=24711168000) (lo:=1079848691) (mid:=1079879608) (hi:=1079920565) (u:=30917) (v:=40957) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709816320=1079864231 :=
  positive_midpoint (a:=24709447680) (b:=24709816320) (c:=24710184960) (lo:=1079848691) (mid:=1079864231) (hi:=1079879608) (u:=15540) (v:=15377) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709693440=1079858963 :=
  positive_midpoint (a:=24709447680) (b:=24709693440) (c:=24709816320) (lo:=1079848691) (mid:=1079858963) (hi:=1079864231) (u:=10272) (v:=5268) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709570560=1079853827 :=
  positive_midpoint (a:=24709447680) (b:=24709570560) (c:=24709693440) (lo:=1079848691) (mid:=1079853827) (hi:=1079858963) (u:=5136) (v:=5136) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709722535=1079860188 :=
  positive_midpoint (a:=24709693440) (b:=24709722535) (c:=24709816320) (lo:=1079858963) (mid:=1079860188) (hi:=1079864231) (u:=1225) (v:=4043) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710062080=1079874451 :=
  positive_midpoint (a:=24709816320) (b:=24710062080) (c:=24710184960) (lo:=1079864231) (mid:=1079874451) (hi:=1079879608) (u:=10220) (v:=5157) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24709939200=1079869320 :=
  positive_midpoint (a:=24709816320) (b:=24709939200) (c:=24710062080) (lo:=1079864231) (mid:=1079869320) (hi:=1079874451) (u:=5089) (v:=5131) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710088883=1079875555 :=
  positive_midpoint (a:=24710062080) (b:=24710088883) (c:=24710184960) (lo:=1079874451) (mid:=1079875555) (hi:=1079879608) (u:=1104) (v:=4053) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710676480=1079900193 :=
  positive_midpoint (a:=24710184960) (b:=24710676480) (c:=24711168000) (lo:=1079879608) (mid:=1079900193) (hi:=1079920565) (u:=20585) (v:=20372) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710430720=1079889812 :=
  positive_midpoint (a:=24710184960) (b:=24710430720) (c:=24710676480) (lo:=1079879608) (mid:=1079889812) (hi:=1079900193) (u:=10204) (v:=10381) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710307840=1079884758 :=
  positive_midpoint (a:=24710184960) (b:=24710307840) (c:=24710430720) (lo:=1079879608) (mid:=1079884758) (hi:=1079889812) (u:=5150) (v:=5054) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710553600=1079894999 :=
  positive_midpoint (a:=24710430720) (b:=24710553600) (c:=24710676480) (lo:=1079889812) (mid:=1079894999) (hi:=1079900193) (u:=5187) (v:=5194) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710922240=1079910419 :=
  positive_midpoint (a:=24710676480) (b:=24710922240) (c:=24711168000) (lo:=1079900193) (mid:=1079910419) (hi:=1079920565) (u:=10226) (v:=10146) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24710799360=1079905272 :=
  positive_midpoint (a:=24710676480) (b:=24710799360) (c:=24710922240) (lo:=1079900193) (mid:=1079905272) (hi:=1079910419) (u:=5079) (v:=5147) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711045120=1079915480 :=
  positive_midpoint (a:=24710922240) (b:=24711045120) (c:=24711168000) (lo:=1079910419) (mid:=1079915480) (hi:=1079920565) (u:=5061) (v:=5085) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank404783FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24704594807:ℕ).primeCounting=1079646071 := c133 h0 h1
theorem rank404779FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24704838936:ℕ).primeCounting=1079656190 := c136 h0 h1
theorem rank404773FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24705205139:ℕ).primeCounting=1079671477 := c140 h0 h1
theorem rank404713FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24708867765:ℕ).primeCounting=1079824373 := c171 h0 h1
theorem rank404699FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24709722534:ℕ).primeCounting=1079860188 := c179 h0 h1
theorem rank404693FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24710088882:ℕ).primeCounting=1079875555 := c183 h0 h1
end ConfirmedCensus24690155520To25193472000
