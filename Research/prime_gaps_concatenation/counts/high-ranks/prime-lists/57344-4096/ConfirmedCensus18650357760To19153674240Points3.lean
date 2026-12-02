module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c224 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672107520=826141614 :=
  positive_midpoint (a:=18669035520) (b:=18672107520) (c:=18675056640) (lo:=826011787) (mid:=826141614) (hi:=826266118) (u:=129827) (v:=124504) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670510080=826074018 :=
  positive_midpoint (a:=18669035520) (b:=18670510080) (c:=18672107520) (lo:=826011787) (mid:=826074018) (hi:=826141614) (u:=62231) (v:=67596) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669772800=826042909 :=
  positive_midpoint (a:=18669035520) (b:=18669772800) (c:=18670510080) (lo:=826011787) (mid:=826042909) (hi:=826074018) (u:=31122) (v:=31109) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669404160=826027315 :=
  positive_midpoint (a:=18669035520) (b:=18669404160) (c:=18669772800) (lo:=826011787) (mid:=826027315) (hi:=826042909) (u:=15528) (v:=15594) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669281280=826022131 :=
  positive_midpoint (a:=18669035520) (b:=18669281280) (c:=18669404160) (lo:=826011787) (mid:=826022131) (hi:=826027315) (u:=10344) (v:=5184) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669158400=826016892 :=
  positive_midpoint (a:=18669035520) (b:=18669158400) (c:=18669281280) (lo:=826011787) (mid:=826016892) (hi:=826022131) (u:=5105) (v:=5239) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669360034=826025448 :=
  positive_midpoint (a:=18669281280) (b:=18669360034) (c:=18669404160) (lo:=826022131) (mid:=826025448) (hi:=826027315) (u:=3317) (v:=1867) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669649920=826037722 :=
  positive_midpoint (a:=18669404160) (b:=18669649920) (c:=18669772800) (lo:=826027315) (mid:=826037722) (hi:=826042909) (u:=10407) (v:=5187) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669527040=826032493 :=
  positive_midpoint (a:=18669404160) (b:=18669527040) (c:=18669649920) (lo:=826027315) (mid:=826032493) (hi:=826037722) (u:=5178) (v:=5229) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669708585=826040200 :=
  positive_midpoint (a:=18669649920) (b:=18669708585) (c:=18669772800) (lo:=826037722) (mid:=826040200) (hi:=826042909) (u:=2478) (v:=2709) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670264320=826063672 :=
  positive_midpoint (a:=18669772800) (b:=18670264320) (c:=18670510080) (lo:=826042909) (mid:=826063672) (hi:=826074018) (u:=20763) (v:=10346) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670018560=826053243 :=
  positive_midpoint (a:=18669772800) (b:=18670018560) (c:=18670264320) (lo:=826042909) (mid:=826053243) (hi:=826063672) (u:=10334) (v:=10429) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18669895680=826048103 :=
  positive_midpoint (a:=18669772800) (b:=18669895680) (c:=18670018560) (lo:=826042909) (mid:=826048103) (hi:=826053243) (u:=5194) (v:=5140) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670141440=826058450 :=
  positive_midpoint (a:=18670018560) (b:=18670141440) (c:=18670264320) (lo:=826053243) (mid:=826058450) (hi:=826063672) (u:=5207) (v:=5222) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670387200=826068781 :=
  positive_midpoint (a:=18670264320) (b:=18670387200) (c:=18670510080) (lo:=826063672) (mid:=826068781) (hi:=826074018) (u:=5109) (v:=5237) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670336011=826066665 :=
  positive_midpoint (a:=18670264320) (b:=18670336011) (c:=18670387200) (lo:=826063672) (mid:=826066665) (hi:=826068781) (u:=2993) (v:=2116) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670405727=826069586 :=
  positive_midpoint (a:=18670387200) (b:=18670405727) (c:=18670510080) (lo:=826068781) (mid:=826069586) (hi:=826074018) (u:=805) (v:=4432) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671370240=826110323 :=
  positive_midpoint (a:=18670510080) (b:=18671370240) (c:=18672107520) (lo:=826074018) (mid:=826110323) (hi:=826141614) (u:=36305) (v:=31291) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671001600=826094741 :=
  positive_midpoint (a:=18670510080) (b:=18671001600) (c:=18671370240) (lo:=826074018) (mid:=826094741) (hi:=826110323) (u:=20723) (v:=15582) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670755840=826084411 :=
  positive_midpoint (a:=18670510080) (b:=18670755840) (c:=18671001600) (lo:=826074018) (mid:=826084411) (hi:=826094741) (u:=10393) (v:=10330) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670632960=826079167 :=
  positive_midpoint (a:=18670510080) (b:=18670632960) (c:=18670755840) (lo:=826074018) (mid:=826079167) (hi:=826084411) (u:=5149) (v:=5244) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18670878720=826089580 :=
  positive_midpoint (a:=18670755840) (b:=18670878720) (c:=18671001600) (lo:=826084411) (mid:=826089580) (hi:=826094741) (u:=5169) (v:=5161) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671124480=826099889 :=
  positive_midpoint (a:=18671001600) (b:=18671124480) (c:=18671370240) (lo:=826094741) (mid:=826099889) (hi:=826110323) (u:=5148) (v:=10434) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671033199=826096059 :=
  positive_midpoint (a:=18671001600) (b:=18671033199) (c:=18671124480) (lo:=826094741) (mid:=826096059) (hi:=826099889) (u:=1318) (v:=3830) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671247360=826105100 :=
  positive_midpoint (a:=18671124480) (b:=18671247360) (c:=18671370240) (lo:=826099889) (mid:=826105100) (hi:=826110323) (u:=5211) (v:=5223) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671660714=826122658 :=
  positive_midpoint (a:=18671370240) (b:=18671660714) (c:=18672107520) (lo:=826110323) (mid:=826122658) (hi:=826141614) (u:=12335) (v:=18956) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671590988=826119713 :=
  positive_midpoint (a:=18671370240) (b:=18671590988) (c:=18671660714) (lo:=826110323) (mid:=826119713) (hi:=826122658) (u:=9390) (v:=2945) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671493120=826115572 :=
  positive_midpoint (a:=18671370240) (b:=18671493120) (c:=18671590988) (lo:=826110323) (mid:=826115572) (hi:=826119713) (u:=5249) (v:=4141) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671616000=826120767 :=
  positive_midpoint (a:=18671590988) (b:=18671616000) (c:=18671660714) (lo:=826119713) (mid:=826120767) (hi:=826122658) (u:=1054) (v:=1891) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671861760=826131196 :=
  positive_midpoint (a:=18671660714) (b:=18671861760) (c:=18672107520) (lo:=826122658) (mid:=826131196) (hi:=826141614) (u:=8538) (v:=10418) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671738880=826126012 :=
  positive_midpoint (a:=18671660714) (b:=18671738880) (c:=18671861760) (lo:=826122658) (mid:=826126012) (hi:=826131196) (u:=3354) (v:=5184) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18671984640=826136473 :=
  positive_midpoint (a:=18671861760) (b:=18671984640) (c:=18672107520) (lo:=826131196) (mid:=826136473) (hi:=826141614) (u:=5277) (v:=5141) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673704960=826209032 :=
  positive_midpoint (a:=18672107520) (b:=18673704960) (c:=18675056640) (lo:=826141614) (mid:=826209032) (hi:=826266118) (u:=67418) (v:=57086) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672967680=826177735 :=
  positive_midpoint (a:=18672107520) (b:=18672967680) (c:=18673704960) (lo:=826141614) (mid:=826177735) (hi:=826209032) (u:=36121) (v:=31297) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672497466=826158077 :=
  positive_midpoint (a:=18672107520) (b:=18672497466) (c:=18672967680) (lo:=826141614) (mid:=826158077) (hi:=826177735) (u:=16463) (v:=19658) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672353280=826152023 :=
  positive_midpoint (a:=18672107520) (b:=18672353280) (c:=18672497466) (lo:=826141614) (mid:=826152023) (hi:=826158077) (u:=10409) (v:=6054) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672230400=826146820 :=
  positive_midpoint (a:=18672107520) (b:=18672230400) (c:=18672353280) (lo:=826141614) (mid:=826146820) (hi:=826152023) (u:=5206) (v:=5203) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672476160=826157185 :=
  positive_midpoint (a:=18672353280) (b:=18672476160) (c:=18672497466) (lo:=826152023) (mid:=826157185) (hi:=826158077) (u:=5162) (v:=892) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672721920=826167387 :=
  positive_midpoint (a:=18672497466) (b:=18672721920) (c:=18672967680) (lo:=826158077) (mid:=826167387) (hi:=826177735) (u:=9310) (v:=10348) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672599040=826162289 :=
  positive_midpoint (a:=18672497466) (b:=18672599040) (c:=18672721920) (lo:=826158077) (mid:=826162289) (hi:=826167387) (u:=4212) (v:=5098) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18672844800=826172593 :=
  positive_midpoint (a:=18672721920) (b:=18672844800) (c:=18672967680) (lo:=826167387) (mid:=826172593) (hi:=826177735) (u:=5206) (v:=5142) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673334292=826193294 :=
  positive_midpoint (a:=18672967680) (b:=18673334292) (c:=18673704960) (lo:=826177735) (mid:=826193294) (hi:=826209032) (u:=15559) (v:=15738) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673125079=826184417 :=
  positive_midpoint (a:=18672967680) (b:=18673125079) (c:=18673334292) (lo:=826177735) (mid:=826184417) (hi:=826193294) (u:=6682) (v:=8877) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673090560=826182969 :=
  positive_midpoint (a:=18672967680) (b:=18673090560) (c:=18673125079) (lo:=826177735) (mid:=826182969) (hi:=826184417) (u:=5234) (v:=1448) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673213440=826188109 :=
  positive_midpoint (a:=18673125079) (b:=18673213440) (c:=18673334292) (lo:=826184417) (mid:=826188109) (hi:=826193294) (u:=3692) (v:=5185) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673459200=826198647 :=
  positive_midpoint (a:=18673334292) (b:=18673459200) (c:=18673704960) (lo:=826193294) (mid:=826198647) (hi:=826209032) (u:=5353) (v:=10385) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673336320=826193366 :=
  positive_midpoint (a:=18673334292) (b:=18673336320) (c:=18673459200) (lo:=826193294) (mid:=826193366) (hi:=826198647) (u:=72) (v:=5281) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673582080=826203820 :=
  positive_midpoint (a:=18673459200) (b:=18673582080) (c:=18673704960) (lo:=826198647) (mid:=826203820) (hi:=826209032) (u:=5173) (v:=5212) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674442240=826240078 :=
  positive_midpoint (a:=18673704960) (b:=18674442240) (c:=18675056640) (lo:=826209032) (mid:=826240078) (hi:=826266118) (u:=31046) (v:=26040) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674073600=826224556 :=
  positive_midpoint (a:=18673704960) (b:=18674073600) (c:=18674442240) (lo:=826209032) (mid:=826224556) (hi:=826240078) (u:=15524) (v:=15522) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673827840=826214175 :=
  positive_midpoint (a:=18673704960) (b:=18673827840) (c:=18674073600) (lo:=826209032) (mid:=826214175) (hi:=826224556) (u:=5143) (v:=10381) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673752734=826211048 :=
  positive_midpoint (a:=18673704960) (b:=18673752734) (c:=18673827840) (lo:=826209032) (mid:=826211048) (hi:=826214175) (u:=2016) (v:=3127) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18673950720=826219406 :=
  positive_midpoint (a:=18673827840) (b:=18673950720) (c:=18674073600) (lo:=826214175) (mid:=826219406) (hi:=826224556) (u:=5231) (v:=5150) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674196480=826229744 :=
  positive_midpoint (a:=18674073600) (b:=18674196480) (c:=18674442240) (lo:=826224556) (mid:=826229744) (hi:=826240078) (u:=5188) (v:=10334) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674171194=826228661 :=
  positive_midpoint (a:=18674073600) (b:=18674171194) (c:=18674196480) (lo:=826224556) (mid:=826228661) (hi:=826229744) (u:=4105) (v:=1083) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674319360=826234817 :=
  positive_midpoint (a:=18674196480) (b:=18674319360) (c:=18674442240) (lo:=826229744) (mid:=826234817) (hi:=826240078) (u:=5073) (v:=5261) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674688000=826250530 :=
  positive_midpoint (a:=18674442240) (b:=18674688000) (c:=18675056640) (lo:=826240078) (mid:=826250530) (hi:=826266118) (u:=10452) (v:=15588) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674565120=826245305 :=
  positive_midpoint (a:=18674442240) (b:=18674565120) (c:=18674688000) (lo:=826240078) (mid:=826245305) (hi:=826250530) (u:=5227) (v:=5225) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674519925=826243396 :=
  positive_midpoint (a:=18674442240) (b:=18674519925) (c:=18674565120) (lo:=826240078) (mid:=826243396) (hi:=826245305) (u:=3318) (v:=1909) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674589673=826246309 :=
  positive_midpoint (a:=18674565120) (b:=18674589673) (c:=18674688000) (lo:=826245305) (mid:=826246309) (hi:=826250530) (u:=1004) (v:=4221) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674810880=826255667 :=
  positive_midpoint (a:=18674688000) (b:=18674810880) (c:=18675056640) (lo:=826250530) (mid:=826255667) (hi:=826266118) (u:=5137) (v:=10451) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674798920=826255142 :=
  positive_midpoint (a:=18674688000) (b:=18674798920) (c:=18674810880) (lo:=826250530) (mid:=826255142) (hi:=826255667) (u:=4612) (v:=525) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18674933760=826260921 :=
  positive_midpoint (a:=18674810880) (b:=18674933760) (c:=18675056640) (lo:=826255667) (mid:=826260921) (hi:=826266118) (u:=5254) (v:=5197) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank535637FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18669360033:ℕ).primeCounting=826025448 := c195 h0 h1
