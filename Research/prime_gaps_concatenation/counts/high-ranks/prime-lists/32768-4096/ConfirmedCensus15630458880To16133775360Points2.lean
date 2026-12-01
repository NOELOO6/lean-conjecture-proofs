module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c160 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644590080=697667265 :=
  positive_midpoint (a:=15641763840) (b:=15644590080) (c:=15647419819) (lo:=697546675) (mid:=697667265) (hi:=697787590) (u:=120590) (v:=120325) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643111791=697604100 :=
  positive_midpoint (a:=15641763840) (b:=15643111791) (c:=15644590080) (lo:=697546675) (mid:=697604100) (hi:=697667265) (u:=57425) (v:=63165) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642378240=697572793 :=
  positive_midpoint (a:=15641763840) (b:=15642378240) (c:=15643111791) (lo:=697546675) (mid:=697572793) (hi:=697604100) (u:=26118) (v:=31307) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642009600=697557208 :=
  positive_midpoint (a:=15641763840) (b:=15642009600) (c:=15642378240) (lo:=697546675) (mid:=697557208) (hi:=697572793) (u:=10533) (v:=15585) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641886720=697551977 :=
  positive_midpoint (a:=15641763840) (b:=15641886720) (c:=15642009600) (lo:=697546675) (mid:=697551977) (hi:=697557208) (u:=5302) (v:=5231) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641839418=697549950 :=
  positive_midpoint (a:=15641763840) (b:=15641839418) (c:=15641886720) (lo:=697546675) (mid:=697549950) (hi:=697551977) (u:=3275) (v:=2027) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15641937286=697554100 :=
  positive_midpoint (a:=15641886720) (b:=15641937286) (c:=15642009600) (lo:=697551977) (mid:=697554100) (hi:=697557208) (u:=2123) (v:=3108) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642133024=697562485 :=
  positive_midpoint (a:=15642009600) (b:=15642133024) (c:=15642378240) (lo:=697557208) (mid:=697562485) (hi:=697572793) (u:=5277) (v:=10308) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642132480=697562467 :=
  positive_midpoint (a:=15642009600) (b:=15642132480) (c:=15642133024) (lo:=697557208) (mid:=697562467) (hi:=697562485) (u:=5259) (v:=18) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642255360=697567593 :=
  positive_midpoint (a:=15642133024) (b:=15642255360) (c:=15642378240) (lo:=697562485) (mid:=697567593) (hi:=697572793) (u:=5108) (v:=5200) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642867088=697593718 :=
  positive_midpoint (a:=15642378240) (b:=15642867088) (c:=15643111791) (lo:=697572793) (mid:=697593718) (hi:=697604100) (u:=20925) (v:=10382) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642624000=697583282 :=
  positive_midpoint (a:=15642378240) (b:=15642624000) (c:=15642867088) (lo:=697572793) (mid:=697583282) (hi:=697593718) (u:=10489) (v:=10436) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642501120=697578037 :=
  positive_midpoint (a:=15642378240) (b:=15642501120) (c:=15642624000) (lo:=697572793) (mid:=697578037) (hi:=697583282) (u:=5244) (v:=5245) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642746880=697588529 :=
  positive_midpoint (a:=15642624000) (b:=15642746880) (c:=15642867088) (lo:=697583282) (mid:=697588529) (hi:=697593718) (u:=5247) (v:=5189) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642992640=697599054 :=
  positive_midpoint (a:=15642867088) (b:=15642992640) (c:=15643111791) (lo:=697593718) (mid:=697599054) (hi:=697604100) (u:=5336) (v:=5046) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15642869760=697593819 :=
  positive_midpoint (a:=15642867088) (b:=15642869760) (c:=15642992640) (lo:=697593718) (mid:=697593819) (hi:=697599054) (u:=101) (v:=5235) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643013909=697599930 :=
  positive_midpoint (a:=15642992640) (b:=15643013909) (c:=15643111791) (lo:=697599054) (mid:=697599930) (hi:=697604100) (u:=876) (v:=4170) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643729920=697630390 :=
  positive_midpoint (a:=15643111791) (b:=15643729920) (c:=15644590080) (lo:=697604100) (mid:=697630390) (hi:=697667265) (u:=26290) (v:=36875) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643258616=697610386 :=
  positive_midpoint (a:=15643111791) (b:=15643258616) (c:=15643729920) (lo:=697604100) (mid:=697610386) (hi:=697630390) (u:=6286) (v:=20004) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643160732=697606203 :=
  positive_midpoint (a:=15643111791) (b:=15643160732) (c:=15643258616) (lo:=697604100) (mid:=697606203) (hi:=697610386) (u:=2103) (v:=4183) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643115520=697604259 :=
  positive_midpoint (a:=15643111791) (b:=15643115520) (c:=15643160732) (lo:=697604100) (mid:=697604259) (hi:=697606203) (u:=159) (v:=1944) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643238400=697609503 :=
  positive_midpoint (a:=15643160732) (b:=15643238400) (c:=15643258616) (lo:=697606203) (mid:=697609503) (hi:=697610386) (u:=3300) (v:=883) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643484160=697619984 :=
  positive_midpoint (a:=15643258616) (b:=15643484160) (c:=15643729920) (lo:=697610386) (mid:=697619984) (hi:=697630390) (u:=9598) (v:=10406) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643361280=697614722 :=
  positive_midpoint (a:=15643258616) (b:=15643361280) (c:=15643484160) (lo:=697610386) (mid:=697614722) (hi:=697619984) (u:=4336) (v:=5262) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643607040=697625158 :=
  positive_midpoint (a:=15643484160) (b:=15643607040) (c:=15643729920) (lo:=697619984) (mid:=697625158) (hi:=697630390) (u:=5174) (v:=5232) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644221440=697651491 :=
  positive_midpoint (a:=15643729920) (b:=15644221440) (c:=15644590080) (lo:=697630390) (mid:=697651491) (hi:=697667265) (u:=21101) (v:=15774) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643975680=697640994 :=
  positive_midpoint (a:=15643729920) (b:=15643975680) (c:=15644221440) (lo:=697630390) (mid:=697640994) (hi:=697651491) (u:=10604) (v:=10497) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15643852800=697635708 :=
  positive_midpoint (a:=15643729920) (b:=15643852800) (c:=15643975680) (lo:=697630390) (mid:=697635708) (hi:=697640994) (u:=5318) (v:=5286) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644098560=697646260 :=
  positive_midpoint (a:=15643975680) (b:=15644098560) (c:=15644221440) (lo:=697640994) (mid:=697646260) (hi:=697651491) (u:=5266) (v:=5231) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644344320=697656722 :=
  positive_midpoint (a:=15644221440) (b:=15644344320) (c:=15644590080) (lo:=697651491) (mid:=697656722) (hi:=697667265) (u:=5231) (v:=10543) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644286472=697654179 :=
  positive_midpoint (a:=15644221440) (b:=15644286472) (c:=15644344320) (lo:=697651491) (mid:=697654179) (hi:=697656722) (u:=2688) (v:=2543) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644467200=697662002 :=
  positive_midpoint (a:=15644344320) (b:=15644467200) (c:=15644590080) (lo:=697656722) (mid:=697662002) (hi:=697667265) (u:=5280) (v:=5263) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645941760=697724853 :=
  positive_midpoint (a:=15644590080) (b:=15645941760) (c:=15647419819) (lo:=697667265) (mid:=697724853) (hi:=697787590) (u:=57588) (v:=62737) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645327360=697698637 :=
  positive_midpoint (a:=15644590080) (b:=15645327360) (c:=15645941760) (lo:=697667265) (mid:=697698637) (hi:=697724853) (u:=31372) (v:=26216) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645020738=697685623 :=
  positive_midpoint (a:=15644590080) (b:=15645020738) (c:=15645327360) (lo:=697667265) (mid:=697685623) (hi:=697698637) (u:=18358) (v:=13014) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644835840=697677713 :=
  positive_midpoint (a:=15644590080) (b:=15644835840) (c:=15645020738) (lo:=697667265) (mid:=697677713) (hi:=697685623) (u:=10448) (v:=7910) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644712960=697672493 :=
  positive_midpoint (a:=15644590080) (b:=15644712960) (c:=15644835840) (lo:=697667265) (mid:=697672493) (hi:=697677713) (u:=5228) (v:=5220) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15644958720=697682984 :=
  positive_midpoint (a:=15644835840) (b:=15644958720) (c:=15645020738) (lo:=697677713) (mid:=697682984) (hi:=697685623) (u:=5271) (v:=2639) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645204480=697693441 :=
  positive_midpoint (a:=15645020738) (b:=15645204480) (c:=15645327360) (lo:=697685623) (mid:=697693441) (hi:=697698637) (u:=7818) (v:=5196) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645081600=697688226 :=
  positive_midpoint (a:=15645020738) (b:=15645081600) (c:=15645204480) (lo:=697685623) (mid:=697688226) (hi:=697693441) (u:=2603) (v:=5215) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645314463=697698110 :=
  positive_midpoint (a:=15645204480) (b:=15645314463) (c:=15645327360) (lo:=697693441) (mid:=697698110) (hi:=697698637) (u:=4669) (v:=527) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645608200=697710612 :=
  positive_midpoint (a:=15645327360) (b:=15645608200) (c:=15645941760) (lo:=697698637) (mid:=697710612) (hi:=697724853) (u:=11975) (v:=14241) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645450240=697703892 :=
  positive_midpoint (a:=15645327360) (b:=15645450240) (c:=15645608200) (lo:=697698637) (mid:=697703892) (hi:=697710612) (u:=5255) (v:=6720) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645363419=697700209 :=
  positive_midpoint (a:=15645327360) (b:=15645363419) (c:=15645450240) (lo:=697698637) (mid:=697700209) (hi:=697703892) (u:=1572) (v:=3683) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645573120=697709130 :=
  positive_midpoint (a:=15645450240) (b:=15645573120) (c:=15645608200) (lo:=697703892) (mid:=697709130) (hi:=697710612) (u:=5238) (v:=1482) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645755072=697716815 :=
  positive_midpoint (a:=15645608200) (b:=15645755072) (c:=15645941760) (lo:=697710612) (mid:=697716815) (hi:=697724853) (u:=6203) (v:=8038) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645696000=697714342 :=
  positive_midpoint (a:=15645608200) (b:=15645696000) (c:=15645755072) (lo:=697710612) (mid:=697714342) (hi:=697716815) (u:=3730) (v:=2473) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645818880=697719586 :=
  positive_midpoint (a:=15645755072) (b:=15645818880) (c:=15645941760) (lo:=697716815) (mid:=697719586) (hi:=697724853) (u:=2771) (v:=5267) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646679040=697756058 :=
  positive_midpoint (a:=15645941760) (b:=15646679040) (c:=15647419819) (lo:=697724853) (mid:=697756058) (hi:=697787590) (u:=31205) (v:=31532) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646187520=697735228 :=
  positive_midpoint (a:=15645941760) (b:=15646187520) (c:=15646679040) (lo:=697724853) (mid:=697735228) (hi:=697756058) (u:=10375) (v:=20830) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646064640=697730112 :=
  positive_midpoint (a:=15645941760) (b:=15646064640) (c:=15646187520) (lo:=697724853) (mid:=697730112) (hi:=697735228) (u:=5259) (v:=5116) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15645950907=697725232 :=
  positive_midpoint (a:=15645941760) (b:=15645950907) (c:=15646064640) (lo:=697724853) (mid:=697725232) (hi:=697730112) (u:=379) (v:=4880) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646097785=697731490 :=
  positive_midpoint (a:=15646064640) (b:=15646097785) (c:=15646187520) (lo:=697730112) (mid:=697731490) (hi:=697735228) (u:=1378) (v:=3738) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646433280=697745712 :=
  positive_midpoint (a:=15646187520) (b:=15646433280) (c:=15646679040) (lo:=697735228) (mid:=697745712) (hi:=697756058) (u:=10484) (v:=10346) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646310400=697740375 :=
  positive_midpoint (a:=15646187520) (b:=15646310400) (c:=15646433280) (lo:=697735228) (mid:=697740375) (hi:=697745712) (u:=5147) (v:=5337) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646556160=697750871 :=
  positive_midpoint (a:=15646433280) (b:=15646556160) (c:=15646679040) (lo:=697745712) (mid:=697750871) (hi:=697756058) (u:=5159) (v:=5187) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647170560=697777054 :=
  positive_midpoint (a:=15646679040) (b:=15647170560) (c:=15647419819) (lo:=697756058) (mid:=697777054) (hi:=697787590) (u:=20996) (v:=10536) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646924800=697766546 :=
  positive_midpoint (a:=15646679040) (b:=15646924800) (c:=15647170560) (lo:=697756058) (mid:=697766546) (hi:=697777054) (u:=10488) (v:=10508) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15646801920=697761327 :=
  positive_midpoint (a:=15646679040) (b:=15646801920) (c:=15646924800) (lo:=697756058) (mid:=697761327) (hi:=697766546) (u:=5269) (v:=5219) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647047680=697771765 :=
  positive_midpoint (a:=15646924800) (b:=15647047680) (c:=15647170560) (lo:=697766546) (mid:=697771765) (hi:=697777054) (u:=5219) (v:=5289) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647293440=697782199 :=
  positive_midpoint (a:=15647170560) (b:=15647293440) (c:=15647419819) (lo:=697777054) (mid:=697782199) (hi:=697787590) (u:=5145) (v:=5391) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647223948=697779288 :=
  positive_midpoint (a:=15647170560) (b:=15647223948) (c:=15647293440) (lo:=697777054) (mid:=697779288) (hi:=697782199) (u:=2234) (v:=2911) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647416320=697787423 :=
  positive_midpoint (a:=15647293440) (b:=15647416320) (c:=15647419819) (lo:=697782199) (mid:=697787423) (hi:=697787590) (u:=5224) (v:=167) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank639311FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15641839417:ℕ).primeCounting=697549950 := c129 h0 h1
