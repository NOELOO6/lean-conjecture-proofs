module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31233269760To31736586240Boundaries
import ConfirmedCensus31233269760To31736586240Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31233269760To31736586240
theorem c160 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250683609=1351806685 :=
  positive_midpoint (a:=31247155200) (b:=31250683609) (c:=31254159360) (lo:=1351660360) (mid:=1351806685) (hi:=1351950834) (u:=146325) (v:=144149) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248925819=1351733842 :=
  positive_midpoint (a:=31247155200) (b:=31248925819) (c:=31250683609) (lo:=1351660360) (mid:=1351733842) (hi:=1351806685) (u:=73482) (v:=72843) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248015360=1351696082 :=
  positive_midpoint (a:=31247155200) (b:=31248015360) (c:=31248925819) (lo:=1351660360) (mid:=1351696082) (hi:=1351733842) (u:=35722) (v:=37760) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247523840=1351675811 :=
  positive_midpoint (a:=31247155200) (b:=31247523840) (c:=31248015360) (lo:=1351660360) (mid:=1351675811) (hi:=1351696082) (u:=15451) (v:=20271) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247363504=1351669150 :=
  positive_midpoint (a:=31247155200) (b:=31247363504) (c:=31247523840) (lo:=1351660360) (mid:=1351669150) (hi:=1351675811) (u:=8790) (v:=6661) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247278080=1351665582 :=
  positive_midpoint (a:=31247155200) (b:=31247278080) (c:=31247363504) (lo:=1351660360) (mid:=1351665582) (hi:=1351669150) (u:=5222) (v:=3568) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247400960=1351670723 :=
  positive_midpoint (a:=31247363504) (b:=31247400960) (c:=31247523840) (lo:=1351669150) (mid:=1351670723) (hi:=1351675811) (u:=1573) (v:=5088) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247769600=1351685884 :=
  positive_midpoint (a:=31247523840) (b:=31247769600) (c:=31248015360) (lo:=1351675811) (mid:=1351685884) (hi:=1351696082) (u:=10073) (v:=10198) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247646720=1351680929 :=
  positive_midpoint (a:=31247523840) (b:=31247646720) (c:=31247769600) (lo:=1351675811) (mid:=1351680929) (hi:=1351685884) (u:=5118) (v:=4955) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31247892480=1351690957 :=
  positive_midpoint (a:=31247769600) (b:=31247892480) (c:=31248015360) (lo:=1351685884) (mid:=1351690957) (hi:=1351696082) (u:=5073) (v:=5125) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248506880=1351716366 :=
  positive_midpoint (a:=31248015360) (b:=31248506880) (c:=31248925819) (lo:=1351696082) (mid:=1351716366) (hi:=1351733842) (u:=20284) (v:=17476) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248261120=1351706206 :=
  positive_midpoint (a:=31248015360) (b:=31248261120) (c:=31248506880) (lo:=1351696082) (mid:=1351706206) (hi:=1351716366) (u:=10124) (v:=10160) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248138240=1351701141 :=
  positive_midpoint (a:=31248015360) (b:=31248138240) (c:=31248261120) (lo:=1351696082) (mid:=1351701141) (hi:=1351706206) (u:=5059) (v:=5065) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248384000=1351711324 :=
  positive_midpoint (a:=31248261120) (b:=31248384000) (c:=31248506880) (lo:=1351706206) (mid:=1351711324) (hi:=1351716366) (u:=5118) (v:=5042) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248752640=1351726644 :=
  positive_midpoint (a:=31248506880) (b:=31248752640) (c:=31248925819) (lo:=1351716366) (mid:=1351726644) (hi:=1351733842) (u:=10278) (v:=7198) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248629760=1351721492 :=
  positive_midpoint (a:=31248506880) (b:=31248629760) (c:=31248752640) (lo:=1351716366) (mid:=1351721492) (hi:=1351726644) (u:=5126) (v:=5152) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248875520=1351731823 :=
  positive_midpoint (a:=31248752640) (b:=31248875520) (c:=31248925819) (lo:=1351726644) (mid:=1351731823) (hi:=1351733842) (u:=5179) (v:=2019) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249735680=1351767244 :=
  positive_midpoint (a:=31248925819) (b:=31249735680) (c:=31250683609) (lo:=1351733842) (mid:=1351767244) (hi:=1351806685) (u:=33402) (v:=39441) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249244160=1351746896 :=
  positive_midpoint (a:=31248925819) (b:=31249244160) (c:=31249735680) (lo:=1351733842) (mid:=1351746896) (hi:=1351767244) (u:=13054) (v:=20348) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249121119=1351741826 :=
  positive_midpoint (a:=31248925819) (b:=31249121119) (c:=31249244160) (lo:=1351733842) (mid:=1351741826) (hi:=1351746896) (u:=7984) (v:=5070) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31248998400=1351736839 :=
  positive_midpoint (a:=31248925819) (b:=31248998400) (c:=31249121119) (lo:=1351733842) (mid:=1351736839) (hi:=1351741826) (u:=2997) (v:=4987) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249121280=1351741832 :=
  positive_midpoint (a:=31249121119) (b:=31249121280) (c:=31249244160) (lo:=1351741826) (mid:=1351741832) (hi:=1351746896) (u:=6) (v:=5064) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249489920=1351757053 :=
  positive_midpoint (a:=31249244160) (b:=31249489920) (c:=31249735680) (lo:=1351746896) (mid:=1351757053) (hi:=1351767244) (u:=10157) (v:=10191) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249367040=1351751936 :=
  positive_midpoint (a:=31249244160) (b:=31249367040) (c:=31249489920) (lo:=1351746896) (mid:=1351751936) (hi:=1351757053) (u:=5040) (v:=5117) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249612800=1351762136 :=
  positive_midpoint (a:=31249489920) (b:=31249612800) (c:=31249735680) (lo:=1351757053) (mid:=1351762136) (hi:=1351767244) (u:=5083) (v:=5108) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250227200=1351787715 :=
  positive_midpoint (a:=31249735680) (b:=31250227200) (c:=31250683609) (lo:=1351767244) (mid:=1351787715) (hi:=1351806685) (u:=20471) (v:=18970) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249981440=1351777484 :=
  positive_midpoint (a:=31249735680) (b:=31249981440) (c:=31250227200) (lo:=1351767244) (mid:=1351777484) (hi:=1351787715) (u:=10240) (v:=10231) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31249858560=1351772405 :=
  positive_midpoint (a:=31249735680) (b:=31249858560) (c:=31249981440) (lo:=1351767244) (mid:=1351772405) (hi:=1351777484) (u:=5161) (v:=5079) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250104320=1351782588 :=
  positive_midpoint (a:=31249981440) (b:=31250104320) (c:=31250227200) (lo:=1351777484) (mid:=1351782588) (hi:=1351787715) (u:=5104) (v:=5127) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250472960=1351797890 :=
  positive_midpoint (a:=31250227200) (b:=31250472960) (c:=31250683609) (lo:=1351787715) (mid:=1351797890) (hi:=1351806685) (u:=10175) (v:=8795) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250350080=1351792853 :=
  positive_midpoint (a:=31250227200) (b:=31250350080) (c:=31250472960) (lo:=1351787715) (mid:=1351792853) (hi:=1351797890) (u:=5138) (v:=5037) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250595840=1351803030 :=
  positive_midpoint (a:=31250472960) (b:=31250595840) (c:=31250683609) (lo:=1351797890) (mid:=1351803030) (hi:=1351806685) (u:=5140) (v:=3655) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252439040=1351879545 :=
  positive_midpoint (a:=31250683609) (b:=31252439040) (c:=31254159360) (lo:=1351806685) (mid:=1351879545) (hi:=1351950834) (u:=72860) (v:=71289) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251578880=1351843770 :=
  positive_midpoint (a:=31250683609) (b:=31251578880) (c:=31252439040) (lo:=1351806685) (mid:=1351843770) (hi:=1351879545) (u:=37085) (v:=35775) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251087360=1351823437 :=
  positive_midpoint (a:=31250683609) (b:=31251087360) (c:=31251578880) (lo:=1351806685) (mid:=1351823437) (hi:=1351843770) (u:=16752) (v:=20333) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250841600=1351813188 :=
  positive_midpoint (a:=31250683609) (b:=31250841600) (c:=31251087360) (lo:=1351806685) (mid:=1351813188) (hi:=1351823437) (u:=6503) (v:=10249) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250718720=1351808140 :=
  positive_midpoint (a:=31250683609) (b:=31250718720) (c:=31250841600) (lo:=1351806685) (mid:=1351808140) (hi:=1351813188) (u:=1455) (v:=5048) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31250964480=1351818293 :=
  positive_midpoint (a:=31250841600) (b:=31250964480) (c:=31251087360) (lo:=1351813188) (mid:=1351818293) (hi:=1351823437) (u:=5105) (v:=5144) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251333120=1351833658 :=
  positive_midpoint (a:=31251087360) (b:=31251333120) (c:=31251578880) (lo:=1351823437) (mid:=1351833658) (hi:=1351843770) (u:=10221) (v:=10112) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251210240=1351828576 :=
  positive_midpoint (a:=31251087360) (b:=31251210240) (c:=31251333120) (lo:=1351823437) (mid:=1351828576) (hi:=1351833658) (u:=5139) (v:=5082) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251456000=1351838727 :=
  positive_midpoint (a:=31251333120) (b:=31251456000) (c:=31251578880) (lo:=1351833658) (mid:=1351838727) (hi:=1351843770) (u:=5069) (v:=5043) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251947520=1351859117 :=
  positive_midpoint (a:=31251578880) (b:=31251947520) (c:=31252439040) (lo:=1351843770) (mid:=1351859117) (hi:=1351879545) (u:=15347) (v:=20428) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251824640=1351854028 :=
  positive_midpoint (a:=31251578880) (b:=31251824640) (c:=31251947520) (lo:=1351843770) (mid:=1351854028) (hi:=1351859117) (u:=10258) (v:=5089) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251701760=1351848875 :=
  positive_midpoint (a:=31251578880) (b:=31251701760) (c:=31251824640) (lo:=1351843770) (mid:=1351848875) (hi:=1351854028) (u:=5105) (v:=5153) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31251855579=1351855314 :=
  positive_midpoint (a:=31251824640) (b:=31251855579) (c:=31251947520) (lo:=1351854028) (mid:=1351855314) (hi:=1351859117) (u:=1286) (v:=3803) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252193280=1351869378 :=
  positive_midpoint (a:=31251947520) (b:=31252193280) (c:=31252439040) (lo:=1351859117) (mid:=1351869378) (hi:=1351879545) (u:=10261) (v:=10167) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252070400=1351864220 :=
  positive_midpoint (a:=31251947520) (b:=31252070400) (c:=31252193280) (lo:=1351859117) (mid:=1351864220) (hi:=1351869378) (u:=5103) (v:=5158) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252316160=1351874525 :=
  positive_midpoint (a:=31252193280) (b:=31252316160) (c:=31252439040) (lo:=1351869378) (mid:=1351874525) (hi:=1351879545) (u:=5147) (v:=5020) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253222989=1351912085 :=
  positive_midpoint (a:=31252439040) (b:=31253222989) (c:=31254159360) (lo:=1351879545) (mid:=1351912085) (hi:=1351950834) (u:=32540) (v:=38749) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252807680=1351894815 :=
  positive_midpoint (a:=31252439040) (b:=31252807680) (c:=31253222989) (lo:=1351879545) (mid:=1351894815) (hi:=1351912085) (u:=15270) (v:=17270) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252636942=1351887763 :=
  positive_midpoint (a:=31252439040) (b:=31252636942) (c:=31252807680) (lo:=1351879545) (mid:=1351887763) (hi:=1351894815) (u:=8218) (v:=7052) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252561920=1351884673 :=
  positive_midpoint (a:=31252439040) (b:=31252561920) (c:=31252636942) (lo:=1351879545) (mid:=1351884673) (hi:=1351887763) (u:=5128) (v:=3090) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252684800=1351889716 :=
  positive_midpoint (a:=31252636942) (b:=31252684800) (c:=31252807680) (lo:=1351887763) (mid:=1351889716) (hi:=1351894815) (u:=1953) (v:=5099) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253053440=1351905037 :=
  positive_midpoint (a:=31252807680) (b:=31253053440) (c:=31253222989) (lo:=1351894815) (mid:=1351905037) (hi:=1351912085) (u:=10222) (v:=7048) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31252930560=1351899969 :=
  positive_midpoint (a:=31252807680) (b:=31252930560) (c:=31253053440) (lo:=1351894815) (mid:=1351899969) (hi:=1351905037) (u:=5154) (v:=5068) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253176320=1351910163 :=
  positive_midpoint (a:=31253053440) (b:=31253176320) (c:=31253222989) (lo:=1351905037) (mid:=1351910163) (hi:=1351912085) (u:=5126) (v:=1922) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253667840=1351930513 :=
  positive_midpoint (a:=31253222989) (b:=31253667840) (c:=31254159360) (lo:=1351912085) (mid:=1351930513) (hi:=1351950834) (u:=18428) (v:=20321) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253422080=1351920443 :=
  positive_midpoint (a:=31253222989) (b:=31253422080) (c:=31253667840) (lo:=1351912085) (mid:=1351920443) (hi:=1351930513) (u:=8358) (v:=10070) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253299200=1351915270 :=
  positive_midpoint (a:=31253222989) (b:=31253299200) (c:=31253422080) (lo:=1351912085) (mid:=1351915270) (hi:=1351920443) (u:=3185) (v:=5173) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253544960=1351925417 :=
  positive_midpoint (a:=31253422080) (b:=31253544960) (c:=31253667840) (lo:=1351920443) (mid:=1351925417) (hi:=1351930513) (u:=4974) (v:=5096) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253913600=1351940653 :=
  positive_midpoint (a:=31253667840) (b:=31253913600) (c:=31254159360) (lo:=1351930513) (mid:=1351940653) (hi:=1351950834) (u:=10140) (v:=10181) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31253790720=1351935579 :=
  positive_midpoint (a:=31253667840) (b:=31253790720) (c:=31253913600) (lo:=1351930513) (mid:=1351935579) (hi:=1351940653) (u:=5066) (v:=5074) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : Nat.count Nat.Prime 31254036480=1351945759 :=
  positive_midpoint (a:=31253913600) (b:=31254036480) (c:=31254159360) (lo:=1351940653) (mid:=1351945759) (hi:=1351950834) (u:=5106) (v:=5075) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank320027FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31247363503:ℕ).primeCounting=1351669150 := c130 h0 h1
theorem rank320011FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31248925818:ℕ).primeCounting=1351733842 := c144 h0 h1
theorem rank320009FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31249121118:ℕ).primeCounting=1351741826 := c146 h0 h1
theorem rank319993FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31250683608:ℕ).primeCounting=1351806685 := c160 h0 h1
theorem rank319981FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31251855578:ℕ).primeCounting=1351855314 := c171 h0 h1
theorem rank319973FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31252636941:ℕ).primeCounting=1351887763 := c178 h0 h1
theorem rank319967FromCounts (h0 : Nat.count Nat.Prime 31233269760=1351084807) (h1 : Nat.count Nat.Prime 31736586240=1371906527) : (31253222988:ℕ).primeCounting=1351912085 := c184 h0 h1
end ConfirmedCensus31233269760To31736586240
