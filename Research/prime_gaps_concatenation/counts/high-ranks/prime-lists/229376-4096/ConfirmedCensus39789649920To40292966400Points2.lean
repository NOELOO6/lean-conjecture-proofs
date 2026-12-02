module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus39789649920To40292966400Boundaries
import ConfirmedCensus39789649920To40292966400Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus39789649920To40292966400
theorem c160 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808081920=1704092303 :=
  positive_midpoint (a:=39804395520) (b:=39808081920) (c:=39811522560) (lo:=1703941757) (mid:=1704092303) (hi:=1704233376) (u:=150546) (v:=141073) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806115840=1704011974 :=
  positive_midpoint (a:=39804395520) (b:=39806115840) (c:=39808081920) (lo:=1703941757) (mid:=1704011974) (hi:=1704092303) (u:=70217) (v:=80329) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805378560=1703982016 :=
  positive_midpoint (a:=39804395520) (b:=39805378560) (c:=39806115840) (lo:=1703941757) (mid:=1703982016) (hi:=1704011974) (u:=40259) (v:=29958) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39804887040=1703961899 :=
  positive_midpoint (a:=39804395520) (b:=39804887040) (c:=39805378560) (lo:=1703941757) (mid:=1703961899) (hi:=1703982016) (u:=20142) (v:=20117) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39804641280=1703951814 :=
  positive_midpoint (a:=39804395520) (b:=39804641280) (c:=39804887040) (lo:=1703941757) (mid:=1703951814) (hi:=1703961899) (u:=10057) (v:=10085) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39804518400=1703946836 :=
  positive_midpoint (a:=39804395520) (b:=39804518400) (c:=39804641280) (lo:=1703941757) (mid:=1703946836) (hi:=1703951814) (u:=5079) (v:=4978) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39804764160=1703956872 :=
  positive_midpoint (a:=39804641280) (b:=39804764160) (c:=39804887040) (lo:=1703951814) (mid:=1703956872) (hi:=1703961899) (u:=5058) (v:=5027) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805132800=1703971942 :=
  positive_midpoint (a:=39804887040) (b:=39805132800) (c:=39805378560) (lo:=1703961899) (mid:=1703971942) (hi:=1703982016) (u:=10043) (v:=10074) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805009920=1703966927 :=
  positive_midpoint (a:=39804887040) (b:=39805009920) (c:=39805132800) (lo:=1703961899) (mid:=1703966927) (hi:=1703971942) (u:=5028) (v:=5015) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805255680=1703976946 :=
  positive_midpoint (a:=39805132800) (b:=39805255680) (c:=39805378560) (lo:=1703971942) (mid:=1703976946) (hi:=1703982016) (u:=5004) (v:=5070) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805747200=1703997038 :=
  positive_midpoint (a:=39805378560) (b:=39805747200) (c:=39806115840) (lo:=1703982016) (mid:=1703997038) (hi:=1704011974) (u:=15022) (v:=14936) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805589501=1703990620 :=
  positive_midpoint (a:=39805378560) (b:=39805589501) (c:=39805747200) (lo:=1703982016) (mid:=1703990620) (hi:=1703997038) (u:=8604) (v:=6418) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805501440=1703987007 :=
  positive_midpoint (a:=39805378560) (b:=39805501440) (c:=39805589501) (lo:=1703982016) (mid:=1703987007) (hi:=1703990620) (u:=4991) (v:=3613) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805624320=1703992040 :=
  positive_midpoint (a:=39805589501) (b:=39805624320) (c:=39805747200) (lo:=1703990620) (mid:=1703992040) (hi:=1703997038) (u:=1420) (v:=4998) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805906401=1704003436 :=
  positive_midpoint (a:=39805747200) (b:=39805906401) (c:=39806115840) (lo:=1703997038) (mid:=1704003436) (hi:=1704011974) (u:=6398) (v:=8538) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805870080=1704001928 :=
  positive_midpoint (a:=39805747200) (b:=39805870080) (c:=39805906401) (lo:=1703997038) (mid:=1704001928) (hi:=1704003436) (u:=4890) (v:=1508) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39805992960=1704006934 :=
  positive_midpoint (a:=39805906401) (b:=39805992960) (c:=39806115840) (lo:=1704003436) (mid:=1704006934) (hi:=1704011974) (u:=3498) (v:=5040) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807098880=1704052031 :=
  positive_midpoint (a:=39806115840) (b:=39807098880) (c:=39808081920) (lo:=1704011974) (mid:=1704052031) (hi:=1704092303) (u:=40057) (v:=40272) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806607360=1704032031 :=
  positive_midpoint (a:=39806115840) (b:=39806607360) (c:=39807098880) (lo:=1704011974) (mid:=1704032031) (hi:=1704052031) (u:=20057) (v:=20000) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806361600=1704021960 :=
  positive_midpoint (a:=39806115840) (b:=39806361600) (c:=39806607360) (lo:=1704011974) (mid:=1704021960) (hi:=1704032031) (u:=9986) (v:=10071) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806238720=1704017008 :=
  positive_midpoint (a:=39806115840) (b:=39806238720) (c:=39806361600) (lo:=1704011974) (mid:=1704017008) (hi:=1704021960) (u:=5034) (v:=4952) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806484480=1704027024 :=
  positive_midpoint (a:=39806361600) (b:=39806484480) (c:=39806607360) (lo:=1704021960) (mid:=1704027024) (hi:=1704032031) (u:=5064) (v:=5007) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806853120=1704042042 :=
  positive_midpoint (a:=39806607360) (b:=39806853120) (c:=39807098880) (lo:=1704032031) (mid:=1704042042) (hi:=1704052031) (u:=10011) (v:=9989) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806730240=1704037029 :=
  positive_midpoint (a:=39806607360) (b:=39806730240) (c:=39806853120) (lo:=1704032031) (mid:=1704037029) (hi:=1704042042) (u:=4998) (v:=5013) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39806976000=1704046968 :=
  positive_midpoint (a:=39806853120) (b:=39806976000) (c:=39807098880) (lo:=1704042042) (mid:=1704046968) (hi:=1704052031) (u:=4926) (v:=5063) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807590400=1704072221 :=
  positive_midpoint (a:=39807098880) (b:=39807590400) (c:=39808081920) (lo:=1704052031) (mid:=1704072221) (hi:=1704092303) (u:=20190) (v:=20082) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807344640=1704062105 :=
  positive_midpoint (a:=39807098880) (b:=39807344640) (c:=39807590400) (lo:=1704052031) (mid:=1704062105) (hi:=1704072221) (u:=10074) (v:=10116) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807221760=1704057098 :=
  positive_midpoint (a:=39807098880) (b:=39807221760) (c:=39807344640) (lo:=1704052031) (mid:=1704057098) (hi:=1704062105) (u:=5067) (v:=5007) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807467520=1704067175 :=
  positive_midpoint (a:=39807344640) (b:=39807467520) (c:=39807590400) (lo:=1704062105) (mid:=1704067175) (hi:=1704072221) (u:=5070) (v:=5046) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807836160=1704082281 :=
  positive_midpoint (a:=39807590400) (b:=39807836160) (c:=39808081920) (lo:=1704072221) (mid:=1704082281) (hi:=1704092303) (u:=10060) (v:=10022) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807713280=1704077259 :=
  positive_midpoint (a:=39807590400) (b:=39807713280) (c:=39807836160) (lo:=1704072221) (mid:=1704077259) (hi:=1704082281) (u:=5038) (v:=5022) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39807959040=1704087293 :=
  positive_midpoint (a:=39807836160) (b:=39807959040) (c:=39808081920) (lo:=1704082281) (mid:=1704087293) (hi:=1704092303) (u:=5012) (v:=5010) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809679360=1704157651 :=
  positive_midpoint (a:=39808081920) (b:=39809679360) (c:=39811522560) (lo:=1704092303) (mid:=1704157651) (hi:=1704233376) (u:=65348) (v:=75725) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808819200=1704122399 :=
  positive_midpoint (a:=39808081920) (b:=39808819200) (c:=39809679360) (lo:=1704092303) (mid:=1704122399) (hi:=1704157651) (u:=30096) (v:=35252) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808450560=1704107386 :=
  positive_midpoint (a:=39808081920) (b:=39808450560) (c:=39808819200) (lo:=1704092303) (mid:=1704107386) (hi:=1704122399) (u:=15083) (v:=15013) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808327680=1704102350 :=
  positive_midpoint (a:=39808081920) (b:=39808327680) (c:=39808450560) (lo:=1704092303) (mid:=1704102350) (hi:=1704107386) (u:=10047) (v:=5036) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808204800=1704097296 :=
  positive_midpoint (a:=39808081920) (b:=39808204800) (c:=39808327680) (lo:=1704092303) (mid:=1704097296) (hi:=1704102350) (u:=4993) (v:=5054) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808441779=1704107013 :=
  positive_midpoint (a:=39808327680) (b:=39808441779) (c:=39808450560) (lo:=1704102350) (mid:=1704107013) (hi:=1704107386) (u:=4663) (v:=373) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808696320=1704117321 :=
  positive_midpoint (a:=39808450560) (b:=39808696320) (c:=39808819200) (lo:=1704107386) (mid:=1704117321) (hi:=1704122399) (u:=9935) (v:=5078) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808573440=1704112297 :=
  positive_midpoint (a:=39808450560) (b:=39808573440) (c:=39808696320) (lo:=1704107386) (mid:=1704112297) (hi:=1704117321) (u:=4911) (v:=5024) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808758724=1704119894 :=
  positive_midpoint (a:=39808696320) (b:=39808758724) (c:=39808819200) (lo:=1704117321) (mid:=1704119894) (hi:=1704122399) (u:=2573) (v:=2505) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809310720=1704142515 :=
  positive_midpoint (a:=39808819200) (b:=39809310720) (c:=39809679360) (lo:=1704122399) (mid:=1704142515) (hi:=1704157651) (u:=20116) (v:=15136) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809064960=1704132562 :=
  positive_midpoint (a:=39808819200) (b:=39809064960) (c:=39809310720) (lo:=1704122399) (mid:=1704132562) (hi:=1704142515) (u:=10163) (v:=9953) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39808942080=1704127462 :=
  positive_midpoint (a:=39808819200) (b:=39808942080) (c:=39809064960) (lo:=1704122399) (mid:=1704127462) (hi:=1704132562) (u:=5063) (v:=5100) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809187840=1704137510 :=
  positive_midpoint (a:=39809064960) (b:=39809187840) (c:=39809310720) (lo:=1704132562) (mid:=1704137510) (hi:=1704142515) (u:=4948) (v:=5005) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809433600=1704147585 :=
  positive_midpoint (a:=39809310720) (b:=39809433600) (c:=39809679360) (lo:=1704142515) (mid:=1704147585) (hi:=1704157651) (u:=5070) (v:=10066) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809392629=1704145906 :=
  positive_midpoint (a:=39809310720) (b:=39809392629) (c:=39809433600) (lo:=1704142515) (mid:=1704145906) (hi:=1704147585) (u:=3391) (v:=1679) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809556480=1704152615 :=
  positive_midpoint (a:=39809433600) (b:=39809556480) (c:=39809679360) (lo:=1704147585) (mid:=1704152615) (hi:=1704157651) (u:=5030) (v:=5036) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810539520=1704193006 :=
  positive_midpoint (a:=39809679360) (b:=39810539520) (c:=39811522560) (lo:=1704157651) (mid:=1704193006) (hi:=1704233376) (u:=35355) (v:=40370) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810170880=1704177875 :=
  positive_midpoint (a:=39809679360) (b:=39810170880) (c:=39810539520) (lo:=1704157651) (mid:=1704177875) (hi:=1704193006) (u:=20224) (v:=15131) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809925120=1704167782 :=
  positive_midpoint (a:=39809679360) (b:=39809925120) (c:=39810170880) (lo:=1704157651) (mid:=1704167782) (hi:=1704177875) (u:=10131) (v:=10093) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39809802240=1704162766 :=
  positive_midpoint (a:=39809679360) (b:=39809802240) (c:=39809925120) (lo:=1704157651) (mid:=1704162766) (hi:=1704167782) (u:=5115) (v:=5016) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810048000=1704172832 :=
  positive_midpoint (a:=39809925120) (b:=39810048000) (c:=39810170880) (lo:=1704167782) (mid:=1704172832) (hi:=1704177875) (u:=5050) (v:=5043) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810343524=1704185004 :=
  positive_midpoint (a:=39810170880) (b:=39810343524) (c:=39810539520) (lo:=1704177875) (mid:=1704185004) (hi:=1704193006) (u:=7129) (v:=8002) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810293760=1704182976 :=
  positive_midpoint (a:=39810170880) (b:=39810293760) (c:=39810343524) (lo:=1704177875) (mid:=1704182976) (hi:=1704185004) (u:=5101) (v:=2028) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810416640=1704187959 :=
  positive_midpoint (a:=39810343524) (b:=39810416640) (c:=39810539520) (lo:=1704185004) (mid:=1704187959) (hi:=1704193006) (u:=2955) (v:=5047) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39811031040=1704213297 :=
  positive_midpoint (a:=39810539520) (b:=39811031040) (c:=39811522560) (lo:=1704193006) (mid:=1704213297) (hi:=1704233376) (u:=20291) (v:=20079) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810785280=1704203109 :=
  positive_midpoint (a:=39810539520) (b:=39810785280) (c:=39811031040) (lo:=1704193006) (mid:=1704203109) (hi:=1704213297) (u:=10103) (v:=10188) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810662400=1704198081 :=
  positive_midpoint (a:=39810539520) (b:=39810662400) (c:=39810785280) (lo:=1704193006) (mid:=1704198081) (hi:=1704203109) (u:=5075) (v:=5028) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39810908160=1704208193 :=
  positive_midpoint (a:=39810785280) (b:=39810908160) (c:=39811031040) (lo:=1704203109) (mid:=1704208193) (hi:=1704213297) (u:=5084) (v:=5104) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39811276800=1704223299 :=
  positive_midpoint (a:=39811031040) (b:=39811276800) (c:=39811522560) (lo:=1704213297) (mid:=1704223299) (hi:=1704233376) (u:=10002) (v:=10077) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39811153920=1704218316 :=
  positive_midpoint (a:=39811031040) (b:=39811153920) (c:=39811276800) (lo:=1704213297) (mid:=1704218316) (hi:=1704223299) (u:=5019) (v:=4983) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : Nat.count Nat.Prime 39811399680=1704228388 :=
  positive_midpoint (a:=39811276800) (b:=39811399680) (c:=39811522560) (lo:=1704223299) (mid:=1704228388) (hi:=1704233376) (u:=5089) (v:=4988) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank251221FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39805589500:ℕ).primeCounting=1703990620 := c138 h0 h1
theorem rank251219FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39805906400:ℕ).primeCounting=1704003436 := c142 h0 h1
theorem rank251203FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39808441778:ℕ).primeCounting=1704107013 := c163 h0 h1
theorem rank251201FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39808758723:ℕ).primeCounting=1704119894 := c167 h0 h1
theorem rank251197FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39809392628:ℕ).primeCounting=1704145906 := c173 h0 h1
theorem rank251191FromCounts (h0 : Nat.count Nat.Prime 39789649920=1703337333) (h1 : Nat.count Nat.Prime 40292966400=1723953703) : (39810343523:ℕ).primeCounting=1704185004 := c182 h0 h1
end ConfirmedCensus39789649920To40292966400
