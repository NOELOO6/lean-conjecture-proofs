module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36266434560To36769751040Boundaries
import ConfirmedCensus36266434560To36769751040Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36266434560To36769751040
theorem c160 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284743680=1559470312 :=
  positive_midpoint (a:=36281057280) (b:=36284743680) (c:=36288061440) (lo:=1559318816) (mid:=1559470312) (hi:=1559607158) (u:=151496) (v:=136846) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282900480=1559394681 :=
  positive_midpoint (a:=36281057280) (b:=36282900480) (c:=36284743680) (lo:=1559318816) (mid:=1559394681) (hi:=1559470312) (u:=75865) (v:=75631) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281917440=1559354272 :=
  positive_midpoint (a:=36281057280) (b:=36281917440) (c:=36282900480) (lo:=1559318816) (mid:=1559354272) (hi:=1559394681) (u:=35456) (v:=40409) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281442406=1559334599 :=
  positive_midpoint (a:=36281057280) (b:=36281442406) (c:=36281917440) (lo:=1559318816) (mid:=1559334599) (hi:=1559354272) (u:=15783) (v:=19673) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281303040=1559328906 :=
  positive_midpoint (a:=36281057280) (b:=36281303040) (c:=36281442406) (lo:=1559318816) (mid:=1559328906) (hi:=1559334599) (u:=10090) (v:=5693) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281180160=1559323817 :=
  positive_midpoint (a:=36281057280) (b:=36281180160) (c:=36281303040) (lo:=1559318816) (mid:=1559323817) (hi:=1559328906) (u:=5001) (v:=5089) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281425920=1559333924 :=
  positive_midpoint (a:=36281303040) (b:=36281425920) (c:=36281442406) (lo:=1559328906) (mid:=1559333924) (hi:=1559334599) (u:=5018) (v:=675) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281671680=1559344133 :=
  positive_midpoint (a:=36281442406) (b:=36281671680) (c:=36281917440) (lo:=1559334599) (mid:=1559344133) (hi:=1559354272) (u:=9534) (v:=10139) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281548800=1559339015 :=
  positive_midpoint (a:=36281442406) (b:=36281548800) (c:=36281671680) (lo:=1559334599) (mid:=1559339015) (hi:=1559344133) (u:=4416) (v:=5118) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36281794560=1559349190 :=
  positive_midpoint (a:=36281671680) (b:=36281794560) (c:=36281917440) (lo:=1559344133) (mid:=1559349190) (hi:=1559354272) (u:=5057) (v:=5082) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282408960=1559374466 :=
  positive_midpoint (a:=36281917440) (b:=36282408960) (c:=36282900480) (lo:=1559354272) (mid:=1559374466) (hi:=1559394681) (u:=20194) (v:=20215) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282163200=1559364363 :=
  positive_midpoint (a:=36281917440) (b:=36282163200) (c:=36282408960) (lo:=1559354272) (mid:=1559364363) (hi:=1559374466) (u:=10091) (v:=10103) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282040320=1559359301 :=
  positive_midpoint (a:=36281917440) (b:=36282040320) (c:=36282163200) (lo:=1559354272) (mid:=1559359301) (hi:=1559364363) (u:=5029) (v:=5062) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282286080=1559369399 :=
  positive_midpoint (a:=36282163200) (b:=36282286080) (c:=36282408960) (lo:=1559364363) (mid:=1559369399) (hi:=1559374466) (u:=5036) (v:=5067) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282654720=1559384590 :=
  positive_midpoint (a:=36282408960) (b:=36282654720) (c:=36282900480) (lo:=1559374466) (mid:=1559384590) (hi:=1559394681) (u:=10124) (v:=10091) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282531840=1559379533 :=
  positive_midpoint (a:=36282408960) (b:=36282531840) (c:=36282654720) (lo:=1559374466) (mid:=1559379533) (hi:=1559384590) (u:=5067) (v:=5057) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36282777600=1559389666 :=
  positive_midpoint (a:=36282654720) (b:=36282777600) (c:=36282900480) (lo:=1559384590) (mid:=1559389666) (hi:=1559394681) (u:=5076) (v:=5015) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283883520=1559435042 :=
  positive_midpoint (a:=36282900480) (b:=36283883520) (c:=36284743680) (lo:=1559394681) (mid:=1559435042) (hi:=1559470312) (u:=40361) (v:=35270) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283392000=1559414844 :=
  positive_midpoint (a:=36282900480) (b:=36283392000) (c:=36283883520) (lo:=1559394681) (mid:=1559414844) (hi:=1559435042) (u:=20163) (v:=20198) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283146240=1559404754 :=
  positive_midpoint (a:=36282900480) (b:=36283146240) (c:=36283392000) (lo:=1559394681) (mid:=1559404754) (hi:=1559414844) (u:=10073) (v:=10090) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283023360=1559399691 :=
  positive_midpoint (a:=36282900480) (b:=36283023360) (c:=36283146240) (lo:=1559394681) (mid:=1559399691) (hi:=1559404754) (u:=5010) (v:=5063) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283269120=1559409786 :=
  positive_midpoint (a:=36283146240) (b:=36283269120) (c:=36283392000) (lo:=1559404754) (mid:=1559409786) (hi:=1559414844) (u:=5032) (v:=5058) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283637760=1559424962 :=
  positive_midpoint (a:=36283392000) (b:=36283637760) (c:=36283883520) (lo:=1559414844) (mid:=1559424962) (hi:=1559435042) (u:=10118) (v:=10080) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283514880=1559419926 :=
  positive_midpoint (a:=36283392000) (b:=36283514880) (c:=36283637760) (lo:=1559414844) (mid:=1559419926) (hi:=1559424962) (u:=5082) (v:=5036) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36283760640=1559429991 :=
  positive_midpoint (a:=36283637760) (b:=36283760640) (c:=36283883520) (lo:=1559424962) (mid:=1559429991) (hi:=1559435042) (u:=5029) (v:=5051) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284375040=1559455137 :=
  positive_midpoint (a:=36283883520) (b:=36284375040) (c:=36284743680) (lo:=1559435042) (mid:=1559455137) (hi:=1559470312) (u:=20095) (v:=15175) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284129280=1559445153 :=
  positive_midpoint (a:=36283883520) (b:=36284129280) (c:=36284375040) (lo:=1559435042) (mid:=1559445153) (hi:=1559455137) (u:=10111) (v:=9984) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284006400=1559440087 :=
  positive_midpoint (a:=36283883520) (b:=36284006400) (c:=36284129280) (lo:=1559435042) (mid:=1559440087) (hi:=1559445153) (u:=5045) (v:=5066) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284252160=1559450141 :=
  positive_midpoint (a:=36284129280) (b:=36284252160) (c:=36284375040) (lo:=1559445153) (mid:=1559450141) (hi:=1559455137) (u:=4988) (v:=4996) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284601904=1559464480 :=
  positive_midpoint (a:=36284375040) (b:=36284601904) (c:=36284743680) (lo:=1559455137) (mid:=1559464480) (hi:=1559470312) (u:=9343) (v:=5832) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284497920=1559460208 :=
  positive_midpoint (a:=36284375040) (b:=36284497920) (c:=36284601904) (lo:=1559455137) (mid:=1559460208) (hi:=1559464480) (u:=5071) (v:=4272) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284620800=1559465236 :=
  positive_midpoint (a:=36284601904) (b:=36284620800) (c:=36284743680) (lo:=1559464480) (mid:=1559465236) (hi:=1559470312) (u:=756) (v:=5076) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286464000=1559541290 :=
  positive_midpoint (a:=36284743680) (b:=36286464000) (c:=36288061440) (lo:=1559470312) (mid:=1559541290) (hi:=1559607158) (u:=70978) (v:=65868) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285603840=1559505828 :=
  positive_midpoint (a:=36284743680) (b:=36285603840) (c:=36286464000) (lo:=1559470312) (mid:=1559505828) (hi:=1559541290) (u:=35516) (v:=35462) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285235200=1559490594 :=
  positive_midpoint (a:=36284743680) (b:=36285235200) (c:=36285603840) (lo:=1559470312) (mid:=1559490594) (hi:=1559505828) (u:=20282) (v:=15234) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284989440=1559480552 :=
  positive_midpoint (a:=36284743680) (b:=36284989440) (c:=36285235200) (lo:=1559470312) (mid:=1559480552) (hi:=1559490594) (u:=10240) (v:=10042) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36284866560=1559475417 :=
  positive_midpoint (a:=36284743680) (b:=36284866560) (c:=36284989440) (lo:=1559470312) (mid:=1559475417) (hi:=1559480552) (u:=5105) (v:=5135) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285112320=1559485567 :=
  positive_midpoint (a:=36284989440) (b:=36285112320) (c:=36285235200) (lo:=1559480552) (mid:=1559485567) (hi:=1559490594) (u:=5015) (v:=5027) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285391865=1559497070 :=
  positive_midpoint (a:=36285235200) (b:=36285391865) (c:=36285603840) (lo:=1559490594) (mid:=1559497070) (hi:=1559505828) (u:=6476) (v:=8758) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285358080=1559495643 :=
  positive_midpoint (a:=36285235200) (b:=36285358080) (c:=36285391865) (lo:=1559490594) (mid:=1559495643) (hi:=1559497070) (u:=5049) (v:=1427) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285480960=1559500796 :=
  positive_midpoint (a:=36285391865) (b:=36285480960) (c:=36285603840) (lo:=1559497070) (mid:=1559500796) (hi:=1559505828) (u:=3726) (v:=5032) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285972480=1559521047 :=
  positive_midpoint (a:=36285603840) (b:=36285972480) (c:=36286464000) (lo:=1559505828) (mid:=1559521047) (hi:=1559541290) (u:=15219) (v:=20243) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285726720=1559510877 :=
  positive_midpoint (a:=36285603840) (b:=36285726720) (c:=36285972480) (lo:=1559505828) (mid:=1559510877) (hi:=1559521047) (u:=5049) (v:=10170) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285655192=1559507925 :=
  positive_midpoint (a:=36285603840) (b:=36285655192) (c:=36285726720) (lo:=1559505828) (mid:=1559507925) (hi:=1559510877) (u:=2097) (v:=2952) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36285849600=1559515993 :=
  positive_midpoint (a:=36285726720) (b:=36285849600) (c:=36285972480) (lo:=1559510877) (mid:=1559515993) (hi:=1559521047) (u:=5116) (v:=5054) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286218240=1559531149 :=
  positive_midpoint (a:=36285972480) (b:=36286218240) (c:=36286464000) (lo:=1559521047) (mid:=1559531149) (hi:=1559541290) (u:=10102) (v:=10141) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286095360=1559526128 :=
  positive_midpoint (a:=36285972480) (b:=36286095360) (c:=36286218240) (lo:=1559521047) (mid:=1559526128) (hi:=1559531149) (u:=5081) (v:=5021) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286341120=1559536259 :=
  positive_midpoint (a:=36286218240) (b:=36286341120) (c:=36286464000) (lo:=1559531149) (mid:=1559536259) (hi:=1559541290) (u:=5110) (v:=5031) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287235240=1559573051 :=
  positive_midpoint (a:=36286464000) (b:=36287235240) (c:=36288061440) (lo:=1559541290) (mid:=1559573051) (hi:=1559607158) (u:=31761) (v:=34107) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286955520=1559561428 :=
  positive_midpoint (a:=36286464000) (b:=36286955520) (c:=36287235240) (lo:=1559541290) (mid:=1559561428) (hi:=1559573051) (u:=20138) (v:=11623) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286709760=1559551345 :=
  positive_midpoint (a:=36286464000) (b:=36286709760) (c:=36286955520) (lo:=1559541290) (mid:=1559551345) (hi:=1559561428) (u:=10055) (v:=10083) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286586880=1559546285 :=
  positive_midpoint (a:=36286464000) (b:=36286586880) (c:=36286709760) (lo:=1559541290) (mid:=1559546285) (hi:=1559551345) (u:=4995) (v:=5060) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286832640=1559556373 :=
  positive_midpoint (a:=36286709760) (b:=36286832640) (c:=36286955520) (lo:=1559551345) (mid:=1559556373) (hi:=1559561428) (u:=5028) (v:=5055) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287078400=1559566589 :=
  positive_midpoint (a:=36286955520) (b:=36287078400) (c:=36287235240) (lo:=1559561428) (mid:=1559566589) (hi:=1559573051) (u:=5161) (v:=6462) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36286971889=1559562145 :=
  positive_midpoint (a:=36286955520) (b:=36286971889) (c:=36287078400) (lo:=1559561428) (mid:=1559562145) (hi:=1559566589) (u:=717) (v:=4444) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287201280=1559571673 :=
  positive_midpoint (a:=36287078400) (b:=36287201280) (c:=36287235240) (lo:=1559566589) (mid:=1559571673) (hi:=1559573051) (u:=5084) (v:=1378) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287692800=1559591957 :=
  positive_midpoint (a:=36287235240) (b:=36287692800) (c:=36288061440) (lo:=1559573051) (mid:=1559591957) (hi:=1559607158) (u:=18906) (v:=15201) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287447040=1559581752 :=
  positive_midpoint (a:=36287235240) (b:=36287447040) (c:=36287692800) (lo:=1559573051) (mid:=1559581752) (hi:=1559591957) (u:=8701) (v:=10205) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287324160=1559576647 :=
  positive_midpoint (a:=36287235240) (b:=36287324160) (c:=36287447040) (lo:=1559573051) (mid:=1559576647) (hi:=1559581752) (u:=3596) (v:=5105) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287569920=1559586854 :=
  positive_midpoint (a:=36287447040) (b:=36287569920) (c:=36287692800) (lo:=1559581752) (mid:=1559586854) (hi:=1559591957) (u:=5102) (v:=5103) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287938560=1559602055 :=
  positive_midpoint (a:=36287692800) (b:=36287938560) (c:=36288061440) (lo:=1559591957) (mid:=1559602055) (hi:=1559607158) (u:=10098) (v:=5103) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36287815680=1559596967 :=
  positive_midpoint (a:=36287692800) (b:=36287815680) (c:=36287938560) (lo:=1559591957) (mid:=1559596967) (hi:=1559602055) (u:=5010) (v:=5088) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : Nat.count Nat.Prime 36288025315=1559605658 :=
  positive_midpoint (a:=36287938560) (b:=36288025315) (c:=36288061440) (lo:=1559602055) (mid:=1559605658) (hi:=1559607158) (u:=3603) (v:=1500) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank275623FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36281442405:ℕ).primeCounting=1559334599 := c132 h0 h1
theorem rank275599FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36284601903:ℕ).primeCounting=1559464480 := c158 h0 h1
theorem rank275593FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36285391864:ℕ).primeCounting=1559497070 := c166 h0 h1
theorem rank275591FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36285655191:ℕ).primeCounting=1559507925 := c169 h0 h1
theorem rank275581FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36286971888:ℕ).primeCounting=1559562145 := c181 h0 h1
theorem rank275579FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36287235239:ℕ).primeCounting=1559573051 := c184 h0 h1
theorem rank275573FromCounts (h0 : Nat.count Nat.Prime 36266434560=1558717689) (h1 : Nat.count Nat.Prime 36769751040=1579410911) : (36288025314:ℕ).primeCounting=1559605658 := c191 h0 h1
end ConfirmedCensus36266434560To36769751040
