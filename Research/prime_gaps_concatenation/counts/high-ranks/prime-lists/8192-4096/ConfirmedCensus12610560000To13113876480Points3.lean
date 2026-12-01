module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus12610560000To13113876480Boundaries
import ConfirmedCensus12610560000To13113876480Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus12610560000To13113876480
theorem c224 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627426518=568561536 :=
  positive_midpoint (a:=12625182720) (b:=12627426518) (c:=12629729280) (lo:=568464887) (mid:=568561536) (hi:=568660342) (u:=96649) (v:=98806) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626288640=568512671 :=
  positive_midpoint (a:=12625182720) (b:=12626288640) (c:=12627426518) (lo:=568464887) (mid:=568512671) (hi:=568561536) (u:=47784) (v:=48865) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625672791=568486063 :=
  positive_midpoint (a:=12625182720) (b:=12625672791) (c:=12626288640) (lo:=568464887) (mid:=568486063) (hi:=568512671) (u:=21176) (v:=26608) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625428480=568475529 :=
  positive_midpoint (a:=12625182720) (b:=12625428480) (c:=12625672791) (lo:=568464887) (mid:=568475529) (hi:=568486063) (u:=10642) (v:=10534) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625290224=568469534 :=
  positive_midpoint (a:=12625182720) (b:=12625290224) (c:=12625428480) (lo:=568464887) (mid:=568469534) (hi:=568475529) (u:=4647) (v:=5995) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625194586=568465379 :=
  positive_midpoint (a:=12625182720) (b:=12625194586) (c:=12625290224) (lo:=568464887) (mid:=568465379) (hi:=568469534) (u:=492) (v:=4155) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625305600=568470212 :=
  positive_midpoint (a:=12625290224) (b:=12625305600) (c:=12625428480) (lo:=568469534) (mid:=568470212) (hi:=568475529) (u:=678) (v:=5317) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625551360=568480812 :=
  positive_midpoint (a:=12625428480) (b:=12625551360) (c:=12625672791) (lo:=568475529) (mid:=568480812) (hi:=568486063) (u:=5283) (v:=5251) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625481505=568477789 :=
  positive_midpoint (a:=12625428480) (b:=12625481505) (c:=12625551360) (lo:=568475529) (mid:=568477789) (hi:=568480812) (u:=2260) (v:=3023) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625609028=568483310 :=
  positive_midpoint (a:=12625551360) (b:=12625609028) (c:=12625672791) (lo:=568480812) (mid:=568483310) (hi:=568486063) (u:=2498) (v:=2753) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625895966=568495778 :=
  positive_midpoint (a:=12625672791) (b:=12625895966) (c:=12626288640) (lo:=568486063) (mid:=568495778) (hi:=568512671) (u:=9715) (v:=16893) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625768436=568490184 :=
  positive_midpoint (a:=12625672791) (b:=12625768436) (c:=12625895966) (lo:=568486063) (mid:=568490184) (hi:=568495778) (u:=4121) (v:=5594) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625674240=568486121 :=
  positive_midpoint (a:=12625672791) (b:=12625674240) (c:=12625768436) (lo:=568486063) (mid:=568486121) (hi:=568490184) (u:=58) (v:=4063) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625797120=568491464 :=
  positive_midpoint (a:=12625768436) (b:=12625797120) (c:=12625895966) (lo:=568490184) (mid:=568491464) (hi:=568495778) (u:=1280) (v:=4314) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626042880=568502105 :=
  positive_midpoint (a:=12625895966) (b:=12626042880) (c:=12626288640) (lo:=568495778) (mid:=568502105) (hi:=568512671) (u:=6327) (v:=10566) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12625920000=568496801 :=
  positive_midpoint (a:=12625895966) (b:=12625920000) (c:=12626042880) (lo:=568495778) (mid:=568496801) (hi:=568502105) (u:=1023) (v:=5304) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626165760=568507374 :=
  positive_midpoint (a:=12626042880) (b:=12626165760) (c:=12626288640) (lo:=568502105) (mid:=568507374) (hi:=568512671) (u:=5269) (v:=5297) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626903040=568539060 :=
  positive_midpoint (a:=12626288640) (b:=12626903040) (c:=12627426518) (lo:=568512671) (mid:=568539060) (hi:=568561536) (u:=26389) (v:=22476) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626657280=568528377 :=
  positive_midpoint (a:=12626288640) (b:=12626657280) (c:=12626903040) (lo:=568512671) (mid:=568528377) (hi:=568539060) (u:=15706) (v:=10683) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626411520=568517899 :=
  positive_midpoint (a:=12626288640) (b:=12626411520) (c:=12626657280) (lo:=568512671) (mid:=568517899) (hi:=568528377) (u:=5228) (v:=10478) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626374224=568516303 :=
  positive_midpoint (a:=12626288640) (b:=12626374224) (c:=12626411520) (lo:=568512671) (mid:=568516303) (hi:=568517899) (u:=3632) (v:=1596) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626534400=568523068 :=
  positive_midpoint (a:=12626411520) (b:=12626534400) (c:=12626657280) (lo:=568517899) (mid:=568523068) (hi:=568528377) (u:=5169) (v:=5309) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626756856=568532681 :=
  positive_midpoint (a:=12626657280) (b:=12626756856) (c:=12626903040) (lo:=568528377) (mid:=568532681) (hi:=568539060) (u:=4304) (v:=6379) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626724969=568531327 :=
  positive_midpoint (a:=12626657280) (b:=12626724969) (c:=12626756856) (lo:=568528377) (mid:=568531327) (hi:=568532681) (u:=2950) (v:=1354) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12626780160=568533712 :=
  positive_midpoint (a:=12626756856) (b:=12626780160) (c:=12626903040) (lo:=568532681) (mid:=568533712) (hi:=568539060) (u:=1031) (v:=5348) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627271680=568554829 :=
  positive_midpoint (a:=12626903040) (b:=12627271680) (c:=12627426518) (lo:=568539060) (mid:=568554829) (hi:=568561536) (u:=15769) (v:=6707) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627043845=568545132 :=
  positive_midpoint (a:=12626903040) (b:=12627043845) (c:=12627271680) (lo:=568539060) (mid:=568545132) (hi:=568554829) (u:=6072) (v:=9697) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627025920=568544339 :=
  positive_midpoint (a:=12626903040) (b:=12627025920) (c:=12627043845) (lo:=568539060) (mid:=568544339) (hi:=568545132) (u:=5279) (v:=793) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627148800=568549649 :=
  positive_midpoint (a:=12627043845) (b:=12627148800) (c:=12627271680) (lo:=568545132) (mid:=568549649) (hi:=568554829) (u:=4517) (v:=5180) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627394560=568560114 :=
  positive_midpoint (a:=12627271680) (b:=12627394560) (c:=12627426518) (lo:=568554829) (mid:=568560114) (hi:=568561536) (u:=5285) (v:=1422) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627330848=568557379 :=
  positive_midpoint (a:=12627271680) (b:=12627330848) (c:=12627394560) (lo:=568554829) (mid:=568557379) (hi:=568560114) (u:=2550) (v:=2735) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627394628=568560118 :=
  positive_midpoint (a:=12627394560) (b:=12627394628) (c:=12627426518) (lo:=568560114) (mid:=568560118) (hi:=568561536) (u:=4) (v:=1418) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628638469=568613647 :=
  positive_midpoint (a:=12627426518) (b:=12628638469) (c:=12629729280) (lo:=568561536) (mid:=568613647) (hi:=568660342) (u:=52111) (v:=46695) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628000571=568586214 :=
  positive_midpoint (a:=12627426518) (b:=12628000571) (c:=12628638469) (lo:=568561536) (mid:=568586214) (hi:=568613647) (u:=24678) (v:=27433) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627763200=568576005 :=
  positive_midpoint (a:=12627426518) (b:=12627763200) (c:=12628000571) (lo:=568561536) (mid:=568576005) (hi:=568586214) (u:=14469) (v:=10209) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627640320=568570698 :=
  positive_midpoint (a:=12627426518) (b:=12627640320) (c:=12627763200) (lo:=568561536) (mid:=568570698) (hi:=568576005) (u:=9162) (v:=5307) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627517440=568565455 :=
  positive_midpoint (a:=12627426518) (b:=12627517440) (c:=12627640320) (lo:=568561536) (mid:=568565455) (hi:=568570698) (u:=3919) (v:=5243) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627713538=568573848 :=
  positive_midpoint (a:=12627640320) (b:=12627713538) (c:=12627763200) (lo:=568570698) (mid:=568573848) (hi:=568576005) (u:=3150) (v:=2157) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627886080=568581309 :=
  positive_midpoint (a:=12627763200) (b:=12627886080) (c:=12628000571) (lo:=568576005) (mid:=568581309) (hi:=568586214) (u:=5304) (v:=4905) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627872999=568580754 :=
  positive_midpoint (a:=12627763200) (b:=12627872999) (c:=12627886080) (lo:=568576005) (mid:=568580754) (hi:=568581309) (u:=4749) (v:=555) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12627904892=568582105 :=
  positive_midpoint (a:=12627886080) (b:=12627904892) (c:=12628000571) (lo:=568581309) (mid:=568582105) (hi:=568586214) (u:=796) (v:=4109) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628254720=568597217 :=
  positive_midpoint (a:=12628000571) (b:=12628254720) (c:=12628638469) (lo:=568586214) (mid:=568597217) (hi:=568613647) (u:=11003) (v:=16430) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628064358=568588952 :=
  positive_midpoint (a:=12628000571) (b:=12628064358) (c:=12628254720) (lo:=568586214) (mid:=568588952) (hi:=568597217) (u:=2738) (v:=8265) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628008960=568586564 :=
  positive_midpoint (a:=12628000571) (b:=12628008960) (c:=12628064358) (lo:=568586214) (mid:=568586564) (hi:=568588952) (u:=350) (v:=2388) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628131840=568591871 :=
  positive_midpoint (a:=12628064358) (b:=12628131840) (c:=12628254720) (lo:=568588952) (mid:=568591871) (hi:=568597217) (u:=2919) (v:=5346) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628500480=568607769 :=
  positive_midpoint (a:=12628254720) (b:=12628500480) (c:=12628638469) (lo:=568597217) (mid:=568607769) (hi:=568613647) (u:=10552) (v:=5878) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628377600=568602521 :=
  positive_midpoint (a:=12628254720) (b:=12628377600) (c:=12628500480) (lo:=568597217) (mid:=568602521) (hi:=568607769) (u:=5304) (v:=5248) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628623360=568613022 :=
  positive_midpoint (a:=12628500480) (b:=12628623360) (c:=12628638469) (lo:=568607769) (mid:=568613022) (hi:=568613647) (u:=5253) (v:=625) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629360640=568644620 :=
  positive_midpoint (a:=12628638469) (b:=12629360640) (c:=12629729280) (lo:=568613647) (mid:=568644620) (hi:=568660342) (u:=30973) (v:=15722) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628992000=568628780 :=
  positive_midpoint (a:=12628638469) (b:=12628992000) (c:=12629360640) (lo:=568613647) (mid:=568628780) (hi:=568644620) (u:=15133) (v:=15840) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628746240=568618263 :=
  positive_midpoint (a:=12628638469) (b:=12628746240) (c:=12628992000) (lo:=568613647) (mid:=568618263) (hi:=568628780) (u:=4616) (v:=10517) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628670366=568615050 :=
  positive_midpoint (a:=12628638469) (b:=12628670366) (c:=12628746240) (lo:=568613647) (mid:=568615050) (hi:=568618263) (u:=1403) (v:=3213) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12628869120=568623549 :=
  positive_midpoint (a:=12628746240) (b:=12628869120) (c:=12628992000) (lo:=568618263) (mid:=568623549) (hi:=568628780) (u:=5286) (v:=5231) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629114880=568634021 :=
  positive_midpoint (a:=12628992000) (b:=12629114880) (c:=12629360640) (lo:=568628780) (mid:=568634021) (hi:=568644620) (u:=5241) (v:=10599) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629021239=568630016 :=
  positive_midpoint (a:=12628992000) (b:=12629021239) (c:=12629114880) (lo:=568628780) (mid:=568630016) (hi:=568634021) (u:=1236) (v:=4005) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629237760=568639298 :=
  positive_midpoint (a:=12629114880) (b:=12629237760) (c:=12629360640) (lo:=568634021) (mid:=568639298) (hi:=568644620) (u:=5277) (v:=5322) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629499733=568650541 :=
  positive_midpoint (a:=12629360640) (b:=12629499733) (c:=12629729280) (lo:=568644620) (mid:=568650541) (hi:=568660342) (u:=5921) (v:=9801) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629435932=568647859 :=
  positive_midpoint (a:=12629360640) (b:=12629435932) (c:=12629499733) (lo:=568644620) (mid:=568647859) (hi:=568650541) (u:=3239) (v:=2682) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629404032=568646513 :=
  positive_midpoint (a:=12629360640) (b:=12629404032) (c:=12629435932) (lo:=568644620) (mid:=568646513) (hi:=568647859) (u:=1893) (v:=1346) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629483520=568649827 :=
  positive_midpoint (a:=12629435932) (b:=12629483520) (c:=12629499733) (lo:=568647859) (mid:=568649827) (hi:=568650541) (u:=1968) (v:=714) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629627338=568656028 :=
  positive_midpoint (a:=12629499733) (b:=12629627338) (c:=12629729280) (lo:=568650541) (mid:=568656028) (hi:=568660342) (u:=5487) (v:=4314) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629606400=568655149 :=
  positive_midpoint (a:=12629499733) (b:=12629606400) (c:=12629627338) (lo:=568650541) (mid:=568655149) (hi:=568656028) (u:=4608) (v:=879) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : Nat.count Nat.Prime 12629723043=568660084 :=
  positive_midpoint (a:=12629627338) (b:=12629723043) (c:=12629729280) (lo:=568656028) (mid:=568660084) (hi:=568660342) (u:=4056) (v:=258) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank792067FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625194585:ℕ).primeCounting=568465379 := c193 h0 h1
