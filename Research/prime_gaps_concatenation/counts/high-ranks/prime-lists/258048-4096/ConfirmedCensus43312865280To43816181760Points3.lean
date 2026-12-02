module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43312865280To43816181760Boundaries
import ConfirmedCensus43312865280To43816181760Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43312865280To43816181760
theorem c224 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338670080=1848487169 :=
  positive_midpoint (a:=43334878945) (b:=43338670080) (c:=43342479360) (lo:=1848332922) (mid:=1848487169) (hi:=1848642666) (u:=154247) (v:=155497) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336826880=1848412239 :=
  positive_midpoint (a:=43334878945) (b:=43336826880) (c:=43338670080) (lo:=1848332922) (mid:=1848412239) (hi:=1848487169) (u:=79317) (v:=74930) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335843840=1848372068 :=
  positive_midpoint (a:=43334878945) (b:=43335843840) (c:=43336826880) (lo:=1848332922) (mid:=1848372068) (hi:=1848412239) (u:=39146) (v:=40171) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335352320=1848352205 :=
  positive_midpoint (a:=43334878945) (b:=43335352320) (c:=43335843840) (lo:=1848332922) (mid:=1848352205) (hi:=1848372068) (u:=19283) (v:=19863) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335106560=1848342201 :=
  positive_midpoint (a:=43334878945) (b:=43335106560) (c:=43335352320) (lo:=1848332922) (mid:=1848342201) (hi:=1848352205) (u:=9279) (v:=10004) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43334983680=1848337233 :=
  positive_midpoint (a:=43334878945) (b:=43334983680) (c:=43335106560) (lo:=1848332922) (mid:=1848337233) (hi:=1848342201) (u:=4311) (v:=4968) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335229440=1848347214 :=
  positive_midpoint (a:=43335106560) (b:=43335229440) (c:=43335352320) (lo:=1848342201) (mid:=1848347214) (hi:=1848352205) (u:=5013) (v:=4991) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335598080=1848362180 :=
  positive_midpoint (a:=43335352320) (b:=43335598080) (c:=43335843840) (lo:=1848352205) (mid:=1848362180) (hi:=1848372068) (u:=9975) (v:=9888) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335475200=1848357226 :=
  positive_midpoint (a:=43335352320) (b:=43335475200) (c:=43335598080) (lo:=1848352205) (mid:=1848357226) (hi:=1848362180) (u:=5021) (v:=4954) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335720960=1848367062 :=
  positive_midpoint (a:=43335598080) (b:=43335720960) (c:=43335843840) (lo:=1848362180) (mid:=1848367062) (hi:=1848372068) (u:=4882) (v:=5006) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336335360=1848392084 :=
  positive_midpoint (a:=43335843840) (b:=43336335360) (c:=43336826880) (lo:=1848372068) (mid:=1848392084) (hi:=1848412239) (u:=20016) (v:=20155) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336089600=1848381988 :=
  positive_midpoint (a:=43335843840) (b:=43336089600) (c:=43336335360) (lo:=1848372068) (mid:=1848381988) (hi:=1848392084) (u:=9920) (v:=10096) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43335966720=1848377054 :=
  positive_midpoint (a:=43335843840) (b:=43335966720) (c:=43336089600) (lo:=1848372068) (mid:=1848377054) (hi:=1848381988) (u:=4986) (v:=4934) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336212480=1848387018 :=
  positive_midpoint (a:=43336089600) (b:=43336212480) (c:=43336335360) (lo:=1848381988) (mid:=1848387018) (hi:=1848392084) (u:=5030) (v:=5066) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336581120=1848402120 :=
  positive_midpoint (a:=43336335360) (b:=43336581120) (c:=43336826880) (lo:=1848392084) (mid:=1848402120) (hi:=1848412239) (u:=10036) (v:=10119) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336458240=1848397122 :=
  positive_midpoint (a:=43336335360) (b:=43336458240) (c:=43336581120) (lo:=1848392084) (mid:=1848397122) (hi:=1848402120) (u:=5038) (v:=4998) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336704000=1848407228 :=
  positive_midpoint (a:=43336581120) (b:=43336704000) (c:=43336826880) (lo:=1848402120) (mid:=1848407228) (hi:=1848412239) (u:=5108) (v:=5011) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337809920=1848452114 :=
  positive_midpoint (a:=43336826880) (b:=43337809920) (c:=43338670080) (lo:=1848412239) (mid:=1848452114) (hi:=1848487169) (u:=39875) (v:=35055) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337318400=1848432171 :=
  positive_midpoint (a:=43336826880) (b:=43337318400) (c:=43337809920) (lo:=1848412239) (mid:=1848432171) (hi:=1848452114) (u:=19932) (v:=19943) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337072640=1848422194 :=
  positive_midpoint (a:=43336826880) (b:=43337072640) (c:=43337318400) (lo:=1848412239) (mid:=1848422194) (hi:=1848432171) (u:=9955) (v:=9977) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43336949760=1848417256 :=
  positive_midpoint (a:=43336826880) (b:=43336949760) (c:=43337072640) (lo:=1848412239) (mid:=1848417256) (hi:=1848422194) (u:=5017) (v:=4938) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337195520=1848427205 :=
  positive_midpoint (a:=43337072640) (b:=43337195520) (c:=43337318400) (lo:=1848422194) (mid:=1848427205) (hi:=1848432171) (u:=5011) (v:=4966) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337564160=1848442125 :=
  positive_midpoint (a:=43337318400) (b:=43337564160) (c:=43337809920) (lo:=1848432171) (mid:=1848442125) (hi:=1848452114) (u:=9954) (v:=9989) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337441280=1848437135 :=
  positive_midpoint (a:=43337318400) (b:=43337441280) (c:=43337564160) (lo:=1848432171) (mid:=1848437135) (hi:=1848442125) (u:=4964) (v:=4990) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337687040=1848447119 :=
  positive_midpoint (a:=43337564160) (b:=43337687040) (c:=43337809920) (lo:=1848442125) (mid:=1848447119) (hi:=1848452114) (u:=4994) (v:=4995) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338259449=1848470411 :=
  positive_midpoint (a:=43337809920) (b:=43338259449) (c:=43338670080) (lo:=1848452114) (mid:=1848470411) (hi:=1848487169) (u:=18297) (v:=16758) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338055680=1848462097 :=
  positive_midpoint (a:=43337809920) (b:=43338055680) (c:=43338259449) (lo:=1848452114) (mid:=1848462097) (hi:=1848470411) (u:=9983) (v:=8314) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43337932800=1848457118 :=
  positive_midpoint (a:=43337809920) (b:=43337932800) (c:=43338055680) (lo:=1848452114) (mid:=1848457118) (hi:=1848462097) (u:=5004) (v:=4979) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338178560=1848467046 :=
  positive_midpoint (a:=43338055680) (b:=43338178560) (c:=43338259449) (lo:=1848462097) (mid:=1848467046) (hi:=1848470411) (u:=4949) (v:=3365) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338424320=1848477148 :=
  positive_midpoint (a:=43338259449) (b:=43338424320) (c:=43338670080) (lo:=1848470411) (mid:=1848477148) (hi:=1848487169) (u:=6737) (v:=10021) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338301440=1848472115 :=
  positive_midpoint (a:=43338259449) (b:=43338301440) (c:=43338424320) (lo:=1848470411) (mid:=1848472115) (hi:=1848477148) (u:=1704) (v:=5033) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338547200=1848482141 :=
  positive_midpoint (a:=43338424320) (b:=43338547200) (c:=43338670080) (lo:=1848477148) (mid:=1848482141) (hi:=1848487169) (u:=4993) (v:=5028) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340636160=1848567426 :=
  positive_midpoint (a:=43338670080) (b:=43340636160) (c:=43342479360) (lo:=1848487169) (mid:=1848567426) (hi:=1848642666) (u:=80257) (v:=75240) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339653120=1848527318 :=
  positive_midpoint (a:=43338670080) (b:=43339653120) (c:=43340636160) (lo:=1848487169) (mid:=1848527318) (hi:=1848567426) (u:=40149) (v:=40108) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339161600=1848507221 :=
  positive_midpoint (a:=43338670080) (b:=43339161600) (c:=43339653120) (lo:=1848487169) (mid:=1848507221) (hi:=1848527318) (u:=20052) (v:=20097) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338915840=1848497201 :=
  positive_midpoint (a:=43338670080) (b:=43338915840) (c:=43339161600) (lo:=1848487169) (mid:=1848497201) (hi:=1848507221) (u:=10032) (v:=10020) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43338792960=1848492226 :=
  positive_midpoint (a:=43338670080) (b:=43338792960) (c:=43338915840) (lo:=1848487169) (mid:=1848492226) (hi:=1848497201) (u:=5057) (v:=4975) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339038720=1848502179 :=
  positive_midpoint (a:=43338915840) (b:=43339038720) (c:=43339161600) (lo:=1848497201) (mid:=1848502179) (hi:=1848507221) (u:=4978) (v:=5042) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339407360=1848517227 :=
  positive_midpoint (a:=43339161600) (b:=43339407360) (c:=43339653120) (lo:=1848507221) (mid:=1848517227) (hi:=1848527318) (u:=10006) (v:=10091) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339284480=1848512185 :=
  positive_midpoint (a:=43339161600) (b:=43339284480) (c:=43339407360) (lo:=1848507221) (mid:=1848512185) (hi:=1848517227) (u:=4964) (v:=5042) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339530240=1848522292 :=
  positive_midpoint (a:=43339407360) (b:=43339530240) (c:=43339653120) (lo:=1848517227) (mid:=1848522292) (hi:=1848527318) (u:=5065) (v:=5026) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340144640=1848547443 :=
  positive_midpoint (a:=43339653120) (b:=43340144640) (c:=43340636160) (lo:=1848527318) (mid:=1848547443) (hi:=1848567426) (u:=20125) (v:=19983) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339898880=1848537263 :=
  positive_midpoint (a:=43339653120) (b:=43339898880) (c:=43340144640) (lo:=1848527318) (mid:=1848537263) (hi:=1848547443) (u:=9945) (v:=10180) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43339776000=1848532283 :=
  positive_midpoint (a:=43339653120) (b:=43339776000) (c:=43339898880) (lo:=1848527318) (mid:=1848532283) (hi:=1848537263) (u:=4965) (v:=4980) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340021760=1848542313 :=
  positive_midpoint (a:=43339898880) (b:=43340021760) (c:=43340144640) (lo:=1848537263) (mid:=1848542313) (hi:=1848547443) (u:=5050) (v:=5130) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340390400=1848557447 :=
  positive_midpoint (a:=43340144640) (b:=43340390400) (c:=43340636160) (lo:=1848547443) (mid:=1848557447) (hi:=1848567426) (u:=10004) (v:=9979) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340267520=1848552426 :=
  positive_midpoint (a:=43340144640) (b:=43340267520) (c:=43340390400) (lo:=1848547443) (mid:=1848552426) (hi:=1848557447) (u:=4983) (v:=5021) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340513280=1848562404 :=
  positive_midpoint (a:=43340390400) (b:=43340513280) (c:=43340636160) (lo:=1848557447) (mid:=1848562404) (hi:=1848567426) (u:=4957) (v:=5022) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341496320=1848602451 :=
  positive_midpoint (a:=43340636160) (b:=43341496320) (c:=43342479360) (lo:=1848567426) (mid:=1848602451) (hi:=1848642666) (u:=35025) (v:=40215) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341004800=1848582453 :=
  positive_midpoint (a:=43340636160) (b:=43341004800) (c:=43341496320) (lo:=1848567426) (mid:=1848582453) (hi:=1848602451) (u:=15027) (v:=19998) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340881920=1848577456 :=
  positive_midpoint (a:=43340636160) (b:=43340881920) (c:=43341004800) (lo:=1848567426) (mid:=1848577456) (hi:=1848582453) (u:=10030) (v:=4997) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340759040=1848572459 :=
  positive_midpoint (a:=43340636160) (b:=43340759040) (c:=43340881920) (lo:=1848567426) (mid:=1848572459) (hi:=1848577456) (u:=5033) (v:=4997) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43340889095=1848577748 :=
  positive_midpoint (a:=43340881920) (b:=43340889095) (c:=43341004800) (lo:=1848577456) (mid:=1848577748) (hi:=1848582453) (u:=292) (v:=4705) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341250560=1848592382 :=
  positive_midpoint (a:=43341004800) (b:=43341250560) (c:=43341496320) (lo:=1848582453) (mid:=1848592382) (hi:=1848602451) (u:=9929) (v:=10069) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341127680=1848587418 :=
  positive_midpoint (a:=43341004800) (b:=43341127680) (c:=43341250560) (lo:=1848582453) (mid:=1848587418) (hi:=1848592382) (u:=4965) (v:=4964) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341373440=1848597482 :=
  positive_midpoint (a:=43341250560) (b:=43341373440) (c:=43341496320) (lo:=1848592382) (mid:=1848597482) (hi:=1848602451) (u:=5100) (v:=4969) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341987840=1848622533 :=
  positive_midpoint (a:=43341496320) (b:=43341987840) (c:=43342479360) (lo:=1848602451) (mid:=1848622533) (hi:=1848642666) (u:=20082) (v:=20133) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341742080=1848612514 :=
  positive_midpoint (a:=43341496320) (b:=43341742080) (c:=43341987840) (lo:=1848602451) (mid:=1848612514) (hi:=1848622533) (u:=10063) (v:=10019) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341619200=1848607481 :=
  positive_midpoint (a:=43341496320) (b:=43341619200) (c:=43341742080) (lo:=1848602451) (mid:=1848607481) (hi:=1848612514) (u:=5030) (v:=5033) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43341864960=1848617570 :=
  positive_midpoint (a:=43341742080) (b:=43341864960) (c:=43341987840) (lo:=1848612514) (mid:=1848617570) (hi:=1848622533) (u:=5056) (v:=4963) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342233600=1848632637 :=
  positive_midpoint (a:=43341987840) (b:=43342233600) (c:=43342479360) (lo:=1848622533) (mid:=1848632637) (hi:=1848642666) (u:=10104) (v:=10029) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342110720=1848627589 :=
  positive_midpoint (a:=43341987840) (b:=43342110720) (c:=43342233600) (lo:=1848622533) (mid:=1848627589) (hi:=1848632637) (u:=5056) (v:=5048) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : Nat.count Nat.Prime 43342356480=1848637645 :=
  positive_midpoint (a:=43342233600) (b:=43342356480) (c:=43342479360) (lo:=1848632637) (mid:=1848637645) (hi:=1848642666) (u:=5008) (v:=5021) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank230761FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43334878944:ℕ).primeCounting=1848332922 := c192 h0 h1
theorem rank230743FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43338259448:ℕ).primeCounting=1848470411 := c220 h0 h1
theorem rank230729FromCounts (h0 : Nat.count Nat.Prime 43312865280=1847434448) (h1 : Nat.count Nat.Prime 43816181760=1867981604) : (43340889094:ℕ).primeCounting=1848577748 := c243 h0 h1
end ConfirmedCensus43312865280To43816181760