theorem rank639307FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15641937285:ℕ).primeCounting=697554100 := c131 h0 h1
theorem rank639299FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15642133023:ℕ).primeCounting=697562485 := c134 h0 h1
theorem rank639269FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15642867087:ℕ).primeCounting=697593718 := c140 h0 h1
theorem rank639263FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15643013908:ℕ).primeCounting=697599930 := c143 h0 h1
theorem rank639259FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15643111790:ℕ).primeCounting=697604100 := c144 h0 h1
theorem rank639257FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15643160731:ℕ).primeCounting=697606203 := c146 h0 h1
theorem rank639253FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15643258615:ℕ).primeCounting=697610386 := c148 h0 h1
theorem rank639211FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15644286471:ℕ).primeCounting=697654179 := c157 h0 h1
theorem rank639181FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15645020737:ℕ).primeCounting=697685623 := c164 h0 h1
theorem rank639169FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15645314462:ℕ).primeCounting=697698110 := c167 h0 h1
theorem rank639167FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15645363418:ℕ).primeCounting=697700209 := c169 h0 h1
theorem rank639157FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15645608199:ℕ).primeCounting=697710612 := c172 h0 h1
theorem rank639151FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15645755071:ℕ).primeCounting=697716815 := c174 h0 h1
theorem rank639143FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15645950906:ℕ).primeCounting=697725232 := c177 h0 h1
theorem rank639137FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15646097784:ℕ).primeCounting=697731490 := c179 h0 h1
theorem rank639091FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15647223947:ℕ).primeCounting=697779288 := c189 h0 h1
end ConfirmedCensus15630458880To16133775360
