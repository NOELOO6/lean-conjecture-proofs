module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus46332764160To46415216640Boundaries
import ConfirmedCensus46332764160To46415216640Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus46332764160To46415216640
theorem c160 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351687680=1971337293 :=
  positive_midpoint (a:=46347878400) (b:=46351687680) (c:=46355496960) (lo:=1971182055) (mid:=1971337293) (hi:=1971492451) (u:=155238) (v:=155158) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349721600=1971257137 :=
  positive_midpoint (a:=46347878400) (b:=46349721600) (c:=46351687680) (lo:=1971182055) (mid:=1971257137) (hi:=1971337293) (u:=75082) (v:=80156) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348861440=1971222036 :=
  positive_midpoint (a:=46347878400) (b:=46348861440) (c:=46349721600) (lo:=1971182055) (mid:=1971222036) (hi:=1971257137) (u:=39981) (v:=35101) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348369920=1971202037 :=
  positive_midpoint (a:=46347878400) (b:=46348369920) (c:=46348861440) (lo:=1971182055) (mid:=1971202037) (hi:=1971222036) (u:=19982) (v:=19999) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348124160=1971192024 :=
  positive_midpoint (a:=46347878400) (b:=46348124160) (c:=46348369920) (lo:=1971182055) (mid:=1971192024) (hi:=1971202037) (u:=9969) (v:=10013) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348001280=1971187004 :=
  positive_midpoint (a:=46347878400) (b:=46348001280) (c:=46348124160) (lo:=1971182055) (mid:=1971187004) (hi:=1971192024) (u:=4949) (v:=5020) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348247040=1971196993 :=
  positive_midpoint (a:=46348124160) (b:=46348247040) (c:=46348369920) (lo:=1971192024) (mid:=1971196993) (hi:=1971202037) (u:=4969) (v:=5044) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348615680=1971212055 :=
  positive_midpoint (a:=46348369920) (b:=46348615680) (c:=46348861440) (lo:=1971202037) (mid:=1971212055) (hi:=1971222036) (u:=10018) (v:=9981) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348492800=1971206998 :=
  positive_midpoint (a:=46348369920) (b:=46348492800) (c:=46348615680) (lo:=1971202037) (mid:=1971206998) (hi:=1971212055) (u:=4961) (v:=5057) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348738560=1971217002 :=
  positive_midpoint (a:=46348615680) (b:=46348738560) (c:=46348861440) (lo:=1971212055) (mid:=1971217002) (hi:=1971222036) (u:=4947) (v:=5034) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349297577=1971239894 :=
  positive_midpoint (a:=46348861440) (b:=46349297577) (c:=46349721600) (lo:=1971222036) (mid:=1971239894) (hi:=1971257137) (u:=17858) (v:=17243) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349107200=1971232061 :=
  positive_midpoint (a:=46348861440) (b:=46349107200) (c:=46349297577) (lo:=1971222036) (mid:=1971232061) (hi:=1971239894) (u:=10025) (v:=7833) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46348984320=1971227069 :=
  positive_midpoint (a:=46348861440) (b:=46348984320) (c:=46349107200) (lo:=1971222036) (mid:=1971227069) (hi:=1971232061) (u:=5033) (v:=4992) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349230080=1971237082 :=
  positive_midpoint (a:=46349107200) (b:=46349230080) (c:=46349297577) (lo:=1971232061) (mid:=1971237082) (hi:=1971239894) (u:=5021) (v:=2812) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349475840=1971247179 :=
  positive_midpoint (a:=46349297577) (b:=46349475840) (c:=46349721600) (lo:=1971239894) (mid:=1971247179) (hi:=1971257137) (u:=7285) (v:=9958) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349352960=1971242158 :=
  positive_midpoint (a:=46349297577) (b:=46349352960) (c:=46349475840) (lo:=1971239894) (mid:=1971242158) (hi:=1971247179) (u:=2264) (v:=5021) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349598720=1971252114 :=
  positive_midpoint (a:=46349475840) (b:=46349598720) (c:=46349721600) (lo:=1971247179) (mid:=1971252114) (hi:=1971257137) (u:=4935) (v:=5023) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350704640=1971297192 :=
  positive_midpoint (a:=46349721600) (b:=46350704640) (c:=46351687680) (lo:=1971257137) (mid:=1971297192) (hi:=1971337293) (u:=40055) (v:=40101) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350213120=1971277241 :=
  positive_midpoint (a:=46349721600) (b:=46350213120) (c:=46350704640) (lo:=1971257137) (mid:=1971277241) (hi:=1971297192) (u:=20104) (v:=19951) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349967360=1971267290 :=
  positive_midpoint (a:=46349721600) (b:=46349967360) (c:=46350213120) (lo:=1971257137) (mid:=1971267290) (hi:=1971277241) (u:=10153) (v:=9951) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46349844480=1971262222 :=
  positive_midpoint (a:=46349721600) (b:=46349844480) (c:=46349967360) (lo:=1971257137) (mid:=1971262222) (hi:=1971267290) (u:=5085) (v:=5068) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350090240=1971272273 :=
  positive_midpoint (a:=46349967360) (b:=46350090240) (c:=46350213120) (lo:=1971267290) (mid:=1971272273) (hi:=1971277241) (u:=4983) (v:=4968) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350458880=1971287203 :=
  positive_midpoint (a:=46350213120) (b:=46350458880) (c:=46350704640) (lo:=1971277241) (mid:=1971287203) (hi:=1971297192) (u:=9962) (v:=9989) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350336000=1971282252 :=
  positive_midpoint (a:=46350213120) (b:=46350336000) (c:=46350458880) (lo:=1971277241) (mid:=1971282252) (hi:=1971287203) (u:=5011) (v:=4951) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350581760=1971292197 :=
  positive_midpoint (a:=46350458880) (b:=46350581760) (c:=46350704640) (lo:=1971287203) (mid:=1971292197) (hi:=1971297192) (u:=4994) (v:=4995) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351196160=1971317242 :=
  positive_midpoint (a:=46350704640) (b:=46351196160) (c:=46351687680) (lo:=1971297192) (mid:=1971317242) (hi:=1971337293) (u:=20050) (v:=20051) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350950400=1971307271 :=
  positive_midpoint (a:=46350704640) (b:=46350950400) (c:=46351196160) (lo:=1971297192) (mid:=1971307271) (hi:=1971317242) (u:=10079) (v:=9971) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46350827520=1971302186 :=
  positive_midpoint (a:=46350704640) (b:=46350827520) (c:=46350950400) (lo:=1971297192) (mid:=1971302186) (hi:=1971307271) (u:=4994) (v:=5085) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351073280=1971312266 :=
  positive_midpoint (a:=46350950400) (b:=46351073280) (c:=46351196160) (lo:=1971307271) (mid:=1971312266) (hi:=1971317242) (u:=4995) (v:=4976) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351441920=1971327291 :=
  positive_midpoint (a:=46351196160) (b:=46351441920) (c:=46351687680) (lo:=1971317242) (mid:=1971327291) (hi:=1971337293) (u:=10049) (v:=10002) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351319040=1971322260 :=
  positive_midpoint (a:=46351196160) (b:=46351319040) (c:=46351441920) (lo:=1971317242) (mid:=1971322260) (hi:=1971327291) (u:=5018) (v:=5031) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351564800=1971332275 :=
  positive_midpoint (a:=46351441920) (b:=46351564800) (c:=46351687680) (lo:=1971327291) (mid:=1971332275) (hi:=1971337293) (u:=4984) (v:=5018) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353530880=1971412337 :=
  positive_midpoint (a:=46351687680) (b:=46353530880) (c:=46355496960) (lo:=1971337293) (mid:=1971412337) (hi:=1971492451) (u:=75044) (v:=80114) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352670720=1971377488 :=
  positive_midpoint (a:=46351687680) (b:=46352670720) (c:=46353530880) (lo:=1971337293) (mid:=1971377488) (hi:=1971412337) (u:=40195) (v:=34849) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352179200=1971357414 :=
  positive_midpoint (a:=46351687680) (b:=46352179200) (c:=46352670720) (lo:=1971337293) (mid:=1971357414) (hi:=1971377488) (u:=20121) (v:=20074) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351933440=1971347363 :=
  positive_midpoint (a:=46351687680) (b:=46351933440) (c:=46352179200) (lo:=1971337293) (mid:=1971347363) (hi:=1971357414) (u:=10070) (v:=10051) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46351810560=1971342248 :=
  positive_midpoint (a:=46351687680) (b:=46351810560) (c:=46351933440) (lo:=1971337293) (mid:=1971342248) (hi:=1971347363) (u:=4955) (v:=5115) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352056320=1971352396 :=
  positive_midpoint (a:=46351933440) (b:=46352056320) (c:=46352179200) (lo:=1971347363) (mid:=1971352396) (hi:=1971357414) (u:=5033) (v:=5018) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352424960=1971367458 :=
  positive_midpoint (a:=46352179200) (b:=46352424960) (c:=46352670720) (lo:=1971357414) (mid:=1971367458) (hi:=1971377488) (u:=10044) (v:=10030) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352302080=1971362426 :=
  positive_midpoint (a:=46352179200) (b:=46352302080) (c:=46352424960) (lo:=1971357414) (mid:=1971362426) (hi:=1971367458) (u:=5012) (v:=5032) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352547840=1971372484 :=
  positive_midpoint (a:=46352424960) (b:=46352547840) (c:=46352670720) (lo:=1971367458) (mid:=1971372484) (hi:=1971377488) (u:=5026) (v:=5004) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353039360=1971392356 :=
  positive_midpoint (a:=46352670720) (b:=46353039360) (c:=46353530880) (lo:=1971377488) (mid:=1971392356) (hi:=1971412337) (u:=14868) (v:=19981) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352793600=1971382400 :=
  positive_midpoint (a:=46352670720) (b:=46352793600) (c:=46353039360) (lo:=1971377488) (mid:=1971382400) (hi:=1971392356) (u:=4912) (v:=9956) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352735044=1971380054 :=
  positive_midpoint (a:=46352670720) (b:=46352735044) (c:=46352793600) (lo:=1971377488) (mid:=1971380054) (hi:=1971382400) (u:=2566) (v:=2346) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46352916480=1971387394 :=
  positive_midpoint (a:=46352793600) (b:=46352916480) (c:=46353039360) (lo:=1971382400) (mid:=1971387394) (hi:=1971392356) (u:=4994) (v:=4962) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353285120=1971402308 :=
  positive_midpoint (a:=46353039360) (b:=46353285120) (c:=46353530880) (lo:=1971392356) (mid:=1971402308) (hi:=1971412337) (u:=9952) (v:=10029) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353162240=1971397369 :=
  positive_midpoint (a:=46353039360) (b:=46353162240) (c:=46353285120) (lo:=1971392356) (mid:=1971397369) (hi:=1971402308) (u:=5013) (v:=4939) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353408000=1971407346 :=
  positive_midpoint (a:=46353285120) (b:=46353408000) (c:=46353530880) (lo:=1971402308) (mid:=1971407346) (hi:=1971412337) (u:=5038) (v:=4991) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354513920=1971452434 :=
  positive_midpoint (a:=46353530880) (b:=46354513920) (c:=46355496960) (lo:=1971412337) (mid:=1971452434) (hi:=1971492451) (u:=40097) (v:=40017) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354022400=1971432509 :=
  positive_midpoint (a:=46353530880) (b:=46354022400) (c:=46354513920) (lo:=1971412337) (mid:=1971432509) (hi:=1971452434) (u:=20172) (v:=19925) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353776640=1971422453 :=
  positive_midpoint (a:=46353530880) (b:=46353776640) (c:=46354022400) (lo:=1971412337) (mid:=1971422453) (hi:=1971432509) (u:=10116) (v:=10056) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353653760=1971417394 :=
  positive_midpoint (a:=46353530880) (b:=46353653760) (c:=46353776640) (lo:=1971412337) (mid:=1971417394) (hi:=1971422453) (u:=5057) (v:=5059) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46353899520=1971427532 :=
  positive_midpoint (a:=46353776640) (b:=46353899520) (c:=46354022400) (lo:=1971422453) (mid:=1971427532) (hi:=1971432509) (u:=5079) (v:=4977) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354268160=1971442438 :=
  positive_midpoint (a:=46354022400) (b:=46354268160) (c:=46354513920) (lo:=1971432509) (mid:=1971442438) (hi:=1971452434) (u:=9929) (v:=9996) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354145280=1971437506 :=
  positive_midpoint (a:=46354022400) (b:=46354145280) (c:=46354268160) (lo:=1971432509) (mid:=1971437506) (hi:=1971442438) (u:=4997) (v:=4932) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354391040=1971447376 :=
  positive_midpoint (a:=46354268160) (b:=46354391040) (c:=46354513920) (lo:=1971442438) (mid:=1971447376) (hi:=1971452434) (u:=4938) (v:=5058) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46355005440=1971472366 :=
  positive_midpoint (a:=46354513920) (b:=46355005440) (c:=46355496960) (lo:=1971452434) (mid:=1971472366) (hi:=1971492451) (u:=19932) (v:=20085) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354759680=1971462412 :=
  positive_midpoint (a:=46354513920) (b:=46354759680) (c:=46355005440) (lo:=1971452434) (mid:=1971462412) (hi:=1971472366) (u:=9978) (v:=9954) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354636800=1971457411 :=
  positive_midpoint (a:=46354513920) (b:=46354636800) (c:=46354759680) (lo:=1971452434) (mid:=1971457411) (hi:=1971462412) (u:=4977) (v:=5001) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46354882560=1971467403 :=
  positive_midpoint (a:=46354759680) (b:=46354882560) (c:=46355005440) (lo:=1971462412) (mid:=1971467403) (hi:=1971472366) (u:=4991) (v:=4963) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46355251200=1971482351 :=
  positive_midpoint (a:=46355005440) (b:=46355251200) (c:=46355496960) (lo:=1971472366) (mid:=1971482351) (hi:=1971492451) (u:=9985) (v:=10100) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46355128320=1971477349 :=
  positive_midpoint (a:=46355005440) (b:=46355128320) (c:=46355251200) (lo:=1971472366) (mid:=1971477349) (hi:=1971482351) (u:=4983) (v:=5002) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : Nat.count Nat.Prime 46355374080=1971487401 :=
  positive_midpoint (a:=46355251200) (b:=46355374080) (c:=46355496960) (lo:=1971482351) (mid:=1971487401) (hi:=1971492451) (u:=5050) (v:=5050) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank215753FromCounts (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : (46349297576:ℕ).primeCounting=1971239894 := c140 h0 h1
theorem rank215737FromCounts (h0 : Nat.count Nat.Prime 46332764160=1970566612) (h1 : Nat.count Nat.Prime 46415216640=1973923502) : (46352735043:ℕ).primeCounting=1971380054 := c169 h0 h1
end ConfirmedCensus46332764160To46415216640
