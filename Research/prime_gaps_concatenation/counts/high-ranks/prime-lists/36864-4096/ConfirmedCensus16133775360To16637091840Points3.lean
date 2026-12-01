module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c224 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154384220=719368915 :=
  positive_midpoint (a:=16151461950) (b:=16154384220) (c:=16157122560) (lo:=719244681) (mid:=719368915) (hi:=719485522) (u:=124234) (v:=116607) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153027320=719311350 :=
  positive_midpoint (a:=16151461950) (b:=16153027320) (c:=16154384220) (lo:=719244681) (mid:=719311350) (hi:=719368915) (u:=66669) (v:=57565) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152192418=719275704 :=
  positive_midpoint (a:=16151461950) (b:=16152192418) (c:=16153027320) (lo:=719244681) (mid:=719275704) (hi:=719311350) (u:=31023) (v:=35646) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151838720=719260607 :=
  positive_midpoint (a:=16151461950) (b:=16151838720) (c:=16152192418) (lo:=719244681) (mid:=719260607) (hi:=719275704) (u:=15926) (v:=15097) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151592960=719250209 :=
  positive_midpoint (a:=16151461950) (b:=16151592960) (c:=16151838720) (lo:=719244681) (mid:=719250209) (hi:=719260607) (u:=5528) (v:=10398) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151470080=719245030 :=
  positive_midpoint (a:=16151461950) (b:=16151470080) (c:=16151592960) (lo:=719244681) (mid:=719245030) (hi:=719250209) (u:=349) (v:=5179) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151715840=719255407 :=
  positive_midpoint (a:=16151592960) (b:=16151715840) (c:=16151838720) (lo:=719250209) (mid:=719255407) (hi:=719260607) (u:=5198) (v:=5200) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152035884=719269055 :=
  positive_midpoint (a:=16151838720) (b:=16152035884) (c:=16152192418) (lo:=719260607) (mid:=719269055) (hi:=719275704) (u:=8448) (v:=6649) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16151961600=719265818 :=
  positive_midpoint (a:=16151838720) (b:=16151961600) (c:=16152035884) (lo:=719260607) (mid:=719265818) (hi:=719269055) (u:=5211) (v:=3237) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152084480=719271108 :=
  positive_midpoint (a:=16152035884) (b:=16152084480) (c:=16152192418) (lo:=719269055) (mid:=719271108) (hi:=719275704) (u:=2053) (v:=4596) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152576000=719291996 :=
  positive_midpoint (a:=16152192418) (b:=16152576000) (c:=16153027320) (lo:=719275704) (mid:=719291996) (hi:=719311350) (u:=16292) (v:=19354) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152330240=719281508 :=
  positive_midpoint (a:=16152192418) (b:=16152330240) (c:=16152576000) (lo:=719275704) (mid:=719281508) (hi:=719291996) (u:=5804) (v:=10488) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152207360=719276320 :=
  positive_midpoint (a:=16152192418) (b:=16152207360) (c:=16152330240) (lo:=719275704) (mid:=719276320) (hi:=719281508) (u:=616) (v:=5188) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152453120=719286746 :=
  positive_midpoint (a:=16152330240) (b:=16152453120) (c:=16152576000) (lo:=719281508) (mid:=719286746) (hi:=719291996) (u:=5238) (v:=5250) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152821760=719302555 :=
  positive_midpoint (a:=16152576000) (b:=16152821760) (c:=16153027320) (lo:=719291996) (mid:=719302555) (hi:=719311350) (u:=10559) (v:=8795) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152698880=719297289 :=
  positive_midpoint (a:=16152576000) (b:=16152698880) (c:=16152821760) (lo:=719291996) (mid:=719297289) (hi:=719302555) (u:=5293) (v:=5266) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16152944640=719307849 :=
  positive_midpoint (a:=16152821760) (b:=16152944640) (c:=16153027320) (lo:=719302555) (mid:=719307849) (hi:=719311350) (u:=5294) (v:=3501) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153601365=719335681 :=
  positive_midpoint (a:=16153027320) (b:=16153601365) (c:=16154384220) (lo:=719311350) (mid:=719335681) (hi:=719368915) (u:=24331) (v:=33234) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153340431=719324650 :=
  positive_midpoint (a:=16153027320) (b:=16153340431) (c:=16153601365) (lo:=719311350) (mid:=719324650) (hi:=719335681) (u:=13300) (v:=11031) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153190400=719318278 :=
  positive_midpoint (a:=16153027320) (b:=16153190400) (c:=16153340431) (lo:=719311350) (mid:=719318278) (hi:=719324650) (u:=6928) (v:=6372) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153067520=719313039 :=
  positive_midpoint (a:=16153027320) (b:=16153067520) (c:=16153190400) (lo:=719311350) (mid:=719313039) (hi:=719318278) (u:=1689) (v:=5239) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153313280=719323511 :=
  positive_midpoint (a:=16153190400) (b:=16153313280) (c:=16153340431) (lo:=719318278) (mid:=719323511) (hi:=719324650) (u:=5233) (v:=1139) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153496990=719331250 :=
  positive_midpoint (a:=16153340431) (b:=16153496990) (c:=16153601365) (lo:=719324650) (mid:=719331250) (hi:=719335681) (u:=6600) (v:=4431) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153436160=719328699 :=
  positive_midpoint (a:=16153340431) (b:=16153436160) (c:=16153496990) (lo:=719324650) (mid:=719328699) (hi:=719331250) (u:=4049) (v:=2551) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153559040=719333887 :=
  positive_midpoint (a:=16153496990) (b:=16153559040) (c:=16153601365) (lo:=719331250) (mid:=719333887) (hi:=719335681) (u:=2637) (v:=1794) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154050560=719354806 :=
  positive_midpoint (a:=16153601365) (b:=16154050560) (c:=16154384220) (lo:=719335681) (mid:=719354806) (hi:=719368915) (u:=19125) (v:=14109) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153804800=719344298 :=
  positive_midpoint (a:=16153601365) (b:=16153804800) (c:=16154050560) (lo:=719335681) (mid:=719344298) (hi:=719354806) (u:=8617) (v:=10508) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153681920=719339070 :=
  positive_midpoint (a:=16153601365) (b:=16153681920) (c:=16153804800) (lo:=719335681) (mid:=719339070) (hi:=719344298) (u:=3389) (v:=5228) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16153927680=719349553 :=
  positive_midpoint (a:=16153804800) (b:=16153927680) (c:=16154050560) (lo:=719344298) (mid:=719349553) (hi:=719354806) (u:=5255) (v:=5253) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154227643=719362291 :=
  positive_midpoint (a:=16154050560) (b:=16154227643) (c:=16154384220) (lo:=719354806) (mid:=719362291) (hi:=719368915) (u:=7485) (v:=6624) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154173440=719360034 :=
  positive_midpoint (a:=16154050560) (b:=16154173440) (c:=16154227643) (lo:=719354806) (mid:=719360034) (hi:=719362291) (u:=5228) (v:=2257) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154296320=719365201 :=
  positive_midpoint (a:=16154227643) (b:=16154296320) (c:=16154384220) (lo:=719362291) (mid:=719365201) (hi:=719368915) (u:=2910) (v:=3714) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155636945=719422385 :=
  positive_midpoint (a:=16154384220) (b:=16155636945) (c:=16157122560) (lo:=719368915) (mid:=719422385) (hi:=719485522) (u:=53470) (v:=63137) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154910720=719391447 :=
  positive_midpoint (a:=16154384220) (b:=16154910720) (c:=16155636945) (lo:=719368915) (mid:=719391447) (hi:=719422385) (u:=22532) (v:=30938) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154664960=719380902 :=
  positive_midpoint (a:=16154384220) (b:=16154664960) (c:=16154910720) (lo:=719368915) (mid:=719380902) (hi:=719391447) (u:=11987) (v:=10545) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154542080=719375658 :=
  positive_midpoint (a:=16154384220) (b:=16154542080) (c:=16154664960) (lo:=719368915) (mid:=719375658) (hi:=719380902) (u:=6743) (v:=5244) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154419200=719370445 :=
  positive_midpoint (a:=16154384220) (b:=16154419200) (c:=16154542080) (lo:=719368915) (mid:=719370445) (hi:=719375658) (u:=1530) (v:=5213) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154592994=719377841 :=
  positive_midpoint (a:=16154542080) (b:=16154592994) (c:=16154664960) (lo:=719375658) (mid:=719377841) (hi:=719380902) (u:=2183) (v:=3061) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154853969=719388943 :=
  positive_midpoint (a:=16154664960) (b:=16154853969) (c:=16154910720) (lo:=719380902) (mid:=719388943) (hi:=719391447) (u:=8041) (v:=2504) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154787840=719386114 :=
  positive_midpoint (a:=16154664960) (b:=16154787840) (c:=16154853969) (lo:=719380902) (mid:=719386114) (hi:=719388943) (u:=5212) (v:=2829) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16154906165=719391234 :=
  positive_midpoint (a:=16154853969) (b:=16154906165) (c:=16154910720) (lo:=719388943) (mid:=719391234) (hi:=719391447) (u:=2291) (v:=213) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155279360=719407188 :=
  positive_midpoint (a:=16154910720) (b:=16155279360) (c:=16155636945) (lo:=719391447) (mid:=719407188) (hi:=719422385) (u:=15741) (v:=15197) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155156480=719401958 :=
  positive_midpoint (a:=16154910720) (b:=16155156480) (c:=16155279360) (lo:=719391447) (mid:=719401958) (hi:=719407188) (u:=10511) (v:=5230) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155033600=719396746 :=
  positive_midpoint (a:=16154910720) (b:=16155033600) (c:=16155156480) (lo:=719391447) (mid:=719396746) (hi:=719401958) (u:=5299) (v:=5212) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155167150=719402417 :=
  positive_midpoint (a:=16155156480) (b:=16155167150) (c:=16155279360) (lo:=719401958) (mid:=719402417) (hi:=719407188) (u:=459) (v:=4771) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155402240=719412352 :=
  positive_midpoint (a:=16155279360) (b:=16155402240) (c:=16155636945) (lo:=719407188) (mid:=719412352) (hi:=719422385) (u:=5164) (v:=10033) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155323745=719409038 :=
  positive_midpoint (a:=16155279360) (b:=16155323745) (c:=16155402240) (lo:=719407188) (mid:=719409038) (hi:=719412352) (u:=1850) (v:=3314) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155525120=719417579 :=
  positive_midpoint (a:=16155402240) (b:=16155525120) (c:=16155636945) (lo:=719412352) (mid:=719417579) (hi:=719422385) (u:=5227) (v:=4806) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156385280=719454260 :=
  positive_midpoint (a:=16155636945) (b:=16156385280) (c:=16157122560) (lo:=719422385) (mid:=719454260) (hi:=719485522) (u:=31875) (v:=31262) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155893760=719433326 :=
  positive_midpoint (a:=16155636945) (b:=16155893760) (c:=16156385280) (lo:=719422385) (mid:=719433326) (hi:=719454260) (u:=10941) (v:=20934) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155770880=719428099 :=
  positive_midpoint (a:=16155636945) (b:=16155770880) (c:=16155893760) (lo:=719422385) (mid:=719428099) (hi:=719433326) (u:=5714) (v:=5227) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155648000=719422882 :=
  positive_midpoint (a:=16155636945) (b:=16155648000) (c:=16155770880) (lo:=719422385) (mid:=719422882) (hi:=719428099) (u:=497) (v:=5217) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16155845751=719431262 :=
  positive_midpoint (a:=16155770880) (b:=16155845751) (c:=16155893760) (lo:=719428099) (mid:=719431262) (hi:=719433326) (u:=3163) (v:=2064) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156139520=719443777 :=
  positive_midpoint (a:=16155893760) (b:=16156139520) (c:=16156385280) (lo:=719433326) (mid:=719443777) (hi:=719454260) (u:=10451) (v:=10483) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156016640=719438523 :=
  positive_midpoint (a:=16155893760) (b:=16156016640) (c:=16156139520) (lo:=719433326) (mid:=719438523) (hi:=719443777) (u:=5197) (v:=5254) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156262400=719449016 :=
  positive_midpoint (a:=16156139520) (b:=16156262400) (c:=16156385280) (lo:=719443777) (mid:=719449016) (hi:=719454260) (u:=5239) (v:=5244) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156753920=719469870 :=
  positive_midpoint (a:=16156385280) (b:=16156753920) (c:=16157122560) (lo:=719454260) (mid:=719469870) (hi:=719485522) (u:=15610) (v:=15652) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156628823=719464507 :=
  positive_midpoint (a:=16156385280) (b:=16156628823) (c:=16156753920) (lo:=719454260) (mid:=719464507) (hi:=719469870) (u:=10247) (v:=5363) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156508160=719459461 :=
  positive_midpoint (a:=16156385280) (b:=16156508160) (c:=16156628823) (lo:=719454260) (mid:=719459461) (hi:=719464507) (u:=5201) (v:=5046) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156631040=719464592 :=
  positive_midpoint (a:=16156628823) (b:=16156631040) (c:=16156753920) (lo:=719464507) (mid:=719464592) (hi:=719469870) (u:=85) (v:=5278) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156942073=719477781 :=
  positive_midpoint (a:=16156753920) (b:=16156942073) (c:=16157122560) (lo:=719469870) (mid:=719477781) (hi:=719485522) (u:=7911) (v:=7741) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156876800=719475038 :=
  positive_midpoint (a:=16156753920) (b:=16156876800) (c:=16156942073) (lo:=719469870) (mid:=719475038) (hi:=719477781) (u:=5168) (v:=2743) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16156999680=719480257 :=
  positive_midpoint (a:=16156942073) (b:=16156999680) (c:=16157122560) (lo:=719477781) (mid:=719480257) (hi:=719485522) (u:=2476) (v:=5265) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank619139FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16151461949:ℕ).primeCounting=719244681 := c192 h0 h1
