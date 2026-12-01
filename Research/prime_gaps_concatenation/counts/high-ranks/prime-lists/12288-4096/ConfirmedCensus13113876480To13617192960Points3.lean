module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c224 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132308480=590249665 :=
  positive_midpoint (a:=13129855585) (b:=13132308480) (c:=13134397440) (lo:=590144384) (mid:=590249665) (hi:=590339220) (u:=105281) (v:=89555) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131079680=590196852 :=
  positive_midpoint (a:=13129855585) (b:=13131079680) (c:=13132308480) (lo:=590144384) (mid:=590196852) (hi:=590249665) (u:=52468) (v:=52813) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130407266=590167996 :=
  positive_midpoint (a:=13129855585) (b:=13130407266) (c:=13131079680) (lo:=590144384) (mid:=590167996) (hi:=590196852) (u:=23612) (v:=28856) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130200380=590159126 :=
  positive_midpoint (a:=13129855585) (b:=13130200380) (c:=13130407266) (lo:=590144384) (mid:=590159126) (hi:=590167996) (u:=14742) (v:=8870) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130062460=590153288 :=
  positive_midpoint (a:=13129855585) (b:=13130062460) (c:=13130200380) (lo:=590144384) (mid:=590153288) (hi:=590159126) (u:=8904) (v:=5838) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13129973760=590149474 :=
  positive_midpoint (a:=13129855585) (b:=13129973760) (c:=13130062460) (lo:=590144384) (mid:=590149474) (hi:=590153288) (u:=5090) (v:=3814) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130096640=590154757 :=
  positive_midpoint (a:=13130062460) (b:=13130096640) (c:=13130200380) (lo:=590153288) (mid:=590154757) (hi:=590159126) (u:=1469) (v:=4369) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130303823=590163605 :=
  positive_midpoint (a:=13130200380) (b:=13130303823) (c:=13130407266) (lo:=590159126) (mid:=590163605) (hi:=590167996) (u:=4479) (v:=4391) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130219520=590159949 :=
  positive_midpoint (a:=13130200380) (b:=13130219520) (c:=13130303823) (lo:=590159126) (mid:=590159949) (hi:=590163605) (u:=823) (v:=3656) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130342400=590165249 :=
  positive_midpoint (a:=13130303823) (b:=13130342400) (c:=13130407266) (lo:=590163605) (mid:=590165249) (hi:=590167996) (u:=1644) (v:=2747) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130821058=590185719 :=
  positive_midpoint (a:=13130407266) (b:=13130821058) (c:=13131079680) (lo:=590167996) (mid:=590185719) (hi:=590196852) (u:=17723) (v:=11133) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130588160=590175757 :=
  positive_midpoint (a:=13130407266) (b:=13130588160) (c:=13130821058) (lo:=590167996) (mid:=590175757) (hi:=590185719) (u:=7761) (v:=9962) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130465280=590170510 :=
  positive_midpoint (a:=13130407266) (b:=13130465280) (c:=13130588160) (lo:=590167996) (mid:=590170510) (hi:=590175757) (u:=2514) (v:=5247) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130711040=590181006 :=
  positive_midpoint (a:=13130588160) (b:=13130711040) (c:=13130821058) (lo:=590175757) (mid:=590181006) (hi:=590185719) (u:=5249) (v:=4713) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130924510=590190156 :=
  positive_midpoint (a:=13130821058) (b:=13130924510) (c:=13131079680) (lo:=590185719) (mid:=590190156) (hi:=590196852) (u:=4437) (v:=6696) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130833920=590186256 :=
  positive_midpoint (a:=13130821058) (b:=13130833920) (c:=13130924510) (lo:=590185719) (mid:=590186256) (hi:=590190156) (u:=537) (v:=3900) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13130956800=590191552 :=
  positive_midpoint (a:=13130924510) (b:=13130956800) (c:=13131079680) (lo:=590190156) (mid:=590191552) (hi:=590196852) (u:=1396) (v:=5300) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131614230=590219877 :=
  positive_midpoint (a:=13131079680) (b:=13131614230) (c:=13132308480) (lo:=590196852) (mid:=590219877) (hi:=590249665) (u:=23025) (v:=29788) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131407307=590210926 :=
  positive_midpoint (a:=13131079680) (b:=13131407307) (c:=13131614230) (lo:=590196852) (mid:=590210926) (hi:=590219877) (u:=14074) (v:=8951) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131234875=590203575 :=
  positive_midpoint (a:=13131079680) (b:=13131234875) (c:=13131407307) (lo:=590196852) (mid:=590203575) (hi:=590210926) (u:=6723) (v:=7351) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131202560=590202146 :=
  positive_midpoint (a:=13131079680) (b:=13131202560) (c:=13131234875) (lo:=590196852) (mid:=590202146) (hi:=590203575) (u:=5294) (v:=1429) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131325440=590207415 :=
  positive_midpoint (a:=13131234875) (b:=13131325440) (c:=13131407307) (lo:=590203575) (mid:=590207415) (hi:=590210926) (u:=3840) (v:=3511) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131448320=590212683 :=
  positive_midpoint (a:=13131407307) (b:=13131448320) (c:=13131614230) (lo:=590210926) (mid:=590212683) (hi:=590219877) (u:=1757) (v:=7194) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131441793=590212414 :=
  positive_midpoint (a:=13131407307) (b:=13131441793) (c:=13131448320) (lo:=590210926) (mid:=590212414) (hi:=590212683) (u:=1488) (v:=269) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131571200=590218024 :=
  positive_midpoint (a:=13131448320) (b:=13131571200) (c:=13131614230) (lo:=590212683) (mid:=590218024) (hi:=590219877) (u:=5341) (v:=1853) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132062720=590239217 :=
  positive_midpoint (a:=13131614230) (b:=13132062720) (c:=13132308480) (lo:=590219877) (mid:=590239217) (hi:=590249665) (u:=19340) (v:=10448) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131816960=590228663 :=
  positive_midpoint (a:=13131614230) (b:=13131816960) (c:=13132062720) (lo:=590219877) (mid:=590228663) (hi:=590239217) (u:=8786) (v:=10554) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131694080=590223407 :=
  positive_midpoint (a:=13131614230) (b:=13131694080) (c:=13131816960) (lo:=590219877) (mid:=590223407) (hi:=590228663) (u:=3530) (v:=5256) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13131939840=590233904 :=
  positive_midpoint (a:=13131816960) (b:=13131939840) (c:=13132062720) (lo:=590228663) (mid:=590233904) (hi:=590239217) (u:=5241) (v:=5313) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132185600=590244425 :=
  positive_midpoint (a:=13132062720) (b:=13132185600) (c:=13132308480) (lo:=590239217) (mid:=590244425) (hi:=590249665) (u:=5208) (v:=5240) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132166059=590243583 :=
  positive_midpoint (a:=13132062720) (b:=13132166059) (c:=13132185600) (lo:=590239217) (mid:=590243583) (hi:=590244425) (u:=4366) (v:=842) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132269532=590247988 :=
  positive_midpoint (a:=13132185600) (b:=13132269532) (c:=13132308480) (lo:=590244425) (mid:=590247988) (hi:=590249665) (u:=3563) (v:=1677) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133407844=590296711 :=
  positive_midpoint (a:=13132308480) (b:=13133407844) (c:=13134397440) (lo:=590249665) (mid:=590296711) (hi:=590339220) (u:=47046) (v:=42509) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132922880=590276049 :=
  positive_midpoint (a:=13132308480) (b:=13132922880) (c:=13133407844) (lo:=590249665) (mid:=590276049) (hi:=590296711) (u:=26384) (v:=20662) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132554240=590260189 :=
  positive_midpoint (a:=13132308480) (b:=13132554240) (c:=13132922880) (lo:=590249665) (mid:=590260189) (hi:=590276049) (u:=10524) (v:=15860) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132431360=590254922 :=
  positive_midpoint (a:=13132308480) (b:=13132431360) (c:=13132554240) (lo:=590249665) (mid:=590254922) (hi:=590260189) (u:=5257) (v:=5267) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132373007=590252421 :=
  positive_midpoint (a:=13132308480) (b:=13132373007) (c:=13132431360) (lo:=590249665) (mid:=590252421) (hi:=590254922) (u:=2756) (v:=2501) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132476484=590256862 :=
  positive_midpoint (a:=13132431360) (b:=13132476484) (c:=13132554240) (lo:=590254922) (mid:=590256862) (hi:=590260189) (u:=1940) (v:=3327) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132683441=590265817 :=
  positive_midpoint (a:=13132554240) (b:=13132683441) (c:=13132922880) (lo:=590260189) (mid:=590265817) (hi:=590276049) (u:=5628) (v:=10232) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132677120=590265557 :=
  positive_midpoint (a:=13132554240) (b:=13132677120) (c:=13132683441) (lo:=590260189) (mid:=590265557) (hi:=590265817) (u:=5368) (v:=260) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132800000=590270828 :=
  positive_midpoint (a:=13132683441) (b:=13132800000) (c:=13132922880) (lo:=590265817) (mid:=590270828) (hi:=590276049) (u:=5011) (v:=5221) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133062880=590281969 :=
  positive_midpoint (a:=13132922880) (b:=13133062880) (c:=13133407844) (lo:=590276049) (mid:=590281969) (hi:=590296711) (u:=5920) (v:=14742) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132993890=590279046 :=
  positive_midpoint (a:=13132922880) (b:=13132993890) (c:=13133062880) (lo:=590276049) (mid:=590279046) (hi:=590281969) (u:=2997) (v:=2923) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13132959395=590277606 :=
  positive_midpoint (a:=13132922880) (b:=13132959395) (c:=13132993890) (lo:=590276049) (mid:=590277606) (hi:=590279046) (u:=1557) (v:=1440) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133045760=590281259 :=
  positive_midpoint (a:=13132993890) (b:=13133045760) (c:=13133062880) (lo:=590279046) (mid:=590281259) (hi:=590281969) (u:=2213) (v:=710) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133200864=590287868 :=
  positive_midpoint (a:=13133062880) (b:=13133200864) (c:=13133407844) (lo:=590281969) (mid:=590287868) (hi:=590296711) (u:=5899) (v:=8843) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133168640=590286459 :=
  positive_midpoint (a:=13133062880) (b:=13133168640) (c:=13133200864) (lo:=590281969) (mid:=590286459) (hi:=590287868) (u:=4490) (v:=1409) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133291520=590291723 :=
  positive_midpoint (a:=13133200864) (b:=13133291520) (c:=13133407844) (lo:=590287868) (mid:=590291723) (hi:=590296711) (u:=3855) (v:=4988) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133890824=590317403 :=
  positive_midpoint (a:=13133407844) (b:=13133890824) (c:=13134397440) (lo:=590296711) (mid:=590317403) (hi:=590339220) (u:=20692) (v:=21817) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133660160=590307545 :=
  positive_midpoint (a:=13133407844) (b:=13133660160) (c:=13133890824) (lo:=590296711) (mid:=590307545) (hi:=590317403) (u:=10834) (v:=9858) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133537280=590302264 :=
  positive_midpoint (a:=13133407844) (b:=13133537280) (c:=13133660160) (lo:=590296711) (mid:=590302264) (hi:=590307545) (u:=5553) (v:=5281) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133414400=590297001 :=
  positive_midpoint (a:=13133407844) (b:=13133414400) (c:=13133537280) (lo:=590296711) (mid:=590297001) (hi:=590302264) (u:=290) (v:=5263) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133580333=590304094 :=
  positive_midpoint (a:=13133537280) (b:=13133580333) (c:=13133660160) (lo:=590302264) (mid:=590304094) (hi:=590307545) (u:=1830) (v:=3451) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133783040=590312795 :=
  positive_midpoint (a:=13133660160) (b:=13133783040) (c:=13133890824) (lo:=590307545) (mid:=590312795) (hi:=590317403) (u:=5250) (v:=4608) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133718327=590310007 :=
  positive_midpoint (a:=13133660160) (b:=13133718327) (c:=13133783040) (lo:=590307545) (mid:=590310007) (hi:=590312795) (u:=2462) (v:=2788) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133821824=590314483 :=
  positive_midpoint (a:=13133783040) (b:=13133821824) (c:=13133890824) (lo:=590312795) (mid:=590314483) (hi:=590317403) (u:=1688) (v:=2920) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134097826=590326183 :=
  positive_midpoint (a:=13133890824) (b:=13134097826) (c:=13134397440) (lo:=590317403) (mid:=590326183) (hi:=590339220) (u:=8780) (v:=13037) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134028800=590323314 :=
  positive_midpoint (a:=13133890824) (b:=13134028800) (c:=13134097826) (lo:=590317403) (mid:=590323314) (hi:=590326183) (u:=5911) (v:=2869) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13133905920=590318055 :=
  positive_midpoint (a:=13133890824) (b:=13133905920) (c:=13134028800) (lo:=590317403) (mid:=590318055) (hi:=590323314) (u:=652) (v:=5259) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134028824=590323315 :=
  positive_midpoint (a:=13134028800) (b:=13134028824) (c:=13134097826) (lo:=590323314) (mid:=590323315) (hi:=590326183) (u:=1) (v:=2868) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134274560=590333847 :=
  positive_midpoint (a:=13134097826) (b:=13134274560) (c:=13134397440) (lo:=590326183) (mid:=590333847) (hi:=590339220) (u:=7664) (v:=5373) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134151680=590328524 :=
  positive_midpoint (a:=13134097826) (b:=13134151680) (c:=13134274560) (lo:=590326183) (mid:=590328524) (hi:=590333847) (u:=2341) (v:=5323) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13134339337=590336690 :=
  positive_midpoint (a:=13134274560) (b:=13134339337) (c:=13134397440) (lo:=590333847) (mid:=590336690) (hi:=590339220) (u:=2843) (v:=2530) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank761623FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13129855584:ℕ).primeCounting=590144384 := c192 h0 h1
