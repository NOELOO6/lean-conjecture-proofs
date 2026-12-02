module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus25696788480To26200104960Boundaries
import ConfirmedCensus25696788480To26200104960Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus25696788480To26200104960
theorem c224 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720627687=1122066294 :=
  positive_midpoint (a:=25717186560) (b:=25720627687) (c:=25724067840) (lo:=1121922532) (mid:=1122066294) (hi:=1122209626) (u:=143762) (v:=143332) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718906880=1121994389 :=
  positive_midpoint (a:=25717186560) (b:=25718906880) (c:=25720627687) (lo:=1121922532) (mid:=1121994389) (hi:=1122066294) (u:=71857) (v:=71905) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718046720=1121958468 :=
  positive_midpoint (a:=25717186560) (b:=25718046720) (c:=25718906880) (lo:=1121922532) (mid:=1121958468) (hi:=1121994389) (u:=35936) (v:=35921) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717678080=1121943035 :=
  positive_midpoint (a:=25717186560) (b:=25717678080) (c:=25718046720) (lo:=1121922532) (mid:=1121943035) (hi:=1121958468) (u:=20503) (v:=15433) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717432320=1121932830 :=
  positive_midpoint (a:=25717186560) (b:=25717432320) (c:=25717678080) (lo:=1121922532) (mid:=1121932830) (hi:=1121943035) (u:=10298) (v:=10205) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717309440=1121927701 :=
  positive_midpoint (a:=25717186560) (b:=25717309440) (c:=25717432320) (lo:=1121922532) (mid:=1121927701) (hi:=1121932830) (u:=5169) (v:=5129) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717555200=1121937930 :=
  positive_midpoint (a:=25717432320) (b:=25717555200) (c:=25717678080) (lo:=1121932830) (mid:=1121937930) (hi:=1121943035) (u:=5100) (v:=5105) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717800960=1121948129 :=
  positive_midpoint (a:=25717678080) (b:=25717800960) (c:=25718046720) (lo:=1121943035) (mid:=1121948129) (hi:=1121958468) (u:=5094) (v:=10339) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717717193=1121944629 :=
  positive_midpoint (a:=25717678080) (b:=25717717193) (c:=25717800960) (lo:=1121943035) (mid:=1121944629) (hi:=1121948129) (u:=1594) (v:=3500) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25717923840=1121953308 :=
  positive_midpoint (a:=25717800960) (b:=25717923840) (c:=25718046720) (lo:=1121948129) (mid:=1121953308) (hi:=1121958468) (u:=5179) (v:=5160) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718538240=1121978895 :=
  positive_midpoint (a:=25718046720) (b:=25718538240) (c:=25718906880) (lo:=1121958468) (mid:=1121978895) (hi:=1121994389) (u:=20427) (v:=15494) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718292480=1121968609 :=
  positive_midpoint (a:=25718046720) (b:=25718292480) (c:=25718538240) (lo:=1121958468) (mid:=1121968609) (hi:=1121978895) (u:=10141) (v:=10286) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718169600=1121963582 :=
  positive_midpoint (a:=25718046720) (b:=25718169600) (c:=25718292480) (lo:=1121958468) (mid:=1121963582) (hi:=1121968609) (u:=5114) (v:=5027) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718415360=1121973777 :=
  positive_midpoint (a:=25718292480) (b:=25718415360) (c:=25718538240) (lo:=1121968609) (mid:=1121973777) (hi:=1121978895) (u:=5168) (v:=5118) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718661120=1121984065 :=
  positive_midpoint (a:=25718538240) (b:=25718661120) (c:=25718906880) (lo:=1121978895) (mid:=1121984065) (hi:=1121994389) (u:=5170) (v:=10324) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718643188=1121983297 :=
  positive_midpoint (a:=25718538240) (b:=25718643188) (c:=25718661120) (lo:=1121978895) (mid:=1121983297) (hi:=1121984065) (u:=4402) (v:=768) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25718784000=1121989180 :=
  positive_midpoint (a:=25718661120) (b:=25718784000) (c:=25718906880) (lo:=1121984065) (mid:=1121989180) (hi:=1121994389) (u:=5115) (v:=5209) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719767040=1122030250 :=
  positive_midpoint (a:=25718906880) (b:=25719767040) (c:=25720627687) (lo:=1121994389) (mid:=1122030250) (hi:=1122066294) (u:=35861) (v:=36044) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719304653=1122011019 :=
  positive_midpoint (a:=25718906880) (b:=25719304653) (c:=25719767040) (lo:=1121994389) (mid:=1122011019) (hi:=1122030250) (u:=16630) (v:=19231) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719152640=1122004622 :=
  positive_midpoint (a:=25718906880) (b:=25719152640) (c:=25719304653) (lo:=1121994389) (mid:=1122004622) (hi:=1122011019) (u:=10233) (v:=6397) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719029760=1121999559 :=
  positive_midpoint (a:=25718906880) (b:=25719029760) (c:=25719152640) (lo:=1121994389) (mid:=1121999559) (hi:=1122004622) (u:=5170) (v:=5063) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719275520=1122009772 :=
  positive_midpoint (a:=25719152640) (b:=25719275520) (c:=25719304653) (lo:=1122004622) (mid:=1122009772) (hi:=1122011019) (u:=5150) (v:=1247) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719521280=1122019942 :=
  positive_midpoint (a:=25719304653) (b:=25719521280) (c:=25719767040) (lo:=1122011019) (mid:=1122019942) (hi:=1122030250) (u:=8923) (v:=10308) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719398400=1122014912 :=
  positive_midpoint (a:=25719304653) (b:=25719398400) (c:=25719521280) (lo:=1122011019) (mid:=1122014912) (hi:=1122019942) (u:=3893) (v:=5030) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719644160=1122025073 :=
  positive_midpoint (a:=25719521280) (b:=25719644160) (c:=25719767040) (lo:=1122019942) (mid:=1122025073) (hi:=1122030250) (u:=5131) (v:=5177) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720258560=1122050726 :=
  positive_midpoint (a:=25719767040) (b:=25720258560) (c:=25720627687) (lo:=1122030250) (mid:=1122050726) (hi:=1122066294) (u:=20476) (v:=15568) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720012800=1122040441 :=
  positive_midpoint (a:=25719767040) (b:=25720012800) (c:=25720258560) (lo:=1122030250) (mid:=1122040441) (hi:=1122050726) (u:=10191) (v:=10285) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25719889920=1122035300 :=
  positive_midpoint (a:=25719767040) (b:=25719889920) (c:=25720012800) (lo:=1122030250) (mid:=1122035300) (hi:=1122040441) (u:=5050) (v:=5141) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720135680=1122045580 :=
  positive_midpoint (a:=25720012800) (b:=25720135680) (c:=25720258560) (lo:=1122040441) (mid:=1122045580) (hi:=1122050726) (u:=5139) (v:=5146) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720504320=1122061131 :=
  positive_midpoint (a:=25720258560) (b:=25720504320) (c:=25720627687) (lo:=1122050726) (mid:=1122061131) (hi:=1122066294) (u:=10405) (v:=5163) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720381440=1122055913 :=
  positive_midpoint (a:=25720258560) (b:=25720381440) (c:=25720504320) (lo:=1122050726) (mid:=1122055913) (hi:=1122061131) (u:=5187) (v:=5218) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720627200=1122066274 :=
  positive_midpoint (a:=25720504320) (b:=25720627200) (c:=25720627687) (lo:=1122061131) (mid:=1122066274) (hi:=1122066294) (u:=5143) (v:=20) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722224640=1122132894 :=
  positive_midpoint (a:=25720627687) (b:=25722224640) (c:=25724067840) (lo:=1122066294) (mid:=1122132894) (hi:=1122209626) (u:=66600) (v:=76732) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721421572=1122099352 :=
  positive_midpoint (a:=25720627687) (b:=25721421572) (c:=25722224640) (lo:=1122066294) (mid:=1122099352) (hi:=1122132894) (u:=33058) (v:=33542) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720995840=1122081639 :=
  positive_midpoint (a:=25720627687) (b:=25720995840) (c:=25721421572) (lo:=1122066294) (mid:=1122081639) (hi:=1122099352) (u:=15345) (v:=17713) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720872960=1122076517 :=
  positive_midpoint (a:=25720627687) (b:=25720872960) (c:=25720995840) (lo:=1122066294) (mid:=1122076517) (hi:=1122081639) (u:=10223) (v:=5122) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720750080=1122071346 :=
  positive_midpoint (a:=25720627687) (b:=25720750080) (c:=25720872960) (lo:=1122066294) (mid:=1122071346) (hi:=1122076517) (u:=5052) (v:=5171) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25720892310=1122077331 :=
  positive_midpoint (a:=25720872960) (b:=25720892310) (c:=25720995840) (lo:=1122076517) (mid:=1122077331) (hi:=1122081639) (u:=814) (v:=4308) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721241600=1122091892 :=
  positive_midpoint (a:=25720995840) (b:=25721241600) (c:=25721421572) (lo:=1122081639) (mid:=1122091892) (hi:=1122099352) (u:=10253) (v:=7460) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721118720=1122086827 :=
  positive_midpoint (a:=25720995840) (b:=25721118720) (c:=25721241600) (lo:=1122081639) (mid:=1122086827) (hi:=1122091892) (u:=5188) (v:=5065) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721364480=1122096935 :=
  positive_midpoint (a:=25721241600) (b:=25721364480) (c:=25721421572) (lo:=1122091892) (mid:=1122096935) (hi:=1122099352) (u:=5043) (v:=2417) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721733120=1122112401 :=
  positive_midpoint (a:=25721421572) (b:=25721733120) (c:=25722224640) (lo:=1122099352) (mid:=1122112401) (hi:=1122132894) (u:=13049) (v:=20493) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721610240=1122107225 :=
  positive_midpoint (a:=25721421572) (b:=25721610240) (c:=25721733120) (lo:=1122099352) (mid:=1122107225) (hi:=1122112401) (u:=7873) (v:=5176) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721487360=1122102048 :=
  positive_midpoint (a:=25721421572) (b:=25721487360) (c:=25721610240) (lo:=1122099352) (mid:=1122102048) (hi:=1122107225) (u:=2696) (v:=5177) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721686211=1122110420 :=
  positive_midpoint (a:=25721610240) (b:=25721686211) (c:=25721733120) (lo:=1122107225) (mid:=1122110420) (hi:=1122112401) (u:=3195) (v:=1981) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721978880=1122122578 :=
  positive_midpoint (a:=25721733120) (b:=25721978880) (c:=25722224640) (lo:=1122112401) (mid:=1122122578) (hi:=1122132894) (u:=10177) (v:=10316) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25721856000=1122117432 :=
  positive_midpoint (a:=25721733120) (b:=25721856000) (c:=25721978880) (lo:=1122112401) (mid:=1122117432) (hi:=1122122578) (u:=5031) (v:=5146) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722101760=1122127749 :=
  positive_midpoint (a:=25721978880) (b:=25722101760) (c:=25722224640) (lo:=1122122578) (mid:=1122127749) (hi:=1122132894) (u:=5171) (v:=5145) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723084800=1122168656 :=
  positive_midpoint (a:=25722224640) (b:=25723084800) (c:=25724067840) (lo:=1122132894) (mid:=1122168656) (hi:=1122209626) (u:=35762) (v:=40970) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722716160=1122153390 :=
  positive_midpoint (a:=25722224640) (b:=25722716160) (c:=25723084800) (lo:=1122132894) (mid:=1122153390) (hi:=1122168656) (u:=20496) (v:=15266) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722470400=1122143166 :=
  positive_midpoint (a:=25722224640) (b:=25722470400) (c:=25722716160) (lo:=1122132894) (mid:=1122143166) (hi:=1122153390) (u:=10272) (v:=10224) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722347520=1122138086 :=
  positive_midpoint (a:=25722224640) (b:=25722347520) (c:=25722470400) (lo:=1122132894) (mid:=1122138086) (hi:=1122143166) (u:=5192) (v:=5080) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722593280=1122148326 :=
  positive_midpoint (a:=25722470400) (b:=25722593280) (c:=25722716160) (lo:=1122143166) (mid:=1122148326) (hi:=1122153390) (u:=5160) (v:=5064) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722961920=1122163557 :=
  positive_midpoint (a:=25722716160) (b:=25722961920) (c:=25723084800) (lo:=1122153390) (mid:=1122163557) (hi:=1122168656) (u:=10167) (v:=5099) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25722839040=1122158495 :=
  positive_midpoint (a:=25722716160) (b:=25722839040) (c:=25722961920) (lo:=1122153390) (mid:=1122158495) (hi:=1122163557) (u:=5105) (v:=5062) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723009490=1122165499 :=
  positive_midpoint (a:=25722961920) (b:=25723009490) (c:=25723084800) (lo:=1122163557) (mid:=1122165499) (hi:=1122168656) (u:=1942) (v:=3157) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723576320=1122189112 :=
  positive_midpoint (a:=25723084800) (b:=25723576320) (c:=25724067840) (lo:=1122168656) (mid:=1122189112) (hi:=1122209626) (u:=20456) (v:=20514) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723330560=1122178912 :=
  positive_midpoint (a:=25723084800) (b:=25723330560) (c:=25723576320) (lo:=1122168656) (mid:=1122178912) (hi:=1122189112) (u:=10256) (v:=10200) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723207680=1122173811 :=
  positive_midpoint (a:=25723084800) (b:=25723207680) (c:=25723330560) (lo:=1122168656) (mid:=1122173811) (hi:=1122178912) (u:=5155) (v:=5101) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723453440=1122183969 :=
  positive_midpoint (a:=25723330560) (b:=25723453440) (c:=25723576320) (lo:=1122178912) (mid:=1122183969) (hi:=1122189112) (u:=5057) (v:=5143) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723822080=1122199317 :=
  positive_midpoint (a:=25723576320) (b:=25723822080) (c:=25724067840) (lo:=1122189112) (mid:=1122199317) (hi:=1122209626) (u:=10205) (v:=10309) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723699200=1122194222 :=
  positive_midpoint (a:=25723576320) (b:=25723699200) (c:=25723822080) (lo:=1122189112) (mid:=1122194222) (hi:=1122199317) (u:=5110) (v:=5095) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : Nat.count Nat.Prime 25723944960=1122204477 :=
  positive_midpoint (a:=25723822080) (b:=25723944960) (c:=25724067840) (lo:=1122199317) (mid:=1122204477) (hi:=1122209626) (u:=5160) (v:=5149) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank388837FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25717717192:ℕ).primeCounting=1121944629 := c197 h0 h1
theorem rank388823FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25718643187:ℕ).primeCounting=1121983297 := c205 h0 h1
theorem rank388813FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25719304652:ℕ).primeCounting=1122011019 := c212 h0 h1
theorem rank388793FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25720627686:ℕ).primeCounting=1122066294 := c224 h0 h1
theorem rank388789FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25720892309:ℕ).primeCounting=1122077331 := c227 h0 h1
theorem rank388781FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25721421571:ℕ).primeCounting=1122099352 := c232 h0 h1
theorem rank388777FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25721686210:ℕ).primeCounting=1122110420 := c235 h0 h1
theorem rank388757FromCounts (h0 : Nat.count Nat.Prime 25696788480=1121071496) (h1 : Nat.count Nat.Prime 26200104960=1142060462) : (25723009489:ℕ).primeCounting=1122165499 := c247 h0 h1
end ConfirmedCensus25696788480To26200104960
