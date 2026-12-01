module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus15630458880To16133775360Boundaries
import ConfirmedCensus15630458880To16133775360Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus15630458880To16133775360
theorem c224 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650242560=697908273 :=
  positive_midpoint (a:=15647419819) (b:=15650242560) (c:=15653396240) (lo:=697787590) (mid:=697908273) (hi:=698042597) (u:=120683) (v:=134324) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649013760=697855642 :=
  positive_midpoint (a:=15647419819) (b:=15649013760) (c:=15650242560) (lo:=697787590) (mid:=697855642) (hi:=697908273) (u:=68052) (v:=52631) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648252325=697823190 :=
  positive_midpoint (a:=15647419819) (b:=15648252325) (c:=15649013760) (lo:=697787590) (mid:=697823190) (hi:=697855642) (u:=35600) (v:=32452) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647907840=697808485 :=
  positive_midpoint (a:=15647419819) (b:=15647907840) (c:=15648252325) (lo:=697787590) (mid:=697808485) (hi:=697823190) (u:=20895) (v:=14705) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647662080=697797993 :=
  positive_midpoint (a:=15647419819) (b:=15647662080) (c:=15647907840) (lo:=697787590) (mid:=697797993) (hi:=697808485) (u:=10403) (v:=10492) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647539200=697792674 :=
  positive_midpoint (a:=15647419819) (b:=15647539200) (c:=15647662080) (lo:=697787590) (mid:=697792674) (hi:=697797993) (u:=5084) (v:=5319) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15647784960=697803220 :=
  positive_midpoint (a:=15647662080) (b:=15647784960) (c:=15647907840) (lo:=697797993) (mid:=697803220) (hi:=697808485) (u:=5227) (v:=5265) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648153600=697818981 :=
  positive_midpoint (a:=15647907840) (b:=15648153600) (c:=15648252325) (lo:=697808485) (mid:=697818981) (hi:=697823190) (u:=10496) (v:=4209) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648030720=697813754 :=
  positive_midpoint (a:=15647907840) (b:=15648030720) (c:=15648153600) (lo:=697808485) (mid:=697813754) (hi:=697818981) (u:=5269) (v:=5227) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648154379=697819015 :=
  positive_midpoint (a:=15648153600) (b:=15648154379) (c:=15648252325) (lo:=697818981) (mid:=697819015) (hi:=697823190) (u:=34) (v:=4175) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648522240=697834645 :=
  positive_midpoint (a:=15648252325) (b:=15648522240) (c:=15649013760) (lo:=697823190) (mid:=697834645) (hi:=697855642) (u:=11455) (v:=20997) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648399247=697829435 :=
  positive_midpoint (a:=15648252325) (b:=15648399247) (c:=15648522240) (lo:=697823190) (mid:=697829435) (hi:=697834645) (u:=6245) (v:=5210) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648276480=697824182 :=
  positive_midpoint (a:=15648252325) (b:=15648276480) (c:=15648399247) (lo:=697823190) (mid:=697824182) (hi:=697829435) (u:=992) (v:=5253) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648399360=697829439 :=
  positive_midpoint (a:=15648399247) (b:=15648399360) (c:=15648522240) (lo:=697829435) (mid:=697829439) (hi:=697834645) (u:=4) (v:=5206) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648768000=697845206 :=
  positive_midpoint (a:=15648522240) (b:=15648768000) (c:=15649013760) (lo:=697834645) (mid:=697845206) (hi:=697855642) (u:=10561) (v:=10436) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648645120=697839914 :=
  positive_midpoint (a:=15648522240) (b:=15648645120) (c:=15648768000) (lo:=697834645) (mid:=697839914) (hi:=697845206) (u:=5269) (v:=5292) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15648890880=697850460 :=
  positive_midpoint (a:=15648768000) (b:=15648890880) (c:=15649013760) (lo:=697845206) (mid:=697850460) (hi:=697855642) (u:=5254) (v:=5182) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649623705=697881746 :=
  positive_midpoint (a:=15649013760) (b:=15649623705) (c:=15650242560) (lo:=697855642) (mid:=697881746) (hi:=697908273) (u:=26104) (v:=26527) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649280838=697867108 :=
  positive_midpoint (a:=15649013760) (b:=15649280838) (c:=15649623705) (lo:=697855642) (mid:=697867108) (hi:=697881746) (u:=11466) (v:=14638) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649182878=697862856 :=
  positive_midpoint (a:=15649013760) (b:=15649182878) (c:=15649280838) (lo:=697855642) (mid:=697862856) (hi:=697867108) (u:=7214) (v:=4252) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649136640=697860888 :=
  positive_midpoint (a:=15649013760) (b:=15649136640) (c:=15649182878) (lo:=697855642) (mid:=697860888) (hi:=697862856) (u:=5246) (v:=1968) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649259520=697866201 :=
  positive_midpoint (a:=15649182878) (b:=15649259520) (c:=15649280838) (lo:=697862856) (mid:=697866201) (hi:=697867108) (u:=3345) (v:=907) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649476760=697875462 :=
  positive_midpoint (a:=15649280838) (b:=15649476760) (c:=15649623705) (lo:=697867108) (mid:=697875462) (hi:=697881746) (u:=8354) (v:=6284) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649382400=697871467 :=
  positive_midpoint (a:=15649280838) (b:=15649382400) (c:=15649476760) (lo:=697867108) (mid:=697871467) (hi:=697875462) (u:=4359) (v:=3995) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649505280=697876671 :=
  positive_midpoint (a:=15649476760) (b:=15649505280) (c:=15649623705) (lo:=697875462) (mid:=697876671) (hi:=697881746) (u:=1209) (v:=5075) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649996800=697897775 :=
  positive_midpoint (a:=15649623705) (b:=15649996800) (c:=15650242560) (lo:=697881746) (mid:=697897775) (hi:=697908273) (u:=16029) (v:=10498) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649751040=697887161 :=
  positive_midpoint (a:=15649623705) (b:=15649751040) (c:=15649996800) (lo:=697881746) (mid:=697887161) (hi:=697897775) (u:=5415) (v:=10614) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649628160=697881945 :=
  positive_midpoint (a:=15649623705) (b:=15649628160) (c:=15649751040) (lo:=697881746) (mid:=697881945) (hi:=697887161) (u:=199) (v:=5216) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15649873920=697892521 :=
  positive_midpoint (a:=15649751040) (b:=15649873920) (c:=15649996800) (lo:=697887161) (mid:=697892521) (hi:=697897775) (u:=5360) (v:=5254) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650119680=697903008 :=
  positive_midpoint (a:=15649996800) (b:=15650119680) (c:=15650242560) (lo:=697897775) (mid:=697903008) (hi:=697908273) (u:=5233) (v:=5265) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650015572=697898568 :=
  positive_midpoint (a:=15649996800) (b:=15650015572) (c:=15650119680) (lo:=697897775) (mid:=697898568) (hi:=697903008) (u:=793) (v:=4440) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650162527=697904821 :=
  positive_midpoint (a:=15650119680) (b:=15650162527) (c:=15650242560) (lo:=697903008) (mid:=697904821) (hi:=697908273) (u:=1813) (v:=3452) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651840000=697976264 :=
  positive_midpoint (a:=15650242560) (b:=15651840000) (c:=15653396240) (lo:=697908273) (mid:=697976264) (hi:=698042597) (u:=67991) (v:=66333) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651093308=697944475 :=
  positive_midpoint (a:=15650242560) (b:=15651093308) (c:=15651840000) (lo:=697908273) (mid:=697944475) (hi:=697976264) (u:=36202) (v:=31789) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650611200=697923959 :=
  positive_midpoint (a:=15650242560) (b:=15650611200) (c:=15651093308) (lo:=697908273) (mid:=697923959) (hi:=697944475) (u:=15686) (v:=20516) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650456446=697917396 :=
  positive_midpoint (a:=15650242560) (b:=15650456446) (c:=15650611200) (lo:=697908273) (mid:=697917396) (hi:=697923959) (u:=9123) (v:=6563) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650365440=697913505 :=
  positive_midpoint (a:=15650242560) (b:=15650365440) (c:=15650456446) (lo:=697908273) (mid:=697913505) (hi:=697917396) (u:=5232) (v:=3891) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650488320=697918784 :=
  positive_midpoint (a:=15650456446) (b:=15650488320) (c:=15650611200) (lo:=697917396) (mid:=697918784) (hi:=697923959) (u:=1388) (v:=5175) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650856960=697934316 :=
  positive_midpoint (a:=15650611200) (b:=15650856960) (c:=15651093308) (lo:=697923959) (mid:=697934316) (hi:=697944475) (u:=10357) (v:=10159) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650734080=697929125 :=
  positive_midpoint (a:=15650611200) (b:=15650734080) (c:=15650856960) (lo:=697923959) (mid:=697929125) (hi:=697934316) (u:=5166) (v:=5191) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15650979840=697939576 :=
  positive_midpoint (a:=15650856960) (b:=15650979840) (c:=15651093308) (lo:=697934316) (mid:=697939576) (hi:=697944475) (u:=5260) (v:=4899) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651348480=697955316 :=
  positive_midpoint (a:=15651093308) (b:=15651348480) (c:=15651840000) (lo:=697944475) (mid:=697955316) (hi:=697976264) (u:=10841) (v:=20948) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651225600=697950059 :=
  positive_midpoint (a:=15651093308) (b:=15651225600) (c:=15651348480) (lo:=697944475) (mid:=697950059) (hi:=697955316) (u:=5584) (v:=5257) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651102720=697944869 :=
  positive_midpoint (a:=15651093308) (b:=15651102720) (c:=15651225600) (lo:=697944475) (mid:=697944869) (hi:=697950059) (u:=394) (v:=5190) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651338268=697954858 :=
  positive_midpoint (a:=15651225600) (b:=15651338268) (c:=15651348480) (lo:=697950059) (mid:=697954858) (hi:=697955316) (u:=4799) (v:=458) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651594240=697965771 :=
  positive_midpoint (a:=15651348480) (b:=15651594240) (c:=15651840000) (lo:=697955316) (mid:=697965771) (hi:=697976264) (u:=10455) (v:=10493) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651471360=697960570 :=
  positive_midpoint (a:=15651348480) (b:=15651471360) (c:=15651594240) (lo:=697955316) (mid:=697960570) (hi:=697965771) (u:=5254) (v:=5201) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651717120=697971058 :=
  positive_midpoint (a:=15651594240) (b:=15651717120) (c:=15651840000) (lo:=697965771) (mid:=697971058) (hi:=697976264) (u:=5287) (v:=5206) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652700160=698013020 :=
  positive_midpoint (a:=15651840000) (b:=15652700160) (c:=15653396240) (lo:=697976264) (mid:=698013020) (hi:=698042597) (u:=36756) (v:=29577) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652208640=697992015 :=
  positive_midpoint (a:=15651840000) (b:=15652208640) (c:=15652700160) (lo:=697976264) (mid:=697992015) (hi:=698013020) (u:=15751) (v:=21005) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652073196=697986193 :=
  positive_midpoint (a:=15651840000) (b:=15652073196) (c:=15652208640) (lo:=697976264) (mid:=697986193) (hi:=697992015) (u:=9929) (v:=5822) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15651962880=697981482 :=
  positive_midpoint (a:=15651840000) (b:=15651962880) (c:=15652073196) (lo:=697976264) (mid:=697981482) (hi:=697986193) (u:=5218) (v:=4711) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652085760=697986746 :=
  positive_midpoint (a:=15652073196) (b:=15652085760) (c:=15652208640) (lo:=697986193) (mid:=697986746) (hi:=697992015) (u:=553) (v:=5269) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652454400=698002521 :=
  positive_midpoint (a:=15652208640) (b:=15652454400) (c:=15652700160) (lo:=697992015) (mid:=698002521) (hi:=698013020) (u:=10506) (v:=10499) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652331520=697997292 :=
  positive_midpoint (a:=15652208640) (b:=15652331520) (c:=15652454400) (lo:=697992015) (mid:=697997292) (hi:=698002521) (u:=5277) (v:=5229) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652577280=698007727 :=
  positive_midpoint (a:=15652454400) (b:=15652577280) (c:=15652700160) (lo:=698002521) (mid:=698007727) (hi:=698013020) (u:=5206) (v:=5293) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652955200=698023857 :=
  positive_midpoint (a:=15652700160) (b:=15652955200) (c:=15653396240) (lo:=698013020) (mid:=698023857) (hi:=698042597) (u:=10837) (v:=18740) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652857195=698019643 :=
  positive_midpoint (a:=15652700160) (b:=15652857195) (c:=15652955200) (lo:=698013020) (mid:=698019643) (hi:=698023857) (u:=6623) (v:=4214) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652823040=698018204 :=
  positive_midpoint (a:=15652700160) (b:=15652823040) (c:=15652857195) (lo:=698013020) (mid:=698018204) (hi:=698019643) (u:=5184) (v:=1439) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15652945920=698023436 :=
  positive_midpoint (a:=15652857195) (b:=15652945920) (c:=15652955200) (lo:=698019643) (mid:=698023436) (hi:=698023857) (u:=3793) (v:=421) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653191680=698033869 :=
  positive_midpoint (a:=15652955200) (b:=15653191680) (c:=15653396240) (lo:=698023857) (mid:=698033869) (hi:=698042597) (u:=10012) (v:=8728) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653068800=698028712 :=
  positive_midpoint (a:=15652955200) (b:=15653068800) (c:=15653191680) (lo:=698023857) (mid:=698028712) (hi:=698033869) (u:=4855) (v:=5157) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : Nat.count Nat.Prime 15653314560=698039128 :=
  positive_midpoint (a:=15653191680) (b:=15653314560) (c:=15653396240) (lo:=698033869) (mid:=698039128) (hi:=698042597) (u:=5259) (v:=3469) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank639083FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15647419818:ℕ).primeCounting=697787590 := c192 h0 h1