theorem rank761611FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13130062459:ℕ).primeCounting=590153288 := c194 h0 h1
theorem rank761603FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13130200379:ℕ).primeCounting=590159126 := c196 h0 h1
theorem rank761597FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13130303822:ℕ).primeCounting=590163605 := c198 h0 h1
theorem rank761591FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13130407265:ℕ).primeCounting=590167996 := c200 h0 h1
theorem rank761567FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13130821057:ℕ).primeCounting=590185719 := c204 h0 h1
theorem rank761561FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13130924509:ℕ).primeCounting=590190156 := c206 h0 h1
theorem rank761543FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13131234874:ℕ).primeCounting=590203575 := c210 h0 h1
theorem rank761533FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13131407306:ℕ).primeCounting=590210926 := c212 h0 h1
theorem rank761531FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13131441792:ℕ).primeCounting=590212414 := c213 h0 h1
theorem rank761521FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13131614229:ℕ).primeCounting=590219877 := c216 h0 h1
theorem rank761489FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132166058:ℕ).primeCounting=590243583 := c221 h0 h1
theorem rank761483FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132269531:ℕ).primeCounting=590247988 := c223 h0 h1
theorem rank761477FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132373006:ℕ).primeCounting=590252421 := c225 h0 h1
theorem rank761471FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132476483:ℕ).primeCounting=590256862 := c227 h0 h1
theorem rank761459FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132683440:ℕ).primeCounting=590265817 := c230 h0 h1
theorem rank761443FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132959394:ℕ).primeCounting=590277606 := c233 h0 h1
theorem rank761441FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13132993889:ℕ).primeCounting=590279046 := c234 h0 h1
theorem rank761437FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133062879:ℕ).primeCounting=590281969 := c236 h0 h1
theorem rank761429FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133200863:ℕ).primeCounting=590287868 := c238 h0 h1
theorem rank761417FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133407843:ℕ).primeCounting=590296711 := c240 h0 h1
theorem rank761407FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133580332:ℕ).primeCounting=590304094 := c243 h0 h1
theorem rank761399FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133718326:ℕ).primeCounting=590310007 := c245 h0 h1
theorem rank761393FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133821823:ℕ).primeCounting=590314483 := c247 h0 h1
theorem rank761389FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13133890823:ℕ).primeCounting=590317403 := c248 h0 h1
theorem rank761381FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13134028823:ℕ).primeCounting=590323315 := c251 h0 h1
theorem rank761377FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13134097825:ℕ).primeCounting=590326183 := c252 h0 h1
theorem rank761363FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13134339336:ℕ).primeCounting=590336690 := c255 h0 h1
end ConfirmedCensus13113876480To13617192960
