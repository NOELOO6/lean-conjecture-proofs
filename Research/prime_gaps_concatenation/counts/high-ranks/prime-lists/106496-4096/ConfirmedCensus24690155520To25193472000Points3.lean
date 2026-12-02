module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24690155520To25193472000Boundaries
import ConfirmedCensus24690155520To25193472000Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24690155520To25193472000
theorem c224 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714977280=1080080012 :=
  positive_midpoint (a:=24711168000) (b:=24714977280) (c:=24718663680) (lo:=1079920565) (mid:=1080080012) (hi:=1080234263) (u:=159447) (v:=154251) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713011200=1079997661 :=
  positive_midpoint (a:=24711168000) (b:=24713011200) (c:=24714977280) (lo:=1079920565) (mid:=1079997661) (hi:=1080080012) (u:=77096) (v:=82351) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712028160=1079956550 :=
  positive_midpoint (a:=24711168000) (b:=24712028160) (c:=24713011200) (lo:=1079920565) (mid:=1079956550) (hi:=1079997661) (u:=35985) (v:=41111) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711536640=1079935958 :=
  positive_midpoint (a:=24711168000) (b:=24711536640) (c:=24712028160) (lo:=1079920565) (mid:=1079935958) (hi:=1079956550) (u:=15393) (v:=20592) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711413760=1079930794 :=
  positive_midpoint (a:=24711168000) (b:=24711413760) (c:=24711536640) (lo:=1079920565) (mid:=1079930794) (hi:=1079935958) (u:=10229) (v:=5164) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711290880=1079925682 :=
  positive_midpoint (a:=24711168000) (b:=24711290880) (c:=24711413760) (lo:=1079920565) (mid:=1079925682) (hi:=1079930794) (u:=5117) (v:=5112) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711432250=1079931542 :=
  positive_midpoint (a:=24711413760) (b:=24711432250) (c:=24711536640) (lo:=1079930794) (mid:=1079931542) (hi:=1079935958) (u:=748) (v:=4416) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711782400=1079946218 :=
  positive_midpoint (a:=24711536640) (b:=24711782400) (c:=24712028160) (lo:=1079935958) (mid:=1079946218) (hi:=1079956550) (u:=10260) (v:=10332) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711659520=1079941113 :=
  positive_midpoint (a:=24711536640) (b:=24711659520) (c:=24711782400) (lo:=1079935958) (mid:=1079941113) (hi:=1079946218) (u:=5155) (v:=5105) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24711905280=1079951441 :=
  positive_midpoint (a:=24711782400) (b:=24711905280) (c:=24712028160) (lo:=1079946218) (mid:=1079951441) (hi:=1079956550) (u:=5223) (v:=5109) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712519680=1079977123 :=
  positive_midpoint (a:=24712028160) (b:=24712519680) (c:=24713011200) (lo:=1079956550) (mid:=1079977123) (hi:=1079997661) (u:=20573) (v:=20538) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712273920=1079966877 :=
  positive_midpoint (a:=24712028160) (b:=24712273920) (c:=24712519680) (lo:=1079956550) (mid:=1079966877) (hi:=1079977123) (u:=10327) (v:=10246) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712151040=1079961667 :=
  positive_midpoint (a:=24712028160) (b:=24712151040) (c:=24712273920) (lo:=1079956550) (mid:=1079961667) (hi:=1079966877) (u:=5117) (v:=5210) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712396800=1079971981 :=
  positive_midpoint (a:=24712273920) (b:=24712396800) (c:=24712519680) (lo:=1079966877) (mid:=1079971981) (hi:=1079977123) (u:=5104) (v:=5142) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712765440=1079987422 :=
  positive_midpoint (a:=24712519680) (b:=24712765440) (c:=24713011200) (lo:=1079977123) (mid:=1079987422) (hi:=1079997661) (u:=10299) (v:=10239) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712642560=1079982230 :=
  positive_midpoint (a:=24712519680) (b:=24712642560) (c:=24712765440) (lo:=1079977123) (mid:=1079982230) (hi:=1079987422) (u:=5107) (v:=5192) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24712888320=1079992534 :=
  positive_midpoint (a:=24712765440) (b:=24712888320) (c:=24713011200) (lo:=1079987422) (mid:=1079992534) (hi:=1079997661) (u:=5112) (v:=5127) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713994240=1080038791 :=
  positive_midpoint (a:=24713011200) (b:=24713994240) (c:=24714977280) (lo:=1079997661) (mid:=1080038791) (hi:=1080080012) (u:=41130) (v:=41221) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713502720=1080018368 :=
  positive_midpoint (a:=24713011200) (b:=24713502720) (c:=24713994240) (lo:=1079997661) (mid:=1080018368) (hi:=1080038791) (u:=20707) (v:=20423) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713256960=1080007943 :=
  positive_midpoint (a:=24713011200) (b:=24713256960) (c:=24713502720) (lo:=1079997661) (mid:=1080007943) (hi:=1080018368) (u:=10282) (v:=10425) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713134080=1080002870 :=
  positive_midpoint (a:=24713011200) (b:=24713134080) (c:=24713256960) (lo:=1079997661) (mid:=1080002870) (hi:=1080007943) (u:=5209) (v:=5073) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713379840=1080013094 :=
  positive_midpoint (a:=24713256960) (b:=24713379840) (c:=24713502720) (lo:=1080007943) (mid:=1080013094) (hi:=1080018368) (u:=5151) (v:=5274) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713748480=1080028506 :=
  positive_midpoint (a:=24713502720) (b:=24713748480) (c:=24713994240) (lo:=1080018368) (mid:=1080028506) (hi:=1080038791) (u:=10138) (v:=10285) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713625600=1080023448 :=
  positive_midpoint (a:=24713502720) (b:=24713625600) (c:=24713748480) (lo:=1080018368) (mid:=1080023448) (hi:=1080028506) (u:=5080) (v:=5058) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24713871360=1080033601 :=
  positive_midpoint (a:=24713748480) (b:=24713871360) (c:=24713994240) (lo:=1080028506) (mid:=1080033601) (hi:=1080038791) (u:=5095) (v:=5190) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714485760=1080059441 :=
  positive_midpoint (a:=24713994240) (b:=24714485760) (c:=24714977280) (lo:=1080038791) (mid:=1080059441) (hi:=1080080012) (u:=20650) (v:=20571) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714240000=1080049156 :=
  positive_midpoint (a:=24713994240) (b:=24714240000) (c:=24714485760) (lo:=1080038791) (mid:=1080049156) (hi:=1080059441) (u:=10365) (v:=10285) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714117120=1080043948 :=
  positive_midpoint (a:=24713994240) (b:=24714117120) (c:=24714240000) (lo:=1080038791) (mid:=1080043948) (hi:=1080049156) (u:=5157) (v:=5208) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714362880=1080054383 :=
  positive_midpoint (a:=24714240000) (b:=24714362880) (c:=24714485760) (lo:=1080049156) (mid:=1080054383) (hi:=1080059441) (u:=5227) (v:=5058) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714731520=1080069770 :=
  positive_midpoint (a:=24714485760) (b:=24714731520) (c:=24714977280) (lo:=1080059441) (mid:=1080069770) (hi:=1080080012) (u:=10329) (v:=10242) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714608640=1080064578 :=
  positive_midpoint (a:=24714485760) (b:=24714608640) (c:=24714731520) (lo:=1080059441) (mid:=1080064578) (hi:=1080069770) (u:=5137) (v:=5192) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24714854400=1080074858 :=
  positive_midpoint (a:=24714731520) (b:=24714854400) (c:=24714977280) (lo:=1080069770) (mid:=1080074858) (hi:=1080080012) (u:=5088) (v:=5154) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716820480=1080157079 :=
  positive_midpoint (a:=24714977280) (b:=24716820480) (c:=24718663680) (lo:=1080080012) (mid:=1080157079) (hi:=1080234263) (u:=77067) (v:=77184) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715951923=1080120629 :=
  positive_midpoint (a:=24714977280) (b:=24715951923) (c:=24716820480) (lo:=1080080012) (mid:=1080120629) (hi:=1080157079) (u:=40617) (v:=36450) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715468800=1080100499 :=
  positive_midpoint (a:=24714977280) (b:=24715468800) (c:=24715951923) (lo:=1080080012) (mid:=1080100499) (hi:=1080120629) (u:=20487) (v:=20130) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715223040=1080090324 :=
  positive_midpoint (a:=24714977280) (b:=24715223040) (c:=24715468800) (lo:=1080080012) (mid:=1080090324) (hi:=1080100499) (u:=10312) (v:=10175) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715100160=1080085173 :=
  positive_midpoint (a:=24714977280) (b:=24715100160) (c:=24715223040) (lo:=1080080012) (mid:=1080085173) (hi:=1080090324) (u:=5161) (v:=5151) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715345920=1080095369 :=
  positive_midpoint (a:=24715223040) (b:=24715345920) (c:=24715468800) (lo:=1080090324) (mid:=1080095369) (hi:=1080100499) (u:=5045) (v:=5130) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715714560=1080110700 :=
  positive_midpoint (a:=24715468800) (b:=24715714560) (c:=24715951923) (lo:=1080100499) (mid:=1080110700) (hi:=1080120629) (u:=10201) (v:=9929) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715591680=1080105653 :=
  positive_midpoint (a:=24715468800) (b:=24715591680) (c:=24715714560) (lo:=1080100499) (mid:=1080105653) (hi:=1080110700) (u:=5154) (v:=5047) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715837440=1080115822 :=
  positive_midpoint (a:=24715714560) (b:=24715837440) (c:=24715951923) (lo:=1080110700) (mid:=1080115822) (hi:=1080120629) (u:=5122) (v:=4807) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716328960=1080136438 :=
  positive_midpoint (a:=24715951923) (b:=24716328960) (c:=24716820480) (lo:=1080120629) (mid:=1080136438) (hi:=1080157079) (u:=15809) (v:=20641) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716083200=1080126091 :=
  positive_midpoint (a:=24715951923) (b:=24716083200) (c:=24716328960) (lo:=1080120629) (mid:=1080126091) (hi:=1080136438) (u:=5462) (v:=10347) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24715960320=1080120996 :=
  positive_midpoint (a:=24715951923) (b:=24715960320) (c:=24716083200) (lo:=1080120629) (mid:=1080120996) (hi:=1080126091) (u:=367) (v:=5095) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716206080=1080131273 :=
  positive_midpoint (a:=24716083200) (b:=24716206080) (c:=24716328960) (lo:=1080126091) (mid:=1080131273) (hi:=1080136438) (u:=5182) (v:=5165) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716574720=1080146720 :=
  positive_midpoint (a:=24716328960) (b:=24716574720) (c:=24716820480) (lo:=1080136438) (mid:=1080146720) (hi:=1080157079) (u:=10282) (v:=10359) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716451840=1080141589 :=
  positive_midpoint (a:=24716328960) (b:=24716451840) (c:=24716574720) (lo:=1080136438) (mid:=1080141589) (hi:=1080146720) (u:=5151) (v:=5131) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716697600=1080151916 :=
  positive_midpoint (a:=24716574720) (b:=24716697600) (c:=24716820480) (lo:=1080146720) (mid:=1080151916) (hi:=1080157079) (u:=5196) (v:=5163) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717803520=1080198185 :=
  positive_midpoint (a:=24716820480) (b:=24717803520) (c:=24718663680) (lo:=1080157079) (mid:=1080198185) (hi:=1080234263) (u:=41106) (v:=36078) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717312000=1080177548 :=
  positive_midpoint (a:=24716820480) (b:=24717312000) (c:=24717803520) (lo:=1080157079) (mid:=1080177548) (hi:=1080198185) (u:=20469) (v:=20637) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717066240=1080167342 :=
  positive_midpoint (a:=24716820480) (b:=24717066240) (c:=24717312000) (lo:=1080157079) (mid:=1080167342) (hi:=1080177548) (u:=10263) (v:=10206) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24716943360=1080162236 :=
  positive_midpoint (a:=24716820480) (b:=24716943360) (c:=24717066240) (lo:=1080157079) (mid:=1080162236) (hi:=1080167342) (u:=5157) (v:=5106) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717189120=1080172489 :=
  positive_midpoint (a:=24717066240) (b:=24717189120) (c:=24717312000) (lo:=1080167342) (mid:=1080172489) (hi:=1080177548) (u:=5147) (v:=5059) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717557760=1080187876 :=
  positive_midpoint (a:=24717312000) (b:=24717557760) (c:=24717803520) (lo:=1080177548) (mid:=1080187876) (hi:=1080198185) (u:=10328) (v:=10309) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717434880=1080182695 :=
  positive_midpoint (a:=24717312000) (b:=24717434880) (c:=24717557760) (lo:=1080177548) (mid:=1080182695) (hi:=1080187876) (u:=5147) (v:=5181) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717680640=1080193030 :=
  positive_midpoint (a:=24717557760) (b:=24717680640) (c:=24717803520) (lo:=1080187876) (mid:=1080193030) (hi:=1080198185) (u:=5154) (v:=5155) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718295040=1080218726 :=
  positive_midpoint (a:=24717803520) (b:=24718295040) (c:=24718663680) (lo:=1080198185) (mid:=1080218726) (hi:=1080234263) (u:=20541) (v:=15537) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718049280=1080208411 :=
  positive_midpoint (a:=24717803520) (b:=24718049280) (c:=24718295040) (lo:=1080198185) (mid:=1080208411) (hi:=1080218726) (u:=10226) (v:=10315) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24717926400=1080203284 :=
  positive_midpoint (a:=24717803520) (b:=24717926400) (c:=24718049280) (lo:=1080198185) (mid:=1080203284) (hi:=1080208411) (u:=5099) (v:=5127) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718172160=1080213554 :=
  positive_midpoint (a:=24718049280) (b:=24718172160) (c:=24718295040) (lo:=1080208411) (mid:=1080213554) (hi:=1080218726) (u:=5143) (v:=5172) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718417920=1080223893 :=
  positive_midpoint (a:=24718295040) (b:=24718417920) (c:=24718663680) (lo:=1080218726) (mid:=1080223893) (hi:=1080234263) (u:=5167) (v:=10370) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718395678=1080222937 :=
  positive_midpoint (a:=24718295040) (b:=24718395678) (c:=24718417920) (lo:=1080218726) (mid:=1080222937) (hi:=1080223893) (u:=4211) (v:=956) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : Nat.count Nat.Prime 24718540800=1080229046 :=
  positive_midpoint (a:=24718417920) (b:=24718540800) (c:=24718663680) (lo:=1080223893) (mid:=1080229046) (hi:=1080234263) (u:=5153) (v:=5217) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank404671FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24711432249:ℕ).primeCounting=1079931542 := c195 h0 h1
theorem rank404597FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24715951922:ℕ).primeCounting=1080120629 := c232 h0 h1
theorem rank404557FromCounts (h0 : Nat.count Nat.Prime 24690155520=1079042718) (h1 : Nat.count Nat.Prime 25193472000=1100066935) : (24718395677:ℕ).primeCounting=1080222937 := c253 h0 h1
end ConfirmedCensus24690155520To25193472000
