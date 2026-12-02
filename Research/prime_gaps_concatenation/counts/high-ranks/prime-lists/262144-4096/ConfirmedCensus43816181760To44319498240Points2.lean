module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c160 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834859520=1868744138 :=
  positive_midpoint (a:=43831173120) (b:=43834859520) (c:=43838545920) (lo:=1868593509) (mid:=1868744138) (hi:=1868894501) (u:=150629) (v:=150363) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833016320=1868668522 :=
  positive_midpoint (a:=43831173120) (b:=43833016320) (c:=43834859520) (lo:=1868593509) (mid:=1868668522) (hi:=1868744138) (u:=75013) (v:=75616) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832156160=1868633547 :=
  positive_midpoint (a:=43831173120) (b:=43832156160) (c:=43833016320) (lo:=1868593509) (mid:=1868633547) (hi:=1868668522) (u:=40038) (v:=34975) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831664640=1868613470 :=
  positive_midpoint (a:=43831173120) (b:=43831664640) (c:=43832156160) (lo:=1868593509) (mid:=1868613470) (hi:=1868633547) (u:=19961) (v:=20077) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831418880=1868603497 :=
  positive_midpoint (a:=43831173120) (b:=43831418880) (c:=43831664640) (lo:=1868593509) (mid:=1868603497) (hi:=1868613470) (u:=9988) (v:=9973) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831296000=1868598530 :=
  positive_midpoint (a:=43831173120) (b:=43831296000) (c:=43831418880) (lo:=1868593509) (mid:=1868598530) (hi:=1868603497) (u:=5021) (v:=4967) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831541760=1868608477 :=
  positive_midpoint (a:=43831418880) (b:=43831541760) (c:=43831664640) (lo:=1868603497) (mid:=1868608477) (hi:=1868613470) (u:=4980) (v:=4993) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831910400=1868623567 :=
  positive_midpoint (a:=43831664640) (b:=43831910400) (c:=43832156160) (lo:=1868613470) (mid:=1868623567) (hi:=1868633547) (u:=10097) (v:=9980) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43831787520=1868618512 :=
  positive_midpoint (a:=43831664640) (b:=43831787520) (c:=43831910400) (lo:=1868613470) (mid:=1868618512) (hi:=1868623567) (u:=5042) (v:=5055) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832033280=1868628545 :=
  positive_midpoint (a:=43831910400) (b:=43832033280) (c:=43832156160) (lo:=1868623567) (mid:=1868628545) (hi:=1868633547) (u:=4978) (v:=5002) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832647680=1868653518 :=
  positive_midpoint (a:=43832156160) (b:=43832647680) (c:=43833016320) (lo:=1868633547) (mid:=1868653518) (hi:=1868668522) (u:=19971) (v:=15004) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832401920=1868643492 :=
  positive_midpoint (a:=43832156160) (b:=43832401920) (c:=43832647680) (lo:=1868633547) (mid:=1868643492) (hi:=1868653518) (u:=9945) (v:=10026) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832279040=1868638522 :=
  positive_midpoint (a:=43832156160) (b:=43832279040) (c:=43832401920) (lo:=1868633547) (mid:=1868638522) (hi:=1868643492) (u:=4975) (v:=4970) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832524800=1868648562 :=
  positive_midpoint (a:=43832401920) (b:=43832524800) (c:=43832647680) (lo:=1868643492) (mid:=1868648562) (hi:=1868653518) (u:=5070) (v:=4956) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832893440=1868663551 :=
  positive_midpoint (a:=43832647680) (b:=43832893440) (c:=43833016320) (lo:=1868653518) (mid:=1868663551) (hi:=1868668522) (u:=10033) (v:=4971) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832770560=1868658535 :=
  positive_midpoint (a:=43832647680) (b:=43832770560) (c:=43832893440) (lo:=1868653518) (mid:=1868658535) (hi:=1868663551) (u:=5017) (v:=5016) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43832926418=1868664872 :=
  positive_midpoint (a:=43832893440) (b:=43832926418) (c:=43833016320) (lo:=1868663551) (mid:=1868664872) (hi:=1868668522) (u:=1321) (v:=3650) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833999360=1868708915 :=
  positive_midpoint (a:=43833016320) (b:=43833999360) (c:=43834859520) (lo:=1868668522) (mid:=1868708915) (hi:=1868744138) (u:=40393) (v:=35223) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833507840=1868688614 :=
  positive_midpoint (a:=43833016320) (b:=43833507840) (c:=43833999360) (lo:=1868668522) (mid:=1868688614) (hi:=1868708915) (u:=20092) (v:=20301) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833262080=1868678515 :=
  positive_midpoint (a:=43833016320) (b:=43833262080) (c:=43833507840) (lo:=1868668522) (mid:=1868678515) (hi:=1868688614) (u:=9993) (v:=10099) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833139200=1868673509 :=
  positive_midpoint (a:=43833016320) (b:=43833139200) (c:=43833262080) (lo:=1868668522) (mid:=1868673509) (hi:=1868678515) (u:=4987) (v:=5006) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833384960=1868683518 :=
  positive_midpoint (a:=43833262080) (b:=43833384960) (c:=43833507840) (lo:=1868678515) (mid:=1868683518) (hi:=1868688614) (u:=5003) (v:=5096) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833753600=1868698760 :=
  positive_midpoint (a:=43833507840) (b:=43833753600) (c:=43833999360) (lo:=1868688614) (mid:=1868698760) (hi:=1868708915) (u:=10146) (v:=10155) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833630720=1868693731 :=
  positive_midpoint (a:=43833507840) (b:=43833630720) (c:=43833753600) (lo:=1868688614) (mid:=1868693731) (hi:=1868698760) (u:=5117) (v:=5029) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43833876480=1868703835 :=
  positive_midpoint (a:=43833753600) (b:=43833876480) (c:=43833999360) (lo:=1868698760) (mid:=1868703835) (hi:=1868708915) (u:=5075) (v:=5080) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834463532=1868727899 :=
  positive_midpoint (a:=43833999360) (b:=43834463532) (c:=43834859520) (lo:=1868708915) (mid:=1868727899) (hi:=1868744138) (u:=18984) (v:=16239) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834245120=1868718908 :=
  positive_midpoint (a:=43833999360) (b:=43834245120) (c:=43834463532) (lo:=1868708915) (mid:=1868718908) (hi:=1868727899) (u:=9993) (v:=8991) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834122240=1868713926 :=
  positive_midpoint (a:=43833999360) (b:=43834122240) (c:=43834245120) (lo:=1868708915) (mid:=1868713926) (hi:=1868718908) (u:=5011) (v:=4982) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834368000=1868723987 :=
  positive_midpoint (a:=43834245120) (b:=43834368000) (c:=43834463532) (lo:=1868718908) (mid:=1868723987) (hi:=1868727899) (u:=5079) (v:=3912) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834613760=1868734072 :=
  positive_midpoint (a:=43834463532) (b:=43834613760) (c:=43834859520) (lo:=1868727899) (mid:=1868734072) (hi:=1868744138) (u:=6173) (v:=10066) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834490880=1868729020 :=
  positive_midpoint (a:=43834463532) (b:=43834490880) (c:=43834613760) (lo:=1868727899) (mid:=1868729020) (hi:=1868734072) (u:=1121) (v:=5052) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834736640=1868739048 :=
  positive_midpoint (a:=43834613760) (b:=43834736640) (c:=43834859520) (lo:=1868734072) (mid:=1868739048) (hi:=1868744138) (u:=4976) (v:=5090) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836702720=1868819411 :=
  positive_midpoint (a:=43834859520) (b:=43836702720) (c:=43838545920) (lo:=1868744138) (mid:=1868819411) (hi:=1868894501) (u:=75273) (v:=75090) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835719680=1868779406 :=
  positive_midpoint (a:=43834859520) (b:=43835719680) (c:=43836702720) (lo:=1868744138) (mid:=1868779406) (hi:=1868819411) (u:=35268) (v:=40005) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835232130=1868759490 :=
  positive_midpoint (a:=43834859520) (b:=43835232130) (c:=43835719680) (lo:=1868744138) (mid:=1868759490) (hi:=1868779406) (u:=15352) (v:=19916) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835105280=1868754169 :=
  positive_midpoint (a:=43834859520) (b:=43835105280) (c:=43835232130) (lo:=1868744138) (mid:=1868754169) (hi:=1868759490) (u:=10031) (v:=5321) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43834982400=1868749129 :=
  positive_midpoint (a:=43834859520) (b:=43834982400) (c:=43835105280) (lo:=1868744138) (mid:=1868749129) (hi:=1868754169) (u:=4991) (v:=5040) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835228160=1868759326 :=
  positive_midpoint (a:=43835105280) (b:=43835228160) (c:=43835232130) (lo:=1868754169) (mid:=1868759326) (hi:=1868759490) (u:=5157) (v:=164) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835473920=1868769365 :=
  positive_midpoint (a:=43835232130) (b:=43835473920) (c:=43835719680) (lo:=1868759490) (mid:=1868769365) (hi:=1868779406) (u:=9875) (v:=10041) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835351040=1868764385 :=
  positive_midpoint (a:=43835232130) (b:=43835351040) (c:=43835473920) (lo:=1868759490) (mid:=1868764385) (hi:=1868769365) (u:=4895) (v:=4980) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835596800=1868774382 :=
  positive_midpoint (a:=43835473920) (b:=43835596800) (c:=43835719680) (lo:=1868769365) (mid:=1868774382) (hi:=1868779406) (u:=5017) (v:=5024) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836211200=1868799439 :=
  positive_midpoint (a:=43835719680) (b:=43836211200) (c:=43836702720) (lo:=1868779406) (mid:=1868799439) (hi:=1868819411) (u:=20033) (v:=19972) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835965440=1868789496 :=
  positive_midpoint (a:=43835719680) (b:=43835965440) (c:=43836211200) (lo:=1868779406) (mid:=1868789496) (hi:=1868799439) (u:=10090) (v:=9943) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43835842560=1868784423 :=
  positive_midpoint (a:=43835719680) (b:=43835842560) (c:=43835965440) (lo:=1868779406) (mid:=1868784423) (hi:=1868789496) (u:=5017) (v:=5073) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836088320=1868794453 :=
  positive_midpoint (a:=43835965440) (b:=43836088320) (c:=43836211200) (lo:=1868789496) (mid:=1868794453) (hi:=1868799439) (u:=4957) (v:=4986) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836456960=1868809407 :=
  positive_midpoint (a:=43836211200) (b:=43836456960) (c:=43836702720) (lo:=1868799439) (mid:=1868809407) (hi:=1868819411) (u:=9968) (v:=10004) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836334080=1868804378 :=
  positive_midpoint (a:=43836211200) (b:=43836334080) (c:=43836456960) (lo:=1868799439) (mid:=1868804378) (hi:=1868809407) (u:=4939) (v:=5029) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836579840=1868814385 :=
  positive_midpoint (a:=43836456960) (b:=43836579840) (c:=43836702720) (lo:=1868809407) (mid:=1868814385) (hi:=1868819411) (u:=4978) (v:=5026) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837685760=1868859495 :=
  positive_midpoint (a:=43836702720) (b:=43837685760) (c:=43838545920) (lo:=1868819411) (mid:=1868859495) (hi:=1868894501) (u:=40084) (v:=35006) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837194240=1868839503 :=
  positive_midpoint (a:=43836702720) (b:=43837194240) (c:=43837685760) (lo:=1868819411) (mid:=1868839503) (hi:=1868859495) (u:=20092) (v:=19992) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836948480=1868829475 :=
  positive_midpoint (a:=43836702720) (b:=43836948480) (c:=43837194240) (lo:=1868819411) (mid:=1868829475) (hi:=1868839503) (u:=10064) (v:=10028) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43836825600=1868824509 :=
  positive_midpoint (a:=43836702720) (b:=43836825600) (c:=43836948480) (lo:=1868819411) (mid:=1868824509) (hi:=1868829475) (u:=5098) (v:=4966) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837071360=1868834533 :=
  positive_midpoint (a:=43836948480) (b:=43837071360) (c:=43837194240) (lo:=1868829475) (mid:=1868834533) (hi:=1868839503) (u:=5058) (v:=4970) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837440000=1868849452 :=
  positive_midpoint (a:=43837194240) (b:=43837440000) (c:=43837685760) (lo:=1868839503) (mid:=1868849452) (hi:=1868859495) (u:=9949) (v:=10043) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837317120=1868844428 :=
  positive_midpoint (a:=43837194240) (b:=43837317120) (c:=43837440000) (lo:=1868839503) (mid:=1868844428) (hi:=1868849452) (u:=4925) (v:=5024) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837562880=1868854438 :=
  positive_midpoint (a:=43837440000) (b:=43837562880) (c:=43837685760) (lo:=1868849452) (mid:=1868854438) (hi:=1868859495) (u:=4986) (v:=5057) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838054400=1868874477 :=
  positive_midpoint (a:=43837685760) (b:=43838054400) (c:=43838545920) (lo:=1868859495) (mid:=1868874477) (hi:=1868894501) (u:=14982) (v:=20024) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837922434=1868869086 :=
  positive_midpoint (a:=43837685760) (b:=43837922434) (c:=43838054400) (lo:=1868859495) (mid:=1868869086) (hi:=1868874477) (u:=9591) (v:=5391) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837808640=1868864464 :=
  positive_midpoint (a:=43837685760) (b:=43837808640) (c:=43837922434) (lo:=1868859495) (mid:=1868864464) (hi:=1868869086) (u:=4969) (v:=4622) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43837931520=1868869467 :=
  positive_midpoint (a:=43837922434) (b:=43837931520) (c:=43838054400) (lo:=1868869086) (mid:=1868869467) (hi:=1868874477) (u:=381) (v:=5010) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838300160=1868884366 :=
  positive_midpoint (a:=43838054400) (b:=43838300160) (c:=43838545920) (lo:=1868874477) (mid:=1868884366) (hi:=1868894501) (u:=9889) (v:=10135) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838177280=1868879410 :=
  positive_midpoint (a:=43838054400) (b:=43838177280) (c:=43838300160) (lo:=1868874477) (mid:=1868879410) (hi:=1868884366) (u:=4933) (v:=4956) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838423040=1868889389 :=
  positive_midpoint (a:=43838300160) (b:=43838423040) (c:=43838545920) (lo:=1868884366) (mid:=1868889389) (hi:=1868894501) (u:=5023) (v:=5112) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank228139FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43832926417:ℕ).primeCounting=1868664872 := c143 h0 h1
theorem rank228131FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43834463531:ℕ).primeCounting=1868727899 := c156 h0 h1
theorem rank228127FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43835232129:ℕ).primeCounting=1868759490 := c164 h0 h1
theorem rank228113FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43837922433:ℕ).primeCounting=1868869086 := c186 h0 h1
end ConfirmedCensus43816181760To44319498240
