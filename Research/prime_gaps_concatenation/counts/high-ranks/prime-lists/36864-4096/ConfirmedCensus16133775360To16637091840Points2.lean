module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c160 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148488583=719118065 :=
  positive_midpoint (a:=16145620582) (b:=16148488583) (c:=16151461950) (lo:=718996065) (mid:=719118065) (hi:=719244681) (u:=122000) (v:=126616) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147169280=719061832 :=
  positive_midpoint (a:=16145620582) (b:=16147169280) (c:=16148488583) (lo:=718996065) (mid:=719061832) (hi:=719118065) (u:=65767) (v:=56233) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146454804=719031558 :=
  positive_midpoint (a:=16145620582) (b:=16146454804) (c:=16147169280) (lo:=718996065) (mid:=719031558) (hi:=719061832) (u:=35493) (v:=30274) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146063360=719014896 :=
  positive_midpoint (a:=16145620582) (b:=16146063360) (c:=16146454804) (lo:=718996065) (mid:=719014896) (hi:=719031558) (u:=18831) (v:=16662) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145817600=719004383 :=
  positive_midpoint (a:=16145620582) (b:=16145817600) (c:=16146063360) (lo:=718996065) (mid:=719004383) (hi:=719014896) (u:=8318) (v:=10513) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145694720=718999207 :=
  positive_midpoint (a:=16145620582) (b:=16145694720) (c:=16145817600) (lo:=718996065) (mid:=718999207) (hi:=719004383) (u:=3142) (v:=5176) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145940480=719009620 :=
  positive_midpoint (a:=16145817600) (b:=16145940480) (c:=16146063360) (lo:=719004383) (mid:=719009620) (hi:=719014896) (u:=5237) (v:=5276) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146309120=719025367 :=
  positive_midpoint (a:=16146063360) (b:=16146309120) (c:=16146454804) (lo:=719014896) (mid:=719025367) (hi:=719031558) (u:=10471) (v:=6191) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146186240=719020153 :=
  positive_midpoint (a:=16146063360) (b:=16146186240) (c:=16146309120) (lo:=719014896) (mid:=719020153) (hi:=719025367) (u:=5257) (v:=5214) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146432000=719030575 :=
  positive_midpoint (a:=16146309120) (b:=16146432000) (c:=16146454804) (lo:=719025367) (mid:=719030575) (hi:=719031558) (u:=5208) (v:=983) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146923520=719051457 :=
  positive_midpoint (a:=16146454804) (b:=16146923520) (c:=16147169280) (lo:=719031558) (mid:=719051457) (hi:=719061832) (u:=19899) (v:=10375) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146677760=719041013 :=
  positive_midpoint (a:=16146454804) (b:=16146677760) (c:=16146923520) (lo:=719031558) (mid:=719041013) (hi:=719051457) (u:=9455) (v:=10444) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146554880=719035833 :=
  positive_midpoint (a:=16146454804) (b:=16146554880) (c:=16146677760) (lo:=719031558) (mid:=719035833) (hi:=719041013) (u:=4275) (v:=5180) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146800640=719046206 :=
  positive_midpoint (a:=16146677760) (b:=16146800640) (c:=16146923520) (lo:=719041013) (mid:=719046206) (hi:=719051457) (u:=5193) (v:=5251) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147028382=719055894 :=
  positive_midpoint (a:=16146923520) (b:=16147028382) (c:=16147169280) (lo:=719051457) (mid:=719055894) (hi:=719061832) (u:=4437) (v:=5938) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16146924092=719051485 :=
  positive_midpoint (a:=16146923520) (b:=16146924092) (c:=16147028382) (lo:=719051457) (mid:=719051485) (hi:=719055894) (u:=28) (v:=4409) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147046400=719056652 :=
  positive_midpoint (a:=16147028382) (b:=16147046400) (c:=16147169280) (lo:=719055894) (mid:=719056652) (hi:=719061832) (u:=758) (v:=5180) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147862750=719091461 :=
  positive_midpoint (a:=16147169280) (b:=16147862750) (c:=16148488583) (lo:=719061832) (mid:=719091461) (hi:=719118065) (u:=29629) (v:=26604) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147537920=719077611 :=
  positive_midpoint (a:=16147169280) (b:=16147537920) (c:=16147862750) (lo:=719061832) (mid:=719077611) (hi:=719091461) (u:=15779) (v:=13850) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147292160=719067024 :=
  positive_midpoint (a:=16147169280) (b:=16147292160) (c:=16147537920) (lo:=719061832) (mid:=719067024) (hi:=719077611) (u:=5192) (v:=10587) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147184820=719062454 :=
  positive_midpoint (a:=16147169280) (b:=16147184820) (c:=16147292160) (lo:=719061832) (mid:=719062454) (hi:=719067024) (u:=622) (v:=4570) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147415040=719072314 :=
  positive_midpoint (a:=16147292160) (b:=16147415040) (c:=16147537920) (lo:=719067024) (mid:=719072314) (hi:=719077611) (u:=5290) (v:=5297) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147783680=719088077 :=
  positive_midpoint (a:=16147537920) (b:=16147783680) (c:=16147862750) (lo:=719077611) (mid:=719088077) (hi:=719091461) (u:=10466) (v:=3384) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147660800=719082865 :=
  positive_midpoint (a:=16147537920) (b:=16147660800) (c:=16147783680) (lo:=719077611) (mid:=719082865) (hi:=719088077) (u:=5254) (v:=5212) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147810600=719089242 :=
  positive_midpoint (a:=16147783680) (b:=16147810600) (c:=16147862750) (lo:=719088077) (mid:=719089242) (hi:=719091461) (u:=1165) (v:=2219) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148152320=719103710 :=
  positive_midpoint (a:=16147862750) (b:=16148152320) (c:=16148488583) (lo:=719091461) (mid:=719103710) (hi:=719118065) (u:=12249) (v:=14355) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147967052=719095888 :=
  positive_midpoint (a:=16147862750) (b:=16147967052) (c:=16148152320) (lo:=719091461) (mid:=719095888) (hi:=719103710) (u:=4427) (v:=7822) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16147906560=719093325 :=
  positive_midpoint (a:=16147862750) (b:=16147906560) (c:=16147967052) (lo:=719091461) (mid:=719093325) (hi:=719095888) (u:=1864) (v:=2563) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148029440=719098541 :=
  positive_midpoint (a:=16147967052) (b:=16148029440) (c:=16148152320) (lo:=719095888) (mid:=719098541) (hi:=719103710) (u:=2653) (v:=5169) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148279966=719109163 :=
  positive_midpoint (a:=16148152320) (b:=16148279966) (c:=16148488583) (lo:=719103710) (mid:=719109163) (hi:=719118065) (u:=5453) (v:=8902) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148275200=719108950 :=
  positive_midpoint (a:=16148152320) (b:=16148275200) (c:=16148279966) (lo:=719103710) (mid:=719108950) (hi:=719109163) (u:=5240) (v:=213) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148398080=719114203 :=
  positive_midpoint (a:=16148279966) (b:=16148398080) (c:=16148488583) (lo:=719109163) (mid:=719114203) (hi:=719118065) (u:=5040) (v:=3862) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150118400=719187459 :=
  positive_midpoint (a:=16148488583) (b:=16150118400) (c:=16151461950) (lo:=719118065) (mid:=719187459) (hi:=719244681) (u:=69394) (v:=57222) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149258240=719150776 :=
  positive_midpoint (a:=16148488583) (b:=16149258240) (c:=16150118400) (lo:=719118065) (mid:=719150776) (hi:=719187459) (u:=32711) (v:=36683) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148766720=719129799 :=
  positive_midpoint (a:=16148488583) (b:=16148766720) (c:=16149258240) (lo:=719118065) (mid:=719129799) (hi:=719150776) (u:=11734) (v:=20977) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148643840=719124637 :=
  positive_midpoint (a:=16148488583) (b:=16148643840) (c:=16148766720) (lo:=719118065) (mid:=719124637) (hi:=719129799) (u:=6572) (v:=5162) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148520960=719119392 :=
  positive_midpoint (a:=16148488583) (b:=16148520960) (c:=16148643840) (lo:=719118065) (mid:=719119392) (hi:=719124637) (u:=1327) (v:=5245) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148645048=719124686 :=
  positive_midpoint (a:=16148643840) (b:=16148645048) (c:=16148766720) (lo:=719124637) (mid:=719124686) (hi:=719129799) (u:=49) (v:=5113) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149012480=719140231 :=
  positive_midpoint (a:=16148766720) (b:=16149012480) (c:=16149258240) (lo:=719129799) (mid:=719140231) (hi:=719150776) (u:=10432) (v:=10545) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16148889600=719135087 :=
  positive_midpoint (a:=16148766720) (b:=16148889600) (c:=16149012480) (lo:=719129799) (mid:=719135087) (hi:=719140231) (u:=5288) (v:=5144) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149135360=719145591 :=
  positive_midpoint (a:=16149012480) (b:=16149135360) (c:=16149258240) (lo:=719140231) (mid:=719145591) (hi:=719150776) (u:=5360) (v:=5185) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149688231=719169029 :=
  positive_midpoint (a:=16149258240) (b:=16149688231) (c:=16150118400) (lo:=719150776) (mid:=719169029) (hi:=719187459) (u:=18253) (v:=18430) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149504000=719161170 :=
  positive_midpoint (a:=16149258240) (b:=16149504000) (c:=16149688231) (lo:=719150776) (mid:=719161170) (hi:=719169029) (u:=10394) (v:=7859) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149381120=719156023 :=
  positive_midpoint (a:=16149258240) (b:=16149381120) (c:=16149504000) (lo:=719150776) (mid:=719156023) (hi:=719161170) (u:=5247) (v:=5147) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149626880=719166376 :=
  positive_midpoint (a:=16149504000) (b:=16149626880) (c:=16149688231) (lo:=719161170) (mid:=719166376) (hi:=719169029) (u:=5206) (v:=2653) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149872640=719176930 :=
  positive_midpoint (a:=16149688231) (b:=16149872640) (c:=16150118400) (lo:=719169029) (mid:=719176930) (hi:=719187459) (u:=7901) (v:=10529) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149749760=719171663 :=
  positive_midpoint (a:=16149688231) (b:=16149749760) (c:=16149872640) (lo:=719169029) (mid:=719171663) (hi:=719176930) (u:=2634) (v:=5267) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16149995520=719182232 :=
  positive_midpoint (a:=16149872640) (b:=16149995520) (c:=16150118400) (lo:=719176930) (mid:=719182232) (hi:=719187459) (u:=5302) (v:=5227) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150679379=719211429 :=
  positive_midpoint (a:=16150118400) (b:=16150679379) (c:=16151461950) (lo:=719187459) (mid:=719211429) (hi:=719244681) (u:=23970) (v:=33252) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150364160=719197884 :=
  positive_midpoint (a:=16150118400) (b:=16150364160) (c:=16150679379) (lo:=719187459) (mid:=719197884) (hi:=719211429) (u:=10425) (v:=13545) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150209872=719191372 :=
  positive_midpoint (a:=16150118400) (b:=16150209872) (c:=16150364160) (lo:=719187459) (mid:=719191372) (hi:=719197884) (u:=3913) (v:=6512) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150157707=719189164 :=
  positive_midpoint (a:=16150118400) (b:=16150157707) (c:=16150209872) (lo:=719187459) (mid:=719189164) (hi:=719191372) (u:=1705) (v:=2208) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150241280=719192697 :=
  positive_midpoint (a:=16150209872) (b:=16150241280) (c:=16150364160) (lo:=719191372) (mid:=719192697) (hi:=719197884) (u:=1325) (v:=5187) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150487040=719203210 :=
  positive_midpoint (a:=16150364160) (b:=16150487040) (c:=16150679379) (lo:=719197884) (mid:=719203210) (hi:=719211429) (u:=5326) (v:=8219) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150366372=719197998 :=
  positive_midpoint (a:=16150364160) (b:=16150366372) (c:=16150487040) (lo:=719197884) (mid:=719197998) (hi:=719203210) (u:=114) (v:=5212) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150609920=719208496 :=
  positive_midpoint (a:=16150487040) (b:=16150609920) (c:=16150679379) (lo:=719203210) (mid:=719208496) (hi:=719211429) (u:=5286) (v:=2933) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150978560=719224158 :=
  positive_midpoint (a:=16150679379) (b:=16150978560) (c:=16151461950) (lo:=719211429) (mid:=719224158) (hi:=719244681) (u:=12729) (v:=20523) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150855680=719218988 :=
  positive_midpoint (a:=16150679379) (b:=16150855680) (c:=16150978560) (lo:=719211429) (mid:=719218988) (hi:=719224158) (u:=7559) (v:=5170) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150732800=719213701 :=
  positive_midpoint (a:=16150679379) (b:=16150732800) (c:=16150855680) (lo:=719211429) (mid:=719213701) (hi:=719218988) (u:=2272) (v:=5287) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16150940227=719222516 :=
  positive_midpoint (a:=16150855680) (b:=16150940227) (c:=16150978560) (lo:=719218988) (mid:=719222516) (hi:=719224158) (u:=3528) (v:=1642) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151224320=719234707 :=
  positive_midpoint (a:=16150978560) (b:=16151224320) (c:=16151461950) (lo:=719224158) (mid:=719234707) (hi:=719244681) (u:=10549) (v:=9974) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151101440=719229471 :=
  positive_midpoint (a:=16150978560) (b:=16151101440) (c:=16151224320) (lo:=719224158) (mid:=719229471) (hi:=719234707) (u:=5313) (v:=5236) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151347200=719239809 :=
  positive_midpoint (a:=16151224320) (b:=16151347200) (c:=16151461950) (lo:=719234707) (mid:=719239809) (hi:=719244681) (u:=5102) (v:=4872) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank619363FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16145620581:ℕ).primeCounting=718996065 := c128 h0 h1