theorem rank639053FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15648154378:ℕ).primeCounting=697819015 := c199 h0 h1
theorem rank639049FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15648252324:ℕ).primeCounting=697823190 := c200 h0 h1
theorem rank639043FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15648399246:ℕ).primeCounting=697829435 := c202 h0 h1
theorem rank639011FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15649182877:ℕ).primeCounting=697862856 := c210 h0 h1
theorem rank639007FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15649280837:ℕ).primeCounting=697867108 := c212 h0 h1
theorem rank638999FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15649476759:ℕ).primeCounting=697875462 := c214 h0 h1
theorem rank638993FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15649623704:ℕ).primeCounting=697881746 := c216 h0 h1
theorem rank638977FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15650015571:ℕ).primeCounting=697898568 := c221 h0 h1
theorem rank638971FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15650162526:ℕ).primeCounting=697904821 := c223 h0 h1
theorem rank638959FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15650456445:ℕ).primeCounting=697917396 := c226 h0 h1
theorem rank638933FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15651093307:ℕ).primeCounting=697944475 := c232 h0 h1
theorem rank638923FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15651338267:ℕ).primeCounting=697954858 := c235 h0 h1
theorem rank638893FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15652073195:ℕ).primeCounting=697986193 := c242 h0 h1
theorem rank638861FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15652857194:ℕ).primeCounting=698019643 := c250 h0 h1
theorem rank638857FromCounts (h0 : Nat.count Nat.Prime 15630458880=697065115) (h1 : Nat.count Nat.Prime 16133775360=718492777) : (15652955199:ℕ).primeCounting=698023857 := c252 h0 h1
end ConfirmedCensus15630458880To16133775360
