module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus24186839040To24690155520Boundaries
import ConfirmedCensus24186839040To24690155520Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus24186839040To24690155520
theorem c224 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210677760=1058999447 :=
  positive_midpoint (a:=24207605760) (b:=24210677760) (c:=24214118400) (lo:=1058870590) (mid:=1058999447) (hi:=1059143295) (u:=128857) (v:=143848) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208957440=1058927391 :=
  positive_midpoint (a:=24207605760) (b:=24208957440) (c:=24210677760) (lo:=1058870590) (mid:=1058927391) (hi:=1058999447) (u:=56801) (v:=72056) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208220160=1058896331 :=
  positive_midpoint (a:=24207605760) (b:=24208220160) (c:=24208957440) (lo:=1058870590) (mid:=1058896331) (hi:=1058927391) (u:=25741) (v:=31060) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207858355=1058881204 :=
  positive_midpoint (a:=24207605760) (b:=24207858355) (c:=24208220160) (lo:=1058870590) (mid:=1058881204) (hi:=1058896331) (u:=10614) (v:=15127) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207728640=1058875710 :=
  positive_midpoint (a:=24207605760) (b:=24207728640) (c:=24207858355) (lo:=1058870590) (mid:=1058875710) (hi:=1058881204) (u:=5120) (v:=5494) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207623950=1058871357 :=
  positive_midpoint (a:=24207605760) (b:=24207623950) (c:=24207728640) (lo:=1058870590) (mid:=1058871357) (hi:=1058875710) (u:=767) (v:=4353) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207851520=1058880917 :=
  positive_midpoint (a:=24207728640) (b:=24207851520) (c:=24207858355) (lo:=1058875710) (mid:=1058880917) (hi:=1058881204) (u:=5207) (v:=287) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207975560=1058886152 :=
  positive_midpoint (a:=24207858355) (b:=24207975560) (c:=24208220160) (lo:=1058881204) (mid:=1058886152) (hi:=1058896331) (u:=4948) (v:=10179) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24207974400=1058886106 :=
  positive_midpoint (a:=24207858355) (b:=24207974400) (c:=24207975560) (lo:=1058881204) (mid:=1058886106) (hi:=1058886152) (u:=4902) (v:=46) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208097280=1058891236 :=
  positive_midpoint (a:=24207975560) (b:=24208097280) (c:=24208220160) (lo:=1058886152) (mid:=1058891236) (hi:=1058896331) (u:=5084) (v:=5095) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208588800=1058911749 :=
  positive_midpoint (a:=24208220160) (b:=24208588800) (c:=24208957440) (lo:=1058896331) (mid:=1058911749) (hi:=1058927391) (u:=15418) (v:=15642) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208343040=1058901530 :=
  positive_midpoint (a:=24208220160) (b:=24208343040) (c:=24208588800) (lo:=1058896331) (mid:=1058901530) (hi:=1058911749) (u:=5199) (v:=10219) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208327181=1058900857 :=
  positive_midpoint (a:=24208220160) (b:=24208327181) (c:=24208343040) (lo:=1058896331) (mid:=1058900857) (hi:=1058901530) (u:=4526) (v:=673) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208465920=1058906699 :=
  positive_midpoint (a:=24208343040) (b:=24208465920) (c:=24208588800) (lo:=1058901530) (mid:=1058906699) (hi:=1058911749) (u:=5169) (v:=5050) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208834560=1058922234 :=
  positive_midpoint (a:=24208588800) (b:=24208834560) (c:=24208957440) (lo:=1058911749) (mid:=1058922234) (hi:=1058927391) (u:=10485) (v:=5157) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208711680=1058917088 :=
  positive_midpoint (a:=24208588800) (b:=24208711680) (c:=24208834560) (lo:=1058911749) (mid:=1058917088) (hi:=1058922234) (u:=5339) (v:=5146) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24208913238=1058925514 :=
  positive_midpoint (a:=24208834560) (b:=24208913238) (c:=24208957440) (lo:=1058922234) (mid:=1058925514) (hi:=1058927391) (u:=3280) (v:=1877) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209817600=1058963529 :=
  positive_midpoint (a:=24208957440) (b:=24209817600) (c:=24210677760) (lo:=1058927391) (mid:=1058963529) (hi:=1058999447) (u:=36138) (v:=35918) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209326080=1058942877 :=
  positive_midpoint (a:=24208957440) (b:=24209326080) (c:=24209817600) (lo:=1058927391) (mid:=1058942877) (hi:=1058963529) (u:=15486) (v:=20652) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209080320=1058932550 :=
  positive_midpoint (a:=24208957440) (b:=24209080320) (c:=24209326080) (lo:=1058927391) (mid:=1058932550) (hi:=1058942877) (u:=5159) (v:=10327) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209030453=1058930473 :=
  positive_midpoint (a:=24208957440) (b:=24209030453) (c:=24209080320) (lo:=1058927391) (mid:=1058930473) (hi:=1058932550) (u:=3082) (v:=2077) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209203200=1058937686 :=
  positive_midpoint (a:=24209080320) (b:=24209203200) (c:=24209326080) (lo:=1058932550) (mid:=1058937686) (hi:=1058942877) (u:=5136) (v:=5191) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209571840=1058953250 :=
  positive_midpoint (a:=24209326080) (b:=24209571840) (c:=24209817600) (lo:=1058942877) (mid:=1058953250) (hi:=1058963529) (u:=10373) (v:=10279) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209448960=1058947969 :=
  positive_midpoint (a:=24209326080) (b:=24209448960) (c:=24209571840) (lo:=1058942877) (mid:=1058947969) (hi:=1058953250) (u:=5092) (v:=5281) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209694720=1058958407 :=
  positive_midpoint (a:=24209571840) (b:=24209694720) (c:=24209817600) (lo:=1058953250) (mid:=1058958407) (hi:=1058963529) (u:=5157) (v:=5122) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210186240=1058978916 :=
  positive_midpoint (a:=24209817600) (b:=24210186240) (c:=24210677760) (lo:=1058963529) (mid:=1058978916) (hi:=1058999447) (u:=15387) (v:=20531) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209968213=1058969819 :=
  positive_midpoint (a:=24209817600) (b:=24209968213) (c:=24210186240) (lo:=1058963529) (mid:=1058969819) (hi:=1058978916) (u:=6290) (v:=9097) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24209940480=1058968626 :=
  positive_midpoint (a:=24209817600) (b:=24209940480) (c:=24209968213) (lo:=1058963529) (mid:=1058968626) (hi:=1058969819) (u:=5097) (v:=1193) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210063360=1058973788 :=
  positive_midpoint (a:=24209968213) (b:=24210063360) (c:=24210186240) (lo:=1058969819) (mid:=1058973788) (hi:=1058978916) (u:=3969) (v:=5128) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210432000=1058989175 :=
  positive_midpoint (a:=24210186240) (b:=24210432000) (c:=24210677760) (lo:=1058978916) (mid:=1058989175) (hi:=1058999447) (u:=10259) (v:=10272) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210309120=1058984070 :=
  positive_midpoint (a:=24210186240) (b:=24210309120) (c:=24210432000) (lo:=1058978916) (mid:=1058984070) (hi:=1058989175) (u:=5154) (v:=5105) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210554880=1058994275 :=
  positive_midpoint (a:=24210432000) (b:=24210554880) (c:=24210677760) (lo:=1058989175) (mid:=1058994275) (hi:=1058999447) (u:=5100) (v:=5172) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212398080=1059071250 :=
  positive_midpoint (a:=24210677760) (b:=24212398080) (c:=24214118400) (lo:=1058999447) (mid:=1059071250) (hi:=1059143295) (u:=71803) (v:=72045) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211492227=1059033490 :=
  positive_midpoint (a:=24210677760) (b:=24211492227) (c:=24212398080) (lo:=1058999447) (mid:=1059033490) (hi:=1059071250) (u:=34043) (v:=37760) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211140515=1059018798 :=
  positive_midpoint (a:=24210677760) (b:=24211140515) (c:=24211492227) (lo:=1058999447) (mid:=1059018798) (hi:=1059033490) (u:=19351) (v:=14692) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210923520=1059009783 :=
  positive_midpoint (a:=24210677760) (b:=24210923520) (c:=24211140515) (lo:=1058999447) (mid:=1059009783) (hi:=1059018798) (u:=10336) (v:=9015) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24210800640=1059004569 :=
  positive_midpoint (a:=24210677760) (b:=24210800640) (c:=24210923520) (lo:=1058999447) (mid:=1059004569) (hi:=1059009783) (u:=5122) (v:=5214) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211046400=1059014938 :=
  positive_midpoint (a:=24210923520) (b:=24211046400) (c:=24211140515) (lo:=1059009783) (mid:=1059014938) (hi:=1059018798) (u:=5155) (v:=3860) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211292160=1059025142 :=
  positive_midpoint (a:=24211140515) (b:=24211292160) (c:=24211492227) (lo:=1059018798) (mid:=1059025142) (hi:=1059033490) (u:=6344) (v:=8348) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211169280=1059020028 :=
  positive_midpoint (a:=24211140515) (b:=24211169280) (c:=24211292160) (lo:=1059018798) (mid:=1059020028) (hi:=1059025142) (u:=1230) (v:=5114) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211415040=1059030266 :=
  positive_midpoint (a:=24211292160) (b:=24211415040) (c:=24211492227) (lo:=1059025142) (mid:=1059030266) (hi:=1059033490) (u:=5124) (v:=3224) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211906560=1059050715 :=
  positive_midpoint (a:=24211492227) (b:=24211906560) (c:=24212398080) (lo:=1059033490) (mid:=1059050715) (hi:=1059071250) (u:=17225) (v:=20535) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211660800=1059040496 :=
  positive_midpoint (a:=24211492227) (b:=24211660800) (c:=24211906560) (lo:=1059033490) (mid:=1059040496) (hi:=1059050715) (u:=7006) (v:=10219) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211537920=1059035414 :=
  positive_midpoint (a:=24211492227) (b:=24211537920) (c:=24211660800) (lo:=1059033490) (mid:=1059035414) (hi:=1059040496) (u:=1924) (v:=5082) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24211783680=1059045576 :=
  positive_midpoint (a:=24211660800) (b:=24211783680) (c:=24211906560) (lo:=1059040496) (mid:=1059045576) (hi:=1059050715) (u:=5080) (v:=5139) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212152320=1059061019 :=
  positive_midpoint (a:=24211906560) (b:=24212152320) (c:=24212398080) (lo:=1059050715) (mid:=1059061019) (hi:=1059071250) (u:=10304) (v:=10231) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212029440=1059055893 :=
  positive_midpoint (a:=24211906560) (b:=24212029440) (c:=24212152320) (lo:=1059050715) (mid:=1059055893) (hi:=1059061019) (u:=5178) (v:=5126) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212275200=1059066149 :=
  positive_midpoint (a:=24212152320) (b:=24212275200) (c:=24212398080) (lo:=1059061019) (mid:=1059066149) (hi:=1059071250) (u:=5130) (v:=5101) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213258240=1059107045 :=
  positive_midpoint (a:=24212398080) (b:=24213258240) (c:=24214118400) (lo:=1059071250) (mid:=1059107045) (hi:=1059143295) (u:=35795) (v:=36250) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212766720=1059086625 :=
  positive_midpoint (a:=24212398080) (b:=24212766720) (c:=24213258240) (lo:=1059071250) (mid:=1059086625) (hi:=1059107045) (u:=15375) (v:=20420) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212547427=1059077471 :=
  positive_midpoint (a:=24212398080) (b:=24212547427) (c:=24212766720) (lo:=1059071250) (mid:=1059077471) (hi:=1059086625) (u:=6221) (v:=9154) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212520960=1059076338 :=
  positive_midpoint (a:=24212398080) (b:=24212520960) (c:=24212547427) (lo:=1059071250) (mid:=1059076338) (hi:=1059077471) (u:=5088) (v:=1133) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212643840=1059081480 :=
  positive_midpoint (a:=24212547427) (b:=24212643840) (c:=24212766720) (lo:=1059077471) (mid:=1059081480) (hi:=1059086625) (u:=4009) (v:=5145) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213012480=1059096767 :=
  positive_midpoint (a:=24212766720) (b:=24213012480) (c:=24213258240) (lo:=1059086625) (mid:=1059096767) (hi:=1059107045) (u:=10142) (v:=10278) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24212889600=1059091602 :=
  positive_midpoint (a:=24212766720) (b:=24212889600) (c:=24213012480) (lo:=1059086625) (mid:=1059091602) (hi:=1059096767) (u:=4977) (v:=5165) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213135360=1059101845 :=
  positive_midpoint (a:=24213012480) (b:=24213135360) (c:=24213258240) (lo:=1059096767) (mid:=1059101845) (hi:=1059107045) (u:=5078) (v:=5200) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213749760=1059127862 :=
  positive_midpoint (a:=24213258240) (b:=24213749760) (c:=24214118400) (lo:=1059107045) (mid:=1059127862) (hi:=1059143295) (u:=20817) (v:=15433) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213504000=1059117483 :=
  positive_midpoint (a:=24213258240) (b:=24213504000) (c:=24213749760) (lo:=1059107045) (mid:=1059117483) (hi:=1059127862) (u:=10438) (v:=10379) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213381120=1059112319 :=
  positive_midpoint (a:=24213258240) (b:=24213381120) (c:=24213504000) (lo:=1059107045) (mid:=1059112319) (hi:=1059117483) (u:=5274) (v:=5164) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213626880=1059122657 :=
  positive_midpoint (a:=24213504000) (b:=24213626880) (c:=24213749760) (lo:=1059117483) (mid:=1059122657) (hi:=1059127862) (u:=5174) (v:=5205) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213872640=1059133054 :=
  positive_midpoint (a:=24213749760) (b:=24213872640) (c:=24214118400) (lo:=1059127862) (mid:=1059133054) (hi:=1059143295) (u:=5192) (v:=10241) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213837240=1059131567 :=
  positive_midpoint (a:=24213749760) (b:=24213837240) (c:=24213872640) (lo:=1059127862) (mid:=1059131567) (hi:=1059133054) (u:=3705) (v:=1487) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : Nat.count Nat.Prime 24213995520=1059138118 :=
  positive_midpoint (a:=24213872640) (b:=24213995520) (c:=24214118400) (lo:=1059133054) (mid:=1059138118) (hi:=1059143295) (u:=5064) (v:=5177) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank413093FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24207623949:ℕ).primeCounting=1058871357 := c193 h0 h1
theorem rank413089FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24207858354:ℕ).primeCounting=1058881204 := c196 h0 h1
theorem rank413087FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24207975559:ℕ).primeCounting=1058886152 := c198 h0 h1
theorem rank413081FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24208327180:ℕ).primeCounting=1058900857 := c201 h0 h1
theorem rank413071FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24208913237:ℕ).primeCounting=1058925514 := c207 h0 h1
theorem rank413069FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24209030452:ℕ).primeCounting=1058930473 := c209 h0 h1
theorem rank413053FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24209968212:ℕ).primeCounting=1058969819 := c218 h0 h1
theorem rank413033FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24211140514:ℕ).primeCounting=1059018798 := c228 h0 h1
theorem rank413027FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24211492226:ℕ).primeCounting=1059033490 := c232 h0 h1
theorem rank413009FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24212547426:ℕ).primeCounting=1059077471 := c242 h0 h1
theorem rank412987FromCounts (h0 : Nat.count Nat.Prime 24186839040=1058002481) (h1 : Nat.count Nat.Prime 24690155520=1079042718) : (24213837239:ℕ).primeCounting=1059131567 := c253 h0 h1
end ConfirmedCensus24186839040To24690155520
