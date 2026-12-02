module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus39286333440To39789649920Boundaries
import ConfirmedCensus39286333440To39789649920Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus39286333440To39789649920
theorem c160 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305134080=1683480530 :=
  positive_midpoint (a:=39301324800) (b:=39305134080) (c:=39308820480) (lo:=1683324651) (mid:=1683480530) (hi:=1683631603) (u:=155879) (v:=151073) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303168000=1683400209 :=
  positive_midpoint (a:=39301324800) (b:=39303168000) (c:=39305134080) (lo:=1683324651) (mid:=1683400209) (hi:=1683480530) (u:=75558) (v:=80321) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302307840=1683364867 :=
  positive_midpoint (a:=39301324800) (b:=39302307840) (c:=39303168000) (lo:=1683324651) (mid:=1683364867) (hi:=1683400209) (u:=40216) (v:=35342) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39301816320=1683344719 :=
  positive_midpoint (a:=39301324800) (b:=39301816320) (c:=39302307840) (lo:=1683324651) (mid:=1683344719) (hi:=1683364867) (u:=20068) (v:=20148) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39301570560=1683334705 :=
  positive_midpoint (a:=39301324800) (b:=39301570560) (c:=39301816320) (lo:=1683324651) (mid:=1683334705) (hi:=1683344719) (u:=10054) (v:=10014) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39301447680=1683329655 :=
  positive_midpoint (a:=39301324800) (b:=39301447680) (c:=39301570560) (lo:=1683324651) (mid:=1683329655) (hi:=1683334705) (u:=5004) (v:=5050) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39301693440=1683339733 :=
  positive_midpoint (a:=39301570560) (b:=39301693440) (c:=39301816320) (lo:=1683334705) (mid:=1683339733) (hi:=1683344719) (u:=5028) (v:=4986) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302062080=1683354827 :=
  positive_midpoint (a:=39301816320) (b:=39302062080) (c:=39302307840) (lo:=1683344719) (mid:=1683354827) (hi:=1683364867) (u:=10108) (v:=10040) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39301939200=1683349705 :=
  positive_midpoint (a:=39301816320) (b:=39301939200) (c:=39302062080) (lo:=1683344719) (mid:=1683349705) (hi:=1683354827) (u:=4986) (v:=5122) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302184960=1683359847 :=
  positive_midpoint (a:=39302062080) (b:=39302184960) (c:=39302307840) (lo:=1683354827) (mid:=1683359847) (hi:=1683364867) (u:=5020) (v:=5020) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302676480=1683380046 :=
  positive_midpoint (a:=39302307840) (b:=39302676480) (c:=39303168000) (lo:=1683364867) (mid:=1683380046) (hi:=1683400209) (u:=15179) (v:=20163) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302459941=1683371122 :=
  positive_midpoint (a:=39302307840) (b:=39302459941) (c:=39302676480) (lo:=1683364867) (mid:=1683371122) (hi:=1683380046) (u:=6255) (v:=8924) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302430720=1683369951 :=
  positive_midpoint (a:=39302307840) (b:=39302430720) (c:=39302459941) (lo:=1683364867) (mid:=1683369951) (hi:=1683371122) (u:=5084) (v:=1171) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302553600=1683374993 :=
  positive_midpoint (a:=39302459941) (b:=39302553600) (c:=39302676480) (lo:=1683371122) (mid:=1683374993) (hi:=1683380046) (u:=3871) (v:=5053) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302922240=1683390225 :=
  positive_midpoint (a:=39302676480) (b:=39302922240) (c:=39303168000) (lo:=1683380046) (mid:=1683390225) (hi:=1683400209) (u:=10179) (v:=9984) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39302799360=1683385130 :=
  positive_midpoint (a:=39302676480) (b:=39302799360) (c:=39302922240) (lo:=1683380046) (mid:=1683385130) (hi:=1683390225) (u:=5084) (v:=5095) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303045120=1683395161 :=
  positive_midpoint (a:=39302922240) (b:=39303045120) (c:=39303168000) (lo:=1683390225) (mid:=1683395161) (hi:=1683400209) (u:=4936) (v:=5048) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304151040=1683440321 :=
  positive_midpoint (a:=39303168000) (b:=39304151040) (c:=39305134080) (lo:=1683400209) (mid:=1683440321) (hi:=1683480530) (u:=40112) (v:=40209) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303659520=1683420345 :=
  positive_midpoint (a:=39303168000) (b:=39303659520) (c:=39304151040) (lo:=1683400209) (mid:=1683420345) (hi:=1683440321) (u:=20136) (v:=19976) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303413760=1683410299 :=
  positive_midpoint (a:=39303168000) (b:=39303413760) (c:=39303659520) (lo:=1683400209) (mid:=1683410299) (hi:=1683420345) (u:=10090) (v:=10046) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303290880=1683405264 :=
  positive_midpoint (a:=39303168000) (b:=39303290880) (c:=39303413760) (lo:=1683400209) (mid:=1683405264) (hi:=1683410299) (u:=5055) (v:=5035) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303536640=1683415343 :=
  positive_midpoint (a:=39303413760) (b:=39303536640) (c:=39303659520) (lo:=1683410299) (mid:=1683415343) (hi:=1683420345) (u:=5044) (v:=5002) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303905280=1683430373 :=
  positive_midpoint (a:=39303659520) (b:=39303905280) (c:=39304151040) (lo:=1683420345) (mid:=1683430373) (hi:=1683440321) (u:=10028) (v:=9948) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39303782400=1683425313 :=
  positive_midpoint (a:=39303659520) (b:=39303782400) (c:=39303905280) (lo:=1683420345) (mid:=1683425313) (hi:=1683430373) (u:=4968) (v:=5060) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304028160=1683435322 :=
  positive_midpoint (a:=39303905280) (b:=39304028160) (c:=39304151040) (lo:=1683430373) (mid:=1683435322) (hi:=1683440321) (u:=4949) (v:=4999) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304642560=1683460376 :=
  positive_midpoint (a:=39304151040) (b:=39304642560) (c:=39305134080) (lo:=1683440321) (mid:=1683460376) (hi:=1683480530) (u:=20055) (v:=20154) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304396800=1683450370 :=
  positive_midpoint (a:=39304151040) (b:=39304396800) (c:=39304642560) (lo:=1683440321) (mid:=1683450370) (hi:=1683460376) (u:=10049) (v:=10006) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304273920=1683445359 :=
  positive_midpoint (a:=39304151040) (b:=39304273920) (c:=39304396800) (lo:=1683440321) (mid:=1683445359) (hi:=1683450370) (u:=5038) (v:=5011) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304519680=1683455318 :=
  positive_midpoint (a:=39304396800) (b:=39304519680) (c:=39304642560) (lo:=1683450370) (mid:=1683455318) (hi:=1683460376) (u:=4948) (v:=5058) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304888320=1683470370 :=
  positive_midpoint (a:=39304642560) (b:=39304888320) (c:=39305134080) (lo:=1683460376) (mid:=1683470370) (hi:=1683480530) (u:=9994) (v:=10160) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39304765440=1683465382 :=
  positive_midpoint (a:=39304642560) (b:=39304765440) (c:=39304888320) (lo:=1683460376) (mid:=1683465382) (hi:=1683470370) (u:=5006) (v:=4988) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305011200=1683475470 :=
  positive_midpoint (a:=39304888320) (b:=39305011200) (c:=39305134080) (lo:=1683470370) (mid:=1683475470) (hi:=1683480530) (u:=5100) (v:=5060) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306977280=1683556067 :=
  positive_midpoint (a:=39305134080) (b:=39306977280) (c:=39308820480) (lo:=1683480530) (mid:=1683556067) (hi:=1683631603) (u:=75537) (v:=75536) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306117120=1683520876 :=
  positive_midpoint (a:=39305134080) (b:=39306117120) (c:=39306977280) (lo:=1683480530) (mid:=1683520876) (hi:=1683556067) (u:=40346) (v:=35191) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305625600=1683500694 :=
  positive_midpoint (a:=39305134080) (b:=39305625600) (c:=39306117120) (lo:=1683480530) (mid:=1683500694) (hi:=1683520876) (u:=20164) (v:=20182) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305379840=1683490705 :=
  positive_midpoint (a:=39305134080) (b:=39305379840) (c:=39305625600) (lo:=1683480530) (mid:=1683490705) (hi:=1683500694) (u:=10175) (v:=9989) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305256960=1683485622 :=
  positive_midpoint (a:=39305134080) (b:=39305256960) (c:=39305379840) (lo:=1683480530) (mid:=1683485622) (hi:=1683490705) (u:=5092) (v:=5083) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305502720=1683495702 :=
  positive_midpoint (a:=39305379840) (b:=39305502720) (c:=39305625600) (lo:=1683490705) (mid:=1683495702) (hi:=1683500694) (u:=4997) (v:=4992) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305871360=1683510789 :=
  positive_midpoint (a:=39305625600) (b:=39305871360) (c:=39306117120) (lo:=1683500694) (mid:=1683510789) (hi:=1683520876) (u:=10095) (v:=10087) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305748480=1683505748 :=
  positive_midpoint (a:=39305625600) (b:=39305748480) (c:=39305871360) (lo:=1683500694) (mid:=1683505748) (hi:=1683510789) (u:=5054) (v:=5041) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39305994240=1683515810 :=
  positive_midpoint (a:=39305871360) (b:=39305994240) (c:=39306117120) (lo:=1683510789) (mid:=1683515810) (hi:=1683520876) (u:=5021) (v:=5066) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306485760=1683535876 :=
  positive_midpoint (a:=39306117120) (b:=39306485760) (c:=39306977280) (lo:=1683520876) (mid:=1683535876) (hi:=1683556067) (u:=15000) (v:=20191) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306240000=1683525911 :=
  positive_midpoint (a:=39306117120) (b:=39306240000) (c:=39306485760) (lo:=1683520876) (mid:=1683525911) (hi:=1683535876) (u:=5035) (v:=9965) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306167531=1683522978 :=
  positive_midpoint (a:=39306117120) (b:=39306167531) (c:=39306240000) (lo:=1683520876) (mid:=1683522978) (hi:=1683525911) (u:=2102) (v:=2933) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306362880=1683530912 :=
  positive_midpoint (a:=39306240000) (b:=39306362880) (c:=39306485760) (lo:=1683525911) (mid:=1683530912) (hi:=1683535876) (u:=5001) (v:=4964) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306731520=1683546020 :=
  positive_midpoint (a:=39306485760) (b:=39306731520) (c:=39306977280) (lo:=1683535876) (mid:=1683546020) (hi:=1683556067) (u:=10144) (v:=10047) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306608640=1683540993 :=
  positive_midpoint (a:=39306485760) (b:=39306608640) (c:=39306731520) (lo:=1683535876) (mid:=1683540993) (hi:=1683546020) (u:=5117) (v:=5027) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39306854400=1683551077 :=
  positive_midpoint (a:=39306731520) (b:=39306854400) (c:=39306977280) (lo:=1683546020) (mid:=1683551077) (hi:=1683556067) (u:=5057) (v:=4990) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307837440=1683591221 :=
  positive_midpoint (a:=39306977280) (b:=39307837440) (c:=39308820480) (lo:=1683556067) (mid:=1683591221) (hi:=1683631603) (u:=35154) (v:=40382) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307345920=1683571232 :=
  positive_midpoint (a:=39306977280) (b:=39307345920) (c:=39307837440) (lo:=1683556067) (mid:=1683571232) (hi:=1683591221) (u:=15165) (v:=19989) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307100160=1683561130 :=
  positive_midpoint (a:=39306977280) (b:=39307100160) (c:=39307345920) (lo:=1683556067) (mid:=1683561130) (hi:=1683571232) (u:=5063) (v:=10102) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307094538=1683560902 :=
  positive_midpoint (a:=39306977280) (b:=39307094538) (c:=39307100160) (lo:=1683556067) (mid:=1683560902) (hi:=1683561130) (u:=4835) (v:=228) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307223040=1683566161 :=
  positive_midpoint (a:=39307100160) (b:=39307223040) (c:=39307345920) (lo:=1683561130) (mid:=1683566161) (hi:=1683571232) (u:=5031) (v:=5071) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307591680=1683581288 :=
  positive_midpoint (a:=39307345920) (b:=39307591680) (c:=39307837440) (lo:=1683571232) (mid:=1683581288) (hi:=1683591221) (u:=10056) (v:=9933) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307468800=1683576242 :=
  positive_midpoint (a:=39307345920) (b:=39307468800) (c:=39307591680) (lo:=1683571232) (mid:=1683576242) (hi:=1683581288) (u:=5010) (v:=5046) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307714560=1683586280 :=
  positive_midpoint (a:=39307591680) (b:=39307714560) (c:=39307837440) (lo:=1683581288) (mid:=1683586280) (hi:=1683591221) (u:=4992) (v:=4941) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308328960=1683611305 :=
  positive_midpoint (a:=39307837440) (b:=39308328960) (c:=39308820480) (lo:=1683591221) (mid:=1683611305) (hi:=1683631603) (u:=20084) (v:=20298) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308083200=1683601262 :=
  positive_midpoint (a:=39307837440) (b:=39308083200) (c:=39308328960) (lo:=1683591221) (mid:=1683601262) (hi:=1683611305) (u:=10041) (v:=10043) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39307960320=1683596245 :=
  positive_midpoint (a:=39307837440) (b:=39307960320) (c:=39308083200) (lo:=1683591221) (mid:=1683596245) (hi:=1683601262) (u:=5024) (v:=5017) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308206080=1683606292 :=
  positive_midpoint (a:=39308083200) (b:=39308206080) (c:=39308328960) (lo:=1683601262) (mid:=1683606292) (hi:=1683611305) (u:=5030) (v:=5013) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308574720=1683621528 :=
  positive_midpoint (a:=39308328960) (b:=39308574720) (c:=39308820480) (lo:=1683611305) (mid:=1683621528) (hi:=1683631603) (u:=10223) (v:=10075) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308451840=1683616408 :=
  positive_midpoint (a:=39308328960) (b:=39308451840) (c:=39308574720) (lo:=1683611305) (mid:=1683616408) (hi:=1683621528) (u:=5103) (v:=5120) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : Nat.count Nat.Prime 39308697600=1683626545 :=
  positive_midpoint (a:=39308574720) (b:=39308697600) (c:=39308820480) (lo:=1683621528) (mid:=1683626545) (hi:=1683631603) (u:=5017) (v:=5058) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank254437FromCounts (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : (39302459940:ℕ).primeCounting=1683371122 := c138 h0 h1
theorem rank254413FromCounts (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : (39306167530:ℕ).primeCounting=1683522978 := c169 h0 h1
theorem rank254407FromCounts (h0 : Nat.count Nat.Prime 39286333440=1682709867) (h1 : Nat.count Nat.Prime 39789649920=1703337333) : (39307094537:ℕ).primeCounting=1683560902 := c177 h0 h1
end ConfirmedCensus39286333440To39789649920