theorem rank619117FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16152035883:ℕ).primeCounting=719269055 := c198 h0 h1
theorem rank619111FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16152192417:ℕ).primeCounting=719275704 := c200 h0 h1
theorem rank619079FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16153027319:ℕ).primeCounting=719311350 := c208 h0 h1
theorem rank619067FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16153340430:ℕ).primeCounting=719324650 := c212 h0 h1
theorem rank619061FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16153496989:ℕ).primeCounting=719331250 := c214 h0 h1
theorem rank619057FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16153601364:ℕ).primeCounting=719335681 := c216 h0 h1
theorem rank619033FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16154227642:ℕ).primeCounting=719362291 := c222 h0 h1
theorem rank619027FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16154384219:ℕ).primeCounting=719368915 := c224 h0 h1
theorem rank619019FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16154592993:ℕ).primeCounting=719377841 := c227 h0 h1
theorem rank619009FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16154853968:ℕ).primeCounting=719388943 := c230 h0 h1
theorem rank619007FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16154906164:ℕ).primeCounting=719391234 := c231 h0 h1
theorem rank618997FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16155167149:ℕ).primeCounting=719402417 := c235 h0 h1
theorem rank618991FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16155323744:ℕ).primeCounting=719409038 := c237 h0 h1
theorem rank618979FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16155636944:ℕ).primeCounting=719422385 := c240 h0 h1
theorem rank618971FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16155845750:ℕ).primeCounting=719431262 := c243 h0 h1
theorem rank618941FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16156628822:ℕ).primeCounting=719464507 := c250 h0 h1
theorem rank618929FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16156942072:ℕ).primeCounting=719477781 := c254 h0 h1
end ConfirmedCensus16133775360To16637091840
