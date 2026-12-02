module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus20160307200To20663623680Boundaries
import ConfirmedCensus20160307200To20663623680Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus20160307200To20663623680
theorem c160 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176035840=889626832 :=
  positive_midpoint (a:=20172840960) (b:=20176035840) (c:=20178824745) (lo:=889492045) (mid:=889626832) (hi:=889744627) (u:=134787) (v:=117795) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174346705=889555712 :=
  positive_midpoint (a:=20172840960) (b:=20174346705) (c:=20176035840) (lo:=889492045) (mid:=889555712) (hi:=889626832) (u:=63667) (v:=71120) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173455360=889518057 :=
  positive_midpoint (a:=20172840960) (b:=20173455360) (c:=20174346705) (lo:=889492045) (mid:=889518057) (hi:=889555712) (u:=26012) (v:=37655) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173207157=889507579 :=
  positive_midpoint (a:=20172840960) (b:=20173207157) (c:=20173455360) (lo:=889492045) (mid:=889507579) (hi:=889518057) (u:=15534) (v:=10478) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172963840=889497270 :=
  positive_midpoint (a:=20172840960) (b:=20172963840) (c:=20173207157) (lo:=889492045) (mid:=889497270) (hi:=889507579) (u:=5225) (v:=10309) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20172962985=889497240 :=
  positive_midpoint (a:=20172840960) (b:=20172962985) (c:=20172963840) (lo:=889492045) (mid:=889497240) (hi:=889497270) (u:=5195) (v:=30) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173086720=889502506 :=
  positive_midpoint (a:=20172963840) (b:=20173086720) (c:=20173207157) (lo:=889497270) (mid:=889502506) (hi:=889507579) (u:=5236) (v:=5073) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173332480=889512889 :=
  positive_midpoint (a:=20173207157) (b:=20173332480) (c:=20173455360) (lo:=889507579) (mid:=889512889) (hi:=889518057) (u:=5310) (v:=5168) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173209600=889507677 :=
  positive_midpoint (a:=20173207157) (b:=20173209600) (c:=20173332480) (lo:=889507579) (mid:=889507677) (hi:=889512889) (u:=98) (v:=5212) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173451335=889517887 :=
  positive_midpoint (a:=20173332480) (b:=20173451335) (c:=20173455360) (lo:=889512889) (mid:=889517887) (hi:=889518057) (u:=4998) (v:=170) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173946880=889538784 :=
  positive_midpoint (a:=20173455360) (b:=20173946880) (c:=20174346705) (lo:=889518057) (mid:=889538784) (hi:=889555712) (u:=20727) (v:=16928) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173701120=889528298 :=
  positive_midpoint (a:=20173455360) (b:=20173701120) (c:=20173946880) (lo:=889518057) (mid:=889528298) (hi:=889538784) (u:=10241) (v:=10486) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173578240=889523170 :=
  positive_midpoint (a:=20173455360) (b:=20173578240) (c:=20173701120) (lo:=889518057) (mid:=889523170) (hi:=889528298) (u:=5113) (v:=5128) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20173824000=889533431 :=
  positive_midpoint (a:=20173701120) (b:=20173824000) (c:=20173946880) (lo:=889528298) (mid:=889533431) (hi:=889538784) (u:=5133) (v:=5353) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174192640=889549194 :=
  positive_midpoint (a:=20173946880) (b:=20174192640) (c:=20174346705) (lo:=889538784) (mid:=889549194) (hi:=889555712) (u:=10410) (v:=6518) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174069760=889543946 :=
  positive_midpoint (a:=20173946880) (b:=20174069760) (c:=20174192640) (lo:=889538784) (mid:=889543946) (hi:=889549194) (u:=5162) (v:=5248) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174315520=889554379 :=
  positive_midpoint (a:=20174192640) (b:=20174315520) (c:=20174346705) (lo:=889549194) (mid:=889554379) (hi:=889555712) (u:=5185) (v:=1333) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175175680=889590562 :=
  positive_midpoint (a:=20174346705) (b:=20175175680) (c:=20176035840) (lo:=889555712) (mid:=889590562) (hi:=889626832) (u:=34850) (v:=36270) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174807040=889575067 :=
  positive_midpoint (a:=20174346705) (b:=20174807040) (c:=20175175680) (lo:=889555712) (mid:=889575067) (hi:=889590562) (u:=19355) (v:=15495) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174561280=889564714 :=
  positive_midpoint (a:=20174346705) (b:=20174561280) (c:=20174807040) (lo:=889555712) (mid:=889564714) (hi:=889575067) (u:=9002) (v:=10353) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174438400=889559559 :=
  positive_midpoint (a:=20174346705) (b:=20174438400) (c:=20174561280) (lo:=889555712) (mid:=889559559) (hi:=889564714) (u:=3847) (v:=5155) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174684160=889569913 :=
  positive_midpoint (a:=20174561280) (b:=20174684160) (c:=20174807040) (lo:=889564714) (mid:=889569913) (hi:=889575067) (u:=5199) (v:=5154) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174929920=889580194 :=
  positive_midpoint (a:=20174807040) (b:=20174929920) (c:=20175175680) (lo:=889575067) (mid:=889580194) (hi:=889590562) (u:=5127) (v:=10368) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20174835122=889576224 :=
  positive_midpoint (a:=20174807040) (b:=20174835122) (c:=20174929920) (lo:=889575067) (mid:=889576224) (hi:=889580194) (u:=1157) (v:=3970) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175052800=889585431 :=
  positive_midpoint (a:=20174929920) (b:=20175052800) (c:=20175175680) (lo:=889580194) (mid:=889585431) (hi:=889590562) (u:=5237) (v:=5131) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175649202=889610637 :=
  positive_midpoint (a:=20175175680) (b:=20175649202) (c:=20176035840) (lo:=889590562) (mid:=889610637) (hi:=889626832) (u:=20075) (v:=16195) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175421440=889601042 :=
  positive_midpoint (a:=20175175680) (b:=20175421440) (c:=20175649202) (lo:=889590562) (mid:=889601042) (hi:=889610637) (u:=10480) (v:=9595) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175298560=889595811 :=
  positive_midpoint (a:=20175175680) (b:=20175298560) (c:=20175421440) (lo:=889590562) (mid:=889595811) (hi:=889601042) (u:=5249) (v:=5231) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175544320=889606238 :=
  positive_midpoint (a:=20175421440) (b:=20175544320) (c:=20175649202) (lo:=889601042) (mid:=889606238) (hi:=889610637) (u:=5196) (v:=4399) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175790080=889616508 :=
  positive_midpoint (a:=20175649202) (b:=20175790080) (c:=20176035840) (lo:=889610637) (mid:=889616508) (hi:=889626832) (u:=5871) (v:=10324) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175667200=889611372 :=
  positive_midpoint (a:=20175649202) (b:=20175667200) (c:=20175790080) (lo:=889610637) (mid:=889611372) (hi:=889616508) (u:=735) (v:=5136) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20175912960=889621654 :=
  positive_midpoint (a:=20175790080) (b:=20175912960) (c:=20176035840) (lo:=889616508) (mid:=889621654) (hi:=889626832) (u:=5146) (v:=5178) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177264640=889678587 :=
  positive_midpoint (a:=20176035840) (b:=20177264640) (c:=20178824745) (lo:=889626832) (mid:=889678587) (hi:=889744627) (u:=51755) (v:=66040) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176773120=889657883 :=
  positive_midpoint (a:=20176035840) (b:=20176773120) (c:=20177264640) (lo:=889626832) (mid:=889657883) (hi:=889678587) (u:=31051) (v:=20704) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176381931=889641408 :=
  positive_midpoint (a:=20176035840) (b:=20176381931) (c:=20176773120) (lo:=889626832) (mid:=889641408) (hi:=889657883) (u:=14576) (v:=16475) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176158720=889632036 :=
  positive_midpoint (a:=20176035840) (b:=20176158720) (c:=20176381931) (lo:=889626832) (mid:=889632036) (hi:=889641408) (u:=5204) (v:=9372) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176056267=889627716 :=
  positive_midpoint (a:=20176035840) (b:=20176056267) (c:=20176158720) (lo:=889626832) (mid:=889627716) (hi:=889632036) (u:=884) (v:=4320) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176281600=889637251 :=
  positive_midpoint (a:=20176158720) (b:=20176281600) (c:=20176381931) (lo:=889632036) (mid:=889637251) (hi:=889641408) (u:=5215) (v:=4157) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176527360=889647526 :=
  positive_midpoint (a:=20176381931) (b:=20176527360) (c:=20176773120) (lo:=889641408) (mid:=889647526) (hi:=889657883) (u:=6118) (v:=10357) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176404480=889642390 :=
  positive_midpoint (a:=20176381931) (b:=20176404480) (c:=20176527360) (lo:=889641408) (mid:=889642390) (hi:=889647526) (u:=982) (v:=5136) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176650240=889652721 :=
  positive_midpoint (a:=20176527360) (b:=20176650240) (c:=20176773120) (lo:=889647526) (mid:=889652721) (hi:=889657883) (u:=5195) (v:=5162) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177018880=889668216 :=
  positive_midpoint (a:=20176773120) (b:=20177018880) (c:=20177264640) (lo:=889657883) (mid:=889668216) (hi:=889678587) (u:=10333) (v:=10371) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176870447=889661981 :=
  positive_midpoint (a:=20176773120) (b:=20176870447) (c:=20177018880) (lo:=889657883) (mid:=889661981) (hi:=889668216) (u:=4098) (v:=6235) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176789026=889658559 :=
  positive_midpoint (a:=20176773120) (b:=20176789026) (c:=20176870447) (lo:=889657883) (mid:=889658559) (hi:=889661981) (u:=676) (v:=3422) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20176896000=889663075 :=
  positive_midpoint (a:=20176870447) (b:=20176896000) (c:=20177018880) (lo:=889661981) (mid:=889663075) (hi:=889668216) (u:=1094) (v:=5141) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177114713=889672270 :=
  positive_midpoint (a:=20177018880) (b:=20177114713) (c:=20177264640) (lo:=889668216) (mid:=889672270) (hi:=889678587) (u:=4054) (v:=6317) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177033291=889668836 :=
  positive_midpoint (a:=20177018880) (b:=20177033291) (c:=20177114713) (lo:=889668216) (mid:=889668836) (hi:=889672270) (u:=620) (v:=3434) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177141760=889673431 :=
  positive_midpoint (a:=20177114713) (b:=20177141760) (c:=20177264640) (lo:=889672270) (mid:=889673431) (hi:=889678587) (u:=1161) (v:=5156) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178091839=889713696 :=
  positive_midpoint (a:=20177264640) (b:=20178091839) (c:=20178824745) (lo:=889678587) (mid:=889713696) (hi:=889744627) (u:=35109) (v:=30931) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177756160=889699419 :=
  positive_midpoint (a:=20177264640) (b:=20177756160) (c:=20178091839) (lo:=889678587) (mid:=889699419) (hi:=889713696) (u:=20832) (v:=14277) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177510400=889689006 :=
  positive_midpoint (a:=20177264640) (b:=20177510400) (c:=20177756160) (lo:=889678587) (mid:=889689006) (hi:=889699419) (u:=10419) (v:=10413) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177387520=889683800 :=
  positive_midpoint (a:=20177264640) (b:=20177387520) (c:=20177510400) (lo:=889678587) (mid:=889683800) (hi:=889689006) (u:=5213) (v:=5206) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177633280=889694185 :=
  positive_midpoint (a:=20177510400) (b:=20177633280) (c:=20177756160) (lo:=889689006) (mid:=889694185) (hi:=889699419) (u:=5179) (v:=5234) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178001920=889709930 :=
  positive_midpoint (a:=20177756160) (b:=20178001920) (c:=20178091839) (lo:=889699419) (mid:=889709930) (hi:=889713696) (u:=10511) (v:=3766) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20177879040=889704674 :=
  positive_midpoint (a:=20177756160) (b:=20177879040) (c:=20178001920) (lo:=889699419) (mid:=889704674) (hi:=889709930) (u:=5255) (v:=5256) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178010408=889710268 :=
  positive_midpoint (a:=20178001920) (b:=20178010408) (c:=20178091839) (lo:=889709930) (mid:=889710268) (hi:=889713696) (u:=338) (v:=3428) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178493440=889730724 :=
  positive_midpoint (a:=20178091839) (b:=20178493440) (c:=20178824745) (lo:=889713696) (mid:=889730724) (hi:=889744627) (u:=17028) (v:=13903) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178247680=889720338 :=
  positive_midpoint (a:=20178091839) (b:=20178247680) (c:=20178493440) (lo:=889713696) (mid:=889720338) (hi:=889730724) (u:=6642) (v:=10386) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178124800=889715104 :=
  positive_midpoint (a:=20178091839) (b:=20178124800) (c:=20178247680) (lo:=889713696) (mid:=889715104) (hi:=889720338) (u:=1408) (v:=5234) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178370560=889725519 :=
  positive_midpoint (a:=20178247680) (b:=20178370560) (c:=20178493440) (lo:=889720338) (mid:=889725519) (hi:=889730724) (u:=5181) (v:=5205) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178739200=889741064 :=
  positive_midpoint (a:=20178493440) (b:=20178739200) (c:=20178824745) (lo:=889730724) (mid:=889741064) (hi:=889744627) (u:=10340) (v:=3563) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178616320=889735969 :=
  positive_midpoint (a:=20178493440) (b:=20178616320) (c:=20178739200) (lo:=889730724) (mid:=889735969) (hi:=889741064) (u:=5245) (v:=5095) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : Nat.count Nat.Prime 20178743309=889741240 :=
  positive_midpoint (a:=20178739200) (b:=20178743309) (c:=20178824745) (lo:=889741064) (mid:=889741240) (hi:=889744627) (u:=176) (v:=3387) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank495713FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20172962984:ℕ).primeCounting=889497240 := c129 h0 h1
