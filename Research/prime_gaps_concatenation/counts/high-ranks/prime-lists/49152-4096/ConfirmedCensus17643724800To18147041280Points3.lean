module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c224 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664860160=783504980 :=
  positive_midpoint (a:=17661911040) (b:=17664860160) (c:=17667938170) (lo:=783380015) (mid:=783504980) (hi:=783635249) (u:=124965) (v:=130269) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663262720=783437147 :=
  positive_midpoint (a:=17661911040) (b:=17663262720) (c:=17664860160) (lo:=783380015) (mid:=783437147) (hi:=783504980) (u:=57132) (v:=67833) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662525440=783405992 :=
  positive_midpoint (a:=17661911040) (b:=17662525440) (c:=17663262720) (lo:=783380015) (mid:=783405992) (hi:=783437147) (u:=25977) (v:=31155) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662258756=783394682 :=
  positive_midpoint (a:=17661911040) (b:=17662258756) (c:=17662525440) (lo:=783380015) (mid:=783394682) (hi:=783405992) (u:=14667) (v:=11310) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662133975=783389351 :=
  positive_midpoint (a:=17661911040) (b:=17662133975) (c:=17662258756) (lo:=783380015) (mid:=783389351) (hi:=783394682) (u:=9336) (v:=5331) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662033920=783385134 :=
  positive_midpoint (a:=17661911040) (b:=17662033920) (c:=17662133975) (lo:=783380015) (mid:=783385134) (hi:=783389351) (u:=5119) (v:=4217) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662156800=783390324 :=
  positive_midpoint (a:=17662133975) (b:=17662156800) (c:=17662258756) (lo:=783389351) (mid:=783390324) (hi:=783394682) (u:=973) (v:=4358) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662402560=783400827 :=
  positive_midpoint (a:=17662258756) (b:=17662402560) (c:=17662525440) (lo:=783394682) (mid:=783400827) (hi:=783405992) (u:=6145) (v:=5165) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662279680=783395607 :=
  positive_midpoint (a:=17662258756) (b:=17662279680) (c:=17662402560) (lo:=783394682) (mid:=783395607) (hi:=783400827) (u:=925) (v:=5220) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662445931=783402648 :=
  positive_midpoint (a:=17662402560) (b:=17662445931) (c:=17662525440) (lo:=783400827) (mid:=783402648) (hi:=783405992) (u:=1821) (v:=3344) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662894080=783421724 :=
  positive_midpoint (a:=17662525440) (b:=17662894080) (c:=17663262720) (lo:=783405992) (mid:=783421724) (hi:=783437147) (u:=15732) (v:=15423) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662771200=783416421 :=
  positive_midpoint (a:=17662525440) (b:=17662771200) (c:=17662894080) (lo:=783405992) (mid:=783416421) (hi:=783421724) (u:=10429) (v:=5303) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662648320=783411218 :=
  positive_midpoint (a:=17662525440) (b:=17662648320) (c:=17662771200) (lo:=783405992) (mid:=783411218) (hi:=783416421) (u:=5226) (v:=5203) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17662820294=783418532 :=
  positive_midpoint (a:=17662771200) (b:=17662820294) (c:=17662894080) (lo:=783416421) (mid:=783418532) (hi:=783421724) (u:=2111) (v:=3192) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663139840=783432010 :=
  positive_midpoint (a:=17662894080) (b:=17663139840) (c:=17663262720) (lo:=783421724) (mid:=783432010) (hi:=783437147) (u:=10286) (v:=5137) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663016960=783426884 :=
  positive_midpoint (a:=17662894080) (b:=17663016960) (c:=17663139840) (lo:=783421724) (mid:=783426884) (hi:=783432010) (u:=5160) (v:=5126) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663194672=783434283 :=
  positive_midpoint (a:=17663139840) (b:=17663194672) (c:=17663262720) (lo:=783432010) (mid:=783434283) (hi:=783437147) (u:=2273) (v:=2864) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664122880=783473762 :=
  positive_midpoint (a:=17663262720) (b:=17664122880) (c:=17664860160) (lo:=783437147) (mid:=783473762) (hi:=783504980) (u:=36615) (v:=31218) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663754240=783458157 :=
  positive_midpoint (a:=17663262720) (b:=17663754240) (c:=17664122880) (lo:=783437147) (mid:=783458157) (hi:=783473762) (u:=21010) (v:=15605) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663508480=783447632 :=
  positive_midpoint (a:=17663262720) (b:=17663508480) (c:=17663754240) (lo:=783437147) (mid:=783447632) (hi:=783458157) (u:=10485) (v:=10525) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663385600=783442402 :=
  positive_midpoint (a:=17663262720) (b:=17663385600) (c:=17663508480) (lo:=783437147) (mid:=783442402) (hi:=783447632) (u:=5255) (v:=5230) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663631360=783452866 :=
  positive_midpoint (a:=17663508480) (b:=17663631360) (c:=17663754240) (lo:=783447632) (mid:=783452866) (hi:=783458157) (u:=5234) (v:=5291) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663877120=783463387 :=
  positive_midpoint (a:=17663754240) (b:=17663877120) (c:=17664122880) (lo:=783458157) (mid:=783463387) (hi:=783473762) (u:=5230) (v:=10375) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17663756269=783458246 :=
  positive_midpoint (a:=17663754240) (b:=17663756269) (c:=17663877120) (lo:=783458157) (mid:=783458246) (hi:=783463387) (u:=89) (v:=5141) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664000000=783468475 :=
  positive_midpoint (a:=17663877120) (b:=17664000000) (c:=17664122880) (lo:=783463387) (mid:=783468475) (hi:=783473762) (u:=5088) (v:=5287) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664505121=783489940 :=
  positive_midpoint (a:=17664122880) (b:=17664505121) (c:=17664860160) (lo:=783473762) (mid:=783489940) (hi:=783504980) (u:=16178) (v:=15040) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664368640=783484170 :=
  positive_midpoint (a:=17664122880) (b:=17664368640) (c:=17664505121) (lo:=783473762) (mid:=783484170) (hi:=783489940) (u:=10408) (v:=5770) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664245760=783478909 :=
  positive_midpoint (a:=17664122880) (b:=17664245760) (c:=17664368640) (lo:=783473762) (mid:=783478909) (hi:=783484170) (u:=5147) (v:=5261) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664491520=783489372 :=
  positive_midpoint (a:=17664368640) (b:=17664491520) (c:=17664505121) (lo:=783484170) (mid:=783489372) (hi:=783489940) (u:=5202) (v:=568) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664692343=783497826 :=
  positive_midpoint (a:=17664505121) (b:=17664692343) (c:=17664860160) (lo:=783489940) (mid:=783497826) (hi:=783504980) (u:=7886) (v:=7154) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664614400=783494537 :=
  positive_midpoint (a:=17664505121) (b:=17664614400) (c:=17664692343) (lo:=783489940) (mid:=783494537) (hi:=783497826) (u:=4597) (v:=3289) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664737280=783499707 :=
  positive_midpoint (a:=17664692343) (b:=17664737280) (c:=17664860160) (lo:=783497826) (mid:=783499707) (hi:=783504980) (u:=1881) (v:=5273) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666377527=783569157 :=
  positive_midpoint (a:=17664860160) (b:=17666377527) (c:=17667938170) (lo:=783504980) (mid:=783569157) (hi:=783635249) (u:=64177) (v:=66092) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665597440=783536114 :=
  positive_midpoint (a:=17664860160) (b:=17665597440) (c:=17666377527) (lo:=783504980) (mid:=783536114) (hi:=783569157) (u:=31134) (v:=33043) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665228800=783520606 :=
  positive_midpoint (a:=17664860160) (b:=17665228800) (c:=17665597440) (lo:=783504980) (mid:=783520606) (hi:=783536114) (u:=15626) (v:=15508) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665066801=783513787 :=
  positive_midpoint (a:=17664860160) (b:=17665066801) (c:=17665228800) (lo:=783504980) (mid:=783513787) (hi:=783520606) (u:=8807) (v:=6819) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17664983040=783510237 :=
  positive_midpoint (a:=17664860160) (b:=17664983040) (c:=17665066801) (lo:=783504980) (mid:=783510237) (hi:=783513787) (u:=5257) (v:=3550) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665105920=783515424 :=
  positive_midpoint (a:=17665066801) (b:=17665105920) (c:=17665228800) (lo:=783513787) (mid:=783515424) (hi:=783520606) (u:=1637) (v:=5182) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665441274=783529538 :=
  positive_midpoint (a:=17665228800) (b:=17665441274) (c:=17665597440) (lo:=783520606) (mid:=783529538) (hi:=783536114) (u:=8932) (v:=6576) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665351680=783525673 :=
  positive_midpoint (a:=17665228800) (b:=17665351680) (c:=17665441274) (lo:=783520606) (mid:=783525673) (hi:=783529538) (u:=5067) (v:=3865) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665474560=783530909 :=
  positive_midpoint (a:=17665441274) (b:=17665474560) (c:=17665597440) (lo:=783529538) (mid:=783530909) (hi:=783536114) (u:=1371) (v:=5205) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666065432=783555889 :=
  positive_midpoint (a:=17665597440) (b:=17666065432) (c:=17666377527) (lo:=783536114) (mid:=783555889) (hi:=783569157) (u:=19775) (v:=13268) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665843200=783546579 :=
  positive_midpoint (a:=17665597440) (b:=17665843200) (c:=17666065432) (lo:=783536114) (mid:=783546579) (hi:=783555889) (u:=10465) (v:=9310) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665720320=783541366 :=
  positive_midpoint (a:=17665597440) (b:=17665720320) (c:=17665843200) (lo:=783536114) (mid:=783541366) (hi:=783546579) (u:=5252) (v:=5213) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17665966080=783551735 :=
  positive_midpoint (a:=17665843200) (b:=17665966080) (c:=17666065432) (lo:=783546579) (mid:=783551735) (hi:=783555889) (u:=5156) (v:=4154) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666211840=783562076 :=
  positive_midpoint (a:=17666065432) (b:=17666211840) (c:=17666377527) (lo:=783555889) (mid:=783562076) (hi:=783569157) (u:=6187) (v:=7081) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666088960=783556909 :=
  positive_midpoint (a:=17666065432) (b:=17666088960) (c:=17666211840) (lo:=783555889) (mid:=783556909) (hi:=783562076) (u:=1020) (v:=5167) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666334720=783567326 :=
  positive_midpoint (a:=17666211840) (b:=17666334720) (c:=17666377527) (lo:=783562076) (mid:=783567326) (hi:=783569157) (u:=5250) (v:=1831) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667194880=783603872 :=
  positive_midpoint (a:=17666377527) (b:=17667194880) (c:=17667938170) (lo:=783569157) (mid:=783603872) (hi:=783635249) (u:=34715) (v:=31377) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666826240=783588178 :=
  positive_midpoint (a:=17666377527) (b:=17666826240) (c:=17667194880) (lo:=783569157) (mid:=783588178) (hi:=783603872) (u:=19021) (v:=15694) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666580480=783577760 :=
  positive_midpoint (a:=17666377527) (b:=17666580480) (c:=17666826240) (lo:=783569157) (mid:=783577760) (hi:=783588178) (u:=8603) (v:=10418) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666457600=783572559 :=
  positive_midpoint (a:=17666377527) (b:=17666457600) (c:=17666580480) (lo:=783569157) (mid:=783572559) (hi:=783577760) (u:=3402) (v:=5201) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666703360=783582966 :=
  positive_midpoint (a:=17666580480) (b:=17666703360) (c:=17666826240) (lo:=783577760) (mid:=783582966) (hi:=783588178) (u:=5206) (v:=5212) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667072000=783598604 :=
  positive_midpoint (a:=17666826240) (b:=17667072000) (c:=17667194880) (lo:=783588178) (mid:=783598604) (hi:=783603872) (u:=10426) (v:=5268) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17666949120=783593416 :=
  positive_midpoint (a:=17666826240) (b:=17666949120) (c:=17667072000) (lo:=783588178) (mid:=783593416) (hi:=783598604) (u:=5238) (v:=5188) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667126601=783600981 :=
  positive_midpoint (a:=17667072000) (b:=17667126601) (c:=17667194880) (lo:=783598604) (mid:=783600981) (hi:=783603872) (u:=2377) (v:=2891) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667563520=783619399 :=
  positive_midpoint (a:=17667194880) (b:=17667563520) (c:=17667938170) (lo:=783603872) (mid:=783619399) (hi:=783635249) (u:=15527) (v:=15850) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667440640=783614214 :=
  positive_midpoint (a:=17667194880) (b:=17667440640) (c:=17667563520) (lo:=783603872) (mid:=783614214) (hi:=783619399) (u:=10342) (v:=5185) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667317760=783609032 :=
  positive_midpoint (a:=17667194880) (b:=17667317760) (c:=17667440640) (lo:=783603872) (mid:=783609032) (hi:=783614214) (u:=5160) (v:=5182) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667501162=783616747 :=
  positive_midpoint (a:=17667440640) (b:=17667501162) (c:=17667563520) (lo:=783614214) (mid:=783616747) (hi:=783619399) (u:=2533) (v:=2652) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667809280=783629816 :=
  positive_midpoint (a:=17667563520) (b:=17667809280) (c:=17667938170) (lo:=783619399) (mid:=783629816) (hi:=783635249) (u:=10417) (v:=5433) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667686400=783624570 :=
  positive_midpoint (a:=17667563520) (b:=17667686400) (c:=17667809280) (lo:=783619399) (mid:=783624570) (hi:=783629816) (u:=5171) (v:=5246) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17667932160=783635001 :=
  positive_midpoint (a:=17667809280) (b:=17667932160) (c:=17667938170) (lo:=783629816) (mid:=783635001) (hi:=783635249) (u:=5185) (v:=248) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank566183FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17662133974:ℕ).primeCounting=783389351 := c194 h0 h1
