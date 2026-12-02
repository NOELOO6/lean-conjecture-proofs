module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus29220003840To29723320320Boundaries
import ConfirmedCensus29220003840To29723320320Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus29220003840To29723320320
theorem c160 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237452800=1268381255 :=
  positive_midpoint (a:=29234135040) (b:=29237452800) (c:=29241219593) (lo:=1268243737) (mid:=1268381255) (hi:=1268537693) (u:=137518) (v:=156438) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235732480=1268309761 :=
  positive_midpoint (a:=29234135040) (b:=29235732480) (c:=29237452800) (lo:=1268243737) (mid:=1268309761) (hi:=1268381255) (u:=66024) (v:=71494) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234872320=1268274300 :=
  positive_midpoint (a:=29234135040) (b:=29234872320) (c:=29235732480) (lo:=1268243737) (mid:=1268274300) (hi:=1268309761) (u:=30563) (v:=35461) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234551733=1268260972 :=
  positive_midpoint (a:=29234135040) (b:=29234551733) (c:=29234872320) (lo:=1268243737) (mid:=1268260972) (hi:=1268274300) (u:=17235) (v:=13328) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234380800=1268253896 :=
  positive_midpoint (a:=29234135040) (b:=29234380800) (c:=29234551733) (lo:=1268243737) (mid:=1268253896) (hi:=1268260972) (u:=10159) (v:=7076) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234257920=1268248808 :=
  positive_midpoint (a:=29234135040) (b:=29234257920) (c:=29234380800) (lo:=1268243737) (mid:=1268248808) (hi:=1268253896) (u:=5071) (v:=5088) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234503680=1268258965 :=
  positive_midpoint (a:=29234380800) (b:=29234503680) (c:=29234551733) (lo:=1268253896) (mid:=1268258965) (hi:=1268260972) (u:=5069) (v:=2007) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234722665=1268268051 :=
  positive_midpoint (a:=29234551733) (b:=29234722665) (c:=29234872320) (lo:=1268260972) (mid:=1268268051) (hi:=1268274300) (u:=7079) (v:=6249) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234626560=1268264058 :=
  positive_midpoint (a:=29234551733) (b:=29234626560) (c:=29234722665) (lo:=1268260972) (mid:=1268264058) (hi:=1268268051) (u:=3086) (v:=3993) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234749440=1268269143 :=
  positive_midpoint (a:=29234722665) (b:=29234749440) (c:=29234872320) (lo:=1268268051) (mid:=1268269143) (hi:=1268274300) (u:=1092) (v:=5157) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235363840=1268294607 :=
  positive_midpoint (a:=29234872320) (b:=29235363840) (c:=29235732480) (lo:=1268274300) (mid:=1268294607) (hi:=1268309761) (u:=20307) (v:=15154) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235118080=1268284453 :=
  positive_midpoint (a:=29234872320) (b:=29235118080) (c:=29235363840) (lo:=1268274300) (mid:=1268284453) (hi:=1268294607) (u:=10153) (v:=10154) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29234995200=1268279395 :=
  positive_midpoint (a:=29234872320) (b:=29234995200) (c:=29235118080) (lo:=1268274300) (mid:=1268279395) (hi:=1268284453) (u:=5095) (v:=5058) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235240960=1268289472 :=
  positive_midpoint (a:=29235118080) (b:=29235240960) (c:=29235363840) (lo:=1268284453) (mid:=1268289472) (hi:=1268294607) (u:=5019) (v:=5135) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235577359=1268303389 :=
  positive_midpoint (a:=29235363840) (b:=29235577359) (c:=29235732480) (lo:=1268294607) (mid:=1268303389) (hi:=1268309761) (u:=8782) (v:=6372) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235486720=1268299666 :=
  positive_midpoint (a:=29235363840) (b:=29235486720) (c:=29235577359) (lo:=1268294607) (mid:=1268299666) (hi:=1268303389) (u:=5059) (v:=3723) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235609600=1268304740 :=
  positive_midpoint (a:=29235577359) (b:=29235609600) (c:=29235732480) (lo:=1268303389) (mid:=1268304740) (hi:=1268309761) (u:=1351) (v:=5021) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236592640=1268345528 :=
  positive_midpoint (a:=29235732480) (b:=29236592640) (c:=29237452800) (lo:=1268309761) (mid:=1268345528) (hi:=1268381255) (u:=35767) (v:=35727) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236101120=1268325138 :=
  positive_midpoint (a:=29235732480) (b:=29236101120) (c:=29236592640) (lo:=1268309761) (mid:=1268325138) (hi:=1268345528) (u:=15377) (v:=20390) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235855360=1268314886 :=
  positive_midpoint (a:=29235732480) (b:=29235855360) (c:=29236101120) (lo:=1268309761) (mid:=1268314886) (hi:=1268325138) (u:=5125) (v:=10252) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235748304=1268310446 :=
  positive_midpoint (a:=29235732480) (b:=29235748304) (c:=29235855360) (lo:=1268309761) (mid:=1268310446) (hi:=1268314886) (u:=685) (v:=4440) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29235978240=1268320010 :=
  positive_midpoint (a:=29235855360) (b:=29235978240) (c:=29236101120) (lo:=1268314886) (mid:=1268320010) (hi:=1268325138) (u:=5124) (v:=5128) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236346880=1268335311 :=
  positive_midpoint (a:=29236101120) (b:=29236346880) (c:=29236592640) (lo:=1268325138) (mid:=1268335311) (hi:=1268345528) (u:=10173) (v:=10217) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236224000=1268330199 :=
  positive_midpoint (a:=29236101120) (b:=29236224000) (c:=29236346880) (lo:=1268325138) (mid:=1268330199) (hi:=1268335311) (u:=5061) (v:=5112) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236469760=1268340464 :=
  positive_midpoint (a:=29236346880) (b:=29236469760) (c:=29236592640) (lo:=1268335311) (mid:=1268340464) (hi:=1268345528) (u:=5153) (v:=5064) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236961280=1268360794 :=
  positive_midpoint (a:=29236592640) (b:=29236961280) (c:=29237452800) (lo:=1268345528) (mid:=1268360794) (hi:=1268381255) (u:=15266) (v:=20461) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236715520=1268350639 :=
  positive_midpoint (a:=29236592640) (b:=29236715520) (c:=29236961280) (lo:=1268345528) (mid:=1268350639) (hi:=1268360794) (u:=5111) (v:=10155) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236603058=1268345925 :=
  positive_midpoint (a:=29236592640) (b:=29236603058) (c:=29236715520) (lo:=1268345528) (mid:=1268345925) (hi:=1268350639) (u:=397) (v:=4714) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29236838400=1268355682 :=
  positive_midpoint (a:=29236715520) (b:=29236838400) (c:=29236961280) (lo:=1268350639) (mid:=1268355682) (hi:=1268360794) (u:=5043) (v:=5112) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237207040=1268371008 :=
  positive_midpoint (a:=29236961280) (b:=29237207040) (c:=29237452800) (lo:=1268360794) (mid:=1268371008) (hi:=1268381255) (u:=10214) (v:=10247) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237084160=1268365931 :=
  positive_midpoint (a:=29236961280) (b:=29237084160) (c:=29237207040) (lo:=1268360794) (mid:=1268365931) (hi:=1268371008) (u:=5137) (v:=5077) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237329920=1268376215 :=
  positive_midpoint (a:=29237207040) (b:=29237329920) (c:=29237452800) (lo:=1268371008) (mid:=1268376215) (hi:=1268381255) (u:=5207) (v:=5040) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239418880=1268462790 :=
  positive_midpoint (a:=29237452800) (b:=29239418880) (c:=29241219593) (lo:=1268381255) (mid:=1268462790) (hi:=1268537693) (u:=81535) (v:=74903) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238435840=1268421964 :=
  positive_midpoint (a:=29237452800) (b:=29238435840) (c:=29239418880) (lo:=1268381255) (mid:=1268421964) (hi:=1268462790) (u:=40709) (v:=40826) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237944320=1268401655 :=
  positive_midpoint (a:=29237452800) (b:=29237944320) (c:=29238435840) (lo:=1268381255) (mid:=1268401655) (hi:=1268421964) (u:=20400) (v:=20309) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237698560=1268391515 :=
  positive_midpoint (a:=29237452800) (b:=29237698560) (c:=29237944320) (lo:=1268381255) (mid:=1268391515) (hi:=1268401655) (u:=10260) (v:=10140) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237575680=1268386423 :=
  positive_midpoint (a:=29237452800) (b:=29237575680) (c:=29237698560) (lo:=1268381255) (mid:=1268386423) (hi:=1268391515) (u:=5168) (v:=5092) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29237821440=1268396595 :=
  positive_midpoint (a:=29237698560) (b:=29237821440) (c:=29237944320) (lo:=1268391515) (mid:=1268396595) (hi:=1268401655) (u:=5080) (v:=5060) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238190080=1268411817 :=
  positive_midpoint (a:=29237944320) (b:=29238190080) (c:=29238435840) (lo:=1268401655) (mid:=1268411817) (hi:=1268421964) (u:=10162) (v:=10147) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238067200=1268406760 :=
  positive_midpoint (a:=29237944320) (b:=29238067200) (c:=29238190080) (lo:=1268401655) (mid:=1268406760) (hi:=1268411817) (u:=5105) (v:=5057) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238312960=1268416941 :=
  positive_midpoint (a:=29238190080) (b:=29238312960) (c:=29238435840) (lo:=1268411817) (mid:=1268416941) (hi:=1268421964) (u:=5124) (v:=5023) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238927360=1268442316 :=
  positive_midpoint (a:=29238435840) (b:=29238927360) (c:=29239418880) (lo:=1268421964) (mid:=1268442316) (hi:=1268462790) (u:=20352) (v:=20474) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238681600=1268432174 :=
  positive_midpoint (a:=29238435840) (b:=29238681600) (c:=29238927360) (lo:=1268421964) (mid:=1268432174) (hi:=1268442316) (u:=10210) (v:=10142) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238558720=1268427075 :=
  positive_midpoint (a:=29238435840) (b:=29238558720) (c:=29238681600) (lo:=1268421964) (mid:=1268427075) (hi:=1268432174) (u:=5111) (v:=5099) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29238804480=1268437230 :=
  positive_midpoint (a:=29238681600) (b:=29238804480) (c:=29238927360) (lo:=1268432174) (mid:=1268437230) (hi:=1268442316) (u:=5056) (v:=5086) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239173120=1268452558 :=
  positive_midpoint (a:=29238927360) (b:=29239173120) (c:=29239418880) (lo:=1268442316) (mid:=1268452558) (hi:=1268462790) (u:=10242) (v:=10232) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239050240=1268447503 :=
  positive_midpoint (a:=29238927360) (b:=29239050240) (c:=29239173120) (lo:=1268442316) (mid:=1268447503) (hi:=1268452558) (u:=5187) (v:=5055) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239296000=1268457724 :=
  positive_midpoint (a:=29239173120) (b:=29239296000) (c:=29239418880) (lo:=1268452558) (mid:=1268457724) (hi:=1268462790) (u:=5166) (v:=5066) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240364569=1268502202 :=
  positive_midpoint (a:=29239418880) (b:=29240364569) (c:=29241219593) (lo:=1268462790) (mid:=1268502202) (hi:=1268537693) (u:=39412) (v:=35491) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239910400=1268483281 :=
  positive_midpoint (a:=29239418880) (b:=29239910400) (c:=29240364569) (lo:=1268462790) (mid:=1268483281) (hi:=1268502202) (u:=20491) (v:=18921) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239664640=1268472962 :=
  positive_midpoint (a:=29239418880) (b:=29239664640) (c:=29239910400) (lo:=1268462790) (mid:=1268472962) (hi:=1268483281) (u:=10172) (v:=10319) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239541760=1268467850 :=
  positive_midpoint (a:=29239418880) (b:=29239541760) (c:=29239664640) (lo:=1268462790) (mid:=1268467850) (hi:=1268472962) (u:=5060) (v:=5112) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29239787520=1268478065 :=
  positive_midpoint (a:=29239664640) (b:=29239787520) (c:=29239910400) (lo:=1268472962) (mid:=1268478065) (hi:=1268483281) (u:=5103) (v:=5216) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240156160=1268493481 :=
  positive_midpoint (a:=29239910400) (b:=29240156160) (c:=29240364569) (lo:=1268483281) (mid:=1268493481) (hi:=1268502202) (u:=10200) (v:=8721) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240033280=1268488291 :=
  positive_midpoint (a:=29239910400) (b:=29240033280) (c:=29240156160) (lo:=1268483281) (mid:=1268488291) (hi:=1268493481) (u:=5010) (v:=5190) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240279040=1268498684 :=
  positive_midpoint (a:=29240156160) (b:=29240279040) (c:=29240364569) (lo:=1268493481) (mid:=1268498684) (hi:=1268502202) (u:=5203) (v:=3518) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240770560=1268519140 :=
  positive_midpoint (a:=29240364569) (b:=29240770560) (c:=29241219593) (lo:=1268502202) (mid:=1268519140) (hi:=1268537693) (u:=16938) (v:=18553) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240524800=1268508875 :=
  positive_midpoint (a:=29240364569) (b:=29240524800) (c:=29240770560) (lo:=1268502202) (mid:=1268508875) (hi:=1268519140) (u:=6673) (v:=10265) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240401920=1268503739 :=
  positive_midpoint (a:=29240364569) (b:=29240401920) (c:=29240524800) (lo:=1268502202) (mid:=1268503739) (hi:=1268508875) (u:=1537) (v:=5136) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240647680=1268513950 :=
  positive_midpoint (a:=29240524800) (b:=29240647680) (c:=29240770560) (lo:=1268508875) (mid:=1268513950) (hi:=1268519140) (u:=5075) (v:=5190) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241016320=1268529273 :=
  positive_midpoint (a:=29240770560) (b:=29241016320) (c:=29241219593) (lo:=1268519140) (mid:=1268529273) (hi:=1268537693) (u:=10133) (v:=8420) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29240893440=1268524246 :=
  positive_midpoint (a:=29240770560) (b:=29240893440) (c:=29241016320) (lo:=1268519140) (mid:=1268524246) (hi:=1268529273) (u:=5106) (v:=5027) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : Nat.count Nat.Prime 29241139200=1268534432 :=
  positive_midpoint (a:=29241016320) (b:=29241139200) (c:=29241219593) (lo:=1268529273) (mid:=1268534432) (hi:=1268537693) (u:=5159) (v:=3261) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank342061FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29234551732:ℕ).primeCounting=1268260972 := c132 h0 h1
theorem rank342059FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29234722664:ℕ).primeCounting=1268268051 := c134 h0 h1
theorem rank342049FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29235577358:ℕ).primeCounting=1268303389 := c142 h0 h1
theorem rank342047FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29235748303:ℕ).primeCounting=1268310446 := c145 h0 h1
theorem rank342037FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29236603057:ℕ).primeCounting=1268345925 := c153 h0 h1
theorem rank341993FromCounts (h0 : Nat.count Nat.Prime 29220003840=1267657562) (h1 : Nat.count Nat.Prime 29723320320=1288534671) : (29240364568:ℕ).primeCounting=1268502202 := c184 h0 h1
end ConfirmedCensus29220003840To29723320320