theorem rank792061FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625290223:ℕ).primeCounting=568469534 := c194 h0 h1
theorem rank792049FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625481504:ℕ).primeCounting=568477789 := c197 h0 h1
theorem rank792041FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625609027:ℕ).primeCounting=568483310 := c199 h0 h1
theorem rank792037FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625672790:ℕ).primeCounting=568486063 := c200 h0 h1
theorem rank792031FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625768435:ℕ).primeCounting=568490184 := c202 h0 h1
theorem rank792023FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12625895965:ℕ).primeCounting=568495778 := c204 h0 h1
theorem rank791993FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12626374223:ℕ).primeCounting=568516303 := c209 h0 h1
theorem rank791971FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12626724968:ℕ).primeCounting=568531327 := c213 h0 h1
theorem rank791969FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12626756855:ℕ).primeCounting=568532681 := c214 h0 h1
theorem rank791951FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627043844:ℕ).primeCounting=568545132 := c218 h0 h1
theorem rank791933FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627330847:ℕ).primeCounting=568557379 := c221 h0 h1
theorem rank791929FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627394627:ℕ).primeCounting=568560118 := c223 h0 h1
theorem rank791927FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627426517:ℕ).primeCounting=568561536 := c224 h0 h1
theorem rank791909FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627713537:ℕ).primeCounting=568573848 := c227 h0 h1
theorem rank791899FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627872998:ℕ).primeCounting=568580754 := c229 h0 h1
theorem rank791897FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12627904891:ℕ).primeCounting=568582105 := c231 h0 h1
theorem rank791891FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12628000570:ℕ).primeCounting=568586214 := c232 h0 h1
theorem rank791887FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12628064357:ℕ).primeCounting=568588952 := c234 h0 h1
theorem rank791851FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12628638468:ℕ).primeCounting=568613647 := c240 h0 h1
theorem rank791849FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12628670365:ℕ).primeCounting=568615050 := c241 h0 h1
theorem rank791827FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629021238:ℕ).primeCounting=568630016 := c245 h0 h1
theorem rank791803FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629404031:ℕ).primeCounting=568646513 := c249 h0 h1
theorem rank791801FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629435931:ℕ).primeCounting=568647859 := c250 h0 h1
theorem rank791797FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629499732:ℕ).primeCounting=568650541 := c252 h0 h1
theorem rank791789FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629627337:ℕ).primeCounting=568656028 := c254 h0 h1
theorem rank791783FromCounts (h0 : Nat.count Nat.Prime 12610560000=567836508) (h1 : Nat.count Nat.Prime 13113876480=589458154) : (12629723042:ℕ).primeCounting=568660084 := c255 h0 h1
end ConfirmedCensus12610560000To13113876480
