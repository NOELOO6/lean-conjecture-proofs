module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus31736586240To32239902720Boundaries
import ConfirmedCensus31736586240To32239902720Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus31736586240To32239902720
theorem c224 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762022400=1372958700 :=
  positive_midpoint (a:=31758230940) (b:=31762022400) (c:=31765585920) (lo:=1372801562) (mid:=1372958700) (hi:=1373105502) (u:=157138) (v:=146802) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760179200=1372882419 :=
  positive_midpoint (a:=31758230940) (b:=31760179200) (c:=31762022400) (lo:=1372801562) (mid:=1372882419) (hi:=1372958700) (u:=80857) (v:=76281) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759196160=1372841638 :=
  positive_midpoint (a:=31758230940) (b:=31759196160) (c:=31760179200) (lo:=1372801562) (mid:=1372841638) (hi:=1372882419) (u:=40076) (v:=40781) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758704640=1372821184 :=
  positive_midpoint (a:=31758230940) (b:=31758704640) (c:=31759196160) (lo:=1372801562) (mid:=1372821184) (hi:=1372841638) (u:=19622) (v:=20454) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758458880=1372810960 :=
  positive_midpoint (a:=31758230940) (b:=31758458880) (c:=31758704640) (lo:=1372801562) (mid:=1372810960) (hi:=1372821184) (u:=9398) (v:=10224) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758336000=1372805910 :=
  positive_midpoint (a:=31758230940) (b:=31758336000) (c:=31758458880) (lo:=1372801562) (mid:=1372805910) (hi:=1372810960) (u:=4348) (v:=5050) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758581760=1372816103 :=
  positive_midpoint (a:=31758458880) (b:=31758581760) (c:=31758704640) (lo:=1372810960) (mid:=1372816103) (hi:=1372821184) (u:=5143) (v:=5081) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758950400=1372831355 :=
  positive_midpoint (a:=31758704640) (b:=31758950400) (c:=31759196160) (lo:=1372821184) (mid:=1372831355) (hi:=1372841638) (u:=10171) (v:=10283) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31758827520=1372826215 :=
  positive_midpoint (a:=31758704640) (b:=31758827520) (c:=31758950400) (lo:=1372821184) (mid:=1372826215) (hi:=1372831355) (u:=5031) (v:=5140) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759073280=1372836572 :=
  positive_midpoint (a:=31758950400) (b:=31759073280) (c:=31759196160) (lo:=1372831355) (mid:=1372836572) (hi:=1372841638) (u:=5217) (v:=5066) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759687680=1372861981 :=
  positive_midpoint (a:=31759196160) (b:=31759687680) (c:=31760179200) (lo:=1372841638) (mid:=1372861981) (hi:=1372882419) (u:=20343) (v:=20438) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759441920=1372851706 :=
  positive_midpoint (a:=31759196160) (b:=31759441920) (c:=31759687680) (lo:=1372841638) (mid:=1372851706) (hi:=1372861981) (u:=10068) (v:=10275) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759319040=1372846726 :=
  positive_midpoint (a:=31759196160) (b:=31759319040) (c:=31759441920) (lo:=1372841638) (mid:=1372846726) (hi:=1372851706) (u:=5088) (v:=4980) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759564800=1372856864 :=
  positive_midpoint (a:=31759441920) (b:=31759564800) (c:=31759687680) (lo:=1372851706) (mid:=1372856864) (hi:=1372861981) (u:=5158) (v:=5117) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759933440=1372872203 :=
  positive_midpoint (a:=31759687680) (b:=31759933440) (c:=31760179200) (lo:=1372861981) (mid:=1372872203) (hi:=1372882419) (u:=10222) (v:=10216) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31759810560=1372867086 :=
  positive_midpoint (a:=31759687680) (b:=31759810560) (c:=31759933440) (lo:=1372861981) (mid:=1372867086) (hi:=1372872203) (u:=5105) (v:=5117) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760056320=1372877349 :=
  positive_midpoint (a:=31759933440) (b:=31760056320) (c:=31760179200) (lo:=1372872203) (mid:=1372877349) (hi:=1372882419) (u:=5146) (v:=5070) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761055230=1372918574 :=
  positive_midpoint (a:=31760179200) (b:=31761055230) (c:=31762022400) (lo:=1372882419) (mid:=1372918574) (hi:=1372958700) (u:=36155) (v:=40126) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760670720=1372902741 :=
  positive_midpoint (a:=31760179200) (b:=31760670720) (c:=31761055230) (lo:=1372882419) (mid:=1372902741) (hi:=1372918574) (u:=20322) (v:=15833) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760424960=1372892493 :=
  positive_midpoint (a:=31760179200) (b:=31760424960) (c:=31760670720) (lo:=1372882419) (mid:=1372892493) (hi:=1372902741) (u:=10074) (v:=10248) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760302080=1372887427 :=
  positive_midpoint (a:=31760179200) (b:=31760302080) (c:=31760424960) (lo:=1372882419) (mid:=1372887427) (hi:=1372892493) (u:=5008) (v:=5066) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760547840=1372897603 :=
  positive_midpoint (a:=31760424960) (b:=31760547840) (c:=31760670720) (lo:=1372892493) (mid:=1372897603) (hi:=1372902741) (u:=5110) (v:=5138) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760916480=1372912878 :=
  positive_midpoint (a:=31760670720) (b:=31760916480) (c:=31761055230) (lo:=1372902741) (mid:=1372912878) (hi:=1372918574) (u:=10137) (v:=5696) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31760793600=1372907779 :=
  positive_midpoint (a:=31760670720) (b:=31760793600) (c:=31760916480) (lo:=1372902741) (mid:=1372907779) (hi:=1372912878) (u:=5038) (v:=5099) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761039360=1372917945 :=
  positive_midpoint (a:=31760916480) (b:=31761039360) (c:=31761055230) (lo:=1372912878) (mid:=1372917945) (hi:=1372918574) (u:=5067) (v:=629) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761530880=1372938260 :=
  positive_midpoint (a:=31761055230) (b:=31761530880) (c:=31762022400) (lo:=1372918574) (mid:=1372938260) (hi:=1372958700) (u:=19686) (v:=20440) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761285120=1372928060 :=
  positive_midpoint (a:=31761055230) (b:=31761285120) (c:=31761530880) (lo:=1372918574) (mid:=1372928060) (hi:=1372938260) (u:=9486) (v:=10200) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761162240=1372923057 :=
  positive_midpoint (a:=31761055230) (b:=31761162240) (c:=31761285120) (lo:=1372918574) (mid:=1372923057) (hi:=1372928060) (u:=4483) (v:=5003) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761408000=1372933190 :=
  positive_midpoint (a:=31761285120) (b:=31761408000) (c:=31761530880) (lo:=1372928060) (mid:=1372933190) (hi:=1372938260) (u:=5130) (v:=5070) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761776640=1372948549 :=
  positive_midpoint (a:=31761530880) (b:=31761776640) (c:=31762022400) (lo:=1372938260) (mid:=1372948549) (hi:=1372958700) (u:=10289) (v:=10151) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761653760=1372943436 :=
  positive_midpoint (a:=31761530880) (b:=31761653760) (c:=31761776640) (lo:=1372938260) (mid:=1372943436) (hi:=1372948549) (u:=5176) (v:=5113) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31761899520=1372953676 :=
  positive_midpoint (a:=31761776640) (b:=31761899520) (c:=31762022400) (lo:=1372948549) (mid:=1372953676) (hi:=1372958700) (u:=5127) (v:=5024) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763865600=1373034888 :=
  positive_midpoint (a:=31762022400) (b:=31763865600) (c:=31765585920) (lo:=1372958700) (mid:=1373034888) (hi:=1373105502) (u:=76188) (v:=70614) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763005440=1372999461 :=
  positive_midpoint (a:=31762022400) (b:=31763005440) (c:=31763865600) (lo:=1372958700) (mid:=1372999461) (hi:=1373034888) (u:=40761) (v:=35427) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762513920=1372979169 :=
  positive_midpoint (a:=31762022400) (b:=31762513920) (c:=31763005440) (lo:=1372958700) (mid:=1372979169) (hi:=1372999461) (u:=20469) (v:=20292) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762268160=1372968872 :=
  positive_midpoint (a:=31762022400) (b:=31762268160) (c:=31762513920) (lo:=1372958700) (mid:=1372968872) (hi:=1372979169) (u:=10172) (v:=10297) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762145280=1372963818 :=
  positive_midpoint (a:=31762022400) (b:=31762145280) (c:=31762268160) (lo:=1372958700) (mid:=1372963818) (hi:=1372968872) (u:=5118) (v:=5054) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762391040=1372974030 :=
  positive_midpoint (a:=31762268160) (b:=31762391040) (c:=31762513920) (lo:=1372968872) (mid:=1372974030) (hi:=1372979169) (u:=5158) (v:=5139) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762759680=1372989298 :=
  positive_midpoint (a:=31762513920) (b:=31762759680) (c:=31763005440) (lo:=1372979169) (mid:=1372989298) (hi:=1372999461) (u:=10129) (v:=10163) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762636800=1372984261 :=
  positive_midpoint (a:=31762513920) (b:=31762636800) (c:=31762759680) (lo:=1372979169) (mid:=1372984261) (hi:=1372989298) (u:=5092) (v:=5037) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31762882560=1372994364 :=
  positive_midpoint (a:=31762759680) (b:=31762882560) (c:=31763005440) (lo:=1372989298) (mid:=1372994364) (hi:=1372999461) (u:=5066) (v:=5097) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763476449=1373018829 :=
  positive_midpoint (a:=31763005440) (b:=31763476449) (c:=31763865600) (lo:=1372999461) (mid:=1373018829) (hi:=1373034888) (u:=19368) (v:=16059) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763251200=1373009483 :=
  positive_midpoint (a:=31763005440) (b:=31763251200) (c:=31763476449) (lo:=1372999461) (mid:=1373009483) (hi:=1373018829) (u:=10022) (v:=9346) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763128320=1373004421 :=
  positive_midpoint (a:=31763005440) (b:=31763128320) (c:=31763251200) (lo:=1372999461) (mid:=1373004421) (hi:=1373009483) (u:=4960) (v:=5062) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763374080=1373014570 :=
  positive_midpoint (a:=31763251200) (b:=31763374080) (c:=31763476449) (lo:=1373009483) (mid:=1373014570) (hi:=1373018829) (u:=5087) (v:=4259) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763619840=1373024866 :=
  positive_midpoint (a:=31763476449) (b:=31763619840) (c:=31763865600) (lo:=1373018829) (mid:=1373024866) (hi:=1373034888) (u:=6037) (v:=10022) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763496960=1373019702 :=
  positive_midpoint (a:=31763476449) (b:=31763496960) (c:=31763619840) (lo:=1373018829) (mid:=1373019702) (hi:=1373024866) (u:=873) (v:=5164) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763742720=1373029883 :=
  positive_midpoint (a:=31763619840) (b:=31763742720) (c:=31763865600) (lo:=1373024866) (mid:=1373029883) (hi:=1373034888) (u:=5017) (v:=5005) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764848640=1373075171 :=
  positive_midpoint (a:=31763865600) (b:=31764848640) (c:=31765585920) (lo:=1373034888) (mid:=1373075171) (hi:=1373105502) (u:=40283) (v:=30331) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764357120=1373055090 :=
  positive_midpoint (a:=31763865600) (b:=31764357120) (c:=31764848640) (lo:=1373034888) (mid:=1373055090) (hi:=1373075171) (u:=20202) (v:=20081) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764111360=1373044947 :=
  positive_midpoint (a:=31763865600) (b:=31764111360) (c:=31764357120) (lo:=1373034888) (mid:=1373044947) (hi:=1373055090) (u:=10059) (v:=10143) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31763988480=1373039945 :=
  positive_midpoint (a:=31763865600) (b:=31763988480) (c:=31764111360) (lo:=1373034888) (mid:=1373039945) (hi:=1373044947) (u:=5057) (v:=5002) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764234240=1373050018 :=
  positive_midpoint (a:=31764111360) (b:=31764234240) (c:=31764357120) (lo:=1373044947) (mid:=1373050018) (hi:=1373055090) (u:=5071) (v:=5072) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764602880=1373065149 :=
  positive_midpoint (a:=31764357120) (b:=31764602880) (c:=31764848640) (lo:=1373055090) (mid:=1373065149) (hi:=1373075171) (u:=10059) (v:=10022) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764480000=1373060089 :=
  positive_midpoint (a:=31764357120) (b:=31764480000) (c:=31764602880) (lo:=1373055090) (mid:=1373060089) (hi:=1373065149) (u:=4999) (v:=5060) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764725760=1373070171 :=
  positive_midpoint (a:=31764602880) (b:=31764725760) (c:=31764848640) (lo:=1373065149) (mid:=1373070171) (hi:=1373075171) (u:=5022) (v:=5000) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31765217280=1373090350 :=
  positive_midpoint (a:=31764848640) (b:=31765217280) (c:=31765585920) (lo:=1373075171) (mid:=1373090350) (hi:=1373105502) (u:=15179) (v:=15152) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764971520=1373080198 :=
  positive_midpoint (a:=31764848640) (b:=31764971520) (c:=31765217280) (lo:=1373075171) (mid:=1373080198) (hi:=1373090350) (u:=5027) (v:=10152) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31764888998=1373076792 :=
  positive_midpoint (a:=31764848640) (b:=31764888998) (c:=31764971520) (lo:=1373075171) (mid:=1373076792) (hi:=1373080198) (u:=1621) (v:=3406) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31765094400=1373085283 :=
  positive_midpoint (a:=31764971520) (b:=31765094400) (c:=31765217280) (lo:=1373080198) (mid:=1373085283) (hi:=1373090350) (u:=5085) (v:=5067) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31765463040=1373100428 :=
  positive_midpoint (a:=31765217280) (b:=31765463040) (c:=31765585920) (lo:=1373090350) (mid:=1373100428) (hi:=1373105502) (u:=10078) (v:=5074) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31765340160=1373095394 :=
  positive_midpoint (a:=31765217280) (b:=31765340160) (c:=31765463040) (lo:=1373090350) (mid:=1373095394) (hi:=1373100428) (u:=5044) (v:=5034) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : Nat.count Nat.Prime 31765494415=1373101706 :=
  positive_midpoint (a:=31765463040) (b:=31765494415) (c:=31765585920) (lo:=1373100428) (mid:=1373101706) (hi:=1373105502) (u:=1278) (v:=3796) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank314879FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31758230939:ℕ).primeCounting=1372801562 := c192 h0 h1
theorem rank314851FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31761055229:ℕ).primeCounting=1372918574 := c216 h0 h1
theorem rank314827FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31763476448:ℕ).primeCounting=1373018829 := c236 h0 h1
theorem rank314813FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31764888997:ℕ).primeCounting=1373076792 := c249 h0 h1
theorem rank314807FromCounts (h0 : Nat.count Nat.Prime 31736586240=1371906527) (h1 : Nat.count Nat.Prime 32239902720=1392715326) : (31765494414:ℕ).primeCounting=1373101706 := c255 h0 h1
end ConfirmedCensus31736586240To32239902720
