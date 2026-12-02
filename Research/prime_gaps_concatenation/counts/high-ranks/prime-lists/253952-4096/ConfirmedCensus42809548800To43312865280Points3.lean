module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus42809548800To43312865280Boundaries
import ConfirmedCensus42809548800To43312865280Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus42809548800To43312865280
theorem c224 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836213760=1827969157 :=
  positive_midpoint (a:=42832281600) (b:=42836213760) (c:=42840023040) (lo:=1827808604) (mid:=1827969157) (hi:=1828125499) (u:=160553) (v:=156342) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834247680=1827888918 :=
  positive_midpoint (a:=42832281600) (b:=42834247680) (c:=42836213760) (lo:=1827808604) (mid:=1827888918) (hi:=1827969157) (u:=80314) (v:=80239) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833264640=1827848884 :=
  positive_midpoint (a:=42832281600) (b:=42833264640) (c:=42834247680) (lo:=1827808604) (mid:=1827848884) (hi:=1827888918) (u:=40280) (v:=40034) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832773120=1827828796 :=
  positive_midpoint (a:=42832281600) (b:=42832773120) (c:=42833264640) (lo:=1827808604) (mid:=1827828796) (hi:=1827848884) (u:=20192) (v:=20088) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832527360=1827818637 :=
  positive_midpoint (a:=42832281600) (b:=42832527360) (c:=42832773120) (lo:=1827808604) (mid:=1827818637) (hi:=1827828796) (u:=10033) (v:=10159) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832404480=1827813633 :=
  positive_midpoint (a:=42832281600) (b:=42832404480) (c:=42832527360) (lo:=1827808604) (mid:=1827813633) (hi:=1827818637) (u:=5029) (v:=5004) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832650240=1827823694 :=
  positive_midpoint (a:=42832527360) (b:=42832650240) (c:=42832773120) (lo:=1827818637) (mid:=1827823694) (hi:=1827828796) (u:=5057) (v:=5102) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833018880=1827838882 :=
  positive_midpoint (a:=42832773120) (b:=42833018880) (c:=42833264640) (lo:=1827828796) (mid:=1827838882) (hi:=1827848884) (u:=10086) (v:=10002) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42832896000=1827833783 :=
  positive_midpoint (a:=42832773120) (b:=42832896000) (c:=42833018880) (lo:=1827828796) (mid:=1827833783) (hi:=1827838882) (u:=4987) (v:=5099) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833141760=1827843869 :=
  positive_midpoint (a:=42833018880) (b:=42833141760) (c:=42833264640) (lo:=1827838882) (mid:=1827843869) (hi:=1827848884) (u:=4987) (v:=5015) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833756160=1827868873 :=
  positive_midpoint (a:=42833264640) (b:=42833756160) (c:=42834247680) (lo:=1827848884) (mid:=1827868873) (hi:=1827888918) (u:=19989) (v:=20045) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833510400=1827858929 :=
  positive_midpoint (a:=42833264640) (b:=42833510400) (c:=42833756160) (lo:=1827848884) (mid:=1827858929) (hi:=1827868873) (u:=10045) (v:=9944) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833387520=1827853890 :=
  positive_midpoint (a:=42833264640) (b:=42833387520) (c:=42833510400) (lo:=1827848884) (mid:=1827853890) (hi:=1827858929) (u:=5006) (v:=5039) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833633280=1827863899 :=
  positive_midpoint (a:=42833510400) (b:=42833633280) (c:=42833756160) (lo:=1827858929) (mid:=1827863899) (hi:=1827868873) (u:=4970) (v:=4974) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834001920=1827878987 :=
  positive_midpoint (a:=42833756160) (b:=42834001920) (c:=42834247680) (lo:=1827868873) (mid:=1827878987) (hi:=1827888918) (u:=10114) (v:=9931) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42833879040=1827873902 :=
  positive_midpoint (a:=42833756160) (b:=42833879040) (c:=42834001920) (lo:=1827868873) (mid:=1827873902) (hi:=1827878987) (u:=5029) (v:=5085) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834124800=1827884012 :=
  positive_midpoint (a:=42834001920) (b:=42834124800) (c:=42834247680) (lo:=1827878987) (mid:=1827884012) (hi:=1827888918) (u:=5025) (v:=4906) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835230720=1827928847 :=
  positive_midpoint (a:=42834247680) (b:=42835230720) (c:=42836213760) (lo:=1827888918) (mid:=1827928847) (hi:=1827969157) (u:=39929) (v:=40310) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834739200=1827908968 :=
  positive_midpoint (a:=42834247680) (b:=42834739200) (c:=42835230720) (lo:=1827888918) (mid:=1827908968) (hi:=1827928847) (u:=20050) (v:=19879) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834493440=1827899012 :=
  positive_midpoint (a:=42834247680) (b:=42834493440) (c:=42834739200) (lo:=1827888918) (mid:=1827899012) (hi:=1827908968) (u:=10094) (v:=9956) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834370560=1827893965 :=
  positive_midpoint (a:=42834247680) (b:=42834370560) (c:=42834493440) (lo:=1827888918) (mid:=1827893965) (hi:=1827899012) (u:=5047) (v:=5047) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834616320=1827904010 :=
  positive_midpoint (a:=42834493440) (b:=42834616320) (c:=42834739200) (lo:=1827899012) (mid:=1827904010) (hi:=1827908968) (u:=4998) (v:=4958) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834984960=1827918931 :=
  positive_midpoint (a:=42834739200) (b:=42834984960) (c:=42835230720) (lo:=1827908968) (mid:=1827918931) (hi:=1827928847) (u:=9963) (v:=9916) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42834862080=1827913878 :=
  positive_midpoint (a:=42834739200) (b:=42834862080) (c:=42834984960) (lo:=1827908968) (mid:=1827913878) (hi:=1827918931) (u:=4910) (v:=5053) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835107840=1827923917 :=
  positive_midpoint (a:=42834984960) (b:=42835107840) (c:=42835230720) (lo:=1827918931) (mid:=1827923917) (hi:=1827928847) (u:=4986) (v:=4930) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835722240=1827948991 :=
  positive_midpoint (a:=42835230720) (b:=42835722240) (c:=42836213760) (lo:=1827928847) (mid:=1827948991) (hi:=1827969157) (u:=20144) (v:=20166) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835476480=1827938937 :=
  positive_midpoint (a:=42835230720) (b:=42835476480) (c:=42835722240) (lo:=1827928847) (mid:=1827938937) (hi:=1827948991) (u:=10090) (v:=10054) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835353600=1827933923 :=
  positive_midpoint (a:=42835230720) (b:=42835353600) (c:=42835476480) (lo:=1827928847) (mid:=1827933923) (hi:=1827938937) (u:=5076) (v:=5014) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835599360=1827943946 :=
  positive_midpoint (a:=42835476480) (b:=42835599360) (c:=42835722240) (lo:=1827938937) (mid:=1827943946) (hi:=1827948991) (u:=5009) (v:=5045) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835968000=1827958946 :=
  positive_midpoint (a:=42835722240) (b:=42835968000) (c:=42836213760) (lo:=1827948991) (mid:=1827958946) (hi:=1827969157) (u:=9955) (v:=10211) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42835845120=1827953965 :=
  positive_midpoint (a:=42835722240) (b:=42835845120) (c:=42835968000) (lo:=1827948991) (mid:=1827953965) (hi:=1827958946) (u:=4974) (v:=4981) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836090880=1827964006 :=
  positive_midpoint (a:=42835968000) (b:=42836090880) (c:=42836213760) (lo:=1827958946) (mid:=1827964006) (hi:=1827969157) (u:=5060) (v:=5151) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838110497=1828047016 :=
  positive_midpoint (a:=42836213760) (b:=42838110497) (c:=42840023040) (lo:=1827969157) (mid:=1828047016) (hi:=1828125499) (u:=77859) (v:=78483) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837196800=1828009445 :=
  positive_midpoint (a:=42836213760) (b:=42837196800) (c:=42838110497) (lo:=1827969157) (mid:=1828009445) (hi:=1828047016) (u:=40288) (v:=37571) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836705280=1827989250 :=
  positive_midpoint (a:=42836213760) (b:=42836705280) (c:=42837196800) (lo:=1827969157) (mid:=1827989250) (hi:=1828009445) (u:=20093) (v:=20195) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836459520=1827979317 :=
  positive_midpoint (a:=42836213760) (b:=42836459520) (c:=42836705280) (lo:=1827969157) (mid:=1827979317) (hi:=1827989250) (u:=10160) (v:=9933) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836336640=1827974241 :=
  positive_midpoint (a:=42836213760) (b:=42836336640) (c:=42836459520) (lo:=1827969157) (mid:=1827974241) (hi:=1827979317) (u:=5084) (v:=5076) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836582400=1827984347 :=
  positive_midpoint (a:=42836459520) (b:=42836582400) (c:=42836705280) (lo:=1827979317) (mid:=1827984347) (hi:=1827989250) (u:=5030) (v:=4903) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836951040=1827999359 :=
  positive_midpoint (a:=42836705280) (b:=42836951040) (c:=42837196800) (lo:=1827989250) (mid:=1827999359) (hi:=1828009445) (u:=10109) (v:=10086) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42836828160=1827994290 :=
  positive_midpoint (a:=42836705280) (b:=42836828160) (c:=42836951040) (lo:=1827989250) (mid:=1827994290) (hi:=1827999359) (u:=5040) (v:=5069) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837073920=1828004439 :=
  positive_midpoint (a:=42836951040) (b:=42837073920) (c:=42837196800) (lo:=1827999359) (mid:=1828004439) (hi:=1828009445) (u:=5080) (v:=5006) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837688320=1828029559 :=
  positive_midpoint (a:=42837196800) (b:=42837688320) (c:=42838110497) (lo:=1828009445) (mid:=1828029559) (hi:=1828047016) (u:=20114) (v:=17457) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837442560=1828019475 :=
  positive_midpoint (a:=42837196800) (b:=42837442560) (c:=42837688320) (lo:=1828009445) (mid:=1828019475) (hi:=1828029559) (u:=10030) (v:=10084) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837319680=1828014409 :=
  positive_midpoint (a:=42837196800) (b:=42837319680) (c:=42837442560) (lo:=1828009445) (mid:=1828014409) (hi:=1828019475) (u:=4964) (v:=5066) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837565440=1828024483 :=
  positive_midpoint (a:=42837442560) (b:=42837565440) (c:=42837688320) (lo:=1828019475) (mid:=1828024483) (hi:=1828029559) (u:=5008) (v:=5076) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837934080=1828039736 :=
  positive_midpoint (a:=42837688320) (b:=42837934080) (c:=42838110497) (lo:=1828029559) (mid:=1828039736) (hi:=1828047016) (u:=10177) (v:=7280) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42837811200=1828034667 :=
  positive_midpoint (a:=42837688320) (b:=42837811200) (c:=42837934080) (lo:=1828029559) (mid:=1828034667) (hi:=1828039736) (u:=5108) (v:=5069) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838056960=1828044817 :=
  positive_midpoint (a:=42837934080) (b:=42838056960) (c:=42838110497) (lo:=1828039736) (mid:=1828044817) (hi:=1828047016) (u:=5081) (v:=2199) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839040000=1828085113 :=
  positive_midpoint (a:=42838110497) (b:=42839040000) (c:=42840023040) (lo:=1828047016) (mid:=1828085113) (hi:=1828125499) (u:=38097) (v:=40386) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838548480=1828065021 :=
  positive_midpoint (a:=42838110497) (b:=42838548480) (c:=42839040000) (lo:=1828047016) (mid:=1828065021) (hi:=1828085113) (u:=18005) (v:=20092) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838302720=1828054878 :=
  positive_midpoint (a:=42838110497) (b:=42838302720) (c:=42838548480) (lo:=1828047016) (mid:=1828054878) (hi:=1828065021) (u:=7862) (v:=10143) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838179840=1828049838 :=
  positive_midpoint (a:=42838110497) (b:=42838179840) (c:=42838302720) (lo:=1828047016) (mid:=1828049838) (hi:=1828054878) (u:=2822) (v:=5040) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838425600=1828059929 :=
  positive_midpoint (a:=42838302720) (b:=42838425600) (c:=42838548480) (lo:=1828054878) (mid:=1828059929) (hi:=1828065021) (u:=5051) (v:=5092) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838794240=1828075062 :=
  positive_midpoint (a:=42838548480) (b:=42838794240) (c:=42839040000) (lo:=1828065021) (mid:=1828075062) (hi:=1828085113) (u:=10041) (v:=10051) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838671360=1828070105 :=
  positive_midpoint (a:=42838548480) (b:=42838671360) (c:=42838794240) (lo:=1828065021) (mid:=1828070105) (hi:=1828075062) (u:=5084) (v:=4957) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42838917120=1828080038 :=
  positive_midpoint (a:=42838794240) (b:=42838917120) (c:=42839040000) (lo:=1828075062) (mid:=1828080038) (hi:=1828085113) (u:=4976) (v:=5075) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839531520=1828105348 :=
  positive_midpoint (a:=42839040000) (b:=42839531520) (c:=42840023040) (lo:=1828085113) (mid:=1828105348) (hi:=1828125499) (u:=20235) (v:=20151) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839285760=1828095278 :=
  positive_midpoint (a:=42839040000) (b:=42839285760) (c:=42839531520) (lo:=1828085113) (mid:=1828095278) (hi:=1828105348) (u:=10165) (v:=10070) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839162880=1828090158 :=
  positive_midpoint (a:=42839040000) (b:=42839162880) (c:=42839285760) (lo:=1828085113) (mid:=1828090158) (hi:=1828095278) (u:=5045) (v:=5120) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839408640=1828100294 :=
  positive_midpoint (a:=42839285760) (b:=42839408640) (c:=42839531520) (lo:=1828095278) (mid:=1828100294) (hi:=1828105348) (u:=5016) (v:=5054) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839777280=1828115384 :=
  positive_midpoint (a:=42839531520) (b:=42839777280) (c:=42840023040) (lo:=1828105348) (mid:=1828115384) (hi:=1828125499) (u:=10036) (v:=10115) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839654400=1828110357 :=
  positive_midpoint (a:=42839531520) (b:=42839654400) (c:=42839777280) (lo:=1828105348) (mid:=1828110357) (hi:=1828115384) (u:=5009) (v:=5027) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : Nat.count Nat.Prime 42839900160=1828120399 :=
  positive_midpoint (a:=42839777280) (b:=42839900160) (c:=42840023040) (lo:=1828115384) (mid:=1828120399) (hi:=1828125499) (u:=5015) (v:=5100) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank233437FromCounts (h0 : Nat.count Nat.Prime 42809548800=1826880540) (h1 : Nat.count Nat.Prime 43312865280=1847434448) : (42838110496:ℕ).primeCounting=1828047016 := c240 h0 h1
end ConfirmedCensus42809548800To43312865280
