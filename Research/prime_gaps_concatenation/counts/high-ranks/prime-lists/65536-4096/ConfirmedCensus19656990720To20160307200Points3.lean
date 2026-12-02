module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19656990720To20160307200Boundaries
import ConfirmedCensus19656990720To20160307200Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19656990720To20160307200
theorem c224 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679232000=868679503 :=
  positive_midpoint (a:=19676037120) (b:=19679232000) (c:=19682426880) (lo:=868544475) (mid:=868679503) (hi:=868814342) (u:=135028) (v:=134839) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677634560=868611945 :=
  positive_midpoint (a:=19676037120) (b:=19677634560) (c:=19679232000) (lo:=868544475) (mid:=868611945) (hi:=868679503) (u:=67470) (v:=67558) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676774400=868575479 :=
  positive_midpoint (a:=19676037120) (b:=19676774400) (c:=19677634560) (lo:=868544475) (mid:=868575479) (hi:=868611945) (u:=31004) (v:=36466) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676401895=868559803 :=
  positive_midpoint (a:=19676037120) (b:=19676401895) (c:=19676774400) (lo:=868544475) (mid:=868559803) (hi:=868575479) (u:=15328) (v:=15676) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676169601=868550056 :=
  positive_midpoint (a:=19676037120) (b:=19676169601) (c:=19676401895) (lo:=868544475) (mid:=868550056) (hi:=868559803) (u:=5581) (v:=9747) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676160000=868549648 :=
  positive_midpoint (a:=19676037120) (b:=19676160000) (c:=19676169601) (lo:=868544475) (mid:=868549648) (hi:=868550056) (u:=5173) (v:=408) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676282880=868554835 :=
  positive_midpoint (a:=19676169601) (b:=19676282880) (c:=19676401895) (lo:=868550056) (mid:=868554835) (hi:=868559803) (u:=4779) (v:=4968) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676528640=868565163 :=
  positive_midpoint (a:=19676401895) (b:=19676528640) (c:=19676774400) (lo:=868559803) (mid:=868565163) (hi:=868575479) (u:=5360) (v:=10316) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676405760=868559980 :=
  positive_midpoint (a:=19676401895) (b:=19676405760) (c:=19676528640) (lo:=868559803) (mid:=868559980) (hi:=868565163) (u:=177) (v:=5183) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676651520=868570363 :=
  positive_midpoint (a:=19676528640) (b:=19676651520) (c:=19676774400) (lo:=868565163) (mid:=868570363) (hi:=868575479) (u:=5200) (v:=5116) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677143040=868591037 :=
  positive_midpoint (a:=19676774400) (b:=19677143040) (c:=19677634560) (lo:=868575479) (mid:=868591037) (hi:=868611945) (u:=15558) (v:=20908) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676897280=868580641 :=
  positive_midpoint (a:=19676774400) (b:=19676897280) (c:=19677143040) (lo:=868575479) (mid:=868580641) (hi:=868591037) (u:=5162) (v:=10396) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19676789063=868576105 :=
  positive_midpoint (a:=19676774400) (b:=19676789063) (c:=19676897280) (lo:=868575479) (mid:=868576105) (hi:=868580641) (u:=626) (v:=4536) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677020160=868585857 :=
  positive_midpoint (a:=19676897280) (b:=19677020160) (c:=19677143040) (lo:=868580641) (mid:=868585857) (hi:=868591037) (u:=5216) (v:=5180) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677388800=868601444 :=
  positive_midpoint (a:=19677143040) (b:=19677388800) (c:=19677634560) (lo:=868591037) (mid:=868601444) (hi:=868611945) (u:=10407) (v:=10501) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677265920=868596250 :=
  positive_midpoint (a:=19677143040) (b:=19677265920) (c:=19677388800) (lo:=868591037) (mid:=868596250) (hi:=868601444) (u:=5213) (v:=5194) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677511680=868606702 :=
  positive_midpoint (a:=19677388800) (b:=19677511680) (c:=19677634560) (lo:=868601444) (mid:=868606702) (hi:=868611945) (u:=5258) (v:=5243) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678415337=868645013 :=
  positive_midpoint (a:=19677634560) (b:=19678415337) (c:=19679232000) (lo:=868611945) (mid:=868645013) (hi:=868679503) (u:=33068) (v:=34490) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678003200=868627544 :=
  positive_midpoint (a:=19677634560) (b:=19678003200) (c:=19678415337) (lo:=868611945) (mid:=868627544) (hi:=868645013) (u:=15599) (v:=17469) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677795773=868618742 :=
  positive_midpoint (a:=19677634560) (b:=19677795773) (c:=19678003200) (lo:=868611945) (mid:=868618742) (hi:=868627544) (u:=6797) (v:=8802) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677757440=868617146 :=
  positive_midpoint (a:=19677634560) (b:=19677757440) (c:=19677795773) (lo:=868611945) (mid:=868617146) (hi:=868618742) (u:=5201) (v:=1596) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19677880320=868622325 :=
  positive_midpoint (a:=19677795773) (b:=19677880320) (c:=19678003200) (lo:=868618742) (mid:=868622325) (hi:=868627544) (u:=3583) (v:=5219) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678248960=868637951 :=
  positive_midpoint (a:=19678003200) (b:=19678248960) (c:=19678415337) (lo:=868627544) (mid:=868637951) (hi:=868645013) (u:=10407) (v:=7062) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678126080=868632807 :=
  positive_midpoint (a:=19678003200) (b:=19678126080) (c:=19678248960) (lo:=868627544) (mid:=868632807) (hi:=868637951) (u:=5263) (v:=5144) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678371840=868643138 :=
  positive_midpoint (a:=19678248960) (b:=19678371840) (c:=19678415337) (lo:=868637951) (mid:=868643138) (hi:=868645013) (u:=5187) (v:=1875) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678863360=868663901 :=
  positive_midpoint (a:=19678415337) (b:=19678863360) (c:=19679232000) (lo:=868645013) (mid:=868663901) (hi:=868679503) (u:=18888) (v:=15602) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678617600=868653555 :=
  positive_midpoint (a:=19678415337) (b:=19678617600) (c:=19678863360) (lo:=868645013) (mid:=868653555) (hi:=868663901) (u:=8542) (v:=10346) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678494720=868648364 :=
  positive_midpoint (a:=19678415337) (b:=19678494720) (c:=19678617600) (lo:=868645013) (mid:=868648364) (hi:=868653555) (u:=3351) (v:=5191) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678740480=868658673 :=
  positive_midpoint (a:=19678617600) (b:=19678740480) (c:=19678863360) (lo:=868653555) (mid:=868658673) (hi:=868663901) (u:=5118) (v:=5228) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678986240=868669078 :=
  positive_midpoint (a:=19678863360) (b:=19678986240) (c:=19679232000) (lo:=868663901) (mid:=868669078) (hi:=868679503) (u:=5177) (v:=10425) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19678880036=868664576 :=
  positive_midpoint (a:=19678863360) (b:=19678880036) (c:=19678986240) (lo:=868663901) (mid:=868664576) (hi:=868669078) (u:=675) (v:=4502) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679109120=868674272 :=
  positive_midpoint (a:=19678986240) (b:=19679109120) (c:=19679232000) (lo:=868669078) (mid:=868674272) (hi:=868679503) (u:=5194) (v:=5231) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681048922=868756001 :=
  positive_midpoint (a:=19679232000) (b:=19681048922) (c:=19682426880) (lo:=868679503) (mid:=868756001) (hi:=868814342) (u:=76498) (v:=58341) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680092160=868715718 :=
  positive_midpoint (a:=19679232000) (b:=19680092160) (c:=19681048922) (lo:=868679503) (mid:=868715718) (hi:=868756001) (u:=36215) (v:=40283) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679723520=868700089 :=
  positive_midpoint (a:=19679232000) (b:=19679723520) (c:=19680092160) (lo:=868679503) (mid:=868700089) (hi:=868715718) (u:=20586) (v:=15629) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679477760=868689814 :=
  positive_midpoint (a:=19679232000) (b:=19679477760) (c:=19679723520) (lo:=868679503) (mid:=868689814) (hi:=868700089) (u:=10311) (v:=10275) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679354880=868684723 :=
  positive_midpoint (a:=19679232000) (b:=19679354880) (c:=19679477760) (lo:=868679503) (mid:=868684723) (hi:=868689814) (u:=5220) (v:=5091) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679600640=868694929 :=
  positive_midpoint (a:=19679477760) (b:=19679600640) (c:=19679723520) (lo:=868689814) (mid:=868694929) (hi:=868700089) (u:=5115) (v:=5160) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679969280=868710392 :=
  positive_midpoint (a:=19679723520) (b:=19679969280) (c:=19680092160) (lo:=868700089) (mid:=868710392) (hi:=868715718) (u:=10303) (v:=5326) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19679846400=868705237 :=
  positive_midpoint (a:=19679723520) (b:=19679846400) (c:=19679969280) (lo:=868700089) (mid:=868705237) (hi:=868710392) (u:=5148) (v:=5155) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680041880=868713587 :=
  positive_midpoint (a:=19679969280) (b:=19680041880) (c:=19680092160) (lo:=868710392) (mid:=868713587) (hi:=868715718) (u:=3195) (v:=2131) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680583680=868736399 :=
  positive_midpoint (a:=19680092160) (b:=19680583680) (c:=19681048922) (lo:=868715718) (mid:=868736399) (hi:=868756001) (u:=20681) (v:=19602) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680337920=868726006 :=
  positive_midpoint (a:=19680092160) (b:=19680337920) (c:=19680583680) (lo:=868715718) (mid:=868726006) (hi:=868736399) (u:=10288) (v:=10393) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680215040=868720837 :=
  positive_midpoint (a:=19680092160) (b:=19680215040) (c:=19680337920) (lo:=868715718) (mid:=868720837) (hi:=868726006) (u:=5119) (v:=5169) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680460800=868731205 :=
  positive_midpoint (a:=19680337920) (b:=19680460800) (c:=19680583680) (lo:=868726006) (mid:=868731205) (hi:=868736399) (u:=5199) (v:=5194) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680829440=868746778 :=
  positive_midpoint (a:=19680583680) (b:=19680829440) (c:=19681048922) (lo:=868736399) (mid:=868746778) (hi:=868756001) (u:=10379) (v:=9223) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680706560=868741567 :=
  positive_midpoint (a:=19680583680) (b:=19680706560) (c:=19680829440) (lo:=868736399) (mid:=868741567) (hi:=868746778) (u:=5168) (v:=5211) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19680952320=868751922 :=
  positive_midpoint (a:=19680829440) (b:=19680952320) (c:=19681048922) (lo:=868746778) (mid:=868751922) (hi:=868756001) (u:=5144) (v:=4079) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681668691=868782213 :=
  positive_midpoint (a:=19681048922) (b:=19681668691) (c:=19682426880) (lo:=868756001) (mid:=868782213) (hi:=868814342) (u:=26212) (v:=32129) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681320960=868767523 :=
  positive_midpoint (a:=19681048922) (b:=19681320960) (c:=19681668691) (lo:=868756001) (mid:=868767523) (hi:=868782213) (u:=11522) (v:=14690) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681198080=868762391 :=
  positive_midpoint (a:=19681048922) (b:=19681198080) (c:=19681320960) (lo:=868756001) (mid:=868762391) (hi:=868767523) (u:=6390) (v:=5132) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681075200=868757083 :=
  positive_midpoint (a:=19681048922) (b:=19681075200) (c:=19681198080) (lo:=868756001) (mid:=868757083) (hi:=868762391) (u:=1082) (v:=5308) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681281331=868765887 :=
  positive_midpoint (a:=19681198080) (b:=19681281331) (c:=19681320960) (lo:=868762391) (mid:=868765887) (hi:=868767523) (u:=3496) (v:=1636) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681513745=868775684 :=
  positive_midpoint (a:=19681320960) (b:=19681513745) (c:=19681668691) (lo:=868767523) (mid:=868775684) (hi:=868782213) (u:=8161) (v:=6529) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681443840=868772716 :=
  positive_midpoint (a:=19681320960) (b:=19681443840) (c:=19681513745) (lo:=868767523) (mid:=868772716) (hi:=868775684) (u:=5193) (v:=2968) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681566720=868777978 :=
  positive_midpoint (a:=19681513745) (b:=19681566720) (c:=19681668691) (lo:=868775684) (mid:=868777978) (hi:=868782213) (u:=2294) (v:=4235) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682058240=868798785 :=
  positive_midpoint (a:=19681668691) (b:=19682058240) (c:=19682426880) (lo:=868782213) (mid:=868798785) (hi:=868814342) (u:=16572) (v:=15557) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681812480=868788335 :=
  positive_midpoint (a:=19681668691) (b:=19681812480) (c:=19682058240) (lo:=868782213) (mid:=868788335) (hi:=868798785) (u:=6122) (v:=10450) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681689600=868783098 :=
  positive_midpoint (a:=19681668691) (b:=19681689600) (c:=19681812480) (lo:=868782213) (mid:=868783098) (hi:=868788335) (u:=885) (v:=5237) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19681935360=868793491 :=
  positive_midpoint (a:=19681812480) (b:=19681935360) (c:=19682058240) (lo:=868788335) (mid:=868793491) (hi:=868798785) (u:=5156) (v:=5294) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682211021=868805199 :=
  positive_midpoint (a:=19682058240) (b:=19682211021) (c:=19682426880) (lo:=868798785) (mid:=868805199) (hi:=868814342) (u:=6414) (v:=9143) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682181120=868803976 :=
  positive_midpoint (a:=19682058240) (b:=19682181120) (c:=19682211021) (lo:=868798785) (mid:=868803976) (hi:=868805199) (u:=5191) (v:=1223) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : Nat.count Nat.Prime 19682304000=868809197 :=
  positive_midpoint (a:=19682211021) (b:=19682304000) (c:=19682426880) (lo:=868805199) (mid:=868809197) (hi:=868814342) (u:=3998) (v:=5145) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank508229FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19676169600:ℕ).primeCounting=868550056 := c194 h0 h1
theorem rank508223FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19676401894:ℕ).primeCounting=868559803 := c196 h0 h1
theorem rank508213FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19676789062:ℕ).primeCounting=868576105 := c201 h0 h1
theorem rank508187FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19677795772:ℕ).primeCounting=868618742 := c210 h0 h1
theorem rank508171FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19678415336:ℕ).primeCounting=868645013 := c216 h0 h1
theorem rank508159FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19678880035:ℕ).primeCounting=868664576 := c221 h0 h1
theorem rank508129FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19680041879:ℕ).primeCounting=868713587 := c231 h0 h1
theorem rank508103FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19681048921:ℕ).primeCounting=868756001 := c240 h0 h1
theorem rank508097FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19681281330:ℕ).primeCounting=868765887 := c243 h0 h1
theorem rank508091FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19681513744:ℕ).primeCounting=868775684 := c246 h0 h1
theorem rank508087FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19681668690:ℕ).primeCounting=868782213 := c248 h0 h1
theorem rank508073FromCounts (h0 : Nat.count Nat.Prime 19656990720=867740741) (h1 : Nat.count Nat.Prime 20160307200=888963860) : (19682211020:ℕ).primeCounting=868805199 := c254 h0 h1
end ConfirmedCensus19656990720To20160307200