theorem rank566179FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17662258755:ℕ).primeCounting=783394682 := c196 h0 h1
theorem rank566173FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17662445930:ℕ).primeCounting=783402648 := c199 h0 h1
theorem rank566161FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17662820293:ℕ).primeCounting=783418532 := c203 h0 h1
theorem rank566149FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17663194671:ℕ).primeCounting=783434283 := c207 h0 h1
theorem rank566131FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17663756268:ℕ).primeCounting=783458246 := c213 h0 h1
theorem rank566107FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17664505120:ℕ).primeCounting=783489940 := c220 h0 h1
theorem rank566101FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17664692342:ℕ).primeCounting=783497826 := c222 h0 h1
theorem rank566089FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17665066800:ℕ).primeCounting=783513787 := c226 h0 h1
theorem rank566077FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17665441273:ℕ).primeCounting=783529538 := c230 h0 h1
theorem rank566057FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17666065431:ℕ).primeCounting=783555889 := c236 h0 h1
theorem rank566047FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17666377526:ℕ).primeCounting=783569157 := c240 h0 h1
theorem rank566023FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17667126600:ℕ).primeCounting=783600981 := c247 h0 h1
theorem rank566011FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17667501161:ℕ).primeCounting=783616747 := c251 h0 h1
end ConfirmedCensus17643724800To18147041280
