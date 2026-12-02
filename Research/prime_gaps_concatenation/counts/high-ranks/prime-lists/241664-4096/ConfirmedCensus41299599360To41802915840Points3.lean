module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41299599360To41802915840Boundaries
import ConfirmedCensus41299599360To41802915840Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41299599360To41802915840
theorem c224 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325772800=1766224419 :=
  positive_midpoint (a:=41322086400) (b:=41325772800) (c:=41329336320) (lo:=1766073425) (mid:=1766224419) (hi:=1766370104) (u:=150994) (v:=145685) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323929600=1766148762 :=
  positive_midpoint (a:=41322086400) (b:=41323929600) (c:=41325772800) (lo:=1766073425) (mid:=1766148762) (hi:=1766224419) (u:=75337) (v:=75657) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323069440=1766113619 :=
  positive_midpoint (a:=41322086400) (b:=41323069440) (c:=41323929600) (lo:=1766073425) (mid:=1766113619) (hi:=1766148762) (u:=40194) (v:=35143) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322577920=1766093565 :=
  positive_midpoint (a:=41322086400) (b:=41322577920) (c:=41323069440) (lo:=1766073425) (mid:=1766093565) (hi:=1766113619) (u:=20140) (v:=20054) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322332160=1766083528 :=
  positive_midpoint (a:=41322086400) (b:=41322332160) (c:=41322577920) (lo:=1766073425) (mid:=1766083528) (hi:=1766093565) (u:=10103) (v:=10037) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322209280=1766078432 :=
  positive_midpoint (a:=41322086400) (b:=41322209280) (c:=41322332160) (lo:=1766073425) (mid:=1766078432) (hi:=1766083528) (u:=5007) (v:=5096) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322455040=1766088539 :=
  positive_midpoint (a:=41322332160) (b:=41322455040) (c:=41322577920) (lo:=1766083528) (mid:=1766088539) (hi:=1766093565) (u:=5011) (v:=5026) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322823680=1766103673 :=
  positive_midpoint (a:=41322577920) (b:=41322823680) (c:=41323069440) (lo:=1766093565) (mid:=1766103673) (hi:=1766113619) (u:=10108) (v:=9946) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322700800=1766098588 :=
  positive_midpoint (a:=41322577920) (b:=41322700800) (c:=41322823680) (lo:=1766093565) (mid:=1766098588) (hi:=1766103673) (u:=5023) (v:=5085) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41322946560=1766108613 :=
  positive_midpoint (a:=41322823680) (b:=41322946560) (c:=41323069440) (lo:=1766103673) (mid:=1766108613) (hi:=1766113619) (u:=4940) (v:=5006) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323509358=1766131598 :=
  positive_midpoint (a:=41323069440) (b:=41323509358) (c:=41323929600) (lo:=1766113619) (mid:=1766131598) (hi:=1766148762) (u:=17979) (v:=17164) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323315200=1766123687 :=
  positive_midpoint (a:=41323069440) (b:=41323315200) (c:=41323509358) (lo:=1766113619) (mid:=1766123687) (hi:=1766131598) (u:=10068) (v:=7911) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323192320=1766118657 :=
  positive_midpoint (a:=41323069440) (b:=41323192320) (c:=41323315200) (lo:=1766113619) (mid:=1766118657) (hi:=1766123687) (u:=5038) (v:=5030) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323438080=1766128695 :=
  positive_midpoint (a:=41323315200) (b:=41323438080) (c:=41323509358) (lo:=1766123687) (mid:=1766128695) (hi:=1766131598) (u:=5008) (v:=2903) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323683840=1766138822 :=
  positive_midpoint (a:=41323509358) (b:=41323683840) (c:=41323929600) (lo:=1766131598) (mid:=1766138822) (hi:=1766148762) (u:=7224) (v:=9940) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323560960=1766133792 :=
  positive_midpoint (a:=41323509358) (b:=41323560960) (c:=41323683840) (lo:=1766131598) (mid:=1766133792) (hi:=1766138822) (u:=2194) (v:=5030) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41323806720=1766143831 :=
  positive_midpoint (a:=41323683840) (b:=41323806720) (c:=41323929600) (lo:=1766138822) (mid:=1766143831) (hi:=1766148762) (u:=5009) (v:=4931) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324912640=1766189136 :=
  positive_midpoint (a:=41323929600) (b:=41324912640) (c:=41325772800) (lo:=1766148762) (mid:=1766189136) (hi:=1766224419) (u:=40374) (v:=35283) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324421120=1766168900 :=
  positive_midpoint (a:=41323929600) (b:=41324421120) (c:=41324912640) (lo:=1766148762) (mid:=1766168900) (hi:=1766189136) (u:=20138) (v:=20236) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324175360=1766158806 :=
  positive_midpoint (a:=41323929600) (b:=41324175360) (c:=41324421120) (lo:=1766148762) (mid:=1766158806) (hi:=1766168900) (u:=10044) (v:=10094) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324052480=1766153839 :=
  positive_midpoint (a:=41323929600) (b:=41324052480) (c:=41324175360) (lo:=1766148762) (mid:=1766153839) (hi:=1766158806) (u:=5077) (v:=4967) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324298240=1766163899 :=
  positive_midpoint (a:=41324175360) (b:=41324298240) (c:=41324421120) (lo:=1766158806) (mid:=1766163899) (hi:=1766168900) (u:=5093) (v:=5001) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324666880=1766179063 :=
  positive_midpoint (a:=41324421120) (b:=41324666880) (c:=41324912640) (lo:=1766168900) (mid:=1766179063) (hi:=1766189136) (u:=10163) (v:=10073) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324544000=1766173963 :=
  positive_midpoint (a:=41324421120) (b:=41324544000) (c:=41324666880) (lo:=1766168900) (mid:=1766173963) (hi:=1766179063) (u:=5063) (v:=5100) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41324789760=1766184114 :=
  positive_midpoint (a:=41324666880) (b:=41324789760) (c:=41324912640) (lo:=1766179063) (mid:=1766184114) (hi:=1766189136) (u:=5051) (v:=5022) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325404160=1766209297 :=
  positive_midpoint (a:=41324912640) (b:=41325404160) (c:=41325772800) (lo:=1766189136) (mid:=1766209297) (hi:=1766224419) (u:=20161) (v:=15122) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325158400=1766199195 :=
  positive_midpoint (a:=41324912640) (b:=41325158400) (c:=41325404160) (lo:=1766189136) (mid:=1766199195) (hi:=1766209297) (u:=10059) (v:=10102) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325035520=1766194129 :=
  positive_midpoint (a:=41324912640) (b:=41325035520) (c:=41325158400) (lo:=1766189136) (mid:=1766194129) (hi:=1766199195) (u:=4993) (v:=5066) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325281280=1766204165 :=
  positive_midpoint (a:=41325158400) (b:=41325281280) (c:=41325404160) (lo:=1766199195) (mid:=1766204165) (hi:=1766209297) (u:=4970) (v:=5132) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325558619=1766215675 :=
  positive_midpoint (a:=41325404160) (b:=41325558619) (c:=41325772800) (lo:=1766209297) (mid:=1766215675) (hi:=1766224419) (u:=6378) (v:=8744) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325527040=1766214336 :=
  positive_midpoint (a:=41325404160) (b:=41325527040) (c:=41325558619) (lo:=1766209297) (mid:=1766214336) (hi:=1766215675) (u:=5039) (v:=1339) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325649920=1766219372 :=
  positive_midpoint (a:=41325558619) (b:=41325649920) (c:=41325772800) (lo:=1766215675) (mid:=1766219372) (hi:=1766224419) (u:=3697) (v:=5047) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327493120=1766294937 :=
  positive_midpoint (a:=41325772800) (b:=41327493120) (c:=41329336320) (lo:=1766224419) (mid:=1766294937) (hi:=1766370104) (u:=70518) (v:=75167) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326632960=1766259782 :=
  positive_midpoint (a:=41325772800) (b:=41326632960) (c:=41327493120) (lo:=1766224419) (mid:=1766259782) (hi:=1766294937) (u:=35363) (v:=35155) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326141440=1766239568 :=
  positive_midpoint (a:=41325772800) (b:=41326141440) (c:=41326632960) (lo:=1766224419) (mid:=1766239568) (hi:=1766259782) (u:=15149) (v:=20214) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325900182=1766229614 :=
  positive_midpoint (a:=41325772800) (b:=41325900182) (c:=41326141440) (lo:=1766224419) (mid:=1766229614) (hi:=1766239568) (u:=5195) (v:=9954) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41325895680=1766229431 :=
  positive_midpoint (a:=41325772800) (b:=41325895680) (c:=41325900182) (lo:=1766224419) (mid:=1766229431) (hi:=1766229614) (u:=5012) (v:=183) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326018560=1766234550 :=
  positive_midpoint (a:=41325900182) (b:=41326018560) (c:=41326141440) (lo:=1766229614) (mid:=1766234550) (hi:=1766239568) (u:=4936) (v:=5018) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326387200=1766249649 :=
  positive_midpoint (a:=41326141440) (b:=41326387200) (c:=41326632960) (lo:=1766239568) (mid:=1766249649) (hi:=1766259782) (u:=10081) (v:=10133) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326264320=1766244586 :=
  positive_midpoint (a:=41326141440) (b:=41326264320) (c:=41326387200) (lo:=1766239568) (mid:=1766244586) (hi:=1766249649) (u:=5018) (v:=5063) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326510080=1766254714 :=
  positive_midpoint (a:=41326387200) (b:=41326510080) (c:=41326632960) (lo:=1766249649) (mid:=1766254714) (hi:=1766259782) (u:=5065) (v:=5068) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327001600=1766274818 :=
  positive_midpoint (a:=41326632960) (b:=41327001600) (c:=41327493120) (lo:=1766259782) (mid:=1766274818) (hi:=1766294937) (u:=15036) (v:=20119) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326878720=1766269712 :=
  positive_midpoint (a:=41326632960) (b:=41326878720) (c:=41327001600) (lo:=1766259782) (mid:=1766269712) (hi:=1766274818) (u:=9930) (v:=5106) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326755840=1766264726 :=
  positive_midpoint (a:=41326632960) (b:=41326755840) (c:=41326878720) (lo:=1766259782) (mid:=1766264726) (hi:=1766269712) (u:=4944) (v:=4986) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41326924905=1766271645 :=
  positive_midpoint (a:=41326878720) (b:=41326924905) (c:=41327001600) (lo:=1766269712) (mid:=1766271645) (hi:=1766274818) (u:=1933) (v:=3173) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327247360=1766284894 :=
  positive_midpoint (a:=41327001600) (b:=41327247360) (c:=41327493120) (lo:=1766274818) (mid:=1766284894) (hi:=1766294937) (u:=10076) (v:=10043) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327124480=1766279856 :=
  positive_midpoint (a:=41327001600) (b:=41327124480) (c:=41327247360) (lo:=1766274818) (mid:=1766279856) (hi:=1766284894) (u:=5038) (v:=5038) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327370240=1766289920 :=
  positive_midpoint (a:=41327247360) (b:=41327370240) (c:=41327493120) (lo:=1766284894) (mid:=1766289920) (hi:=1766294937) (u:=5026) (v:=5017) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328476160=1766335018 :=
  positive_midpoint (a:=41327493120) (b:=41328476160) (c:=41329336320) (lo:=1766294937) (mid:=1766335018) (hi:=1766370104) (u:=40081) (v:=35086) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327984640=1766315011 :=
  positive_midpoint (a:=41327493120) (b:=41327984640) (c:=41328476160) (lo:=1766294937) (mid:=1766315011) (hi:=1766335018) (u:=20074) (v:=20007) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327738880=1766304940 :=
  positive_midpoint (a:=41327493120) (b:=41327738880) (c:=41327984640) (lo:=1766294937) (mid:=1766304940) (hi:=1766315011) (u:=10003) (v:=10071) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327616000=1766299936 :=
  positive_midpoint (a:=41327493120) (b:=41327616000) (c:=41327738880) (lo:=1766294937) (mid:=1766299936) (hi:=1766304940) (u:=4999) (v:=5004) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41327861760=1766309967 :=
  positive_midpoint (a:=41327738880) (b:=41327861760) (c:=41327984640) (lo:=1766304940) (mid:=1766309967) (hi:=1766315011) (u:=5027) (v:=5044) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328230400=1766324978 :=
  positive_midpoint (a:=41327984640) (b:=41328230400) (c:=41328476160) (lo:=1766315011) (mid:=1766324978) (hi:=1766335018) (u:=9967) (v:=10040) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328107520=1766320012 :=
  positive_midpoint (a:=41327984640) (b:=41328107520) (c:=41328230400) (lo:=1766315011) (mid:=1766320012) (hi:=1766324978) (u:=5001) (v:=4966) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328353280=1766330034 :=
  positive_midpoint (a:=41328230400) (b:=41328353280) (c:=41328476160) (lo:=1766324978) (mid:=1766330034) (hi:=1766335018) (u:=5056) (v:=4984) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328844800=1766349948 :=
  positive_midpoint (a:=41328476160) (b:=41328844800) (c:=41329336320) (lo:=1766335018) (mid:=1766349948) (hi:=1766370104) (u:=14930) (v:=20156) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328632891=1766341392 :=
  positive_midpoint (a:=41328476160) (b:=41328632891) (c:=41328844800) (lo:=1766335018) (mid:=1766341392) (hi:=1766349948) (u:=6374) (v:=8556) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328599040=1766340006 :=
  positive_midpoint (a:=41328476160) (b:=41328599040) (c:=41328632891) (lo:=1766335018) (mid:=1766340006) (hi:=1766341392) (u:=4988) (v:=1386) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328721920=1766345046 :=
  positive_midpoint (a:=41328632891) (b:=41328721920) (c:=41328844800) (lo:=1766341392) (mid:=1766345046) (hi:=1766349948) (u:=3654) (v:=4902) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329090560=1766360069 :=
  positive_midpoint (a:=41328844800) (b:=41329090560) (c:=41329336320) (lo:=1766349948) (mid:=1766360069) (hi:=1766370104) (u:=10121) (v:=10035) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41328967680=1766355061 :=
  positive_midpoint (a:=41328844800) (b:=41328967680) (c:=41329090560) (lo:=1766349948) (mid:=1766355061) (hi:=1766360069) (u:=5113) (v:=5008) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : Nat.count Nat.Prime 41329213440=1766365141 :=
  positive_midpoint (a:=41329090560) (b:=41329213440) (c:=41329336320) (lo:=1766360069) (mid:=1766365141) (hi:=1766370104) (u:=5072) (v:=4963) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank241993FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41323509357:ℕ).primeCounting=1766131598 := c204 h0 h1
theorem rank241981FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41325558618:ℕ).primeCounting=1766215675 := c222 h0 h1
theorem rank241979FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41325900181:ℕ).primeCounting=1766229614 := c226 h0 h1
theorem rank241973FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41326924904:ℕ).primeCounting=1766271645 := c235 h0 h1
theorem rank241963FromCounts (h0 : Nat.count Nat.Prime 41299599360=1765153476) (h1 : Nat.count Nat.Prime 41802915840=1785740913) : (41328632890:ℕ).primeCounting=1766341392 := c250 h0 h1
end ConfirmedCensus41299599360To41802915840
