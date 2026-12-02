module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40292966400To40796282880Boundaries
import ConfirmedCensus40292966400To40796282880Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40292966400To40796282880
theorem c224 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318402560=1724995032 :=
  positive_midpoint (a:=40314716160) (b:=40318402560) (c:=40322211840) (lo:=1724843942) (mid:=1724995032) (hi:=1725151021) (u:=151090) (v:=155989) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316559360=1724919535 :=
  positive_midpoint (a:=40314716160) (b:=40316559360) (c:=40318402560) (lo:=1724843942) (mid:=1724919535) (hi:=1724995032) (u:=75593) (v:=75497) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315699200=1724884139 :=
  positive_midpoint (a:=40314716160) (b:=40315699200) (c:=40316559360) (lo:=1724843942) (mid:=1724884139) (hi:=1724919535) (u:=40197) (v:=35396) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315207680=1724864026 :=
  positive_midpoint (a:=40314716160) (b:=40315207680) (c:=40315699200) (lo:=1724843942) (mid:=1724864026) (hi:=1724884139) (u:=20084) (v:=20113) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314961920=1724853957 :=
  positive_midpoint (a:=40314716160) (b:=40314961920) (c:=40315207680) (lo:=1724843942) (mid:=1724853957) (hi:=1724864026) (u:=10015) (v:=10069) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40314839040=1724848913 :=
  positive_midpoint (a:=40314716160) (b:=40314839040) (c:=40314961920) (lo:=1724843942) (mid:=1724848913) (hi:=1724853957) (u:=4971) (v:=5044) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315084800=1724859019 :=
  positive_midpoint (a:=40314961920) (b:=40315084800) (c:=40315207680) (lo:=1724853957) (mid:=1724859019) (hi:=1724864026) (u:=5062) (v:=5007) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315453440=1724874059 :=
  positive_midpoint (a:=40315207680) (b:=40315453440) (c:=40315699200) (lo:=1724864026) (mid:=1724874059) (hi:=1724884139) (u:=10033) (v:=10080) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315330560=1724869077 :=
  positive_midpoint (a:=40315207680) (b:=40315330560) (c:=40315453440) (lo:=1724864026) (mid:=1724869077) (hi:=1724874059) (u:=5051) (v:=4982) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315576320=1724879147 :=
  positive_midpoint (a:=40315453440) (b:=40315576320) (c:=40315699200) (lo:=1724874059) (mid:=1724879147) (hi:=1724884139) (u:=5088) (v:=4992) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316067840=1724899305 :=
  positive_midpoint (a:=40315699200) (b:=40316067840) (c:=40316559360) (lo:=1724884139) (mid:=1724899305) (hi:=1724919535) (u:=15166) (v:=20230) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315915514=1724893066 :=
  positive_midpoint (a:=40315699200) (b:=40315915514) (c:=40316067840) (lo:=1724884139) (mid:=1724893066) (hi:=1724899305) (u:=8927) (v:=6239) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315822080=1724889218 :=
  positive_midpoint (a:=40315699200) (b:=40315822080) (c:=40315915514) (lo:=1724884139) (mid:=1724889218) (hi:=1724893066) (u:=5079) (v:=3848) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40315944960=1724894301 :=
  positive_midpoint (a:=40315915514) (b:=40315944960) (c:=40316067840) (lo:=1724893066) (mid:=1724894301) (hi:=1724899305) (u:=1235) (v:=5004) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316313600=1724909426 :=
  positive_midpoint (a:=40316067840) (b:=40316313600) (c:=40316559360) (lo:=1724899305) (mid:=1724909426) (hi:=1724919535) (u:=10121) (v:=10109) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316190720=1724904365 :=
  positive_midpoint (a:=40316067840) (b:=40316190720) (c:=40316313600) (lo:=1724899305) (mid:=1724904365) (hi:=1724909426) (u:=5060) (v:=5061) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316436480=1724914494 :=
  positive_midpoint (a:=40316313600) (b:=40316436480) (c:=40316559360) (lo:=1724909426) (mid:=1724914494) (hi:=1724919535) (u:=5068) (v:=5041) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317419520=1724954719 :=
  positive_midpoint (a:=40316559360) (b:=40317419520) (c:=40318402560) (lo:=1724919535) (mid:=1724954719) (hi:=1724995032) (u:=35184) (v:=40313) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317050880=1724939616 :=
  positive_midpoint (a:=40316559360) (b:=40317050880) (c:=40317419520) (lo:=1724919535) (mid:=1724939616) (hi:=1724954719) (u:=20081) (v:=15103) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316805120=1724929560 :=
  positive_midpoint (a:=40316559360) (b:=40316805120) (c:=40317050880) (lo:=1724919535) (mid:=1724929560) (hi:=1724939616) (u:=10025) (v:=10056) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316682240=1724924550 :=
  positive_midpoint (a:=40316559360) (b:=40316682240) (c:=40316805120) (lo:=1724919535) (mid:=1724924550) (hi:=1724929560) (u:=5015) (v:=5010) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40316928000=1724934590 :=
  positive_midpoint (a:=40316805120) (b:=40316928000) (c:=40317050880) (lo:=1724929560) (mid:=1724934590) (hi:=1724939616) (u:=5030) (v:=5026) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317215855=1724946317 :=
  positive_midpoint (a:=40317050880) (b:=40317215855) (c:=40317419520) (lo:=1724939616) (mid:=1724946317) (hi:=1724954719) (u:=6701) (v:=8402) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317173760=1724944612 :=
  positive_midpoint (a:=40317050880) (b:=40317173760) (c:=40317215855) (lo:=1724939616) (mid:=1724944612) (hi:=1724946317) (u:=4996) (v:=1705) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317296640=1724949671 :=
  positive_midpoint (a:=40317215855) (b:=40317296640) (c:=40317419520) (lo:=1724946317) (mid:=1724949671) (hi:=1724954719) (u:=3354) (v:=5048) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317911040=1724974944 :=
  positive_midpoint (a:=40317419520) (b:=40317911040) (c:=40318402560) (lo:=1724954719) (mid:=1724974944) (hi:=1724995032) (u:=20225) (v:=20088) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317665280=1724964866 :=
  positive_midpoint (a:=40317419520) (b:=40317665280) (c:=40317911040) (lo:=1724954719) (mid:=1724964866) (hi:=1724974944) (u:=10147) (v:=10078) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317542400=1724959820 :=
  positive_midpoint (a:=40317419520) (b:=40317542400) (c:=40317665280) (lo:=1724954719) (mid:=1724959820) (hi:=1724964866) (u:=5101) (v:=5046) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40317788160=1724969914 :=
  positive_midpoint (a:=40317665280) (b:=40317788160) (c:=40317911040) (lo:=1724964866) (mid:=1724969914) (hi:=1724974944) (u:=5048) (v:=5030) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318156800=1724984973 :=
  positive_midpoint (a:=40317911040) (b:=40318156800) (c:=40318402560) (lo:=1724974944) (mid:=1724984973) (hi:=1724995032) (u:=10029) (v:=10059) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318033920=1724979984 :=
  positive_midpoint (a:=40317911040) (b:=40318033920) (c:=40318156800) (lo:=1724974944) (mid:=1724979984) (hi:=1724984973) (u:=5040) (v:=4989) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318279680=1724990012 :=
  positive_midpoint (a:=40318156800) (b:=40318279680) (c:=40318402560) (lo:=1724984973) (mid:=1724990012) (hi:=1724995032) (u:=5039) (v:=5020) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320245760=1725070782 :=
  positive_midpoint (a:=40318402560) (b:=40320245760) (c:=40322211840) (lo:=1724995032) (mid:=1725070782) (hi:=1725151021) (u:=75750) (v:=80239) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319262720=1725030517 :=
  positive_midpoint (a:=40318402560) (b:=40319262720) (c:=40320245760) (lo:=1724995032) (mid:=1725030517) (hi:=1725070782) (u:=35485) (v:=40265) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318894080=1725015358 :=
  positive_midpoint (a:=40318402560) (b:=40318894080) (c:=40319262720) (lo:=1724995032) (mid:=1725015358) (hi:=1725030517) (u:=20326) (v:=15159) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318648320=1725005271 :=
  positive_midpoint (a:=40318402560) (b:=40318648320) (c:=40318894080) (lo:=1724995032) (mid:=1725005271) (hi:=1725015358) (u:=10239) (v:=10087) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318525440=1725000102 :=
  positive_midpoint (a:=40318402560) (b:=40318525440) (c:=40318648320) (lo:=1724995032) (mid:=1725000102) (hi:=1725005271) (u:=5070) (v:=5169) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40318771200=1725010206 :=
  positive_midpoint (a:=40318648320) (b:=40318771200) (c:=40318894080) (lo:=1725005271) (mid:=1725010206) (hi:=1725015358) (u:=4935) (v:=5152) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319139840=1725025416 :=
  positive_midpoint (a:=40318894080) (b:=40319139840) (c:=40319262720) (lo:=1725015358) (mid:=1725025416) (hi:=1725030517) (u:=10058) (v:=5101) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319016960=1725020370 :=
  positive_midpoint (a:=40318894080) (b:=40319016960) (c:=40319139840) (lo:=1725015358) (mid:=1725020370) (hi:=1725025416) (u:=5012) (v:=5046) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319166523=1725026517 :=
  positive_midpoint (a:=40319139840) (b:=40319166523) (c:=40319262720) (lo:=1725025416) (mid:=1725026517) (hi:=1725030517) (u:=1101) (v:=4000) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319754240=1725050616 :=
  positive_midpoint (a:=40319262720) (b:=40319754240) (c:=40320245760) (lo:=1725030517) (mid:=1725050616) (hi:=1725070782) (u:=20099) (v:=20166) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319508480=1725040593 :=
  positive_midpoint (a:=40319262720) (b:=40319508480) (c:=40319754240) (lo:=1725030517) (mid:=1725040593) (hi:=1725050616) (u:=10076) (v:=10023) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319385600=1725035570 :=
  positive_midpoint (a:=40319262720) (b:=40319385600) (c:=40319508480) (lo:=1725030517) (mid:=1725035570) (hi:=1725040593) (u:=5053) (v:=5023) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319631360=1725045575 :=
  positive_midpoint (a:=40319508480) (b:=40319631360) (c:=40319754240) (lo:=1725040593) (mid:=1725045575) (hi:=1725050616) (u:=4982) (v:=5041) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320000000=1725060639 :=
  positive_midpoint (a:=40319754240) (b:=40320000000) (c:=40320245760) (lo:=1725050616) (mid:=1725060639) (hi:=1725070782) (u:=10023) (v:=10143) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40319877120=1725055609 :=
  positive_midpoint (a:=40319754240) (b:=40319877120) (c:=40320000000) (lo:=1725050616) (mid:=1725055609) (hi:=1725060639) (u:=4993) (v:=5030) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320122880=1725065708 :=
  positive_midpoint (a:=40320000000) (b:=40320122880) (c:=40320245760) (lo:=1725060639) (mid:=1725065708) (hi:=1725070782) (u:=5069) (v:=5074) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321228800=1725110697 :=
  positive_midpoint (a:=40320245760) (b:=40321228800) (c:=40322211840) (lo:=1725070782) (mid:=1725110697) (hi:=1725151021) (u:=39915) (v:=40324) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320737280=1725090832 :=
  positive_midpoint (a:=40320245760) (b:=40320737280) (c:=40321228800) (lo:=1725070782) (mid:=1725090832) (hi:=1725110697) (u:=20050) (v:=19865) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320491520=1725080851 :=
  positive_midpoint (a:=40320245760) (b:=40320491520) (c:=40320737280) (lo:=1725070782) (mid:=1725080851) (hi:=1725090832) (u:=10069) (v:=9981) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320368640=1725075824 :=
  positive_midpoint (a:=40320245760) (b:=40320368640) (c:=40320491520) (lo:=1725070782) (mid:=1725075824) (hi:=1725080851) (u:=5042) (v:=5027) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320614400=1725085889 :=
  positive_midpoint (a:=40320491520) (b:=40320614400) (c:=40320737280) (lo:=1725080851) (mid:=1725085889) (hi:=1725090832) (u:=5038) (v:=4943) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320983040=1725100815 :=
  positive_midpoint (a:=40320737280) (b:=40320983040) (c:=40321228800) (lo:=1725090832) (mid:=1725100815) (hi:=1725110697) (u:=9983) (v:=9882) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40320860160=1725095860 :=
  positive_midpoint (a:=40320737280) (b:=40320860160) (c:=40320983040) (lo:=1725090832) (mid:=1725095860) (hi:=1725100815) (u:=5028) (v:=4955) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321105920=1725105777 :=
  positive_midpoint (a:=40320983040) (b:=40321105920) (c:=40321228800) (lo:=1725100815) (mid:=1725105777) (hi:=1725110697) (u:=4962) (v:=4920) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321720320=1725130899 :=
  positive_midpoint (a:=40321228800) (b:=40321720320) (c:=40322211840) (lo:=1725110697) (mid:=1725130899) (hi:=1725151021) (u:=20202) (v:=20122) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321474560=1725120793 :=
  positive_midpoint (a:=40321228800) (b:=40321474560) (c:=40321720320) (lo:=1725110697) (mid:=1725120793) (hi:=1725130899) (u:=10096) (v:=10106) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321351680=1725115726 :=
  positive_midpoint (a:=40321228800) (b:=40321351680) (c:=40321474560) (lo:=1725110697) (mid:=1725115726) (hi:=1725120793) (u:=5029) (v:=5067) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321597440=1725125844 :=
  positive_midpoint (a:=40321474560) (b:=40321597440) (c:=40321720320) (lo:=1725120793) (mid:=1725125844) (hi:=1725130899) (u:=5051) (v:=5055) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321966080=1725141038 :=
  positive_midpoint (a:=40321720320) (b:=40321966080) (c:=40322211840) (lo:=1725130899) (mid:=1725141038) (hi:=1725151021) (u:=10139) (v:=9983) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40321843200=1725135937 :=
  positive_midpoint (a:=40321720320) (b:=40321843200) (c:=40321966080) (lo:=1725130899) (mid:=1725135937) (hi:=1725141038) (u:=5038) (v:=5101) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : Nat.count Nat.Prime 40322088960=1725146033 :=
  positive_midpoint (a:=40321966080) (b:=40322088960) (c:=40322211840) (lo:=1725141038) (mid:=1725146033) (hi:=1725151021) (u:=4995) (v:=4988) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank248041FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40315915513:ℕ).primeCounting=1724893066 := c202 h0 h1
theorem rank248033FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40317215854:ℕ).primeCounting=1724946317 := c214 h0 h1
theorem rank248021FromCounts (h0 : Nat.count Nat.Prime 40292966400=1723953703) (h1 : Nat.count Nat.Prime 40796282880=1744561828) : (40319166522:ℕ).primeCounting=1725026517 := c231 h0 h1
end ConfirmedCensus40292966400To40796282880
