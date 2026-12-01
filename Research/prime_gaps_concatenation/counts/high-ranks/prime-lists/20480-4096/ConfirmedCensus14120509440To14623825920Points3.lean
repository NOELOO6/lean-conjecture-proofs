module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c224 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138818560=633379784 :=
  positive_midpoint (a:=14135869440) (b:=14138818560) (c:=14141644800) (lo:=633253300) (mid:=633379784) (hi:=633500329) (u:=126484) (v:=120545) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137452799=633321237 :=
  positive_midpoint (a:=14135869440) (b:=14137452799) (c:=14138818560) (lo:=633253300) (mid:=633321237) (hi:=633379784) (u:=67937) (v:=58547) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136613405=633285165 :=
  positive_midpoint (a:=14135869440) (b:=14136613405) (c:=14137452799) (lo:=633253300) (mid:=633285165) (hi:=633321237) (u:=31865) (v:=36072) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136238080=633269030 :=
  positive_midpoint (a:=14135869440) (b:=14136238080) (c:=14136613405) (lo:=633253300) (mid:=633269030) (hi:=633285165) (u:=15730) (v:=16135) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136115200=633263811 :=
  positive_midpoint (a:=14135869440) (b:=14136115200) (c:=14136238080) (lo:=633253300) (mid:=633263811) (hi:=633269030) (u:=10511) (v:=5219) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14135992320=633258570 :=
  positive_midpoint (a:=14135869440) (b:=14135992320) (c:=14136115200) (lo:=633253300) (mid:=633258570) (hi:=633263811) (u:=5270) (v:=5241) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136133796=633264585 :=
  positive_midpoint (a:=14136115200) (b:=14136133796) (c:=14136238080) (lo:=633263811) (mid:=633264585) (hi:=633269030) (u:=774) (v:=4445) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136483840=633279637 :=
  positive_midpoint (a:=14136238080) (b:=14136483840) (c:=14136613405) (lo:=633269030) (mid:=633279637) (hi:=633285165) (u:=10607) (v:=5528) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136360960=633274356 :=
  positive_midpoint (a:=14136238080) (b:=14136360960) (c:=14136483840) (lo:=633269030) (mid:=633274356) (hi:=633279637) (u:=5326) (v:=5281) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136606720=633284870 :=
  positive_midpoint (a:=14136483840) (b:=14136606720) (c:=14136613405) (lo:=633279637) (mid:=633284870) (hi:=633285165) (u:=5233) (v:=295) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137093047=633305764 :=
  positive_midpoint (a:=14136613405) (b:=14137093047) (c:=14137452799) (lo:=633285165) (mid:=633305764) (hi:=633321237) (u:=20599) (v:=15473) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136852480=633295395 :=
  positive_midpoint (a:=14136613405) (b:=14136852480) (c:=14137093047) (lo:=633285165) (mid:=633295395) (hi:=633305764) (u:=10230) (v:=10369) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136729600=633290120 :=
  positive_midpoint (a:=14136613405) (b:=14136729600) (c:=14136852480) (lo:=633285165) (mid:=633290120) (hi:=633295395) (u:=4955) (v:=5275) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14136975360=633300661 :=
  positive_midpoint (a:=14136852480) (b:=14136975360) (c:=14137093047) (lo:=633295395) (mid:=633300661) (hi:=633305764) (u:=5266) (v:=5103) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137221120=633311252 :=
  positive_midpoint (a:=14137093047) (b:=14137221120) (c:=14137452799) (lo:=633305764) (mid:=633311252) (hi:=633321237) (u:=5488) (v:=9985) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137098240=633305980 :=
  positive_midpoint (a:=14137093047) (b:=14137098240) (c:=14137221120) (lo:=633305764) (mid:=633305980) (hi:=633311252) (u:=216) (v:=5272) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137344000=633316586 :=
  positive_midpoint (a:=14137221120) (b:=14137344000) (c:=14137452799) (lo:=633311252) (mid:=633316586) (hi:=633321237) (u:=5334) (v:=4651) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138204160=633353461 :=
  positive_midpoint (a:=14137452799) (b:=14138204160) (c:=14138818560) (lo:=633321237) (mid:=633353461) (hi:=633379784) (u:=32224) (v:=26323) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137835520=633337665 :=
  positive_midpoint (a:=14137452799) (b:=14137835520) (c:=14138204160) (lo:=633321237) (mid:=633337665) (hi:=633353461) (u:=16428) (v:=15796) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137589760=633327098 :=
  positive_midpoint (a:=14137452799) (b:=14137589760) (c:=14137835520) (lo:=633321237) (mid:=633327098) (hi:=633337665) (u:=5861) (v:=10567) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137466880=633321833 :=
  positive_midpoint (a:=14137452799) (b:=14137466880) (c:=14137589760) (lo:=633321237) (mid:=633321833) (hi:=633327098) (u:=596) (v:=5265) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137712640=633332352 :=
  positive_midpoint (a:=14137589760) (b:=14137712640) (c:=14137835520) (lo:=633327098) (mid:=633332352) (hi:=633337665) (u:=5254) (v:=5313) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137958400=633342910 :=
  positive_midpoint (a:=14137835520) (b:=14137958400) (c:=14138204160) (lo:=633337665) (mid:=633342910) (hi:=633353461) (u:=5245) (v:=10551) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14137852546=633338382 :=
  positive_midpoint (a:=14137835520) (b:=14137852546) (c:=14137958400) (lo:=633337665) (mid:=633338382) (hi:=633342910) (u:=717) (v:=4528) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138081280=633348112 :=
  positive_midpoint (a:=14137958400) (b:=14138081280) (c:=14138204160) (lo:=633342910) (mid:=633348112) (hi:=633353461) (u:=5202) (v:=5349) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138449920=633363995 :=
  positive_midpoint (a:=14138204160) (b:=14138449920) (c:=14138818560) (lo:=633353461) (mid:=633363995) (hi:=633379784) (u:=10534) (v:=15789) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138327040=633358686 :=
  positive_midpoint (a:=14138204160) (b:=14138327040) (c:=14138449920) (lo:=633353461) (mid:=633358686) (hi:=633363995) (u:=5225) (v:=5309) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138292293=633357167 :=
  positive_midpoint (a:=14138204160) (b:=14138292293) (c:=14138327040) (lo:=633353461) (mid:=633357167) (hi:=633358686) (u:=3706) (v:=1519) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138412229=633362356 :=
  positive_midpoint (a:=14138327040) (b:=14138412229) (c:=14138449920) (lo:=633358686) (mid:=633362356) (hi:=633363995) (u:=3670) (v:=1639) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138692087=633374366 :=
  positive_midpoint (a:=14138449920) (b:=14138692087) (c:=14138818560) (lo:=633363995) (mid:=633374366) (hi:=633379784) (u:=10371) (v:=5418) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138572800=633369306 :=
  positive_midpoint (a:=14138449920) (b:=14138572800) (c:=14138692087) (lo:=633363995) (mid:=633369306) (hi:=633374366) (u:=5311) (v:=5060) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138695680=633374521 :=
  positive_midpoint (a:=14138692087) (b:=14138695680) (c:=14138818560) (lo:=633374366) (mid:=633374521) (hi:=633379784) (u:=155) (v:=5263) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140331478=633444318 :=
  positive_midpoint (a:=14138818560) (b:=14140331478) (c:=14141644800) (lo:=633379784) (mid:=633444318) (hi:=633500329) (u:=64534) (v:=56011) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139555840=633411187 :=
  positive_midpoint (a:=14138818560) (b:=14139555840) (c:=14140331478) (lo:=633379784) (mid:=633411187) (hi:=633444318) (u:=31403) (v:=33131) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139187200=633395571 :=
  positive_midpoint (a:=14138818560) (b:=14139187200) (c:=14139555840) (lo:=633379784) (mid:=633395571) (hi:=633411187) (u:=15787) (v:=15616) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139051921=633389744 :=
  positive_midpoint (a:=14138818560) (b:=14139051921) (c:=14139187200) (lo:=633379784) (mid:=633389744) (hi:=633395571) (u:=9960) (v:=5827) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14138941440=633385079 :=
  positive_midpoint (a:=14138818560) (b:=14138941440) (c:=14139051921) (lo:=633379784) (mid:=633385079) (hi:=633389744) (u:=5295) (v:=4665) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139064320=633390275 :=
  positive_midpoint (a:=14139051921) (b:=14139064320) (c:=14139187200) (lo:=633389744) (mid:=633390275) (hi:=633395571) (u:=531) (v:=5296) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139310080=633400756 :=
  positive_midpoint (a:=14139187200) (b:=14139310080) (c:=14139555840) (lo:=633395571) (mid:=633400756) (hi:=633411187) (u:=5185) (v:=10431) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139291820=633399966 :=
  positive_midpoint (a:=14139187200) (b:=14139291820) (c:=14139310080) (lo:=633395571) (mid:=633399966) (hi:=633400756) (u:=4395) (v:=790) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139432960=633405950 :=
  positive_midpoint (a:=14139310080) (b:=14139432960) (c:=14139555840) (lo:=633400756) (mid:=633405950) (hi:=633411187) (u:=5194) (v:=5237) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139924480=633427003 :=
  positive_midpoint (a:=14139555840) (b:=14139924480) (c:=14140331478) (lo:=633411187) (mid:=633427003) (hi:=633444318) (u:=15816) (v:=17315) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139801600=633421803 :=
  positive_midpoint (a:=14139555840) (b:=14139801600) (c:=14139924480) (lo:=633411187) (mid:=633421803) (hi:=633427003) (u:=10616) (v:=5200) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139678720=633416473 :=
  positive_midpoint (a:=14139555840) (b:=14139678720) (c:=14139801600) (lo:=633411187) (mid:=633416473) (hi:=633421803) (u:=5286) (v:=5330) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14139891604=633425629 :=
  positive_midpoint (a:=14139801600) (b:=14139891604) (c:=14139924480) (lo:=633421803) (mid:=633425629) (hi:=633427003) (u:=3826) (v:=1374) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140170240=633437435 :=
  positive_midpoint (a:=14139924480) (b:=14140170240) (c:=14140331478) (lo:=633427003) (mid:=633437435) (hi:=633444318) (u:=10432) (v:=6883) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140047360=633432223 :=
  positive_midpoint (a:=14139924480) (b:=14140047360) (c:=14140170240) (lo:=633427003) (mid:=633432223) (hi:=633437435) (u:=5220) (v:=5212) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140293120=633442664 :=
  positive_midpoint (a:=14140170240) (b:=14140293120) (c:=14140331478) (lo:=633437435) (mid:=633442664) (hi:=633444318) (u:=5229) (v:=1654) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141030400=633474124 :=
  positive_midpoint (a:=14140331478) (b:=14141030400) (c:=14141644800) (lo:=633444318) (mid:=633474124) (hi:=633500329) (u:=29806) (v:=26205) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140661760=633458382 :=
  positive_midpoint (a:=14140331478) (b:=14140661760) (c:=14141030400) (lo:=633444318) (mid:=633458382) (hi:=633474124) (u:=14064) (v:=15742) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140451449=633449367 :=
  positive_midpoint (a:=14140331478) (b:=14140451449) (c:=14140661760) (lo:=633444318) (mid:=633449367) (hi:=633458382) (u:=5049) (v:=9015) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140416000=633447841 :=
  positive_midpoint (a:=14140331478) (b:=14140416000) (c:=14140451449) (lo:=633444318) (mid:=633447841) (hi:=633449367) (u:=3523) (v:=1526) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140538880=633453160 :=
  positive_midpoint (a:=14140451449) (b:=14140538880) (c:=14140661760) (lo:=633449367) (mid:=633453160) (hi:=633458382) (u:=3793) (v:=5222) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140784640=633463599 :=
  positive_midpoint (a:=14140661760) (b:=14140784640) (c:=14141030400) (lo:=633458382) (mid:=633463599) (hi:=633474124) (u:=5217) (v:=10525) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140731387=633461302 :=
  positive_midpoint (a:=14140661760) (b:=14140731387) (c:=14140784640) (lo:=633458382) (mid:=633461302) (hi:=633463599) (u:=2920) (v:=2297) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14140907520=633468852 :=
  positive_midpoint (a:=14140784640) (b:=14140907520) (c:=14141030400) (lo:=633463599) (mid:=633468852) (hi:=633474124) (u:=5253) (v:=5272) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141276160=633484637 :=
  positive_midpoint (a:=14141030400) (b:=14141276160) (c:=14141644800) (lo:=633474124) (mid:=633484637) (hi:=633500329) (u:=10513) (v:=15692) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141153280=633479379 :=
  positive_midpoint (a:=14141030400) (b:=14141153280) (c:=14141276160) (lo:=633474124) (mid:=633479379) (hi:=633484637) (u:=5255) (v:=5258) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141091325=633476713 :=
  positive_midpoint (a:=14141030400) (b:=14141091325) (c:=14141153280) (lo:=633474124) (mid:=633476713) (hi:=633479379) (u:=2589) (v:=2666) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141211308=633481886 :=
  positive_midpoint (a:=14141153280) (b:=14141211308) (c:=14141276160) (lo:=633479379) (mid:=633481886) (hi:=633484637) (u:=2507) (v:=2751) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141411285=633490315 :=
  positive_midpoint (a:=14141276160) (b:=14141411285) (c:=14141644800) (lo:=633484637) (mid:=633490315) (hi:=633500329) (u:=5678) (v:=10014) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141399040=633489802 :=
  positive_midpoint (a:=14141276160) (b:=14141399040) (c:=14141411285) (lo:=633484637) (mid:=633489802) (hi:=633490315) (u:=5165) (v:=513) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14141521920=633495130 :=
  positive_midpoint (a:=14141411285) (b:=14141521920) (c:=14141644800) (lo:=633490315) (mid:=633495130) (hi:=633500329) (u:=4815) (v:=5199) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank707407FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14136133795:ℕ).primeCounting=633264585 := c195 h0 h1
