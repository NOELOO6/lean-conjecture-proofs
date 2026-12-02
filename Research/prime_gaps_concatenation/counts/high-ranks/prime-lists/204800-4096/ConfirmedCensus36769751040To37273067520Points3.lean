module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus36769751040To37273067520Boundaries
import ConfirmedCensus36769751040To37273067520Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus36769751040To37273067520
theorem c224 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795432960=1580467104 :=
  positive_midpoint (a:=36791623680) (b:=36795432960) (c:=36798996480) (lo:=1580310186) (mid:=1580467104) (hi:=1580613182) (u:=156918) (v:=146078) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793518454=1580388139 :=
  positive_midpoint (a:=36791623680) (b:=36793518454) (c:=36795432960) (lo:=1580310186) (mid:=1580388139) (hi:=1580467104) (u:=77953) (v:=78965) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792606720=1580350664 :=
  positive_midpoint (a:=36791623680) (b:=36792606720) (c:=36793518454) (lo:=1580310186) (mid:=1580350664) (hi:=1580388139) (u:=40478) (v:=37475) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792115200=1580330366 :=
  positive_midpoint (a:=36791623680) (b:=36792115200) (c:=36792606720) (lo:=1580310186) (mid:=1580330366) (hi:=1580350664) (u:=20180) (v:=20298) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791869440=1580320235 :=
  positive_midpoint (a:=36791623680) (b:=36791869440) (c:=36792115200) (lo:=1580310186) (mid:=1580320235) (hi:=1580330366) (u:=10049) (v:=10131) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791746560=1580315174 :=
  positive_midpoint (a:=36791623680) (b:=36791746560) (c:=36791869440) (lo:=1580310186) (mid:=1580315174) (hi:=1580320235) (u:=4988) (v:=5061) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36791992320=1580325270 :=
  positive_midpoint (a:=36791869440) (b:=36791992320) (c:=36792115200) (lo:=1580320235) (mid:=1580325270) (hi:=1580330366) (u:=5035) (v:=5096) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792360960=1580340520 :=
  positive_midpoint (a:=36792115200) (b:=36792360960) (c:=36792606720) (lo:=1580330366) (mid:=1580340520) (hi:=1580350664) (u:=10154) (v:=10144) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792238080=1580335386 :=
  positive_midpoint (a:=36792115200) (b:=36792238080) (c:=36792360960) (lo:=1580330366) (mid:=1580335386) (hi:=1580340520) (u:=5020) (v:=5134) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792483840=1580345625 :=
  positive_midpoint (a:=36792360960) (b:=36792483840) (c:=36792606720) (lo:=1580340520) (mid:=1580345625) (hi:=1580350664) (u:=5105) (v:=5039) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793098240=1580370928 :=
  positive_midpoint (a:=36792606720) (b:=36793098240) (c:=36793518454) (lo:=1580350664) (mid:=1580370928) (hi:=1580388139) (u:=20264) (v:=17211) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792852480=1580360787 :=
  positive_midpoint (a:=36792606720) (b:=36792852480) (c:=36793098240) (lo:=1580350664) (mid:=1580360787) (hi:=1580370928) (u:=10123) (v:=10141) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792729600=1580355737 :=
  positive_midpoint (a:=36792606720) (b:=36792729600) (c:=36792852480) (lo:=1580350664) (mid:=1580355737) (hi:=1580360787) (u:=5073) (v:=5050) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36792975360=1580365859 :=
  positive_midpoint (a:=36792852480) (b:=36792975360) (c:=36793098240) (lo:=1580360787) (mid:=1580365859) (hi:=1580370928) (u:=5072) (v:=5069) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793344000=1580381131 :=
  positive_midpoint (a:=36793098240) (b:=36793344000) (c:=36793518454) (lo:=1580370928) (mid:=1580381131) (hi:=1580388139) (u:=10203) (v:=7008) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793221120=1580375996 :=
  positive_midpoint (a:=36793098240) (b:=36793221120) (c:=36793344000) (lo:=1580370928) (mid:=1580375996) (hi:=1580381131) (u:=5068) (v:=5135) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793466880=1580386022 :=
  positive_midpoint (a:=36793344000) (b:=36793466880) (c:=36793518454) (lo:=1580381131) (mid:=1580386022) (hi:=1580388139) (u:=4891) (v:=2117) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794449920=1580426547 :=
  positive_midpoint (a:=36793518454) (b:=36794449920) (c:=36795432960) (lo:=1580388139) (mid:=1580426547) (hi:=1580467104) (u:=38408) (v:=40557) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793958400=1580406220 :=
  positive_midpoint (a:=36793518454) (b:=36793958400) (c:=36794449920) (lo:=1580388139) (mid:=1580406220) (hi:=1580426547) (u:=18081) (v:=20327) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793712640=1580396130 :=
  positive_midpoint (a:=36793518454) (b:=36793712640) (c:=36793958400) (lo:=1580388139) (mid:=1580396130) (hi:=1580406220) (u:=7991) (v:=10090) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793589760=1580391125 :=
  positive_midpoint (a:=36793518454) (b:=36793589760) (c:=36793712640) (lo:=1580388139) (mid:=1580391125) (hi:=1580396130) (u:=2986) (v:=5005) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36793835520=1580401162 :=
  positive_midpoint (a:=36793712640) (b:=36793835520) (c:=36793958400) (lo:=1580396130) (mid:=1580401162) (hi:=1580406220) (u:=5032) (v:=5058) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794204160=1580416371 :=
  positive_midpoint (a:=36793958400) (b:=36794204160) (c:=36794449920) (lo:=1580406220) (mid:=1580416371) (hi:=1580426547) (u:=10151) (v:=10176) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794081280=1580411304 :=
  positive_midpoint (a:=36793958400) (b:=36794081280) (c:=36794204160) (lo:=1580406220) (mid:=1580411304) (hi:=1580416371) (u:=5084) (v:=5067) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794327040=1580421503 :=
  positive_midpoint (a:=36794204160) (b:=36794327040) (c:=36794449920) (lo:=1580416371) (mid:=1580421503) (hi:=1580426547) (u:=5132) (v:=5044) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794941440=1580446818 :=
  positive_midpoint (a:=36794449920) (b:=36794941440) (c:=36795432960) (lo:=1580426547) (mid:=1580446818) (hi:=1580467104) (u:=20271) (v:=20286) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794695680=1580436690 :=
  positive_midpoint (a:=36794449920) (b:=36794695680) (c:=36794941440) (lo:=1580426547) (mid:=1580436690) (hi:=1580446818) (u:=10143) (v:=10128) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794572800=1580431665 :=
  positive_midpoint (a:=36794449920) (b:=36794572800) (c:=36794695680) (lo:=1580426547) (mid:=1580431665) (hi:=1580436690) (u:=5118) (v:=5025) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36794818560=1580441808 :=
  positive_midpoint (a:=36794695680) (b:=36794818560) (c:=36794941440) (lo:=1580436690) (mid:=1580441808) (hi:=1580446818) (u:=5118) (v:=5010) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795187200=1580456921 :=
  positive_midpoint (a:=36794941440) (b:=36795187200) (c:=36795432960) (lo:=1580446818) (mid:=1580456921) (hi:=1580467104) (u:=10103) (v:=10183) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795064320=1580451862 :=
  positive_midpoint (a:=36794941440) (b:=36795064320) (c:=36795187200) (lo:=1580446818) (mid:=1580451862) (hi:=1580456921) (u:=5044) (v:=5059) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795310080=1580461975 :=
  positive_midpoint (a:=36795187200) (b:=36795310080) (c:=36795432960) (lo:=1580456921) (mid:=1580461975) (hi:=1580467104) (u:=5054) (v:=5129) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797153280=1580537882 :=
  positive_midpoint (a:=36795432960) (b:=36797153280) (c:=36798996480) (lo:=1580467104) (mid:=1580537882) (hi:=1580613182) (u:=70778) (v:=75300) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796170240=1580497498 :=
  positive_midpoint (a:=36795432960) (b:=36796170240) (c:=36797153280) (lo:=1580467104) (mid:=1580497498) (hi:=1580537882) (u:=30394) (v:=40384) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795801600=1580482370 :=
  positive_midpoint (a:=36795432960) (b:=36795801600) (c:=36796170240) (lo:=1580467104) (mid:=1580482370) (hi:=1580497498) (u:=15266) (v:=15128) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795678720=1580477269 :=
  positive_midpoint (a:=36795432960) (b:=36795678720) (c:=36795801600) (lo:=1580467104) (mid:=1580477269) (hi:=1580482370) (u:=10165) (v:=5101) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795555840=1580472176 :=
  positive_midpoint (a:=36795432960) (b:=36795555840) (c:=36795678720) (lo:=1580467104) (mid:=1580472176) (hi:=1580477269) (u:=5072) (v:=5093) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795684603=1580477500 :=
  positive_midpoint (a:=36795678720) (b:=36795684603) (c:=36795801600) (lo:=1580477269) (mid:=1580477500) (hi:=1580482370) (u:=231) (v:=4870) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795955389=1580488678 :=
  positive_midpoint (a:=36795801600) (b:=36795955389) (c:=36796170240) (lo:=1580482370) (mid:=1580488678) (hi:=1580497498) (u:=6308) (v:=8820) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36795924480=1580487400 :=
  positive_midpoint (a:=36795801600) (b:=36795924480) (c:=36795955389) (lo:=1580482370) (mid:=1580487400) (hi:=1580488678) (u:=5030) (v:=1278) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796047360=1580492477 :=
  positive_midpoint (a:=36795955389) (b:=36796047360) (c:=36796170240) (lo:=1580488678) (mid:=1580492477) (hi:=1580497498) (u:=3799) (v:=5021) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796661760=1580517645 :=
  positive_midpoint (a:=36796170240) (b:=36796661760) (c:=36797153280) (lo:=1580497498) (mid:=1580517645) (hi:=1580537882) (u:=20147) (v:=20237) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796416000=1580507553 :=
  positive_midpoint (a:=36796170240) (b:=36796416000) (c:=36796661760) (lo:=1580497498) (mid:=1580507553) (hi:=1580517645) (u:=10055) (v:=10092) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796293120=1580502487 :=
  positive_midpoint (a:=36796170240) (b:=36796293120) (c:=36796416000) (lo:=1580497498) (mid:=1580502487) (hi:=1580507553) (u:=4989) (v:=5066) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796538880=1580512544 :=
  positive_midpoint (a:=36796416000) (b:=36796538880) (c:=36796661760) (lo:=1580507553) (mid:=1580512544) (hi:=1580517645) (u:=4991) (v:=5101) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796907520=1580527761 :=
  positive_midpoint (a:=36796661760) (b:=36796907520) (c:=36797153280) (lo:=1580517645) (mid:=1580527761) (hi:=1580537882) (u:=10116) (v:=10121) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36796784640=1580522666 :=
  positive_midpoint (a:=36796661760) (b:=36796784640) (c:=36796907520) (lo:=1580517645) (mid:=1580522666) (hi:=1580527761) (u:=5021) (v:=5095) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797030400=1580532803 :=
  positive_midpoint (a:=36796907520) (b:=36797030400) (c:=36797153280) (lo:=1580527761) (mid:=1580532803) (hi:=1580537882) (u:=5042) (v:=5079) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798121824=1580577466 :=
  positive_midpoint (a:=36797153280) (b:=36798121824) (c:=36798996480) (lo:=1580537882) (mid:=1580577466) (hi:=1580613182) (u:=39584) (v:=35716) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797644800=1580558066 :=
  positive_midpoint (a:=36797153280) (b:=36797644800) (c:=36798121824) (lo:=1580537882) (mid:=1580558066) (hi:=1580577466) (u:=20184) (v:=19400) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797399040=1580547969 :=
  positive_midpoint (a:=36797153280) (b:=36797399040) (c:=36797644800) (lo:=1580537882) (mid:=1580547969) (hi:=1580558066) (u:=10087) (v:=10097) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797276160=1580542915 :=
  positive_midpoint (a:=36797153280) (b:=36797276160) (c:=36797399040) (lo:=1580537882) (mid:=1580542915) (hi:=1580547969) (u:=5033) (v:=5054) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797521920=1580552996 :=
  positive_midpoint (a:=36797399040) (b:=36797521920) (c:=36797644800) (lo:=1580547969) (mid:=1580552996) (hi:=1580558066) (u:=5027) (v:=5070) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797890560=1580568068 :=
  positive_midpoint (a:=36797644800) (b:=36797890560) (c:=36798121824) (lo:=1580558066) (mid:=1580568068) (hi:=1580577466) (u:=10002) (v:=9398) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36797767680=1580563072 :=
  positive_midpoint (a:=36797644800) (b:=36797767680) (c:=36797890560) (lo:=1580558066) (mid:=1580563072) (hi:=1580568068) (u:=5006) (v:=4996) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798013440=1580573089 :=
  positive_midpoint (a:=36797890560) (b:=36798013440) (c:=36798121824) (lo:=1580568068) (mid:=1580573089) (hi:=1580577466) (u:=5021) (v:=4377) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798504960=1580593096 :=
  positive_midpoint (a:=36798121824) (b:=36798504960) (c:=36798996480) (lo:=1580577466) (mid:=1580593096) (hi:=1580613182) (u:=15630) (v:=20086) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798259200=1580583190 :=
  positive_midpoint (a:=36798121824) (b:=36798259200) (c:=36798504960) (lo:=1580577466) (mid:=1580583190) (hi:=1580593096) (u:=5724) (v:=9906) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798136320=1580578083 :=
  positive_midpoint (a:=36798121824) (b:=36798136320) (c:=36798259200) (lo:=1580577466) (mid:=1580578083) (hi:=1580583190) (u:=617) (v:=5107) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798382080=1580588113 :=
  positive_midpoint (a:=36798259200) (b:=36798382080) (c:=36798504960) (lo:=1580583190) (mid:=1580588113) (hi:=1580593096) (u:=4923) (v:=4983) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798750720=1580603175 :=
  positive_midpoint (a:=36798504960) (b:=36798750720) (c:=36798996480) (lo:=1580593096) (mid:=1580603175) (hi:=1580613182) (u:=10079) (v:=10007) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798627840=1580598143 :=
  positive_midpoint (a:=36798504960) (b:=36798627840) (c:=36798750720) (lo:=1580593096) (mid:=1580598143) (hi:=1580603175) (u:=5047) (v:=5032) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : Nat.count Nat.Prime 36798873600=1580608196 :=
  positive_midpoint (a:=36798750720) (b:=36798873600) (c:=36798996480) (lo:=1580603175) (mid:=1580608196) (hi:=1580613182) (u:=5021) (v:=4986) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank271787FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36793518453:ℕ).primeCounting=1580388139 := c208 h0 h1
theorem rank271771FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36795684602:ℕ).primeCounting=1580477500 := c227 h0 h1
theorem rank271769FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36795955388:ℕ).primeCounting=1580488678 := c230 h0 h1
theorem rank271753FromCounts (h0 : Nat.count Nat.Prime 36769751040=1579410911) (h1 : Nat.count Nat.Prime 37273067520=1600093325) : (36798121823:ℕ).primeCounting=1580577466 := c248 h0 h1
end ConfirmedCensus36769751040To37273067520
