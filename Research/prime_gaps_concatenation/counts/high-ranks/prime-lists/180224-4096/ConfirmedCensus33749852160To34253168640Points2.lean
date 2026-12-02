module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus33749852160To34253168640Boundaries
import ConfirmedCensus33749852160To34253168640Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus33749852160To34253168640
theorem c160 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767915520=1455802411 :=
  positive_midpoint (a:=33764106240) (b:=33767915520) (c:=33771479040) (lo:=1455645613) (mid:=1455802411) (hi:=1455949544) (u:=156798) (v:=147133) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765949440=1455721565 :=
  positive_midpoint (a:=33764106240) (b:=33765949440) (c:=33767915520) (lo:=1455645613) (mid:=1455721565) (hi:=1455802411) (u:=75952) (v:=80846) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765089280=1455686164 :=
  positive_midpoint (a:=33764106240) (b:=33765089280) (c:=33765949440) (lo:=1455645613) (mid:=1455686164) (hi:=1455721565) (u:=40551) (v:=35401) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764597760=1455665985 :=
  positive_midpoint (a:=33764106240) (b:=33764597760) (c:=33765089280) (lo:=1455645613) (mid:=1455665985) (hi:=1455686164) (u:=20372) (v:=20179) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764352000=1455655841 :=
  positive_midpoint (a:=33764106240) (b:=33764352000) (c:=33764597760) (lo:=1455645613) (mid:=1455655841) (hi:=1455665985) (u:=10228) (v:=10144) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764229120=1455650805 :=
  positive_midpoint (a:=33764106240) (b:=33764229120) (c:=33764352000) (lo:=1455645613) (mid:=1455650805) (hi:=1455655841) (u:=5192) (v:=5036) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764474880=1455660916 :=
  positive_midpoint (a:=33764352000) (b:=33764474880) (c:=33764597760) (lo:=1455655841) (mid:=1455660916) (hi:=1455665985) (u:=5075) (v:=5069) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764843520=1455676054 :=
  positive_midpoint (a:=33764597760) (b:=33764843520) (c:=33765089280) (lo:=1455665985) (mid:=1455676054) (hi:=1455686164) (u:=10069) (v:=10110) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764720640=1455671017 :=
  positive_midpoint (a:=33764597760) (b:=33764720640) (c:=33764843520) (lo:=1455665985) (mid:=1455671017) (hi:=1455676054) (u:=5032) (v:=5037) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33764966400=1455681161 :=
  positive_midpoint (a:=33764843520) (b:=33764966400) (c:=33765089280) (lo:=1455676054) (mid:=1455681161) (hi:=1455686164) (u:=5107) (v:=5003) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765580800=1455706421 :=
  positive_midpoint (a:=33765089280) (b:=33765580800) (c:=33765949440) (lo:=1455686164) (mid:=1455706421) (hi:=1455721565) (u:=20257) (v:=15144) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765335040=1455696303 :=
  positive_midpoint (a:=33765089280) (b:=33765335040) (c:=33765580800) (lo:=1455686164) (mid:=1455696303) (hi:=1455706421) (u:=10139) (v:=10118) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765212160=1455691308 :=
  positive_midpoint (a:=33765089280) (b:=33765212160) (c:=33765335040) (lo:=1455686164) (mid:=1455691308) (hi:=1455696303) (u:=5144) (v:=4995) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765457920=1455701324 :=
  positive_midpoint (a:=33765335040) (b:=33765457920) (c:=33765580800) (lo:=1455696303) (mid:=1455701324) (hi:=1455706421) (u:=5021) (v:=5097) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765703680=1455711489 :=
  positive_midpoint (a:=33765580800) (b:=33765703680) (c:=33765949440) (lo:=1455706421) (mid:=1455711489) (hi:=1455721565) (u:=5068) (v:=10076) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765646157=1455709101 :=
  positive_midpoint (a:=33765580800) (b:=33765646157) (c:=33765703680) (lo:=1455706421) (mid:=1455709101) (hi:=1455711489) (u:=2680) (v:=2388) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33765826560=1455716551 :=
  positive_midpoint (a:=33765703680) (b:=33765826560) (c:=33765949440) (lo:=1455711489) (mid:=1455716551) (hi:=1455721565) (u:=5062) (v:=5014) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766932480=1455761977 :=
  positive_midpoint (a:=33765949440) (b:=33766932480) (c:=33767915520) (lo:=1455721565) (mid:=1455761977) (hi:=1455802411) (u:=40412) (v:=40434) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766440960=1455741797 :=
  positive_midpoint (a:=33765949440) (b:=33766440960) (c:=33766932480) (lo:=1455721565) (mid:=1455741797) (hi:=1455761977) (u:=20232) (v:=20180) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766195200=1455731653 :=
  positive_midpoint (a:=33765949440) (b:=33766195200) (c:=33766440960) (lo:=1455721565) (mid:=1455731653) (hi:=1455741797) (u:=10088) (v:=10144) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766072320=1455726637 :=
  positive_midpoint (a:=33765949440) (b:=33766072320) (c:=33766195200) (lo:=1455721565) (mid:=1455726637) (hi:=1455731653) (u:=5072) (v:=5016) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766318080=1455736700 :=
  positive_midpoint (a:=33766195200) (b:=33766318080) (c:=33766440960) (lo:=1455731653) (mid:=1455736700) (hi:=1455741797) (u:=5047) (v:=5097) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766686720=1455751883 :=
  positive_midpoint (a:=33766440960) (b:=33766686720) (c:=33766932480) (lo:=1455741797) (mid:=1455751883) (hi:=1455761977) (u:=10086) (v:=10094) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766563840=1455746800 :=
  positive_midpoint (a:=33766440960) (b:=33766563840) (c:=33766686720) (lo:=1455741797) (mid:=1455746800) (hi:=1455751883) (u:=5003) (v:=5083) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33766809600=1455756967 :=
  positive_midpoint (a:=33766686720) (b:=33766809600) (c:=33766932480) (lo:=1455751883) (mid:=1455756967) (hi:=1455761977) (u:=5084) (v:=5010) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767424000=1455782248 :=
  positive_midpoint (a:=33766932480) (b:=33767424000) (c:=33767915520) (lo:=1455761977) (mid:=1455782248) (hi:=1455802411) (u:=20271) (v:=20163) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767178240=1455772093 :=
  positive_midpoint (a:=33766932480) (b:=33767178240) (c:=33767424000) (lo:=1455761977) (mid:=1455772093) (hi:=1455782248) (u:=10116) (v:=10155) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767055360=1455767017 :=
  positive_midpoint (a:=33766932480) (b:=33767055360) (c:=33767178240) (lo:=1455761977) (mid:=1455767017) (hi:=1455772093) (u:=5040) (v:=5076) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767301120=1455777153 :=
  positive_midpoint (a:=33767178240) (b:=33767301120) (c:=33767424000) (lo:=1455772093) (mid:=1455777153) (hi:=1455782248) (u:=5060) (v:=5095) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767669760=1455792282 :=
  positive_midpoint (a:=33767424000) (b:=33767669760) (c:=33767915520) (lo:=1455782248) (mid:=1455792282) (hi:=1455802411) (u:=10034) (v:=10129) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767546880=1455787206 :=
  positive_midpoint (a:=33767424000) (b:=33767546880) (c:=33767669760) (lo:=1455782248) (mid:=1455787206) (hi:=1455792282) (u:=4958) (v:=5076) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33767792640=1455797410 :=
  positive_midpoint (a:=33767669760) (b:=33767792640) (c:=33767915520) (lo:=1455792282) (mid:=1455797410) (hi:=1455802411) (u:=5128) (v:=5001) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769635840=1455873404 :=
  positive_midpoint (a:=33767915520) (b:=33769635840) (c:=33771479040) (lo:=1455802411) (mid:=1455873404) (hi:=1455949544) (u:=70993) (v:=76140) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768775680=1455837932 :=
  positive_midpoint (a:=33767915520) (b:=33768775680) (c:=33769635840) (lo:=1455802411) (mid:=1455837932) (hi:=1455873404) (u:=35521) (v:=35472) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768284160=1455817782 :=
  positive_midpoint (a:=33767915520) (b:=33768284160) (c:=33768775680) (lo:=1455802411) (mid:=1455817782) (hi:=1455837932) (u:=15371) (v:=20150) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768154605=1455812408 :=
  positive_midpoint (a:=33767915520) (b:=33768154605) (c:=33768284160) (lo:=1455802411) (mid:=1455812408) (hi:=1455817782) (u:=9997) (v:=5374) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768038400=1455807524 :=
  positive_midpoint (a:=33767915520) (b:=33768038400) (c:=33768154605) (lo:=1455802411) (mid:=1455807524) (hi:=1455812408) (u:=5113) (v:=4884) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768161280=1455812688 :=
  positive_midpoint (a:=33768154605) (b:=33768161280) (c:=33768284160) (lo:=1455812408) (mid:=1455812688) (hi:=1455817782) (u:=280) (v:=5094) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768529920=1455827826 :=
  positive_midpoint (a:=33768284160) (b:=33768529920) (c:=33768775680) (lo:=1455817782) (mid:=1455827826) (hi:=1455837932) (u:=10044) (v:=10106) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768407040=1455822795 :=
  positive_midpoint (a:=33768284160) (b:=33768407040) (c:=33768529920) (lo:=1455817782) (mid:=1455822795) (hi:=1455827826) (u:=5013) (v:=5031) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768652800=1455832875 :=
  positive_midpoint (a:=33768529920) (b:=33768652800) (c:=33768775680) (lo:=1455827826) (mid:=1455832875) (hi:=1455837932) (u:=5049) (v:=5057) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769144320=1455853213 :=
  positive_midpoint (a:=33768775680) (b:=33769144320) (c:=33769635840) (lo:=1455837932) (mid:=1455853213) (hi:=1455873404) (u:=15281) (v:=20191) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769021440=1455848161 :=
  positive_midpoint (a:=33768775680) (b:=33769021440) (c:=33769144320) (lo:=1455837932) (mid:=1455848161) (hi:=1455853213) (u:=10229) (v:=5052) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33768898560=1455843062 :=
  positive_midpoint (a:=33768775680) (b:=33768898560) (c:=33769021440) (lo:=1455837932) (mid:=1455843062) (hi:=1455848161) (u:=5130) (v:=5099) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769066860=1455850082 :=
  positive_midpoint (a:=33769021440) (b:=33769066860) (c:=33769144320) (lo:=1455848161) (mid:=1455850082) (hi:=1455853213) (u:=1921) (v:=3131) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769390080=1455863414 :=
  positive_midpoint (a:=33769144320) (b:=33769390080) (c:=33769635840) (lo:=1455853213) (mid:=1455863414) (hi:=1455873404) (u:=10201) (v:=9990) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769267200=1455858273 :=
  positive_midpoint (a:=33769144320) (b:=33769267200) (c:=33769390080) (lo:=1455853213) (mid:=1455858273) (hi:=1455863414) (u:=5060) (v:=5141) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769512960=1455868411 :=
  positive_midpoint (a:=33769390080) (b:=33769512960) (c:=33769635840) (lo:=1455863414) (mid:=1455868411) (hi:=1455873404) (u:=4997) (v:=4993) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770496000=1455909131 :=
  positive_midpoint (a:=33769635840) (b:=33770496000) (c:=33771479040) (lo:=1455873404) (mid:=1455909131) (hi:=1455949544) (u:=35727) (v:=40413) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770127360=1455893769 :=
  positive_midpoint (a:=33769635840) (b:=33770127360) (c:=33770496000) (lo:=1455873404) (mid:=1455893769) (hi:=1455909131) (u:=20365) (v:=15362) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769881600=1455883569 :=
  positive_midpoint (a:=33769635840) (b:=33769881600) (c:=33770127360) (lo:=1455873404) (mid:=1455883569) (hi:=1455893769) (u:=10165) (v:=10200) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33769758720=1455878447 :=
  positive_midpoint (a:=33769635840) (b:=33769758720) (c:=33769881600) (lo:=1455873404) (mid:=1455878447) (hi:=1455883569) (u:=5043) (v:=5122) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770004480=1455888622 :=
  positive_midpoint (a:=33769881600) (b:=33770004480) (c:=33770127360) (lo:=1455883569) (mid:=1455888622) (hi:=1455893769) (u:=5053) (v:=5147) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770373120=1455904065 :=
  positive_midpoint (a:=33770127360) (b:=33770373120) (c:=33770496000) (lo:=1455893769) (mid:=1455904065) (hi:=1455909131) (u:=10296) (v:=5066) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770250240=1455898903 :=
  positive_midpoint (a:=33770127360) (b:=33770250240) (c:=33770373120) (lo:=1455893769) (mid:=1455898903) (hi:=1455904065) (u:=5134) (v:=5162) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770435335=1455906661 :=
  positive_midpoint (a:=33770373120) (b:=33770435335) (c:=33770496000) (lo:=1455904065) (mid:=1455906661) (hi:=1455909131) (u:=2596) (v:=2470) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770987520=1455929280 :=
  positive_midpoint (a:=33770496000) (b:=33770987520) (c:=33771479040) (lo:=1455909131) (mid:=1455929280) (hi:=1455949544) (u:=20149) (v:=20264) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770741760=1455919147 :=
  positive_midpoint (a:=33770496000) (b:=33770741760) (c:=33770987520) (lo:=1455909131) (mid:=1455919147) (hi:=1455929280) (u:=10016) (v:=10133) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770618880=1455914149 :=
  positive_midpoint (a:=33770496000) (b:=33770618880) (c:=33770741760) (lo:=1455909131) (mid:=1455914149) (hi:=1455919147) (u:=5018) (v:=4998) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33770864640=1455924215 :=
  positive_midpoint (a:=33770741760) (b:=33770864640) (c:=33770987520) (lo:=1455919147) (mid:=1455924215) (hi:=1455929280) (u:=5068) (v:=5065) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771233280=1455939330 :=
  positive_midpoint (a:=33770987520) (b:=33771233280) (c:=33771479040) (lo:=1455929280) (mid:=1455939330) (hi:=1455949544) (u:=10050) (v:=10214) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771110400=1455934311 :=
  positive_midpoint (a:=33770987520) (b:=33771110400) (c:=33771233280) (lo:=1455929280) (mid:=1455934311) (hi:=1455939330) (u:=5031) (v:=5019) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : Nat.count Nat.Prime 33771356160=1455944415 :=
  positive_midpoint (a:=33771233280) (b:=33771356160) (c:=33771479040) (lo:=1455939330) (mid:=1455944415) (hi:=1455949544) (u:=5085) (v:=5129) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank296159FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33765646156:ℕ).primeCounting=1455709101 := c141 h0 h1
theorem rank296137FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33768154604:ℕ).primeCounting=1455812408 := c162 h0 h1
theorem rank296129FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33769066859:ℕ).primeCounting=1455850082 := c171 h0 h1
theorem rank296117FromCounts (h0 : Nat.count Nat.Prime 33749852160=1455057637) (h1 : Nat.count Nat.Prime 34253168640=1475813141) : (33770435334:ℕ).primeCounting=1455906661 := c183 h0 h1
end ConfirmedCensus33749852160To34253168640
