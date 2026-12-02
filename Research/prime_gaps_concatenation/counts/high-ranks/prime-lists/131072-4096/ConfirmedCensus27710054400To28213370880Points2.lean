module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus27710054400To28213370880Boundaries
import ConfirmedCensus27710054400To28213370880Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus27710054400To28213370880
theorem c160 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727872000=1205674414 :=
  positive_midpoint (a:=27724185600) (b:=27727872000) (c:=27731558400) (lo:=1205520877) (mid:=1205674414) (hi:=1205827851) (u:=153537) (v:=153437) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726151680=1205602730 :=
  positive_midpoint (a:=27724185600) (b:=27726151680) (c:=27727872000) (lo:=1205520877) (mid:=1205602730) (hi:=1205674414) (u:=81853) (v:=71684) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725168640=1205561813 :=
  positive_midpoint (a:=27724185600) (b:=27725168640) (c:=27726151680) (lo:=1205520877) (mid:=1205561813) (hi:=1205602730) (u:=40936) (v:=40917) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724677120=1205541331 :=
  positive_midpoint (a:=27724185600) (b:=27724677120) (c:=27725168640) (lo:=1205520877) (mid:=1205541331) (hi:=1205561813) (u:=20454) (v:=20482) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724431360=1205531179 :=
  positive_midpoint (a:=27724185600) (b:=27724431360) (c:=27724677120) (lo:=1205520877) (mid:=1205531179) (hi:=1205541331) (u:=10302) (v:=10152) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724308480=1205525973 :=
  positive_midpoint (a:=27724185600) (b:=27724308480) (c:=27724431360) (lo:=1205520877) (mid:=1205525973) (hi:=1205531179) (u:=5096) (v:=5206) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724554240=1205536197 :=
  positive_midpoint (a:=27724431360) (b:=27724554240) (c:=27724677120) (lo:=1205531179) (mid:=1205536197) (hi:=1205541331) (u:=5018) (v:=5134) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724922880=1205551474 :=
  positive_midpoint (a:=27724677120) (b:=27724922880) (c:=27725168640) (lo:=1205541331) (mid:=1205551474) (hi:=1205561813) (u:=10143) (v:=10339) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27724800000=1205546376 :=
  positive_midpoint (a:=27724677120) (b:=27724800000) (c:=27724922880) (lo:=1205541331) (mid:=1205546376) (hi:=1205551474) (u:=5045) (v:=5098) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725045760=1205556689 :=
  positive_midpoint (a:=27724922880) (b:=27725045760) (c:=27725168640) (lo:=1205551474) (mid:=1205556689) (hi:=1205561813) (u:=5215) (v:=5124) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725660160=1205582209 :=
  positive_midpoint (a:=27725168640) (b:=27725660160) (c:=27726151680) (lo:=1205561813) (mid:=1205582209) (hi:=1205602730) (u:=20396) (v:=20521) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725414400=1205571991 :=
  positive_midpoint (a:=27725168640) (b:=27725414400) (c:=27725660160) (lo:=1205561813) (mid:=1205571991) (hi:=1205582209) (u:=10178) (v:=10218) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725291520=1205566844 :=
  positive_midpoint (a:=27725168640) (b:=27725291520) (c:=27725414400) (lo:=1205561813) (mid:=1205566844) (hi:=1205571991) (u:=5031) (v:=5147) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725537280=1205577139 :=
  positive_midpoint (a:=27725414400) (b:=27725537280) (c:=27725660160) (lo:=1205571991) (mid:=1205577139) (hi:=1205582209) (u:=5148) (v:=5070) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725905920=1205592449 :=
  positive_midpoint (a:=27725660160) (b:=27725905920) (c:=27726151680) (lo:=1205582209) (mid:=1205592449) (hi:=1205602730) (u:=10240) (v:=10281) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27725783040=1205587311 :=
  positive_midpoint (a:=27725660160) (b:=27725783040) (c:=27725905920) (lo:=1205582209) (mid:=1205587311) (hi:=1205592449) (u:=5102) (v:=5138) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726028800=1205597583 :=
  positive_midpoint (a:=27725905920) (b:=27726028800) (c:=27726151680) (lo:=1205592449) (mid:=1205597583) (hi:=1205602730) (u:=5134) (v:=5147) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727134720=1205643839 :=
  positive_midpoint (a:=27726151680) (b:=27727134720) (c:=27727872000) (lo:=1205602730) (mid:=1205643839) (hi:=1205674414) (u:=41109) (v:=30575) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726643200=1205623256 :=
  positive_midpoint (a:=27726151680) (b:=27726643200) (c:=27727134720) (lo:=1205602730) (mid:=1205623256) (hi:=1205643839) (u:=20526) (v:=20583) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726397440=1205612982 :=
  positive_midpoint (a:=27726151680) (b:=27726397440) (c:=27726643200) (lo:=1205602730) (mid:=1205612982) (hi:=1205623256) (u:=10252) (v:=10274) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726274560=1205607837 :=
  positive_midpoint (a:=27726151680) (b:=27726274560) (c:=27726397440) (lo:=1205602730) (mid:=1205607837) (hi:=1205612982) (u:=5107) (v:=5145) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726520320=1205618120 :=
  positive_midpoint (a:=27726397440) (b:=27726520320) (c:=27726643200) (lo:=1205612982) (mid:=1205618120) (hi:=1205623256) (u:=5138) (v:=5136) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726888960=1205633496 :=
  positive_midpoint (a:=27726643200) (b:=27726888960) (c:=27727134720) (lo:=1205623256) (mid:=1205633496) (hi:=1205643839) (u:=10240) (v:=10343) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27726766080=1205628420 :=
  positive_midpoint (a:=27726643200) (b:=27726766080) (c:=27726888960) (lo:=1205623256) (mid:=1205628420) (hi:=1205633496) (u:=5164) (v:=5076) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727011840=1205638676 :=
  positive_midpoint (a:=27726888960) (b:=27727011840) (c:=27727134720) (lo:=1205633496) (mid:=1205638676) (hi:=1205643839) (u:=5180) (v:=5163) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727503360=1205659172 :=
  positive_midpoint (a:=27727134720) (b:=27727503360) (c:=27727872000) (lo:=1205643839) (mid:=1205659172) (hi:=1205674414) (u:=15333) (v:=15242) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727380480=1205654088 :=
  positive_midpoint (a:=27727134720) (b:=27727380480) (c:=27727503360) (lo:=1205643839) (mid:=1205654088) (hi:=1205659172) (u:=10249) (v:=5084) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727257600=1205648889 :=
  positive_midpoint (a:=27727134720) (b:=27727257600) (c:=27727380480) (lo:=1205643839) (mid:=1205648889) (hi:=1205654088) (u:=5050) (v:=5199) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727483205=1205658339 :=
  positive_midpoint (a:=27727380480) (b:=27727483205) (c:=27727503360) (lo:=1205654088) (mid:=1205658339) (hi:=1205659172) (u:=4251) (v:=833) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727749120=1205669393 :=
  positive_midpoint (a:=27727503360) (b:=27727749120) (c:=27727872000) (lo:=1205659172) (mid:=1205669393) (hi:=1205674414) (u:=10221) (v:=5021) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727626240=1205664301 :=
  positive_midpoint (a:=27727503360) (b:=27727626240) (c:=27727749120) (lo:=1205659172) (mid:=1205664301) (hi:=1205669393) (u:=5129) (v:=5092) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727790733=1205671137 :=
  positive_midpoint (a:=27727749120) (b:=27727790733) (c:=27727872000) (lo:=1205669393) (mid:=1205671137) (hi:=1205674414) (u:=1744) (v:=3277) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729715200=1205751160 :=
  positive_midpoint (a:=27727872000) (b:=27729715200) (c:=27731558400) (lo:=1205674414) (mid:=1205751160) (hi:=1205827851) (u:=76746) (v:=76691) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728732160=1205710287 :=
  positive_midpoint (a:=27727872000) (b:=27728732160) (c:=27729715200) (lo:=1205674414) (mid:=1205710287) (hi:=1205751160) (u:=35873) (v:=40873) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728363520=1205694880 :=
  positive_midpoint (a:=27727872000) (b:=27728363520) (c:=27728732160) (lo:=1205674414) (mid:=1205694880) (hi:=1205710287) (u:=20466) (v:=15407) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728117760=1205684646 :=
  positive_midpoint (a:=27727872000) (b:=27728117760) (c:=27728363520) (lo:=1205674414) (mid:=1205684646) (hi:=1205694880) (u:=10232) (v:=10234) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27727994880=1205679550 :=
  positive_midpoint (a:=27727872000) (b:=27727994880) (c:=27728117760) (lo:=1205674414) (mid:=1205679550) (hi:=1205684646) (u:=5136) (v:=5096) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728240640=1205689753 :=
  positive_midpoint (a:=27728117760) (b:=27728240640) (c:=27728363520) (lo:=1205684646) (mid:=1205689753) (hi:=1205694880) (u:=5107) (v:=5127) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728609280=1205705150 :=
  positive_midpoint (a:=27728363520) (b:=27728609280) (c:=27728732160) (lo:=1205694880) (mid:=1205705150) (hi:=1205710287) (u:=10270) (v:=5137) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728486400=1205700063 :=
  positive_midpoint (a:=27728363520) (b:=27728486400) (c:=27728609280) (lo:=1205694880) (mid:=1205700063) (hi:=1205705150) (u:=5183) (v:=5087) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728713360=1205709506 :=
  positive_midpoint (a:=27728609280) (b:=27728713360) (c:=27728732160) (lo:=1205705150) (mid:=1205709506) (hi:=1205710287) (u:=4356) (v:=781) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729223680=1205730761 :=
  positive_midpoint (a:=27728732160) (b:=27729223680) (c:=27729715200) (lo:=1205710287) (mid:=1205730761) (hi:=1205751160) (u:=20474) (v:=20399) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728977920=1205720588 :=
  positive_midpoint (a:=27728732160) (b:=27728977920) (c:=27729223680) (lo:=1205710287) (mid:=1205720588) (hi:=1205730761) (u:=10301) (v:=10173) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27728855040=1205715398 :=
  positive_midpoint (a:=27728732160) (b:=27728855040) (c:=27728977920) (lo:=1205710287) (mid:=1205715398) (hi:=1205720588) (u:=5111) (v:=5190) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729100800=1205725667 :=
  positive_midpoint (a:=27728977920) (b:=27729100800) (c:=27729223680) (lo:=1205720588) (mid:=1205725667) (hi:=1205730761) (u:=5079) (v:=5094) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729469440=1205740946 :=
  positive_midpoint (a:=27729223680) (b:=27729469440) (c:=27729715200) (lo:=1205730761) (mid:=1205740946) (hi:=1205751160) (u:=10185) (v:=10214) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729346560=1205735853 :=
  positive_midpoint (a:=27729223680) (b:=27729346560) (c:=27729469440) (lo:=1205730761) (mid:=1205735853) (hi:=1205740946) (u:=5092) (v:=5093) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729592320=1205746080 :=
  positive_midpoint (a:=27729469440) (b:=27729592320) (c:=27729715200) (lo:=1205740946) (mid:=1205746080) (hi:=1205751160) (u:=5134) (v:=5080) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730698240=1205791976 :=
  positive_midpoint (a:=27729715200) (b:=27730698240) (c:=27731558400) (lo:=1205751160) (mid:=1205791976) (hi:=1205827851) (u:=40816) (v:=35875) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730206720=1205771634 :=
  positive_midpoint (a:=27729715200) (b:=27730206720) (c:=27730698240) (lo:=1205751160) (mid:=1205771634) (hi:=1205791976) (u:=20474) (v:=20342) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729960960=1205761401 :=
  positive_midpoint (a:=27729715200) (b:=27729960960) (c:=27730206720) (lo:=1205751160) (mid:=1205761401) (hi:=1205771634) (u:=10241) (v:=10233) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27729838080=1205756259 :=
  positive_midpoint (a:=27729715200) (b:=27729838080) (c:=27729960960) (lo:=1205751160) (mid:=1205756259) (hi:=1205761401) (u:=5099) (v:=5142) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730083840=1205766578 :=
  positive_midpoint (a:=27729960960) (b:=27730083840) (c:=27730206720) (lo:=1205761401) (mid:=1205766578) (hi:=1205771634) (u:=5177) (v:=5056) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730452480=1205781772 :=
  positive_midpoint (a:=27730206720) (b:=27730452480) (c:=27730698240) (lo:=1205771634) (mid:=1205781772) (hi:=1205791976) (u:=10138) (v:=10204) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730329600=1205776707 :=
  positive_midpoint (a:=27730206720) (b:=27730329600) (c:=27730452480) (lo:=1205771634) (mid:=1205776707) (hi:=1205781772) (u:=5073) (v:=5065) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730575360=1205786841 :=
  positive_midpoint (a:=27730452480) (b:=27730575360) (c:=27730698240) (lo:=1205781772) (mid:=1205786841) (hi:=1205791976) (u:=5069) (v:=5135) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731066880=1205807367 :=
  positive_midpoint (a:=27730698240) (b:=27731066880) (c:=27731558400) (lo:=1205791976) (mid:=1205807367) (hi:=1205827851) (u:=15391) (v:=20484) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730821120=1205797060 :=
  positive_midpoint (a:=27730698240) (b:=27730821120) (c:=27731066880) (lo:=1205791976) (mid:=1205797060) (hi:=1205807367) (u:=5084) (v:=10307) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730712597=1205792559 :=
  positive_midpoint (a:=27730698240) (b:=27730712597) (c:=27730821120) (lo:=1205791976) (mid:=1205792559) (hi:=1205797060) (u:=583) (v:=4501) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27730944000=1205802258 :=
  positive_midpoint (a:=27730821120) (b:=27730944000) (c:=27731066880) (lo:=1205797060) (mid:=1205802258) (hi:=1205807367) (u:=5198) (v:=5109) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731312640=1205817667 :=
  positive_midpoint (a:=27731066880) (b:=27731312640) (c:=27731558400) (lo:=1205807367) (mid:=1205817667) (hi:=1205827851) (u:=10300) (v:=10184) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731189760=1205812537 :=
  positive_midpoint (a:=27731066880) (b:=27731189760) (c:=27731312640) (lo:=1205807367) (mid:=1205812537) (hi:=1205817667) (u:=5170) (v:=5130) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : Nat.count Nat.Prime 27731435520=1205822743 :=
  positive_midpoint (a:=27731312640) (b:=27731435520) (c:=27731558400) (lo:=1205817667) (mid:=1205822743) (hi:=1205827851) (u:=5076) (v:=5108) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank360653FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27727483204:ℕ).primeCounting=1205658339 := c155 h0 h1
theorem rank360649FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27727790732:ℕ).primeCounting=1205671137 := c159 h0 h1
theorem rank360637FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27728713359:ℕ).primeCounting=1205709506 := c167 h0 h1
theorem rank360611FromCounts (h0 : Nat.count Nat.Prime 27710054400=1204933133) (h1 : Nat.count Nat.Prime 28213370880=1225856640) : (27730712596:ℕ).primeCounting=1205792559 := c185 h0 h1
end ConfirmedCensus27710054400To28213370880
