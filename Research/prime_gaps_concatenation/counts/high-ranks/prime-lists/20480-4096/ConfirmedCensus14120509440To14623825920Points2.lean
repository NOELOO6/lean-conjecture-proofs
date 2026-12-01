module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c160 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133043200=633132214 :=
  positive_midpoint (a:=14130462720) (b:=14133043200) (c:=14135869440) (lo:=633022072) (mid:=633132214) (hi:=633253300) (u:=110142) (v:=121086) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131568640=633069353 :=
  positive_midpoint (a:=14130462720) (b:=14131568640) (c:=14133043200) (lo:=633022072) (mid:=633069353) (hi:=633132214) (u:=47281) (v:=62861) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130900181=633040753 :=
  positive_midpoint (a:=14130462720) (b:=14130900181) (c:=14131568640) (lo:=633022072) (mid:=633040753) (hi:=633069353) (u:=18681) (v:=28600) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130708480=633032496 :=
  positive_midpoint (a:=14130462720) (b:=14130708480) (c:=14130900181) (lo:=633022072) (mid:=633032496) (hi:=633040753) (u:=10424) (v:=8257) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130585600=633027275 :=
  positive_midpoint (a:=14130462720) (b:=14130585600) (c:=14130708480) (lo:=633022072) (mid:=633027275) (hi:=633032496) (u:=5203) (v:=5221) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130500828=633023654 :=
  positive_midpoint (a:=14130462720) (b:=14130500828) (c:=14130585600) (lo:=633022072) (mid:=633023654) (hi:=633027275) (u:=1582) (v:=3621) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130620631=633028786 :=
  positive_midpoint (a:=14130585600) (b:=14130620631) (c:=14130708480) (lo:=633027275) (mid:=633028786) (hi:=633032496) (u:=1511) (v:=3710) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130831360=633037839 :=
  positive_midpoint (a:=14130708480) (b:=14130831360) (c:=14130900181) (lo:=633032496) (mid:=633037839) (hi:=633040753) (u:=5343) (v:=2914) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130740437=633033873 :=
  positive_midpoint (a:=14130708480) (b:=14130740437) (c:=14130831360) (lo:=633032496) (mid:=633033873) (hi:=633037839) (u:=1377) (v:=3966) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130860245=633039045 :=
  positive_midpoint (a:=14130831360) (b:=14130860245) (c:=14130900181) (lo:=633037839) (mid:=633039045) (hi:=633040753) (u:=1206) (v:=1708) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131219680=633054416 :=
  positive_midpoint (a:=14130900181) (b:=14131219680) (c:=14131568640) (lo:=633040753) (mid:=633054416) (hi:=633069353) (u:=13663) (v:=14937) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131077120=633048342 :=
  positive_midpoint (a:=14130900181) (b:=14131077120) (c:=14131219680) (lo:=633040753) (mid:=633048342) (hi:=633054416) (u:=7589) (v:=6074) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14130954240=633043034 :=
  positive_midpoint (a:=14130900181) (b:=14130954240) (c:=14131077120) (lo:=633040753) (mid:=633043034) (hi:=633048342) (u:=2281) (v:=5308) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131200000=633053578 :=
  positive_midpoint (a:=14131077120) (b:=14131200000) (c:=14131219680) (lo:=633048342) (mid:=633053578) (hi:=633054416) (u:=5236) (v:=838) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131339496=633059525 :=
  positive_midpoint (a:=14131219680) (b:=14131339496) (c:=14131568640) (lo:=633054416) (mid:=633059525) (hi:=633069353) (u:=5109) (v:=9828) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131322880=633058820 :=
  positive_midpoint (a:=14131219680) (b:=14131322880) (c:=14131339496) (lo:=633054416) (mid:=633058820) (hi:=633059525) (u:=4404) (v:=705) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131445760=633064074 :=
  positive_midpoint (a:=14131339496) (b:=14131445760) (c:=14131568640) (lo:=633059525) (mid:=633064074) (hi:=633069353) (u:=4549) (v:=5279) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132305920=633100778 :=
  positive_midpoint (a:=14131568640) (b:=14132305920) (c:=14133043200) (lo:=633069353) (mid:=633100778) (hi:=633132214) (u:=31425) (v:=31436) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131814400=633079884 :=
  positive_midpoint (a:=14131568640) (b:=14131814400) (c:=14132305920) (lo:=633069353) (mid:=633079884) (hi:=633100778) (u:=10531) (v:=20894) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131691520=633074626 :=
  positive_midpoint (a:=14131568640) (b:=14131691520) (c:=14131814400) (lo:=633069353) (mid:=633074626) (hi:=633079884) (u:=5273) (v:=5258) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131619074=633071473 :=
  positive_midpoint (a:=14131568640) (b:=14131619074) (c:=14131691520) (lo:=633069353) (mid:=633071473) (hi:=633074626) (u:=2120) (v:=3153) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131738897=633076678 :=
  positive_midpoint (a:=14131691520) (b:=14131738897) (c:=14131814400) (lo:=633074626) (mid:=633076678) (hi:=633079884) (u:=2052) (v:=3206) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132060160=633090297 :=
  positive_midpoint (a:=14131814400) (b:=14132060160) (c:=14132305920) (lo:=633079884) (mid:=633090297) (hi:=633100778) (u:=10413) (v:=10481) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14131937280=633085076 :=
  positive_midpoint (a:=14131814400) (b:=14131937280) (c:=14132060160) (lo:=633079884) (mid:=633085076) (hi:=633090297) (u:=5192) (v:=5221) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132183040=633095519 :=
  positive_midpoint (a:=14132060160) (b:=14132183040) (c:=14132305920) (lo:=633090297) (mid:=633095519) (hi:=633100778) (u:=5222) (v:=5259) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132797440=633121814 :=
  positive_midpoint (a:=14132305920) (b:=14132797440) (c:=14133043200) (lo:=633100778) (mid:=633121814) (hi:=633132214) (u:=21036) (v:=10400) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132551680=633111323 :=
  positive_midpoint (a:=14132305920) (b:=14132551680) (c:=14132797440) (lo:=633100778) (mid:=633111323) (hi:=633121814) (u:=10545) (v:=10491) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132428800=633106040 :=
  positive_midpoint (a:=14132305920) (b:=14132428800) (c:=14132551680) (lo:=633100778) (mid:=633106040) (hi:=633111323) (u:=5262) (v:=5283) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132674560=633116541 :=
  positive_midpoint (a:=14132551680) (b:=14132674560) (c:=14132797440) (lo:=633111323) (mid:=633116541) (hi:=633121814) (u:=5218) (v:=5273) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132920320=633127007 :=
  positive_midpoint (a:=14132797440) (b:=14132920320) (c:=14133043200) (lo:=633121814) (mid:=633127007) (hi:=633132214) (u:=5193) (v:=5207) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14132817392=633122657 :=
  positive_midpoint (a:=14132797440) (b:=14132817392) (c:=14132920320) (lo:=633121814) (mid:=633122657) (hi:=633127007) (u:=843) (v:=4350) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133017131=633131100 :=
  positive_midpoint (a:=14132920320) (b:=14133017131) (c:=14133043200) (lo:=633127007) (mid:=633131100) (hi:=633132214) (u:=4093) (v:=1114) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134517760=633195346 :=
  positive_midpoint (a:=14133043200) (b:=14134517760) (c:=14135869440) (lo:=633132214) (mid:=633195346) (hi:=633253300) (u:=63132) (v:=57954) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133736240=633161871 :=
  positive_midpoint (a:=14133043200) (b:=14133736240) (c:=14134517760) (lo:=633132214) (mid:=633161871) (hi:=633195346) (u:=29657) (v:=33475) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133411840=633148006 :=
  positive_midpoint (a:=14133043200) (b:=14133411840) (c:=14133736240) (lo:=633132214) (mid:=633148006) (hi:=633161871) (u:=15792) (v:=13865) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133166080=633137504 :=
  positive_midpoint (a:=14133043200) (b:=14133166080) (c:=14133411840) (lo:=633132214) (mid:=633137504) (hi:=633148006) (u:=5290) (v:=10502) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133057080=633132818 :=
  positive_midpoint (a:=14133043200) (b:=14133057080) (c:=14133166080) (lo:=633132214) (mid:=633132818) (hi:=633137504) (u:=604) (v:=4686) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133288960=633142723 :=
  positive_midpoint (a:=14133166080) (b:=14133288960) (c:=14133411840) (lo:=633137504) (mid:=633142723) (hi:=633148006) (u:=5219) (v:=5283) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133534720=633153242 :=
  positive_midpoint (a:=14133411840) (b:=14133534720) (c:=14133736240) (lo:=633148006) (mid:=633153242) (hi:=633161871) (u:=5236) (v:=8629) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133416627=633148188 :=
  positive_midpoint (a:=14133411840) (b:=14133416627) (c:=14133534720) (lo:=633148006) (mid:=633148188) (hi:=633153242) (u:=182) (v:=5054) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133657600=633158449 :=
  positive_midpoint (a:=14133534720) (b:=14133657600) (c:=14133736240) (lo:=633153242) (mid:=633158449) (hi:=633161871) (u:=5207) (v:=3422) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134149120=633179609 :=
  positive_midpoint (a:=14133736240) (b:=14134149120) (c:=14134517760) (lo:=633161871) (mid:=633179609) (hi:=633195346) (u:=17738) (v:=15737) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133903360=633169062 :=
  positive_midpoint (a:=14133736240) (b:=14133903360) (c:=14134149120) (lo:=633161871) (mid:=633169062) (hi:=633179609) (u:=7191) (v:=10547) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14133780480=633163743 :=
  positive_midpoint (a:=14133736240) (b:=14133780480) (c:=14133903360) (lo:=633161871) (mid:=633163743) (hi:=633169062) (u:=1872) (v:=5319) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134026240=633174370 :=
  positive_midpoint (a:=14133903360) (b:=14134026240) (c:=14134149120) (lo:=633169062) (mid:=633174370) (hi:=633179609) (u:=5308) (v:=5239) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134272000=633184836 :=
  positive_midpoint (a:=14134149120) (b:=14134272000) (c:=14134517760) (lo:=633179609) (mid:=633184836) (hi:=633195346) (u:=5227) (v:=10510) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134255641=633184132 :=
  positive_midpoint (a:=14134149120) (b:=14134255641) (c:=14134272000) (lo:=633179609) (mid:=633184132) (hi:=633184836) (u:=4523) (v:=704) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134394880=633190140 :=
  positive_midpoint (a:=14134272000) (b:=14134394880) (c:=14134517760) (lo:=633184836) (mid:=633190140) (hi:=633195346) (u:=5304) (v:=5206) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135255040=633226902 :=
  positive_midpoint (a:=14134517760) (b:=14135255040) (c:=14135869440) (lo:=633195346) (mid:=633226902) (hi:=633253300) (u:=31556) (v:=26398) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134934916=633213319 :=
  positive_midpoint (a:=14134517760) (b:=14134934916) (c:=14135255040) (lo:=633195346) (mid:=633213319) (hi:=633226902) (u:=17973) (v:=13583) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134763520=633205949 :=
  positive_midpoint (a:=14134517760) (b:=14134763520) (c:=14134934916) (lo:=633195346) (mid:=633205949) (hi:=633213319) (u:=10603) (v:=7370) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134640640=633200677 :=
  positive_midpoint (a:=14134517760) (b:=14134640640) (c:=14134763520) (lo:=633195346) (mid:=633200677) (hi:=633205949) (u:=5331) (v:=5272) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14134886400=633211210 :=
  positive_midpoint (a:=14134763520) (b:=14134886400) (c:=14134934916) (lo:=633205949) (mid:=633211210) (hi:=633213319) (u:=5261) (v:=2109) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135094755=633220111 :=
  positive_midpoint (a:=14134934916) (b:=14135094755) (c:=14135255040) (lo:=633213319) (mid:=633220111) (hi:=633226902) (u:=6792) (v:=6791) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135009280=633216462 :=
  positive_midpoint (a:=14134934916) (b:=14135009280) (c:=14135094755) (lo:=633213319) (mid:=633216462) (hi:=633220111) (u:=3143) (v:=3649) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135132160=633221681 :=
  positive_midpoint (a:=14135094755) (b:=14135132160) (c:=14135255040) (lo:=633220111) (mid:=633221681) (hi:=633226902) (u:=1570) (v:=5221) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135623680=633242663 :=
  positive_midpoint (a:=14135255040) (b:=14135623680) (c:=14135869440) (lo:=633226902) (mid:=633242663) (hi:=633253300) (u:=15761) (v:=10637) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135500800=633237394 :=
  positive_midpoint (a:=14135255040) (b:=14135500800) (c:=14135623680) (lo:=633226902) (mid:=633237394) (hi:=633242663) (u:=10492) (v:=5269) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135377920=633232099 :=
  positive_midpoint (a:=14135255040) (b:=14135377920) (c:=14135500800) (lo:=633226902) (mid:=633232099) (hi:=633237394) (u:=5197) (v:=5295) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135534331=633238825 :=
  positive_midpoint (a:=14135500800) (b:=14135534331) (c:=14135623680) (lo:=633237394) (mid:=633238825) (hi:=633242663) (u:=1431) (v:=3838) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135694183=633245696 :=
  positive_midpoint (a:=14135623680) (b:=14135694183) (c:=14135869440) (lo:=633242663) (mid:=633245696) (hi:=633253300) (u:=3033) (v:=7604) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135654220=633243964 :=
  positive_midpoint (a:=14135623680) (b:=14135654220) (c:=14135694183) (lo:=633242663) (mid:=633243964) (hi:=633245696) (u:=1301) (v:=1732) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135746560=633247962 :=
  positive_midpoint (a:=14135694183) (b:=14135746560) (c:=14135869440) (lo:=633245696) (mid:=633247962) (hi:=633253300) (u:=2266) (v:=5338) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank707689FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14130500827:ℕ).primeCounting=633023654 := c129 h0 h1
