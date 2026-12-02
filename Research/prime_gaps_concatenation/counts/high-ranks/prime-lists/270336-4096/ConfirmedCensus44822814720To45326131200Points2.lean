module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44822814720To45326131200Boundaries
import ConfirmedCensus44822814720To45326131200Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44822814720To45326131200
theorem c160 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841369600=1909801906 :=
  positive_midpoint (a:=44837683200) (b:=44841369600) (c:=44845056000) (lo:=1909651324) (mid:=1909801906) (hi:=1909952243) (u:=150582) (v:=150337) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839526400=1909726530 :=
  positive_midpoint (a:=44837683200) (b:=44839526400) (c:=44841369600) (lo:=1909651324) (mid:=1909726530) (hi:=1909801906) (u:=75206) (v:=75376) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838666240=1909691369 :=
  positive_midpoint (a:=44837683200) (b:=44838666240) (c:=44839526400) (lo:=1909651324) (mid:=1909691369) (hi:=1909726530) (u:=40045) (v:=35161) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838174720=1909671359 :=
  positive_midpoint (a:=44837683200) (b:=44838174720) (c:=44838666240) (lo:=1909651324) (mid:=1909671359) (hi:=1909691369) (u:=20035) (v:=20010) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44837928960=1909661357 :=
  positive_midpoint (a:=44837683200) (b:=44837928960) (c:=44838174720) (lo:=1909651324) (mid:=1909661357) (hi:=1909671359) (u:=10033) (v:=10002) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44837806080=1909656287 :=
  positive_midpoint (a:=44837683200) (b:=44837806080) (c:=44837928960) (lo:=1909651324) (mid:=1909656287) (hi:=1909661357) (u:=4963) (v:=5070) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838051840=1909666411 :=
  positive_midpoint (a:=44837928960) (b:=44838051840) (c:=44838174720) (lo:=1909661357) (mid:=1909666411) (hi:=1909671359) (u:=5054) (v:=4948) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838420480=1909681333 :=
  positive_midpoint (a:=44838174720) (b:=44838420480) (c:=44838666240) (lo:=1909671359) (mid:=1909681333) (hi:=1909691369) (u:=9974) (v:=10036) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838297600=1909676350 :=
  positive_midpoint (a:=44838174720) (b:=44838297600) (c:=44838420480) (lo:=1909671359) (mid:=1909676350) (hi:=1909681333) (u:=4991) (v:=4983) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838543360=1909686333 :=
  positive_midpoint (a:=44838420480) (b:=44838543360) (c:=44838666240) (lo:=1909681333) (mid:=1909686333) (hi:=1909691369) (u:=5000) (v:=5036) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839157760=1909711426 :=
  positive_midpoint (a:=44838666240) (b:=44839157760) (c:=44839526400) (lo:=1909691369) (mid:=1909711426) (hi:=1909726530) (u:=20057) (v:=15104) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838912000=1909701377 :=
  positive_midpoint (a:=44838666240) (b:=44838912000) (c:=44839157760) (lo:=1909691369) (mid:=1909701377) (hi:=1909711426) (u:=10008) (v:=10049) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44838789120=1909696365 :=
  positive_midpoint (a:=44838666240) (b:=44838789120) (c:=44838912000) (lo:=1909691369) (mid:=1909696365) (hi:=1909701377) (u:=4996) (v:=5012) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839034880=1909706439 :=
  positive_midpoint (a:=44838912000) (b:=44839034880) (c:=44839157760) (lo:=1909701377) (mid:=1909706439) (hi:=1909711426) (u:=5062) (v:=4987) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839280640=1909716479 :=
  positive_midpoint (a:=44839157760) (b:=44839280640) (c:=44839526400) (lo:=1909711426) (mid:=1909716479) (hi:=1909726530) (u:=5053) (v:=10051) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839228945=1909714345 :=
  positive_midpoint (a:=44839157760) (b:=44839228945) (c:=44839280640) (lo:=1909711426) (mid:=1909714345) (hi:=1909716479) (u:=2919) (v:=2134) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839403520=1909721483 :=
  positive_midpoint (a:=44839280640) (b:=44839403520) (c:=44839526400) (lo:=1909716479) (mid:=1909721483) (hi:=1909726530) (u:=5004) (v:=5047) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840509440=1909766593 :=
  positive_midpoint (a:=44839526400) (b:=44840509440) (c:=44841369600) (lo:=1909726530) (mid:=1909766593) (hi:=1909801906) (u:=40063) (v:=35313) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840017920=1909746465 :=
  positive_midpoint (a:=44839526400) (b:=44840017920) (c:=44840509440) (lo:=1909726530) (mid:=1909746465) (hi:=1909766593) (u:=19935) (v:=20128) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839772160=1909736517 :=
  positive_midpoint (a:=44839526400) (b:=44839772160) (c:=44840017920) (lo:=1909726530) (mid:=1909736517) (hi:=1909746465) (u:=9987) (v:=9948) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839649280=1909731550 :=
  positive_midpoint (a:=44839526400) (b:=44839649280) (c:=44839772160) (lo:=1909726530) (mid:=1909731550) (hi:=1909736517) (u:=5020) (v:=4967) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44839895040=1909741488 :=
  positive_midpoint (a:=44839772160) (b:=44839895040) (c:=44840017920) (lo:=1909736517) (mid:=1909741488) (hi:=1909746465) (u:=4971) (v:=4977) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840263680=1909756458 :=
  positive_midpoint (a:=44840017920) (b:=44840263680) (c:=44840509440) (lo:=1909746465) (mid:=1909756458) (hi:=1909766593) (u:=9993) (v:=10135) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840140800=1909751443 :=
  positive_midpoint (a:=44840017920) (b:=44840140800) (c:=44840263680) (lo:=1909746465) (mid:=1909751443) (hi:=1909756458) (u:=4978) (v:=5015) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840386560=1909761497 :=
  positive_midpoint (a:=44840263680) (b:=44840386560) (c:=44840509440) (lo:=1909756458) (mid:=1909761497) (hi:=1909766593) (u:=5039) (v:=5096) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841000960=1909786776 :=
  positive_midpoint (a:=44840509440) (b:=44841000960) (c:=44841369600) (lo:=1909766593) (mid:=1909786776) (hi:=1909801906) (u:=20183) (v:=15130) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840755200=1909776612 :=
  positive_midpoint (a:=44840509440) (b:=44840755200) (c:=44841000960) (lo:=1909766593) (mid:=1909776612) (hi:=1909786776) (u:=10019) (v:=10164) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840632320=1909771647 :=
  positive_midpoint (a:=44840509440) (b:=44840632320) (c:=44840755200) (lo:=1909766593) (mid:=1909771647) (hi:=1909776612) (u:=5054) (v:=4965) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44840878080=1909781719 :=
  positive_midpoint (a:=44840755200) (b:=44840878080) (c:=44841000960) (lo:=1909776612) (mid:=1909781719) (hi:=1909786776) (u:=5107) (v:=5057) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841239592=1909796603 :=
  positive_midpoint (a:=44841000960) (b:=44841239592) (c:=44841369600) (lo:=1909786776) (mid:=1909796603) (hi:=1909801906) (u:=9827) (v:=5303) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841123840=1909791799 :=
  positive_midpoint (a:=44841000960) (b:=44841123840) (c:=44841239592) (lo:=1909786776) (mid:=1909791799) (hi:=1909796603) (u:=5023) (v:=4804) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841246720=1909796896 :=
  positive_midpoint (a:=44841239592) (b:=44841246720) (c:=44841369600) (lo:=1909796603) (mid:=1909796896) (hi:=1909801906) (u:=293) (v:=5010) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843212800=1909877043 :=
  positive_midpoint (a:=44841369600) (b:=44843212800) (c:=44845056000) (lo:=1909801906) (mid:=1909877043) (hi:=1909952243) (u:=75137) (v:=75200) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842229760=1909836991 :=
  positive_midpoint (a:=44841369600) (b:=44842229760) (c:=44843212800) (lo:=1909801906) (mid:=1909836991) (hi:=1909877043) (u:=35085) (v:=40052) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841738240=1909816902 :=
  positive_midpoint (a:=44841369600) (b:=44841738240) (c:=44842229760) (lo:=1909801906) (mid:=1909816902) (hi:=1909836991) (u:=14996) (v:=20089) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841615360=1909811915 :=
  positive_midpoint (a:=44841369600) (b:=44841615360) (c:=44841738240) (lo:=1909801906) (mid:=1909811915) (hi:=1909816902) (u:=10009) (v:=4987) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841492480=1909806913 :=
  positive_midpoint (a:=44841369600) (b:=44841492480) (c:=44841615360) (lo:=1909801906) (mid:=1909806913) (hi:=1909811915) (u:=5007) (v:=5002) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841641743=1909812969 :=
  positive_midpoint (a:=44841615360) (b:=44841641743) (c:=44841738240) (lo:=1909811915) (mid:=1909812969) (hi:=1909816902) (u:=1054) (v:=3933) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841984000=1909826973 :=
  positive_midpoint (a:=44841738240) (b:=44841984000) (c:=44842229760) (lo:=1909816902) (mid:=1909826973) (hi:=1909836991) (u:=10071) (v:=10018) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44841861120=1909821929 :=
  positive_midpoint (a:=44841738240) (b:=44841861120) (c:=44841984000) (lo:=1909816902) (mid:=1909821929) (hi:=1909826973) (u:=5027) (v:=5044) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842106880=1909831914 :=
  positive_midpoint (a:=44841984000) (b:=44842106880) (c:=44842229760) (lo:=1909826973) (mid:=1909831914) (hi:=1909836991) (u:=4941) (v:=5077) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842721280=1909857085 :=
  positive_midpoint (a:=44842229760) (b:=44842721280) (c:=44843212800) (lo:=1909836991) (mid:=1909857085) (hi:=1909877043) (u:=20094) (v:=19958) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842475520=1909847028 :=
  positive_midpoint (a:=44842229760) (b:=44842475520) (c:=44842721280) (lo:=1909836991) (mid:=1909847028) (hi:=1909857085) (u:=10037) (v:=10057) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842352640=1909842002 :=
  positive_midpoint (a:=44842229760) (b:=44842352640) (c:=44842475520) (lo:=1909836991) (mid:=1909842002) (hi:=1909847028) (u:=5011) (v:=5026) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842598400=1909852055 :=
  positive_midpoint (a:=44842475520) (b:=44842598400) (c:=44842721280) (lo:=1909847028) (mid:=1909852055) (hi:=1909857085) (u:=5027) (v:=5030) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842967040=1909867042 :=
  positive_midpoint (a:=44842721280) (b:=44842967040) (c:=44843212800) (lo:=1909857085) (mid:=1909867042) (hi:=1909877043) (u:=9957) (v:=10001) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44842844160=1909862044 :=
  positive_midpoint (a:=44842721280) (b:=44842844160) (c:=44842967040) (lo:=1909857085) (mid:=1909862044) (hi:=1909867042) (u:=4959) (v:=4998) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843089920=1909872018 :=
  positive_midpoint (a:=44842967040) (b:=44843089920) (c:=44843212800) (lo:=1909867042) (mid:=1909872018) (hi:=1909877043) (u:=4976) (v:=5025) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844195840=1909917103 :=
  positive_midpoint (a:=44843212800) (b:=44844195840) (c:=44845056000) (lo:=1909877043) (mid:=1909917103) (hi:=1909952243) (u:=40060) (v:=35140) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843704320=1909896962 :=
  positive_midpoint (a:=44843212800) (b:=44843704320) (c:=44844195840) (lo:=1909877043) (mid:=1909896962) (hi:=1909917103) (u:=19919) (v:=20141) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843458560=1909886946 :=
  positive_midpoint (a:=44843212800) (b:=44843458560) (c:=44843704320) (lo:=1909877043) (mid:=1909886946) (hi:=1909896962) (u:=9903) (v:=10016) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843335680=1909882041 :=
  positive_midpoint (a:=44843212800) (b:=44843335680) (c:=44843458560) (lo:=1909877043) (mid:=1909882041) (hi:=1909886946) (u:=4998) (v:=4905) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843581440=1909891966 :=
  positive_midpoint (a:=44843458560) (b:=44843581440) (c:=44843704320) (lo:=1909886946) (mid:=1909891966) (hi:=1909896962) (u:=5020) (v:=4996) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843950080=1909907001 :=
  positive_midpoint (a:=44843704320) (b:=44843950080) (c:=44844195840) (lo:=1909896962) (mid:=1909907001) (hi:=1909917103) (u:=10039) (v:=10102) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44843827200=1909902004 :=
  positive_midpoint (a:=44843704320) (b:=44843827200) (c:=44843950080) (lo:=1909896962) (mid:=1909902004) (hi:=1909907001) (u:=5042) (v:=4997) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844072960=1909912011 :=
  positive_midpoint (a:=44843950080) (b:=44844072960) (c:=44844195840) (lo:=1909907001) (mid:=1909912011) (hi:=1909917103) (u:=5010) (v:=5092) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844687360=1909937201 :=
  positive_midpoint (a:=44844195840) (b:=44844687360) (c:=44845056000) (lo:=1909917103) (mid:=1909937201) (hi:=1909952243) (u:=20098) (v:=15042) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844441600=1909927192 :=
  positive_midpoint (a:=44844195840) (b:=44844441600) (c:=44844687360) (lo:=1909917103) (mid:=1909927192) (hi:=1909937201) (u:=10089) (v:=10009) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844318720=1909922129 :=
  positive_midpoint (a:=44844195840) (b:=44844318720) (c:=44844441600) (lo:=1909917103) (mid:=1909922129) (hi:=1909927192) (u:=5026) (v:=5063) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844564480=1909932229 :=
  positive_midpoint (a:=44844441600) (b:=44844564480) (c:=44844687360) (lo:=1909927192) (mid:=1909932229) (hi:=1909937201) (u:=5037) (v:=4972) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844859210=1909944263 :=
  positive_midpoint (a:=44844687360) (b:=44844859210) (c:=44845056000) (lo:=1909937201) (mid:=1909944263) (hi:=1909952243) (u:=7062) (v:=7980) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844810240=1909942305 :=
  positive_midpoint (a:=44844687360) (b:=44844810240) (c:=44844859210) (lo:=1909937201) (mid:=1909942305) (hi:=1909944263) (u:=5104) (v:=1958) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : Nat.count Nat.Prime 44844933120=1909947230 :=
  positive_midpoint (a:=44844859210) (b:=44844933120) (c:=44845056000) (lo:=1909944263) (mid:=1909947230) (hi:=1909952243) (u:=2967) (v:=5013) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank223019FromCounts (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : (44839228944:ℕ).primeCounting=1909714345 := c141 h0 h1
theorem rank223009FromCounts (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : (44841239591:ℕ).primeCounting=1909796603 := c158 h0 h1
theorem rank223007FromCounts (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : (44841641742:ℕ).primeCounting=1909812969 := c163 h0 h1
theorem rank222991FromCounts (h0 : Nat.count Nat.Prime 44822814720=1909045923) (h1 : Nat.count Nat.Prime 45326131200=1929562516) : (44844859209:ℕ).primeCounting=1909944263 := c190 h0 h1
end ConfirmedCensus44822814720To45326131200