theorem rank495707FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20173207156:ℕ).primeCounting=889507579 := c132 h0 h1
theorem rank495701FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20173451334:ℕ).primeCounting=889517887 := c135 h0 h1
theorem rank495679FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20174346704:ℕ).primeCounting=889555712 := c144 h0 h1
theorem rank495667FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20174835121:ℕ).primeCounting=889576224 := c149 h0 h1
theorem rank495647FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20175649201:ℕ).primeCounting=889610637 := c156 h0 h1
theorem rank495637FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20176056266:ℕ).primeCounting=889627716 := c161 h0 h1
theorem rank495629FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20176381930:ℕ).primeCounting=889641408 := c164 h0 h1
theorem rank495619FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20176789025:ℕ).primeCounting=889658559 := c169 h0 h1
theorem rank495617FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20176870446:ℕ).primeCounting=889661981 := c170 h0 h1
theorem rank495613FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20177033290:ℕ).primeCounting=889668836 := c173 h0 h1
theorem rank495611FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20177114712:ℕ).primeCounting=889672270 := c174 h0 h1
theorem rank495589FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20178010407:ℕ).primeCounting=889710268 := c183 h0 h1
theorem rank495587FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20178091838:ℕ).primeCounting=889713696 := c184 h0 h1
theorem rank495571FromCounts (h0 : Nat.count Nat.Prime 20160307200=888963860) (h1 : Nat.count Nat.Prime 20663623680=910166351) : (20178743308:ℕ).primeCounting=889741240 := c191 h0 h1
end ConfirmedCensus20160307200To20663623680