theorem rank707383FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14136613404:ℕ).primeCounting=633285165 := c200 h0 h1
theorem rank707359FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14137093046:ℕ).primeCounting=633305764 := c204 h0 h1
theorem rank707341FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14137452798:ℕ).primeCounting=633321237 := c208 h0 h1
theorem rank707321FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14137852545:ℕ).primeCounting=633338382 := c213 h0 h1
theorem rank707299FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14138292292:ℕ).primeCounting=633357167 := c217 h0 h1
theorem rank707293FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14138412228:ℕ).primeCounting=633362356 := c219 h0 h1
theorem rank707279FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14138692086:ℕ).primeCounting=633374366 := c222 h0 h1
theorem rank707261FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14139051920:ℕ).primeCounting=633389744 := c226 h0 h1
theorem rank707249FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14139291819:ℕ).primeCounting=633399966 := c229 h0 h1
theorem rank707219FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14139891603:ℕ).primeCounting=633425629 := c235 h0 h1
theorem rank707197FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14140331477:ℕ).primeCounting=633444318 := c240 h0 h1
theorem rank707191FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14140451448:ℕ).primeCounting=633449367 := c242 h0 h1
theorem rank707177FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14140731386:ℕ).primeCounting=633461302 := c245 h0 h1
theorem rank707159FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14141091324:ℕ).primeCounting=633476713 := c249 h0 h1
theorem rank707153FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14141211307:ℕ).primeCounting=633481886 := c251 h0 h1
theorem rank707143FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14141411284:ℕ).primeCounting=633490315 := c254 h0 h1
end ConfirmedCensus14120509440To14623825920
