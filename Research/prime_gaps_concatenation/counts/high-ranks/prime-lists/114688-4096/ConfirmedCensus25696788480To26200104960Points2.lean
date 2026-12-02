module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Boundaries
import ConfirmedCensus25696788480To26200104960Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem c160 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713745920=1121779041 :=
  positive_midpoint (a:=25710428160) (b:=25713745920) (c:=25717186560) (lo:=1121640405) (mid:=1121779041) (hi:=1121922532) (u:=138636) (v:=143491) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712025600=1121707029 :=
  positive_midpoint (a:=25710428160) (b:=25712025600) (c:=25713745920) (lo:=1121640405) (mid:=1121707029) (hi:=1121779041) (u:=66624) (v:=72012) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711288320=1121676177 :=
  positive_midpoint (a:=25710428160) (b:=25711288320) (c:=25712025600) (lo:=1121640405) (mid:=1121676177) (hi:=1121707029) (u:=35772) (v:=30852) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710919680=1121660832 :=
  positive_midpoint (a:=25710428160) (b:=25710919680) (c:=25711288320) (lo:=1121640405) (mid:=1121660832) (hi:=1121676177) (u:=20427) (v:=15345) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710673920=1121650678 :=
  positive_midpoint (a:=25710428160) (b:=25710673920) (c:=25710919680) (lo:=1121640405) (mid:=1121650678) (hi:=1121660832) (u:=10273) (v:=10154) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710551040=1121645526 :=
  positive_midpoint (a:=25710428160) (b:=25710551040) (c:=25710673920) (lo:=1121640405) (mid:=1121645526) (hi:=1121650678) (u:=5121) (v:=5152) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25710796800=1121655785 :=
  positive_midpoint (a:=25710673920) (b:=25710796800) (c:=25710919680) (lo:=1121650678) (mid:=1121655785) (hi:=1121660832) (u:=5107) (v:=5047) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711104884=1121668557 :=
  positive_midpoint (a:=25710919680) (b:=25711104884) (c:=25711288320) (lo:=1121660832) (mid:=1121668557) (hi:=1121676177) (u:=7725) (v:=7620) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711042560=1121665918 :=
  positive_midpoint (a:=25710919680) (b:=25711042560) (c:=25711104884) (lo:=1121660832) (mid:=1121665918) (hi:=1121668557) (u:=5086) (v:=2639) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711165440=1121671124 :=
  positive_midpoint (a:=25711104884) (b:=25711165440) (c:=25711288320) (lo:=1121668557) (mid:=1121671124) (hi:=1121676177) (u:=2567) (v:=5053) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711534080=1121686552 :=
  positive_midpoint (a:=25711288320) (b:=25711534080) (c:=25712025600) (lo:=1121676177) (mid:=1121686552) (hi:=1121707029) (u:=10375) (v:=20477) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711411200=1121681324 :=
  positive_midpoint (a:=25711288320) (b:=25711411200) (c:=25711534080) (lo:=1121676177) (mid:=1121681324) (hi:=1121686552) (u:=5147) (v:=5228) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711369311=1121679570 :=
  positive_midpoint (a:=25711288320) (b:=25711369311) (c:=25711411200) (lo:=1121676177) (mid:=1121679570) (hi:=1121681324) (u:=3393) (v:=1754) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711501526=1121685179 :=
  positive_midpoint (a:=25711411200) (b:=25711501526) (c:=25711534080) (lo:=1121681324) (mid:=1121685179) (hi:=1121686552) (u:=3855) (v:=1373) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711779840=1121696760 :=
  positive_midpoint (a:=25711534080) (b:=25711779840) (c:=25712025600) (lo:=1121686552) (mid:=1121696760) (hi:=1121707029) (u:=10208) (v:=10269) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711656960=1121691618 :=
  positive_midpoint (a:=25711534080) (b:=25711656960) (c:=25711779840) (lo:=1121686552) (mid:=1121691618) (hi:=1121696760) (u:=5066) (v:=5142) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25711902720=1121701848 :=
  positive_midpoint (a:=25711779840) (b:=25711902720) (c:=25712025600) (lo:=1121696760) (mid:=1121701848) (hi:=1121707029) (u:=5088) (v:=5181) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713008640=1121748227 :=
  positive_midpoint (a:=25712025600) (b:=25713008640) (c:=25713745920) (lo:=1121707029) (mid:=1121748227) (hi:=1121779041) (u:=41198) (v:=30814) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712517120=1121727628 :=
  positive_midpoint (a:=25712025600) (b:=25712517120) (c:=25713008640) (lo:=1121707029) (mid:=1121727628) (hi:=1121748227) (u:=20599) (v:=20599) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712271360=1121717347 :=
  positive_midpoint (a:=25712025600) (b:=25712271360) (c:=25712517120) (lo:=1121707029) (mid:=1121717347) (hi:=1121727628) (u:=10318) (v:=10281) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712148480=1121712163 :=
  positive_midpoint (a:=25712025600) (b:=25712148480) (c:=25712271360) (lo:=1121707029) (mid:=1121712163) (hi:=1121717347) (u:=5134) (v:=5184) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712394240=1121722510 :=
  positive_midpoint (a:=25712271360) (b:=25712394240) (c:=25712517120) (lo:=1121717347) (mid:=1121722510) (hi:=1121727628) (u:=5163) (v:=5118) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712762880=1121737868 :=
  positive_midpoint (a:=25712517120) (b:=25712762880) (c:=25713008640) (lo:=1121727628) (mid:=1121737868) (hi:=1121748227) (u:=10240) (v:=10359) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712640000=1121732707 :=
  positive_midpoint (a:=25712517120) (b:=25712640000) (c:=25712762880) (lo:=1121727628) (mid:=1121732707) (hi:=1121737868) (u:=5079) (v:=5161) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25712885760=1121743044 :=
  positive_midpoint (a:=25712762880) (b:=25712885760) (c:=25713008640) (lo:=1121737868) (mid:=1121743044) (hi:=1121748227) (u:=5176) (v:=5183) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713377280=1121763617 :=
  positive_midpoint (a:=25713008640) (b:=25713377280) (c:=25713745920) (lo:=1121748227) (mid:=1121763617) (hi:=1121779041) (u:=15390) (v:=15424) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713254400=1121758431 :=
  positive_midpoint (a:=25713008640) (b:=25713254400) (c:=25713377280) (lo:=1121748227) (mid:=1121758431) (hi:=1121763617) (u:=10204) (v:=5186) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713131520=1121753268 :=
  positive_midpoint (a:=25713008640) (b:=25713131520) (c:=25713254400) (lo:=1121748227) (mid:=1121753268) (hi:=1121758431) (u:=5041) (v:=5163) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713352687=1121762583 :=
  positive_midpoint (a:=25713254400) (b:=25713352687) (c:=25713377280) (lo:=1121758431) (mid:=1121762583) (hi:=1121763617) (u:=4152) (v:=1034) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713500160=1121768756 :=
  positive_midpoint (a:=25713377280) (b:=25713500160) (c:=25713745920) (lo:=1121763617) (mid:=1121768756) (hi:=1121779041) (u:=5139) (v:=10285) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713484923=1121768143 :=
  positive_midpoint (a:=25713377280) (b:=25713484923) (c:=25713500160) (lo:=1121763617) (mid:=1121768143) (hi:=1121768756) (u:=4526) (v:=613) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713623040=1121773924 :=
  positive_midpoint (a:=25713500160) (b:=25713623040) (c:=25713745920) (lo:=1121768756) (mid:=1121773924) (hi:=1121779041) (u:=5168) (v:=5117) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715343360=1121845616 :=
  positive_midpoint (a:=25713745920) (b:=25715343360) (c:=25717186560) (lo:=1121779041) (mid:=1121845616) (hi:=1121922532) (u:=66575) (v:=76916) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714483200=1121809793 :=
  positive_midpoint (a:=25713745920) (b:=25714483200) (c:=25715343360) (lo:=1121779041) (mid:=1121809793) (hi:=1121845616) (u:=30752) (v:=35823) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714114560=1121794406 :=
  positive_midpoint (a:=25713745920) (b:=25714114560) (c:=25714483200) (lo:=1121779041) (mid:=1121794406) (hi:=1121809793) (u:=15365) (v:=15387) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713868800=1121784167 :=
  positive_midpoint (a:=25713745920) (b:=25713868800) (c:=25714114560) (lo:=1121779041) (mid:=1121784167) (hi:=1121794406) (u:=5126) (v:=10239) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713749399=1121779188 :=
  positive_midpoint (a:=25713745920) (b:=25713749399) (c:=25713868800) (lo:=1121779041) (mid:=1121779188) (hi:=1121784167) (u:=147) (v:=4979) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25713991680=1121789336 :=
  positive_midpoint (a:=25713868800) (b:=25713991680) (c:=25714114560) (lo:=1121784167) (mid:=1121789336) (hi:=1121794406) (u:=5169) (v:=5070) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714237440=1121799508 :=
  positive_midpoint (a:=25714114560) (b:=25714237440) (c:=25714483200) (lo:=1121794406) (mid:=1121799508) (hi:=1121809793) (u:=5102) (v:=10285) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714146124=1121795738 :=
  positive_midpoint (a:=25714114560) (b:=25714146124) (c:=25714237440) (lo:=1121794406) (mid:=1121795738) (hi:=1121799508) (u:=1332) (v:=3770) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714360320=1121804630 :=
  positive_midpoint (a:=25714237440) (b:=25714360320) (c:=25714483200) (lo:=1121799508) (mid:=1121804630) (hi:=1121809793) (u:=5122) (v:=5163) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714939609=1121828747 :=
  positive_midpoint (a:=25714483200) (b:=25714939609) (c:=25715343360) (lo:=1121809793) (mid:=1121828747) (hi:=1121845616) (u:=18954) (v:=16869) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714728960=1121820017 :=
  positive_midpoint (a:=25714483200) (b:=25714728960) (c:=25714939609) (lo:=1121809793) (mid:=1121820017) (hi:=1121828747) (u:=10224) (v:=8730) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714606080=1121814873 :=
  positive_midpoint (a:=25714483200) (b:=25714606080) (c:=25714728960) (lo:=1121809793) (mid:=1121814873) (hi:=1121820017) (u:=5080) (v:=5144) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714851840=1121825065 :=
  positive_midpoint (a:=25714728960) (b:=25714851840) (c:=25714939609) (lo:=1121820017) (mid:=1121825065) (hi:=1121828747) (u:=5048) (v:=3682) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715097600=1121835315 :=
  positive_midpoint (a:=25714939609) (b:=25715097600) (c:=25715343360) (lo:=1121828747) (mid:=1121835315) (hi:=1121845616) (u:=6568) (v:=10301) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25714974720=1121830255 :=
  positive_midpoint (a:=25714939609) (b:=25714974720) (c:=25715097600) (lo:=1121828747) (mid:=1121830255) (hi:=1121835315) (u:=1508) (v:=5060) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715220480=1121840501 :=
  positive_midpoint (a:=25715097600) (b:=25715220480) (c:=25715343360) (lo:=1121835315) (mid:=1121840501) (hi:=1121845616) (u:=5186) (v:=5115) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716262193=1121883855 :=
  positive_midpoint (a:=25715343360) (b:=25716262193) (c:=25717186560) (lo:=1121845616) (mid:=1121883855) (hi:=1121922532) (u:=38239) (v:=38677) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715834880=1121866088 :=
  positive_midpoint (a:=25715343360) (b:=25715834880) (c:=25716262193) (lo:=1121845616) (mid:=1121866088) (hi:=1121883855) (u:=20472) (v:=17767) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715589120=1121855806 :=
  positive_midpoint (a:=25715343360) (b:=25715589120) (c:=25715834880) (lo:=1121845616) (mid:=1121855806) (hi:=1121866088) (u:=10190) (v:=10282) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715466240=1121850689 :=
  positive_midpoint (a:=25715343360) (b:=25715466240) (c:=25715589120) (lo:=1121845616) (mid:=1121850689) (hi:=1121855806) (u:=5073) (v:=5117) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715712000=1121860953 :=
  positive_midpoint (a:=25715589120) (b:=25715712000) (c:=25715834880) (lo:=1121855806) (mid:=1121860953) (hi:=1121866088) (u:=5147) (v:=5135) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716080640=1121876264 :=
  positive_midpoint (a:=25715834880) (b:=25716080640) (c:=25716262193) (lo:=1121866088) (mid:=1121876264) (hi:=1121883855) (u:=10176) (v:=7591) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25715957760=1121871187 :=
  positive_midpoint (a:=25715834880) (b:=25715957760) (c:=25716080640) (lo:=1121866088) (mid:=1121871187) (hi:=1121876264) (u:=5099) (v:=5077) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716203520=1121881423 :=
  positive_midpoint (a:=25716080640) (b:=25716203520) (c:=25716262193) (lo:=1121876264) (mid:=1121881423) (hi:=1121883855) (u:=5159) (v:=2432) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716695040=1121902045 :=
  positive_midpoint (a:=25716262193) (b:=25716695040) (c:=25717186560) (lo:=1121883855) (mid:=1121902045) (hi:=1121922532) (u:=18190) (v:=20487) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716449280=1121891692 :=
  positive_midpoint (a:=25716262193) (b:=25716449280) (c:=25716695040) (lo:=1121883855) (mid:=1121891692) (hi:=1121902045) (u:=7837) (v:=10353) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716326400=1121886525 :=
  positive_midpoint (a:=25716262193) (b:=25716326400) (c:=25716449280) (lo:=1121883855) (mid:=1121886525) (hi:=1121891692) (u:=2670) (v:=5167) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716572160=1121896904 :=
  positive_midpoint (a:=25716449280) (b:=25716572160) (c:=25716695040) (lo:=1121891692) (mid:=1121896904) (hi:=1121902045) (u:=5212) (v:=5141) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716940800=1121912318 :=
  positive_midpoint (a:=25716695040) (b:=25716940800) (c:=25717186560) (lo:=1121902045) (mid:=1121912318) (hi:=1121922532) (u:=10273) (v:=10214) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25716817920=1121907199 :=
  positive_midpoint (a:=25716695040) (b:=25716817920) (c:=25716940800) (lo:=1121902045) (mid:=1121907199) (hi:=1121912318) (u:=5154) (v:=5119) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717063680=1121917416 :=
  positive_midpoint (a:=25716940800) (b:=25717063680) (c:=25717186560) (lo:=1121912318) (mid:=1121917416) (hi:=1121922532) (u:=5098) (v:=5116) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank388937FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25711104883:ℕ).primeCounting=1121668557 := c134 h0 h1
theorem rank388933FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25711369310:ℕ).primeCounting=1121679570 := c137 h0 h1
theorem rank388931FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25711501525:ℕ).primeCounting=1121685179 := c139 h0 h1
theorem rank388903FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25713352686:ℕ).primeCounting=1121762583 := c155 h0 h1
theorem rank388901FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25713484922:ℕ).primeCounting=1121768143 := c157 h0 h1
theorem rank388897FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25713749398:ℕ).primeCounting=1121779188 := c161 h0 h1
theorem rank388891FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25714146123:ℕ).primeCounting=1121795738 := c165 h0 h1
theorem rank388879FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25714939608:ℕ).primeCounting=1121828747 := c172 h0 h1
theorem rank388859FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25716262192:ℕ).primeCounting=1121883855 := c184 h0 h1
end ConfirmedCensus25696788480To26200104960
