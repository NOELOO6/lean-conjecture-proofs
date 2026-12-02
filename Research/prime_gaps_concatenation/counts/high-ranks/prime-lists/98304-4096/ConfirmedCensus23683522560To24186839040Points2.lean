module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23683522560To24186839040Boundaries
import ConfirmedCensus23683522560To24186839040Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23683522560To24186839040
theorem c160 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700234240=1037641042 :=
  positive_midpoint (a:=23696793600) (b:=23700234240) (c:=23703797760) (lo:=1037497270) (mid:=1037641042) (hi:=1037790154) (u:=143772) (v:=149112) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698391040=1037563975 :=
  positive_midpoint (a:=23696793600) (b:=23698391040) (c:=23700234240) (lo:=1037497270) (mid:=1037563975) (hi:=1037641042) (u:=66705) (v:=77067) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697530880=1037528099 :=
  positive_midpoint (a:=23696793600) (b:=23697530880) (c:=23698391040) (lo:=1037497270) (mid:=1037528099) (hi:=1037563975) (u:=30829) (v:=35876) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697162240=1037512644 :=
  positive_midpoint (a:=23696793600) (b:=23697162240) (c:=23697530880) (lo:=1037497270) (mid:=1037512644) (hi:=1037528099) (u:=15374) (v:=15455) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696916480=1037502352 :=
  positive_midpoint (a:=23696793600) (b:=23696916480) (c:=23697162240) (lo:=1037497270) (mid:=1037502352) (hi:=1037512644) (u:=5082) (v:=10292) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23696850926=1037499661 :=
  positive_midpoint (a:=23696793600) (b:=23696850926) (c:=23696916480) (lo:=1037497270) (mid:=1037499661) (hi:=1037502352) (u:=2391) (v:=2691) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697039360=1037507528 :=
  positive_midpoint (a:=23696916480) (b:=23697039360) (c:=23697162240) (lo:=1037502352) (mid:=1037507528) (hi:=1037512644) (u:=5176) (v:=5116) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697408000=1037522925 :=
  positive_midpoint (a:=23697162240) (b:=23697408000) (c:=23697530880) (lo:=1037512644) (mid:=1037522925) (hi:=1037528099) (u:=10281) (v:=5174) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697285120=1037517806 :=
  positive_midpoint (a:=23697162240) (b:=23697285120) (c:=23697408000) (lo:=1037512644) (mid:=1037517806) (hi:=1037522925) (u:=5162) (v:=5119) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697412480=1037523110 :=
  positive_midpoint (a:=23697408000) (b:=23697412480) (c:=23697530880) (lo:=1037522925) (mid:=1037523110) (hi:=1037528099) (u:=185) (v:=4989) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698022400=1037548632 :=
  positive_midpoint (a:=23697530880) (b:=23698022400) (c:=23698391040) (lo:=1037528099) (mid:=1037548632) (hi:=1037563975) (u:=20533) (v:=15343) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697776640=1037538370 :=
  positive_midpoint (a:=23697530880) (b:=23697776640) (c:=23698022400) (lo:=1037528099) (mid:=1037538370) (hi:=1037548632) (u:=10271) (v:=10262) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697653760=1037533258 :=
  positive_midpoint (a:=23697530880) (b:=23697653760) (c:=23697776640) (lo:=1037528099) (mid:=1037533258) (hi:=1037538370) (u:=5159) (v:=5112) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23697899520=1037543486 :=
  positive_midpoint (a:=23697776640) (b:=23697899520) (c:=23698022400) (lo:=1037538370) (mid:=1037543486) (hi:=1037548632) (u:=5116) (v:=5146) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698198700=1037556022 :=
  positive_midpoint (a:=23698022400) (b:=23698198700) (c:=23698391040) (lo:=1037548632) (mid:=1037556022) (hi:=1037563975) (u:=7390) (v:=7953) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698145280=1037553771 :=
  positive_midpoint (a:=23698022400) (b:=23698145280) (c:=23698198700) (lo:=1037548632) (mid:=1037553771) (hi:=1037556022) (u:=5139) (v:=2251) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698268160=1037558859 :=
  positive_midpoint (a:=23698198700) (b:=23698268160) (c:=23698391040) (lo:=1037556022) (mid:=1037558859) (hi:=1037563975) (u:=2837) (v:=5116) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699374080=1037605206 :=
  positive_midpoint (a:=23698391040) (b:=23699374080) (c:=23700234240) (lo:=1037563975) (mid:=1037605206) (hi:=1037641042) (u:=41231) (v:=35836) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698882560=1037584582 :=
  positive_midpoint (a:=23698391040) (b:=23698882560) (c:=23699374080) (lo:=1037563975) (mid:=1037584582) (hi:=1037605206) (u:=20607) (v:=20624) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698636800=1037574231 :=
  positive_midpoint (a:=23698391040) (b:=23698636800) (c:=23698882560) (lo:=1037563975) (mid:=1037574231) (hi:=1037584582) (u:=10256) (v:=10351) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698513920=1037569171 :=
  positive_midpoint (a:=23698391040) (b:=23698513920) (c:=23698636800) (lo:=1037563975) (mid:=1037569171) (hi:=1037574231) (u:=5196) (v:=5060) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23698759680=1037579413 :=
  positive_midpoint (a:=23698636800) (b:=23698759680) (c:=23698882560) (lo:=1037574231) (mid:=1037579413) (hi:=1037584582) (u:=5182) (v:=5169) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699128320=1037594883 :=
  positive_midpoint (a:=23698882560) (b:=23699128320) (c:=23699374080) (lo:=1037584582) (mid:=1037594883) (hi:=1037605206) (u:=10301) (v:=10323) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699005440=1037589794 :=
  positive_midpoint (a:=23698882560) (b:=23699005440) (c:=23699128320) (lo:=1037584582) (mid:=1037589794) (hi:=1037594883) (u:=5212) (v:=5089) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699251200=1037600101 :=
  positive_midpoint (a:=23699128320) (b:=23699251200) (c:=23699374080) (lo:=1037594883) (mid:=1037600101) (hi:=1037605206) (u:=5218) (v:=5105) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699865600=1037625739 :=
  positive_midpoint (a:=23699374080) (b:=23699865600) (c:=23700234240) (lo:=1037605206) (mid:=1037625739) (hi:=1037641042) (u:=20533) (v:=15303) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699619840=1037615497 :=
  positive_midpoint (a:=23699374080) (b:=23699619840) (c:=23699865600) (lo:=1037605206) (mid:=1037615497) (hi:=1037625739) (u:=10291) (v:=10242) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699496960=1037610345 :=
  positive_midpoint (a:=23699374080) (b:=23699496960) (c:=23699619840) (lo:=1037605206) (mid:=1037610345) (hi:=1037615497) (u:=5139) (v:=5152) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699742720=1037620604 :=
  positive_midpoint (a:=23699619840) (b:=23699742720) (c:=23699865600) (lo:=1037615497) (mid:=1037620604) (hi:=1037625739) (u:=5107) (v:=5135) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699988480=1037630831 :=
  positive_midpoint (a:=23699865600) (b:=23699988480) (c:=23700234240) (lo:=1037625739) (mid:=1037630831) (hi:=1037641042) (u:=5092) (v:=10211) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23699883634=1037626498 :=
  positive_midpoint (a:=23699865600) (b:=23699883634) (c:=23699988480) (lo:=1037625739) (mid:=1037626498) (hi:=1037630831) (u:=759) (v:=4333) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700111360=1037635856 :=
  positive_midpoint (a:=23699988480) (b:=23700111360) (c:=23700234240) (lo:=1037630831) (mid:=1037635856) (hi:=1037641042) (u:=5025) (v:=5186) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701954560=1037712905 :=
  positive_midpoint (a:=23700234240) (b:=23701954560) (c:=23703797760) (lo:=1037641042) (mid:=1037712905) (hi:=1037790154) (u:=71863) (v:=77249) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701217280=1037682088 :=
  positive_midpoint (a:=23700234240) (b:=23701217280) (c:=23701954560) (lo:=1037641042) (mid:=1037682088) (hi:=1037712905) (u:=41046) (v:=30817) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700725760=1037661607 :=
  positive_midpoint (a:=23700234240) (b:=23700725760) (c:=23701217280) (lo:=1037641042) (mid:=1037661607) (hi:=1037682088) (u:=20565) (v:=20481) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700480000=1037651305 :=
  positive_midpoint (a:=23700234240) (b:=23700480000) (c:=23700725760) (lo:=1037641042) (mid:=1037651305) (hi:=1037661607) (u:=10263) (v:=10302) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700357120=1037646205 :=
  positive_midpoint (a:=23700234240) (b:=23700357120) (c:=23700480000) (lo:=1037641042) (mid:=1037646205) (hi:=1037651305) (u:=5163) (v:=5100) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700602880=1037656490 :=
  positive_midpoint (a:=23700480000) (b:=23700602880) (c:=23700725760) (lo:=1037651305) (mid:=1037656490) (hi:=1037661607) (u:=5185) (v:=5117) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700971520=1037671797 :=
  positive_midpoint (a:=23700725760) (b:=23700971520) (c:=23701217280) (lo:=1037661607) (mid:=1037671797) (hi:=1037682088) (u:=10190) (v:=10291) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23700848640=1037666661 :=
  positive_midpoint (a:=23700725760) (b:=23700848640) (c:=23700971520) (lo:=1037661607) (mid:=1037666661) (hi:=1037671797) (u:=5054) (v:=5136) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701094400=1037676875 :=
  positive_midpoint (a:=23700971520) (b:=23701094400) (c:=23701217280) (lo:=1037671797) (mid:=1037676875) (hi:=1037682088) (u:=5078) (v:=5213) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701585920=1037697477 :=
  positive_midpoint (a:=23701217280) (b:=23701585920) (c:=23701954560) (lo:=1037682088) (mid:=1037697477) (hi:=1037712905) (u:=15389) (v:=15428) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701463040=1037692444 :=
  positive_midpoint (a:=23701217280) (b:=23701463040) (c:=23701585920) (lo:=1037682088) (mid:=1037692444) (hi:=1037697477) (u:=10356) (v:=5033) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701340160=1037687235 :=
  positive_midpoint (a:=23701217280) (b:=23701340160) (c:=23701463040) (lo:=1037682088) (mid:=1037687235) (hi:=1037692444) (u:=5147) (v:=5209) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701568807=1037696816 :=
  positive_midpoint (a:=23701463040) (b:=23701568807) (c:=23701585920) (lo:=1037692444) (mid:=1037696816) (hi:=1037697477) (u:=4372) (v:=661) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701831680=1037707786 :=
  positive_midpoint (a:=23701585920) (b:=23701831680) (c:=23701954560) (lo:=1037697477) (mid:=1037707786) (hi:=1037712905) (u:=10309) (v:=5119) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701708800=1037702665 :=
  positive_midpoint (a:=23701585920) (b:=23701708800) (c:=23701831680) (lo:=1037697477) (mid:=1037702665) (hi:=1037707786) (u:=5188) (v:=5121) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23701905871=1037710850 :=
  positive_midpoint (a:=23701831680) (b:=23701905871) (c:=23701954560) (lo:=1037707786) (mid:=1037710850) (hi:=1037712905) (u:=3064) (v:=2055) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702814720=1037748908 :=
  positive_midpoint (a:=23701954560) (b:=23702814720) (c:=23703797760) (lo:=1037712905) (mid:=1037748908) (hi:=1037790154) (u:=36003) (v:=41246) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702446080=1037733403 :=
  positive_midpoint (a:=23701954560) (b:=23702446080) (c:=23702814720) (lo:=1037712905) (mid:=1037733403) (hi:=1037748908) (u:=20498) (v:=15505) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702200320=1037723120 :=
  positive_midpoint (a:=23701954560) (b:=23702200320) (c:=23702446080) (lo:=1037712905) (mid:=1037723120) (hi:=1037733403) (u:=10215) (v:=10283) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702077440=1037718004 :=
  positive_midpoint (a:=23701954560) (b:=23702077440) (c:=23702200320) (lo:=1037712905) (mid:=1037718004) (hi:=1037723120) (u:=5099) (v:=5116) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702323200=1037728256 :=
  positive_midpoint (a:=23702200320) (b:=23702323200) (c:=23702446080) (lo:=1037723120) (mid:=1037728256) (hi:=1037733403) (u:=5136) (v:=5147) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702691840=1037743705 :=
  positive_midpoint (a:=23702446080) (b:=23702691840) (c:=23702814720) (lo:=1037733403) (mid:=1037743705) (hi:=1037748908) (u:=10302) (v:=5203) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702568960=1037738578 :=
  positive_midpoint (a:=23702446080) (b:=23702568960) (c:=23702691840) (lo:=1037733403) (mid:=1037738578) (hi:=1037743705) (u:=5175) (v:=5127) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702804753=1037748493 :=
  positive_midpoint (a:=23702691840) (b:=23702804753) (c:=23702814720) (lo:=1037743705) (mid:=1037748493) (hi:=1037748908) (u:=4788) (v:=415) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703306240=1037769467 :=
  positive_midpoint (a:=23702814720) (b:=23703306240) (c:=23703797760) (lo:=1037748908) (mid:=1037769467) (hi:=1037790154) (u:=20559) (v:=20687) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703060480=1037759224 :=
  positive_midpoint (a:=23702814720) (b:=23703060480) (c:=23703306240) (lo:=1037748908) (mid:=1037759224) (hi:=1037769467) (u:=10316) (v:=10243) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23702937600=1037754052 :=
  positive_midpoint (a:=23702814720) (b:=23702937600) (c:=23703060480) (lo:=1037748908) (mid:=1037754052) (hi:=1037759224) (u:=5144) (v:=5172) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703183360=1037764359 :=
  positive_midpoint (a:=23703060480) (b:=23703183360) (c:=23703306240) (lo:=1037759224) (mid:=1037764359) (hi:=1037769467) (u:=5135) (v:=5108) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703552000=1037779820 :=
  positive_midpoint (a:=23703306240) (b:=23703552000) (c:=23703797760) (lo:=1037769467) (mid:=1037779820) (hi:=1037790154) (u:=10353) (v:=10334) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703429120=1037774616 :=
  positive_midpoint (a:=23703306240) (b:=23703429120) (c:=23703552000) (lo:=1037769467) (mid:=1037774616) (hi:=1037779820) (u:=5149) (v:=5204) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : Nat.count Nat.Prime 23703674880=1037785000 :=
  positive_midpoint (a:=23703552000) (b:=23703674880) (c:=23703797760) (lo:=1037779820) (mid:=1037785000) (hi:=1037790154) (u:=5180) (v:=5154) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank421997FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23696850925:ℕ).primeCounting=1037499661 := c129 h0 h1
theorem rank421987FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23697412479:ℕ).primeCounting=1037523110 := c135 h0 h1
theorem rank421973FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23698198699:ℕ).primeCounting=1037556022 := c142 h0 h1
theorem rank421943FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23699883633:ℕ).primeCounting=1037626498 := c157 h0 h1
theorem rank421913FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23701568806:ℕ).primeCounting=1037696816 := c171 h0 h1
theorem rank421907FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23701905870:ℕ).primeCounting=1037710850 := c175 h0 h1
theorem rank421891FromCounts (h0 : Nat.count Nat.Prime 23683522560=1036941837) (h1 : Nat.count Nat.Prime 24186839040=1058002481) : (23702804752:ℕ).primeCounting=1037748493 := c183 h0 h1
end ConfirmedCensus23683522560To24186839040
