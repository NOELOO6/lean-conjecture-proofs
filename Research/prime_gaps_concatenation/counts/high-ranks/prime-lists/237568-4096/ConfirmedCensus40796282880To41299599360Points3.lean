module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c224 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822702080=1745642438 :=
  positive_midpoint (a:=40818769920) (b:=40822702080) (c:=40826388480) (lo:=1745481750) (mid:=1745642438) (hi:=1745793838) (u:=160688) (v:=151400) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820736000=1745562058 :=
  positive_midpoint (a:=40818769920) (b:=40820736000) (c:=40822702080) (lo:=1745481750) (mid:=1745562058) (hi:=1745642438) (u:=80308) (v:=80380) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819752960=1745521944 :=
  positive_midpoint (a:=40818769920) (b:=40819752960) (c:=40820736000) (lo:=1745481750) (mid:=1745521944) (hi:=1745562058) (u:=40194) (v:=40114) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819261440=1745501766 :=
  positive_midpoint (a:=40818769920) (b:=40819261440) (c:=40819752960) (lo:=1745481750) (mid:=1745501766) (hi:=1745521944) (u:=20016) (v:=20178) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819015680=1745491647 :=
  positive_midpoint (a:=40818769920) (b:=40819015680) (c:=40819261440) (lo:=1745481750) (mid:=1745491647) (hi:=1745501766) (u:=9897) (v:=10119) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40818892800=1745486731 :=
  positive_midpoint (a:=40818769920) (b:=40818892800) (c:=40819015680) (lo:=1745481750) (mid:=1745486731) (hi:=1745491647) (u:=4981) (v:=4916) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819138560=1745496735 :=
  positive_midpoint (a:=40819015680) (b:=40819138560) (c:=40819261440) (lo:=1745491647) (mid:=1745496735) (hi:=1745501766) (u:=5088) (v:=5031) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819507200=1745511859 :=
  positive_midpoint (a:=40819261440) (b:=40819507200) (c:=40819752960) (lo:=1745501766) (mid:=1745511859) (hi:=1745521944) (u:=10093) (v:=10085) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819384320=1745506859 :=
  positive_midpoint (a:=40819261440) (b:=40819384320) (c:=40819507200) (lo:=1745501766) (mid:=1745506859) (hi:=1745511859) (u:=5093) (v:=5000) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819630080=1745516983 :=
  positive_midpoint (a:=40819507200) (b:=40819630080) (c:=40819752960) (lo:=1745511859) (mid:=1745516983) (hi:=1745521944) (u:=5124) (v:=4961) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820244480=1745541944 :=
  positive_midpoint (a:=40819752960) (b:=40820244480) (c:=40820736000) (lo:=1745521944) (mid:=1745541944) (hi:=1745562058) (u:=20000) (v:=20114) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819998720=1745531944 :=
  positive_midpoint (a:=40819752960) (b:=40819998720) (c:=40820244480) (lo:=1745521944) (mid:=1745531944) (hi:=1745541944) (u:=10000) (v:=10000) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40819875840=1745526950 :=
  positive_midpoint (a:=40819752960) (b:=40819875840) (c:=40819998720) (lo:=1745521944) (mid:=1745526950) (hi:=1745531944) (u:=5006) (v:=4994) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820121600=1745536975 :=
  positive_midpoint (a:=40819998720) (b:=40820121600) (c:=40820244480) (lo:=1745531944) (mid:=1745536975) (hi:=1745541944) (u:=5031) (v:=4969) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820490240=1745551929 :=
  positive_midpoint (a:=40820244480) (b:=40820490240) (c:=40820736000) (lo:=1745541944) (mid:=1745551929) (hi:=1745562058) (u:=9985) (v:=10129) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820367360=1745546954 :=
  positive_midpoint (a:=40820244480) (b:=40820367360) (c:=40820490240) (lo:=1745541944) (mid:=1745546954) (hi:=1745551929) (u:=5010) (v:=4975) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820613120=1745556930 :=
  positive_midpoint (a:=40820490240) (b:=40820613120) (c:=40820736000) (lo:=1745551929) (mid:=1745556930) (hi:=1745562058) (u:=5001) (v:=5128) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821719040=1745602220 :=
  positive_midpoint (a:=40820736000) (b:=40821719040) (c:=40822702080) (lo:=1745562058) (mid:=1745602220) (hi:=1745642438) (u:=40162) (v:=40218) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821227520=1745582074 :=
  positive_midpoint (a:=40820736000) (b:=40821227520) (c:=40821719040) (lo:=1745562058) (mid:=1745582074) (hi:=1745602220) (u:=20016) (v:=20146) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820981760=1745572052 :=
  positive_midpoint (a:=40820736000) (b:=40820981760) (c:=40821227520) (lo:=1745562058) (mid:=1745572052) (hi:=1745582074) (u:=9994) (v:=10022) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40820858880=1745567009 :=
  positive_midpoint (a:=40820736000) (b:=40820858880) (c:=40820981760) (lo:=1745562058) (mid:=1745567009) (hi:=1745572052) (u:=4951) (v:=5043) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821104640=1745577095 :=
  positive_midpoint (a:=40820981760) (b:=40821104640) (c:=40821227520) (lo:=1745572052) (mid:=1745577095) (hi:=1745582074) (u:=5043) (v:=4979) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821473280=1745592110 :=
  positive_midpoint (a:=40821227520) (b:=40821473280) (c:=40821719040) (lo:=1745582074) (mid:=1745592110) (hi:=1745602220) (u:=10036) (v:=10110) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821350400=1745587108 :=
  positive_midpoint (a:=40821227520) (b:=40821350400) (c:=40821473280) (lo:=1745582074) (mid:=1745587108) (hi:=1745592110) (u:=5034) (v:=5002) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821596160=1745597162 :=
  positive_midpoint (a:=40821473280) (b:=40821596160) (c:=40821719040) (lo:=1745592110) (mid:=1745597162) (hi:=1745602220) (u:=5052) (v:=5058) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822210560=1745622223 :=
  positive_midpoint (a:=40821719040) (b:=40822210560) (c:=40822702080) (lo:=1745602220) (mid:=1745622223) (hi:=1745642438) (u:=20003) (v:=20215) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821964800=1745612198 :=
  positive_midpoint (a:=40821719040) (b:=40821964800) (c:=40822210560) (lo:=1745602220) (mid:=1745612198) (hi:=1745622223) (u:=9978) (v:=10025) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40821841920=1745607190 :=
  positive_midpoint (a:=40821719040) (b:=40821841920) (c:=40821964800) (lo:=1745602220) (mid:=1745607190) (hi:=1745612198) (u:=4970) (v:=5008) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822087680=1745617232 :=
  positive_midpoint (a:=40821964800) (b:=40822087680) (c:=40822210560) (lo:=1745612198) (mid:=1745617232) (hi:=1745622223) (u:=5034) (v:=4991) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822456320=1745632253 :=
  positive_midpoint (a:=40822210560) (b:=40822456320) (c:=40822702080) (lo:=1745622223) (mid:=1745632253) (hi:=1745642438) (u:=10030) (v:=10185) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822333440=1745627253 :=
  positive_midpoint (a:=40822210560) (b:=40822333440) (c:=40822456320) (lo:=1745622223) (mid:=1745627253) (hi:=1745632253) (u:=5030) (v:=5000) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822579200=1745637347 :=
  positive_midpoint (a:=40822456320) (b:=40822579200) (c:=40822702080) (lo:=1745632253) (mid:=1745637347) (hi:=1745642438) (u:=5094) (v:=5091) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824545280=1745718008 :=
  positive_midpoint (a:=40822702080) (b:=40824545280) (c:=40826388480) (lo:=1745642438) (mid:=1745718008) (hi:=1745793838) (u:=75570) (v:=75830) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823562240=1745677710 :=
  positive_midpoint (a:=40822702080) (b:=40823562240) (c:=40824545280) (lo:=1745642438) (mid:=1745677710) (hi:=1745718008) (u:=35272) (v:=40298) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823193600=1745662585 :=
  positive_midpoint (a:=40822702080) (b:=40823193600) (c:=40823562240) (lo:=1745642438) (mid:=1745662585) (hi:=1745677710) (u:=20147) (v:=15125) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822947840=1745652515 :=
  positive_midpoint (a:=40822702080) (b:=40822947840) (c:=40823193600) (lo:=1745642438) (mid:=1745652515) (hi:=1745662585) (u:=10077) (v:=10070) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40822824960=1745647479 :=
  positive_midpoint (a:=40822702080) (b:=40822824960) (c:=40822947840) (lo:=1745642438) (mid:=1745647479) (hi:=1745652515) (u:=5041) (v:=5036) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823070720=1745657548 :=
  positive_midpoint (a:=40822947840) (b:=40823070720) (c:=40823193600) (lo:=1745652515) (mid:=1745657548) (hi:=1745662585) (u:=5033) (v:=5037) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823439360=1745672676 :=
  positive_midpoint (a:=40823193600) (b:=40823439360) (c:=40823562240) (lo:=1745662585) (mid:=1745672676) (hi:=1745677710) (u:=10091) (v:=5034) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823316480=1745667638 :=
  positive_midpoint (a:=40823193600) (b:=40823316480) (c:=40823439360) (lo:=1745662585) (mid:=1745667638) (hi:=1745672676) (u:=5053) (v:=5038) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823491470=1745674802 :=
  positive_midpoint (a:=40823439360) (b:=40823491470) (c:=40823562240) (lo:=1745672676) (mid:=1745674802) (hi:=1745677710) (u:=2126) (v:=2908) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824053760=1745697913 :=
  positive_midpoint (a:=40823562240) (b:=40824053760) (c:=40824545280) (lo:=1745677710) (mid:=1745697913) (hi:=1745718008) (u:=20203) (v:=20095) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823808000=1745687792 :=
  positive_midpoint (a:=40823562240) (b:=40823808000) (c:=40824053760) (lo:=1745677710) (mid:=1745687792) (hi:=1745697913) (u:=10082) (v:=10121) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823685120=1745682777 :=
  positive_midpoint (a:=40823562240) (b:=40823685120) (c:=40823808000) (lo:=1745677710) (mid:=1745682777) (hi:=1745687792) (u:=5067) (v:=5015) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40823930880=1745692861 :=
  positive_midpoint (a:=40823808000) (b:=40823930880) (c:=40824053760) (lo:=1745687792) (mid:=1745692861) (hi:=1745697913) (u:=5069) (v:=5052) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824299520=1745707954 :=
  positive_midpoint (a:=40824053760) (b:=40824299520) (c:=40824545280) (lo:=1745697913) (mid:=1745707954) (hi:=1745718008) (u:=10041) (v:=10054) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824176640=1745702890 :=
  positive_midpoint (a:=40824053760) (b:=40824176640) (c:=40824299520) (lo:=1745697913) (mid:=1745702890) (hi:=1745707954) (u:=4977) (v:=5064) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824422400=1745713001 :=
  positive_midpoint (a:=40824299520) (b:=40824422400) (c:=40824545280) (lo:=1745707954) (mid:=1745713001) (hi:=1745718008) (u:=5047) (v:=5007) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825528320=1745758389 :=
  positive_midpoint (a:=40824545280) (b:=40825528320) (c:=40826388480) (lo:=1745718008) (mid:=1745758389) (hi:=1745793838) (u:=40381) (v:=35449) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825036800=1745738170 :=
  positive_midpoint (a:=40824545280) (b:=40825036800) (c:=40825528320) (lo:=1745718008) (mid:=1745738170) (hi:=1745758389) (u:=20162) (v:=20219) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824791040=1745728096 :=
  positive_midpoint (a:=40824545280) (b:=40824791040) (c:=40825036800) (lo:=1745718008) (mid:=1745728096) (hi:=1745738170) (u:=10088) (v:=10074) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824668160=1745723082 :=
  positive_midpoint (a:=40824545280) (b:=40824668160) (c:=40824791040) (lo:=1745718008) (mid:=1745723082) (hi:=1745728096) (u:=5074) (v:=5014) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40824913920=1745733123 :=
  positive_midpoint (a:=40824791040) (b:=40824913920) (c:=40825036800) (lo:=1745728096) (mid:=1745733123) (hi:=1745738170) (u:=5027) (v:=5047) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825282560=1745748286 :=
  positive_midpoint (a:=40825036800) (b:=40825282560) (c:=40825528320) (lo:=1745738170) (mid:=1745748286) (hi:=1745758389) (u:=10116) (v:=10103) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825159680=1745743219 :=
  positive_midpoint (a:=40825036800) (b:=40825159680) (c:=40825282560) (lo:=1745738170) (mid:=1745743219) (hi:=1745748286) (u:=5049) (v:=5067) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825405440=1745753392 :=
  positive_midpoint (a:=40825282560) (b:=40825405440) (c:=40825528320) (lo:=1745748286) (mid:=1745753392) (hi:=1745758389) (u:=5106) (v:=4997) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825896960=1745773650 :=
  positive_midpoint (a:=40825528320) (b:=40825896960) (c:=40826388480) (lo:=1745758389) (mid:=1745773650) (hi:=1745793838) (u:=15261) (v:=20188) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825774080=1745768572 :=
  positive_midpoint (a:=40825528320) (b:=40825774080) (c:=40825896960) (lo:=1745758389) (mid:=1745768572) (hi:=1745773650) (u:=10183) (v:=5078) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825651200=1745763537 :=
  positive_midpoint (a:=40825528320) (b:=40825651200) (c:=40825774080) (lo:=1745758389) (mid:=1745763537) (hi:=1745768572) (u:=5148) (v:=5035) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40825824784=1745770638 :=
  positive_midpoint (a:=40825774080) (b:=40825824784) (c:=40825896960) (lo:=1745768572) (mid:=1745770638) (hi:=1745773650) (u:=2066) (v:=3012) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826142720=1745783721 :=
  positive_midpoint (a:=40825896960) (b:=40826142720) (c:=40826388480) (lo:=1745773650) (mid:=1745783721) (hi:=1745793838) (u:=10071) (v:=10117) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826019840=1745778701 :=
  positive_midpoint (a:=40825896960) (b:=40826019840) (c:=40826142720) (lo:=1745773650) (mid:=1745778701) (hi:=1745783721) (u:=5051) (v:=5020) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826265600=1745788760 :=
  positive_midpoint (a:=40826142720) (b:=40826265600) (c:=40826388480) (lo:=1745783721) (mid:=1745788760) (hi:=1745793838) (u:=5039) (v:=5078) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank244957FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40823491469:ℕ).primeCounting=1745674802 := c231 h0 h1
theorem rank244943FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40825824783:ℕ).primeCounting=1745770638 := c251 h0 h1
end ConfirmedCensus40796282880To41299599360
