module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31736586240To32239902720Boundaries
import ConfirmedCensus31736586240To32239902720Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31736586240To32239902720
theorem c160 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754526720=1372648206 :=
  positive_midpoint (a:=31750963200) (b:=31754526720) (c:=31758230940) (lo:=1372501262) (mid:=1372648206) (hi:=1372801562) (u:=146944) (v:=153356) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752806400=1372577434 :=
  positive_midpoint (a:=31750963200) (b:=31752806400) (c:=31754526720) (lo:=1372501262) (mid:=1372577434) (hi:=1372648206) (u:=76172) (v:=70772) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751946240=1372541784 :=
  positive_midpoint (a:=31750963200) (b:=31751946240) (c:=31752806400) (lo:=1372501262) (mid:=1372541784) (hi:=1372577434) (u:=40522) (v:=35650) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751454720=1372521576 :=
  positive_midpoint (a:=31750963200) (b:=31751454720) (c:=31751946240) (lo:=1372501262) (mid:=1372521576) (hi:=1372541784) (u:=20314) (v:=20208) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751208960=1372511419 :=
  positive_midpoint (a:=31750963200) (b:=31751208960) (c:=31751454720) (lo:=1372501262) (mid:=1372511419) (hi:=1372521576) (u:=10157) (v:=10157) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751086080=1372506352 :=
  positive_midpoint (a:=31750963200) (b:=31751086080) (c:=31751208960) (lo:=1372501262) (mid:=1372506352) (hi:=1372511419) (u:=5090) (v:=5067) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751331840=1372516527 :=
  positive_midpoint (a:=31751208960) (b:=31751331840) (c:=31751454720) (lo:=1372511419) (mid:=1372516527) (hi:=1372521576) (u:=5108) (v:=5049) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751700480=1372531681 :=
  positive_midpoint (a:=31751454720) (b:=31751700480) (c:=31751946240) (lo:=1372521576) (mid:=1372531681) (hi:=1372541784) (u:=10105) (v:=10103) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751577600=1372526641 :=
  positive_midpoint (a:=31751454720) (b:=31751577600) (c:=31751700480) (lo:=1372521576) (mid:=1372526641) (hi:=1372531681) (u:=5065) (v:=5040) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31751823360=1372536767 :=
  positive_midpoint (a:=31751700480) (b:=31751823360) (c:=31751946240) (lo:=1372531681) (mid:=1372536767) (hi:=1372541784) (u:=5086) (v:=5017) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752437760=1372562124 :=
  positive_midpoint (a:=31751946240) (b:=31752437760) (c:=31752806400) (lo:=1372541784) (mid:=1372562124) (hi:=1372577434) (u:=20340) (v:=15310) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752192000=1372551978 :=
  positive_midpoint (a:=31751946240) (b:=31752192000) (c:=31752437760) (lo:=1372541784) (mid:=1372551978) (hi:=1372562124) (u:=10194) (v:=10146) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752069120=1372546848 :=
  positive_midpoint (a:=31751946240) (b:=31752069120) (c:=31752192000) (lo:=1372541784) (mid:=1372546848) (hi:=1372551978) (u:=5064) (v:=5130) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752314880=1372557093 :=
  positive_midpoint (a:=31752192000) (b:=31752314880) (c:=31752437760) (lo:=1372551978) (mid:=1372557093) (hi:=1372562124) (u:=5115) (v:=5031) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752683520=1372572366 :=
  positive_midpoint (a:=31752437760) (b:=31752683520) (c:=31752806400) (lo:=1372562124) (mid:=1372572366) (hi:=1372577434) (u:=10242) (v:=5068) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752560640=1372567199 :=
  positive_midpoint (a:=31752437760) (b:=31752560640) (c:=31752683520) (lo:=1372562124) (mid:=1372567199) (hi:=1372572366) (u:=5075) (v:=5167) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752785514=1372576557 :=
  positive_midpoint (a:=31752683520) (b:=31752785514) (c:=31752806400) (lo:=1372572366) (mid:=1372576557) (hi:=1372577434) (u:=4191) (v:=877) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753666560=1372612873 :=
  positive_midpoint (a:=31752806400) (b:=31753666560) (c:=31754526720) (lo:=1372577434) (mid:=1372612873) (hi:=1372648206) (u:=35439) (v:=35333) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753297920=1372597690 :=
  positive_midpoint (a:=31752806400) (b:=31753297920) (c:=31753666560) (lo:=1372577434) (mid:=1372597690) (hi:=1372612873) (u:=20256) (v:=15183) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753052160=1372587618 :=
  positive_midpoint (a:=31752806400) (b:=31753052160) (c:=31753297920) (lo:=1372577434) (mid:=1372587618) (hi:=1372597690) (u:=10184) (v:=10072) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31752929280=1372582516 :=
  positive_midpoint (a:=31752806400) (b:=31752929280) (c:=31753052160) (lo:=1372577434) (mid:=1372582516) (hi:=1372587618) (u:=5082) (v:=5102) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753175040=1372592614 :=
  positive_midpoint (a:=31753052160) (b:=31753175040) (c:=31753297920) (lo:=1372587618) (mid:=1372592614) (hi:=1372597690) (u:=4996) (v:=5076) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753420800=1372602703 :=
  positive_midpoint (a:=31753297920) (b:=31753420800) (c:=31753666560) (lo:=1372597690) (mid:=1372602703) (hi:=1372612873) (u:=5013) (v:=10170) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753390469=1372601480 :=
  positive_midpoint (a:=31753297920) (b:=31753390469) (c:=31753420800) (lo:=1372597690) (mid:=1372601480) (hi:=1372602703) (u:=3790) (v:=1223) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753543680=1372607853 :=
  positive_midpoint (a:=31753420800) (b:=31753543680) (c:=31753666560) (lo:=1372602703) (mid:=1372607853) (hi:=1372612873) (u:=5150) (v:=5020) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754158080=1372633091 :=
  positive_midpoint (a:=31753666560) (b:=31754158080) (c:=31754526720) (lo:=1372612873) (mid:=1372633091) (hi:=1372648206) (u:=20218) (v:=15115) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753912320=1372622974 :=
  positive_midpoint (a:=31753666560) (b:=31753912320) (c:=31754158080) (lo:=1372612873) (mid:=1372622974) (hi:=1372633091) (u:=10101) (v:=10117) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31753789440=1372617943 :=
  positive_midpoint (a:=31753666560) (b:=31753789440) (c:=31753912320) (lo:=1372612873) (mid:=1372617943) (hi:=1372622974) (u:=5070) (v:=5031) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754035200=1372628010 :=
  positive_midpoint (a:=31753912320) (b:=31754035200) (c:=31754158080) (lo:=1372622974) (mid:=1372628010) (hi:=1372633091) (u:=5036) (v:=5081) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754398779=1372643034 :=
  positive_midpoint (a:=31754158080) (b:=31754398779) (c:=31754526720) (lo:=1372633091) (mid:=1372643034) (hi:=1372648206) (u:=9943) (v:=5172) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754280960=1372638175 :=
  positive_midpoint (a:=31754158080) (b:=31754280960) (c:=31754398779) (lo:=1372633091) (mid:=1372638175) (hi:=1372643034) (u:=5084) (v:=4859) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754403840=1372643242 :=
  positive_midpoint (a:=31754398779) (b:=31754403840) (c:=31754526720) (lo:=1372643034) (mid:=1372643242) (hi:=1372648206) (u:=208) (v:=4964) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756369920=1372724538 :=
  positive_midpoint (a:=31754526720) (b:=31756369920) (c:=31758230940) (lo:=1372648206) (mid:=1372724538) (hi:=1372801562) (u:=76332) (v:=77024) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755509760=1372688892 :=
  positive_midpoint (a:=31754526720) (b:=31755509760) (c:=31756369920) (lo:=1372648206) (mid:=1372688892) (hi:=1372724538) (u:=40686) (v:=35646) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755018240=1372668442 :=
  positive_midpoint (a:=31754526720) (b:=31755018240) (c:=31755509760) (lo:=1372648206) (mid:=1372668442) (hi:=1372688892) (u:=20236) (v:=20450) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754772480=1372658278 :=
  positive_midpoint (a:=31754526720) (b:=31754772480) (c:=31755018240) (lo:=1372648206) (mid:=1372658278) (hi:=1372668442) (u:=10072) (v:=10164) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754649600=1372653280 :=
  positive_midpoint (a:=31754526720) (b:=31754649600) (c:=31754772480) (lo:=1372648206) (mid:=1372653280) (hi:=1372658278) (u:=5074) (v:=4998) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31754895360=1372663365 :=
  positive_midpoint (a:=31754772480) (b:=31754895360) (c:=31755018240) (lo:=1372658278) (mid:=1372663365) (hi:=1372668442) (u:=5087) (v:=5077) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755264000=1372678659 :=
  positive_midpoint (a:=31755018240) (b:=31755264000) (c:=31755509760) (lo:=1372668442) (mid:=1372678659) (hi:=1372688892) (u:=10217) (v:=10233) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755141120=1372673538 :=
  positive_midpoint (a:=31755018240) (b:=31755141120) (c:=31755264000) (lo:=1372668442) (mid:=1372673538) (hi:=1372678659) (u:=5096) (v:=5121) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755386880=1372683770 :=
  positive_midpoint (a:=31755264000) (b:=31755386880) (c:=31755509760) (lo:=1372678659) (mid:=1372683770) (hi:=1372688892) (u:=5111) (v:=5122) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755878400=1372704203 :=
  positive_midpoint (a:=31755509760) (b:=31755878400) (c:=31756369920) (lo:=1372688892) (mid:=1372704203) (hi:=1372724538) (u:=15311) (v:=20335) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755755520=1372699118 :=
  positive_midpoint (a:=31755509760) (b:=31755755520) (c:=31755878400) (lo:=1372688892) (mid:=1372699118) (hi:=1372704203) (u:=10226) (v:=5085) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755632640=1372693967 :=
  positive_midpoint (a:=31755509760) (b:=31755632640) (c:=31755755520) (lo:=1372688892) (mid:=1372693967) (hi:=1372699118) (u:=5075) (v:=5151) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31755810520=1372701421 :=
  positive_midpoint (a:=31755755520) (b:=31755810520) (c:=31755878400) (lo:=1372699118) (mid:=1372701421) (hi:=1372704203) (u:=2303) (v:=2782) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756124160=1372714319 :=
  positive_midpoint (a:=31755878400) (b:=31756124160) (c:=31756369920) (lo:=1372704203) (mid:=1372714319) (hi:=1372724538) (u:=10116) (v:=10219) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756001280=1372709196 :=
  positive_midpoint (a:=31755878400) (b:=31756001280) (c:=31756124160) (lo:=1372704203) (mid:=1372709196) (hi:=1372714319) (u:=4993) (v:=5123) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756247040=1372719410 :=
  positive_midpoint (a:=31756124160) (b:=31756247040) (c:=31756369920) (lo:=1372714319) (mid:=1372719410) (hi:=1372724538) (u:=5091) (v:=5128) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757352960=1372765175 :=
  positive_midpoint (a:=31756369920) (b:=31757352960) (c:=31758230940) (lo:=1372724538) (mid:=1372765175) (hi:=1372801562) (u:=40637) (v:=36387) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756861440=1372744838 :=
  positive_midpoint (a:=31756369920) (b:=31756861440) (c:=31757352960) (lo:=1372724538) (mid:=1372744838) (hi:=1372765175) (u:=20300) (v:=20337) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756615680=1372734587 :=
  positive_midpoint (a:=31756369920) (b:=31756615680) (c:=31756861440) (lo:=1372724538) (mid:=1372734587) (hi:=1372744838) (u:=10049) (v:=10251) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756492800=1372729538 :=
  positive_midpoint (a:=31756369920) (b:=31756492800) (c:=31756615680) (lo:=1372724538) (mid:=1372729538) (hi:=1372734587) (u:=5000) (v:=5049) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756738560=1372739725 :=
  positive_midpoint (a:=31756615680) (b:=31756738560) (c:=31756861440) (lo:=1372734587) (mid:=1372739725) (hi:=1372744838) (u:=5138) (v:=5113) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757107200=1372754956 :=
  positive_midpoint (a:=31756861440) (b:=31757107200) (c:=31757352960) (lo:=1372744838) (mid:=1372754956) (hi:=1372765175) (u:=10118) (v:=10219) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31756984320=1372749868 :=
  positive_midpoint (a:=31756861440) (b:=31756984320) (c:=31757107200) (lo:=1372744838) (mid:=1372749868) (hi:=1372754956) (u:=5030) (v:=5088) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757230080=1372760096 :=
  positive_midpoint (a:=31757107200) (b:=31757230080) (c:=31757352960) (lo:=1372754956) (mid:=1372760096) (hi:=1372765175) (u:=5140) (v:=5079) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757844480=1372785508 :=
  positive_midpoint (a:=31757352960) (b:=31757844480) (c:=31758230940) (lo:=1372765175) (mid:=1372785508) (hi:=1372801562) (u:=20333) (v:=16054) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757598720=1372775415 :=
  positive_midpoint (a:=31757352960) (b:=31757598720) (c:=31757844480) (lo:=1372765175) (mid:=1372775415) (hi:=1372785508) (u:=10240) (v:=10093) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757475840=1372770298 :=
  positive_midpoint (a:=31757352960) (b:=31757475840) (c:=31757598720) (lo:=1372765175) (mid:=1372770298) (hi:=1372775415) (u:=5123) (v:=5117) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757721600=1372780457 :=
  positive_midpoint (a:=31757598720) (b:=31757721600) (c:=31757844480) (lo:=1372775415) (mid:=1372780457) (hi:=1372785508) (u:=5042) (v:=5051) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758090240=1372795775 :=
  positive_midpoint (a:=31757844480) (b:=31758090240) (c:=31758230940) (lo:=1372785508) (mid:=1372795775) (hi:=1372801562) (u:=10267) (v:=5787) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31757967360=1372790668 :=
  positive_midpoint (a:=31757844480) (b:=31757967360) (c:=31758090240) (lo:=1372785508) (mid:=1372790668) (hi:=1372795775) (u:=5160) (v:=5107) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758213120=1372800819 :=
  positive_midpoint (a:=31758090240) (b:=31758213120) (c:=31758230940) (lo:=1372795775) (mid:=1372800819) (hi:=1372801562) (u:=5044) (v:=743) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank314933FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31752785513:ℕ).primeCounting=1372576557 := c143 h0 h1
theorem rank314927FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31753390468:ℕ).primeCounting=1372601480 := c149 h0 h1
theorem rank314917FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31754398778:ℕ).primeCounting=1372643034 := c158 h0 h1
theorem rank314903FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31755810519:ℕ).primeCounting=1372701421 := c171 h0 h1
end ConfirmedCensus31736586240To32239902720