theorem rank619331FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16146454803:ℕ).primeCounting=719031558 := c136 h0 h1
theorem rank619313FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16146924091:ℕ).primeCounting=719051485 := c141 h0 h1
theorem rank619309FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16147028381:ℕ).primeCounting=719055894 := c142 h0 h1
theorem rank619303FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16147184819:ℕ).primeCounting=719062454 := c145 h0 h1
theorem rank619279FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16147810599:ℕ).primeCounting=719089242 := c151 h0 h1
theorem rank619277FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16147862749:ℕ).primeCounting=719091461 := c152 h0 h1
theorem rank619273FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16147967051:ℕ).primeCounting=719095888 := c154 h0 h1
theorem rank619261FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16148279965:ℕ).primeCounting=719109163 := c158 h0 h1
theorem rank619253FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16148488582:ℕ).primeCounting=719118065 := c160 h0 h1
theorem rank619247FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16148645047:ℕ).primeCounting=719124686 := c163 h0 h1
theorem rank619207FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16149688230:ℕ).primeCounting=719169029 := c172 h0 h1
theorem rank619189FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16150157706:ℕ).primeCounting=719189164 := c177 h0 h1
theorem rank619187FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16150209871:ℕ).primeCounting=719191372 := c178 h0 h1
theorem rank619181FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16150366371:ℕ).primeCounting=719197998 := c181 h0 h1
theorem rank619169FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16150679378:ℕ).primeCounting=719211429 := c184 h0 h1
theorem rank619159FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16150940226:ℕ).primeCounting=719222516 := c187 h0 h1
end ConfirmedCensus16133775360To16637091840
