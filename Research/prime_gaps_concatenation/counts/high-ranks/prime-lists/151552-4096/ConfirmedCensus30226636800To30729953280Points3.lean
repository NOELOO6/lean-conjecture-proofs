module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30226636800To30729953280Boundaries
import ConfirmedCensus30226636800To30729953280Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30226636800To30729953280
theorem c224 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251212800=1310418979 :=
  positive_midpoint (a:=30247526400) (b:=30251212800) (c:=30254899200) (lo:=1310266353) (mid:=1310418979) (hi:=1310571966) (u:=152626) (v:=152987) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249369600=1310342687 :=
  positive_midpoint (a:=30247526400) (b:=30249369600) (c:=30251212800) (lo:=1310266353) (mid:=1310342687) (hi:=1310418979) (u:=76334) (v:=76292) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248509440=1310307027 :=
  positive_midpoint (a:=30247526400) (b:=30248509440) (c:=30249369600) (lo:=1310266353) (mid:=1310307027) (hi:=1310342687) (u:=40674) (v:=35660) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248017920=1310286714 :=
  positive_midpoint (a:=30247526400) (b:=30248017920) (c:=30248509440) (lo:=1310266353) (mid:=1310286714) (hi:=1310307027) (u:=20361) (v:=20313) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247772160=1310276540 :=
  positive_midpoint (a:=30247526400) (b:=30247772160) (c:=30248017920) (lo:=1310266353) (mid:=1310276540) (hi:=1310286714) (u:=10187) (v:=10174) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247649280=1310271437 :=
  positive_midpoint (a:=30247526400) (b:=30247649280) (c:=30247772160) (lo:=1310266353) (mid:=1310271437) (hi:=1310276540) (u:=5084) (v:=5103) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30247895040=1310281626 :=
  positive_midpoint (a:=30247772160) (b:=30247895040) (c:=30248017920) (lo:=1310276540) (mid:=1310281626) (hi:=1310286714) (u:=5086) (v:=5088) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248263680=1310296880 :=
  positive_midpoint (a:=30248017920) (b:=30248263680) (c:=30248509440) (lo:=1310286714) (mid:=1310296880) (hi:=1310307027) (u:=10166) (v:=10147) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248140800=1310291799 :=
  positive_midpoint (a:=30248017920) (b:=30248140800) (c:=30248263680) (lo:=1310286714) (mid:=1310291799) (hi:=1310296880) (u:=5085) (v:=5081) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248386560=1310302006 :=
  positive_midpoint (a:=30248263680) (b:=30248386560) (c:=30248509440) (lo:=1310296880) (mid:=1310302006) (hi:=1310307027) (u:=5126) (v:=5021) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249000960=1310327486 :=
  positive_midpoint (a:=30248509440) (b:=30249000960) (c:=30249369600) (lo:=1310307027) (mid:=1310327486) (hi:=1310342687) (u:=20459) (v:=15201) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248755200=1310317244 :=
  positive_midpoint (a:=30248509440) (b:=30248755200) (c:=30249000960) (lo:=1310307027) (mid:=1310317244) (hi:=1310327486) (u:=10217) (v:=10242) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248632320=1310312190 :=
  positive_midpoint (a:=30248509440) (b:=30248632320) (c:=30248755200) (lo:=1310307027) (mid:=1310312190) (hi:=1310317244) (u:=5163) (v:=5054) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30248878080=1310322394 :=
  positive_midpoint (a:=30248755200) (b:=30248878080) (c:=30249000960) (lo:=1310317244) (mid:=1310322394) (hi:=1310327486) (u:=5150) (v:=5092) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249223352=1310336662 :=
  positive_midpoint (a:=30249000960) (b:=30249223352) (c:=30249369600) (lo:=1310327486) (mid:=1310336662) (hi:=1310342687) (u:=9176) (v:=6025) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249123840=1310332536 :=
  positive_midpoint (a:=30249000960) (b:=30249123840) (c:=30249223352) (lo:=1310327486) (mid:=1310332536) (hi:=1310336662) (u:=5050) (v:=4126) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249246720=1310337625 :=
  positive_midpoint (a:=30249223352) (b:=30249246720) (c:=30249369600) (lo:=1310336662) (mid:=1310337625) (hi:=1310342687) (u:=963) (v:=5062) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250352640=1310383348 :=
  positive_midpoint (a:=30249369600) (b:=30250352640) (c:=30251212800) (lo:=1310342687) (mid:=1310383348) (hi:=1310418979) (u:=40661) (v:=35631) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249861120=1310363181 :=
  positive_midpoint (a:=30249369600) (b:=30249861120) (c:=30250352640) (lo:=1310342687) (mid:=1310363181) (hi:=1310383348) (u:=20494) (v:=20167) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249615360=1310352955 :=
  positive_midpoint (a:=30249369600) (b:=30249615360) (c:=30249861120) (lo:=1310342687) (mid:=1310352955) (hi:=1310363181) (u:=10268) (v:=10226) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249492480=1310347821 :=
  positive_midpoint (a:=30249369600) (b:=30249492480) (c:=30249615360) (lo:=1310342687) (mid:=1310347821) (hi:=1310352955) (u:=5134) (v:=5134) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249738240=1310358085 :=
  positive_midpoint (a:=30249615360) (b:=30249738240) (c:=30249861120) (lo:=1310352955) (mid:=1310358085) (hi:=1310363181) (u:=5130) (v:=5096) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250106880=1310373326 :=
  positive_midpoint (a:=30249861120) (b:=30250106880) (c:=30250352640) (lo:=1310363181) (mid:=1310373326) (hi:=1310383348) (u:=10145) (v:=10022) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30249984000=1310368314 :=
  positive_midpoint (a:=30249861120) (b:=30249984000) (c:=30250106880) (lo:=1310363181) (mid:=1310368314) (hi:=1310373326) (u:=5133) (v:=5012) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250229760=1310378320 :=
  positive_midpoint (a:=30250106880) (b:=30250229760) (c:=30250352640) (lo:=1310373326) (mid:=1310378320) (hi:=1310383348) (u:=4994) (v:=5028) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250844160=1310403733 :=
  positive_midpoint (a:=30250352640) (b:=30250844160) (c:=30251212800) (lo:=1310383348) (mid:=1310403733) (hi:=1310418979) (u:=20385) (v:=15246) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250598400=1310393465 :=
  positive_midpoint (a:=30250352640) (b:=30250598400) (c:=30250844160) (lo:=1310383348) (mid:=1310393465) (hi:=1310403733) (u:=10117) (v:=10268) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250475520=1310388422 :=
  positive_midpoint (a:=30250352640) (b:=30250475520) (c:=30250598400) (lo:=1310383348) (mid:=1310388422) (hi:=1310393465) (u:=5074) (v:=5043) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250721280=1310398542 :=
  positive_midpoint (a:=30250598400) (b:=30250721280) (c:=30250844160) (lo:=1310393465) (mid:=1310398542) (hi:=1310403733) (u:=5077) (v:=5191) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250967040=1310408827 :=
  positive_midpoint (a:=30250844160) (b:=30250967040) (c:=30251212800) (lo:=1310403733) (mid:=1310408827) (hi:=1310418979) (u:=5094) (v:=10152) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30250870469=1310404828 :=
  positive_midpoint (a:=30250844160) (b:=30250870469) (c:=30250967040) (lo:=1310403733) (mid:=1310404828) (hi:=1310408827) (u:=1095) (v:=3999) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251089920=1310413904 :=
  positive_midpoint (a:=30250967040) (b:=30251089920) (c:=30251212800) (lo:=1310408827) (mid:=1310413904) (hi:=1310418979) (u:=5077) (v:=5075) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252933120=1310490366 :=
  positive_midpoint (a:=30251212800) (b:=30252933120) (c:=30254899200) (lo:=1310418979) (mid:=1310490366) (hi:=1310571966) (u:=71387) (v:=81600) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251968647=1310450440 :=
  positive_midpoint (a:=30251212800) (b:=30251968647) (c:=30252933120) (lo:=1310418979) (mid:=1310450440) (hi:=1310490366) (u:=31461) (v:=39926) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251581440=1310434353 :=
  positive_midpoint (a:=30251212800) (b:=30251581440) (c:=30251968647) (lo:=1310418979) (mid:=1310434353) (hi:=1310450440) (u:=15374) (v:=16087) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251419548=1310427585 :=
  positive_midpoint (a:=30251212800) (b:=30251419548) (c:=30251581440) (lo:=1310418979) (mid:=1310427585) (hi:=1310434353) (u:=8606) (v:=6768) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251335680=1310424116 :=
  positive_midpoint (a:=30251212800) (b:=30251335680) (c:=30251419548) (lo:=1310418979) (mid:=1310424116) (hi:=1310427585) (u:=5137) (v:=3469) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251458560=1310429222 :=
  positive_midpoint (a:=30251419548) (b:=30251458560) (c:=30251581440) (lo:=1310427585) (mid:=1310429222) (hi:=1310434353) (u:=1637) (v:=5131) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251827200=1310444521 :=
  positive_midpoint (a:=30251581440) (b:=30251827200) (c:=30251968647) (lo:=1310434353) (mid:=1310444521) (hi:=1310450440) (u:=10168) (v:=5919) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251704320=1310439443 :=
  positive_midpoint (a:=30251581440) (b:=30251704320) (c:=30251827200) (lo:=1310434353) (mid:=1310439443) (hi:=1310444521) (u:=5090) (v:=5078) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30251950080=1310449671 :=
  positive_midpoint (a:=30251827200) (b:=30251950080) (c:=30251968647) (lo:=1310444521) (mid:=1310449671) (hi:=1310450440) (u:=5150) (v:=769) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252441600=1310470013 :=
  positive_midpoint (a:=30251968647) (b:=30252441600) (c:=30252933120) (lo:=1310450440) (mid:=1310470013) (hi:=1310490366) (u:=19573) (v:=20353) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252195840=1310459839 :=
  positive_midpoint (a:=30251968647) (b:=30252195840) (c:=30252441600) (lo:=1310450440) (mid:=1310459839) (hi:=1310470013) (u:=9399) (v:=10174) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252072960=1310454736 :=
  positive_midpoint (a:=30251968647) (b:=30252072960) (c:=30252195840) (lo:=1310450440) (mid:=1310454736) (hi:=1310459839) (u:=4296) (v:=5103) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252318720=1310464947 :=
  positive_midpoint (a:=30252195840) (b:=30252318720) (c:=30252441600) (lo:=1310459839) (mid:=1310464947) (hi:=1310470013) (u:=5108) (v:=5066) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252687360=1310480123 :=
  positive_midpoint (a:=30252441600) (b:=30252687360) (c:=30252933120) (lo:=1310470013) (mid:=1310480123) (hi:=1310490366) (u:=10110) (v:=10243) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252564480=1310475055 :=
  positive_midpoint (a:=30252441600) (b:=30252564480) (c:=30252687360) (lo:=1310470013) (mid:=1310475055) (hi:=1310480123) (u:=5042) (v:=5068) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30252810240=1310485208 :=
  positive_midpoint (a:=30252687360) (b:=30252810240) (c:=30252933120) (lo:=1310480123) (mid:=1310485208) (hi:=1310490366) (u:=5085) (v:=5158) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253916160=1310531152 :=
  positive_midpoint (a:=30252933120) (b:=30253916160) (c:=30254899200) (lo:=1310490366) (mid:=1310531152) (hi:=1310571966) (u:=40786) (v:=40814) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253424640=1310510789 :=
  positive_midpoint (a:=30252933120) (b:=30253424640) (c:=30253916160) (lo:=1310490366) (mid:=1310510789) (hi:=1310531152) (u:=20423) (v:=20363) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253178880=1310500524 :=
  positive_midpoint (a:=30252933120) (b:=30253178880) (c:=30253424640) (lo:=1310490366) (mid:=1310500524) (hi:=1310510789) (u:=10158) (v:=10265) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253056000=1310495383 :=
  positive_midpoint (a:=30252933120) (b:=30253056000) (c:=30253178880) (lo:=1310490366) (mid:=1310495383) (hi:=1310500524) (u:=5017) (v:=5141) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253301760=1310505710 :=
  positive_midpoint (a:=30253178880) (b:=30253301760) (c:=30253424640) (lo:=1310500524) (mid:=1310505710) (hi:=1310510789) (u:=5186) (v:=5079) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253670400=1310520975 :=
  positive_midpoint (a:=30253424640) (b:=30253670400) (c:=30253916160) (lo:=1310510789) (mid:=1310520975) (hi:=1310531152) (u:=10186) (v:=10177) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253547520=1310515895 :=
  positive_midpoint (a:=30253424640) (b:=30253547520) (c:=30253670400) (lo:=1310510789) (mid:=1310515895) (hi:=1310520975) (u:=5106) (v:=5080) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30253793280=1310526064 :=
  positive_midpoint (a:=30253670400) (b:=30253793280) (c:=30253916160) (lo:=1310520975) (mid:=1310526064) (hi:=1310531152) (u:=5089) (v:=5088) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254407680=1310551520 :=
  positive_midpoint (a:=30253916160) (b:=30254407680) (c:=30254899200) (lo:=1310531152) (mid:=1310551520) (hi:=1310571966) (u:=20368) (v:=20446) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254161920=1310541311 :=
  positive_midpoint (a:=30253916160) (b:=30254161920) (c:=30254407680) (lo:=1310531152) (mid:=1310541311) (hi:=1310551520) (u:=10159) (v:=10209) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254039040=1310536277 :=
  positive_midpoint (a:=30253916160) (b:=30254039040) (c:=30254161920) (lo:=1310531152) (mid:=1310536277) (hi:=1310541311) (u:=5125) (v:=5034) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254284800=1310546350 :=
  positive_midpoint (a:=30254161920) (b:=30254284800) (c:=30254407680) (lo:=1310541311) (mid:=1310546350) (hi:=1310551520) (u:=5039) (v:=5170) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254653440=1310561800 :=
  positive_midpoint (a:=30254407680) (b:=30254653440) (c:=30254899200) (lo:=1310551520) (mid:=1310561800) (hi:=1310571966) (u:=10280) (v:=10166) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254530560=1310556673 :=
  positive_midpoint (a:=30254407680) (b:=30254530560) (c:=30254653440) (lo:=1310551520) (mid:=1310556673) (hi:=1310561800) (u:=5153) (v:=5127) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : Nat.count Nat.Prime 30254776320=1310566902 :=
  positive_midpoint (a:=30254653440) (b:=30254776320) (c:=30254899200) (lo:=1310561800) (mid:=1310566902) (hi:=1310571966) (u:=5102) (v:=5064) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank330587FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30249223351:ℕ).primeCounting=1310336662 := c206 h0 h1
theorem rank330569FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30250870468:ℕ).primeCounting=1310404828 := c221 h0 h1
theorem rank330563FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30251419547:ℕ).primeCounting=1310427585 := c226 h0 h1
theorem rank330557FromCounts (h0 : Nat.count Nat.Prime 30226636800=1309400356) (h1 : Nat.count Nat.Prime 30729953280=1330251179) : (30251968646:ℕ).primeCounting=1310450440 := c232 h0 h1
end ConfirmedCensus30226636800To30729953280