theorem rank707683FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14130620630:ℕ).primeCounting=633028786 := c131 h0 h1
theorem rank707677FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14130740436:ℕ).primeCounting=633033873 := c133 h0 h1
theorem rank707671FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14130860244:ℕ).primeCounting=633039045 := c135 h0 h1
theorem rank707669FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14130900180:ℕ).primeCounting=633040753 := c136 h0 h1
theorem rank707653FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14131219679:ℕ).primeCounting=633054416 := c140 h0 h1
theorem rank707647FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14131339495:ℕ).primeCounting=633059525 := c142 h0 h1
theorem rank707633FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14131619073:ℕ).primeCounting=633071473 := c145 h0 h1
theorem rank707627FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14131738896:ℕ).primeCounting=633076678 := c147 h0 h1
theorem rank707573FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14132817391:ℕ).primeCounting=633122657 := c157 h0 h1
theorem rank707563FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14133017130:ℕ).primeCounting=633131100 := c159 h0 h1
theorem rank707561FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14133057079:ℕ).primeCounting=633132818 := c161 h0 h1
theorem rank707543FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14133416626:ℕ).primeCounting=633148188 := c165 h0 h1
theorem rank707527FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14133736239:ℕ).primeCounting=633161871 := c168 h0 h1
theorem rank707501FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14134255640:ℕ).primeCounting=633184132 := c173 h0 h1
theorem rank707467FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14134934915:ℕ).primeCounting=633213319 := c180 h0 h1
theorem rank707459FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14135094754:ℕ).primeCounting=633220111 := c182 h0 h1
theorem rank707437FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14135534330:ℕ).primeCounting=633238825 := c187 h0 h1
theorem rank707431FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14135654219:ℕ).primeCounting=633243964 := c189 h0 h1
theorem rank707429FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14135694182:ℕ).primeCounting=633245696 := c190 h0 h1
end ConfirmedCensus14120509440To14623825920