theorem rank535627FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18669708584:ℕ).primeCounting=826040200 := c199 h0 h1
theorem rank535609FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18670336010:ℕ).primeCounting=826066665 := c205 h0 h1
theorem rank535607FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18670405726:ℕ).primeCounting=826069586 := c207 h0 h1
theorem rank535589FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18671033198:ℕ).primeCounting=826096059 := c213 h0 h1
theorem rank535573FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18671590987:ℕ).primeCounting=826119713 := c218 h0 h1
theorem rank535571FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18671660713:ℕ).primeCounting=826122658 := c220 h0 h1
theorem rank535547FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18672497465:ℕ).primeCounting=826158077 := c228 h0 h1
theorem rank535529FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18673125078:ℕ).primeCounting=826184417 := c234 h0 h1
theorem rank535523FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18673334291:ℕ).primeCounting=826193294 := c236 h0 h1
theorem rank535511FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18673752733:ℕ).primeCounting=826211048 := c241 h0 h1
theorem rank535499FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18674171193:ℕ).primeCounting=826228661 := c245 h0 h1
theorem rank535489FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18674519924:ℕ).primeCounting=826243396 := c249 h0 h1
theorem rank535487FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18674589672:ℕ).primeCounting=826246309 := c251 h0 h1
theorem rank535481FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18674798919:ℕ).primeCounting=826255142 := c253 h0 h1
end ConfirmedCensus18650357760To19153674240
