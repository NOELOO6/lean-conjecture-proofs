module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus40796282880To41299599360Boundaries
import ConfirmedCensus40796282880To41299599360Bounds4
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus40796282880To41299599360
theorem c288 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830197760=1745949307 :=
  positive_midpoint (a:=40826388480) (b:=40830197760) (c:=40833884160) (lo:=1745793838) (mid:=1745949307) (hi:=1746100257) (u:=155469) (v:=150950) b256_288 b288_320 (c256 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c272 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828231680=1745868986 :=
  positive_midpoint (a:=40826388480) (b:=40828231680) (c:=40830197760) (lo:=1745793838) (mid:=1745868986) (hi:=1745949307) (u:=75148) (v:=80321) b256_272 b272_288 (c256 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c264 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827248640=1745828799 :=
  positive_midpoint (a:=40826388480) (b:=40827248640) (c:=40828231680) (lo:=1745793838) (mid:=1745828799) (hi:=1745868986) (u:=34961) (v:=40187) b256_264 b264_272 (c256 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c260 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826757120=1745808671 :=
  positive_midpoint (a:=40826388480) (b:=40826757120) (c:=40827248640) (lo:=1745793838) (mid:=1745808671) (hi:=1745828799) (u:=14833) (v:=20128) b256_260 b260_264 (c256 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c258 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826511360=1745798773 :=
  positive_midpoint (a:=40826388480) (b:=40826511360) (c:=40826757120) (lo:=1745793838) (mid:=1745798773) (hi:=1745808671) (u:=4935) (v:=9898) b256_258 b258_260 (c256 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c257 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826491494=1745798010 :=
  positive_midpoint (a:=40826388480) (b:=40826491494) (c:=40826511360) (lo:=1745793838) (mid:=1745798010) (hi:=1745798773) (u:=4172) (v:=763) delta256 delta257 (c256 h0 h1) (c258 h0 h1) (by decide) (by decide)
theorem c259 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826634240=1745803722 :=
  positive_midpoint (a:=40826511360) (b:=40826634240) (c:=40826757120) (lo:=1745798773) (mid:=1745803722) (hi:=1745808671) (u:=4949) (v:=4949) delta258 delta259 (c258 h0 h1) (c260 h0 h1) (by decide) (by decide)
theorem c262 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827002880=1745818787 :=
  positive_midpoint (a:=40826757120) (b:=40827002880) (c:=40827248640) (lo:=1745808671) (mid:=1745818787) (hi:=1745828799) (u:=10116) (v:=10012) b260_262 b262_264 (c260 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c261 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40826880000=1745813752 :=
  positive_midpoint (a:=40826757120) (b:=40826880000) (c:=40827002880) (lo:=1745808671) (mid:=1745813752) (hi:=1745818787) (u:=5081) (v:=5035) delta260 delta261 (c260 h0 h1) (c262 h0 h1) (by decide) (by decide)
theorem c263 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827125760=1745823804 :=
  positive_midpoint (a:=40827002880) (b:=40827125760) (c:=40827248640) (lo:=1745818787) (mid:=1745823804) (hi:=1745828799) (u:=5017) (v:=4995) delta262 delta263 (c262 h0 h1) (c264 h0 h1) (by decide) (by decide)
theorem c268 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827740160=1745848938 :=
  positive_midpoint (a:=40827248640) (b:=40827740160) (c:=40828231680) (lo:=1745828799) (mid:=1745848938) (hi:=1745868986) (u:=20139) (v:=20048) b264_268 b268_272 (c264 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c266 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827494400=1745838827 :=
  positive_midpoint (a:=40827248640) (b:=40827494400) (c:=40827740160) (lo:=1745828799) (mid:=1745838827) (hi:=1745848938) (u:=10028) (v:=10111) b264_266 b266_268 (c264 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c265 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827371520=1745833787 :=
  positive_midpoint (a:=40827248640) (b:=40827371520) (c:=40827494400) (lo:=1745828799) (mid:=1745833787) (hi:=1745838827) (u:=4988) (v:=5040) delta264 delta265 (c264 h0 h1) (c266 h0 h1) (by decide) (by decide)
theorem c267 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827617280=1745843902 :=
  positive_midpoint (a:=40827494400) (b:=40827617280) (c:=40827740160) (lo:=1745838827) (mid:=1745843902) (hi:=1745848938) (u:=5075) (v:=5036) delta266 delta267 (c266 h0 h1) (c268 h0 h1) (by decide) (by decide)
theorem c270 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827985920=1745859021 :=
  positive_midpoint (a:=40827740160) (b:=40827985920) (c:=40828231680) (lo:=1745848938) (mid:=1745859021) (hi:=1745868986) (u:=10083) (v:=9965) b268_270 b270_272 (c268 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c269 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40827863040=1745853994 :=
  positive_midpoint (a:=40827740160) (b:=40827863040) (c:=40827985920) (lo:=1745848938) (mid:=1745853994) (hi:=1745859021) (u:=5056) (v:=5027) delta268 delta269 (c268 h0 h1) (c270 h0 h1) (by decide) (by decide)
theorem c271 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828108800=1745864000 :=
  positive_midpoint (a:=40827985920) (b:=40828108800) (c:=40828231680) (lo:=1745859021) (mid:=1745864000) (hi:=1745868986) (u:=4979) (v:=4986) delta270 delta271 (c270 h0 h1) (c272 h0 h1) (by decide) (by decide)
theorem c280 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829214720=1745909118 :=
  positive_midpoint (a:=40828231680) (b:=40829214720) (c:=40830197760) (lo:=1745868986) (mid:=1745909118) (hi:=1745949307) (u:=40132) (v:=40189) b272_280 b280_288 (c272 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c276 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828723200=1745889015 :=
  positive_midpoint (a:=40828231680) (b:=40828723200) (c:=40829214720) (lo:=1745868986) (mid:=1745889015) (hi:=1745909118) (u:=20029) (v:=20103) b272_276 b276_280 (c272 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c274 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828477440=1745879009 :=
  positive_midpoint (a:=40828231680) (b:=40828477440) (c:=40828723200) (lo:=1745868986) (mid:=1745879009) (hi:=1745889015) (u:=10023) (v:=10006) b272_274 b274_276 (c272 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c273 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828354560=1745874016 :=
  positive_midpoint (a:=40828231680) (b:=40828354560) (c:=40828477440) (lo:=1745868986) (mid:=1745874016) (hi:=1745879009) (u:=5030) (v:=4993) delta272 delta273 (c272 h0 h1) (c274 h0 h1) (by decide) (by decide)
theorem c275 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828600320=1745883986 :=
  positive_midpoint (a:=40828477440) (b:=40828600320) (c:=40828723200) (lo:=1745879009) (mid:=1745883986) (hi:=1745889015) (u:=4977) (v:=5029) delta274 delta275 (c274 h0 h1) (c276 h0 h1) (by decide) (by decide)
theorem c278 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828968960=1745899180 :=
  positive_midpoint (a:=40828723200) (b:=40828968960) (c:=40829214720) (lo:=1745889015) (mid:=1745899180) (hi:=1745909118) (u:=10165) (v:=9938) b276_278 b278_280 (c276 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c277 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40828846080=1745894064 :=
  positive_midpoint (a:=40828723200) (b:=40828846080) (c:=40828968960) (lo:=1745889015) (mid:=1745894064) (hi:=1745899180) (u:=5049) (v:=5116) delta276 delta277 (c276 h0 h1) (c278 h0 h1) (by decide) (by decide)
theorem c279 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829091840=1745904151 :=
  positive_midpoint (a:=40828968960) (b:=40829091840) (c:=40829214720) (lo:=1745899180) (mid:=1745904151) (hi:=1745909118) (u:=4971) (v:=4967) delta278 delta279 (c278 h0 h1) (c280 h0 h1) (by decide) (by decide)
theorem c284 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829706240=1745929306 :=
  positive_midpoint (a:=40829214720) (b:=40829706240) (c:=40830197760) (lo:=1745909118) (mid:=1745929306) (hi:=1745949307) (u:=20188) (v:=20001) b280_284 b284_288 (c280 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c282 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829460480=1745919312 :=
  positive_midpoint (a:=40829214720) (b:=40829460480) (c:=40829706240) (lo:=1745909118) (mid:=1745919312) (hi:=1745929306) (u:=10194) (v:=9994) b280_282 b282_284 (c280 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c281 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829337600=1745914267 :=
  positive_midpoint (a:=40829214720) (b:=40829337600) (c:=40829460480) (lo:=1745909118) (mid:=1745914267) (hi:=1745919312) (u:=5149) (v:=5045) delta280 delta281 (c280 h0 h1) (c282 h0 h1) (by decide) (by decide)
theorem c283 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829583360=1745924309 :=
  positive_midpoint (a:=40829460480) (b:=40829583360) (c:=40829706240) (lo:=1745919312) (mid:=1745924309) (hi:=1745929306) (u:=4997) (v:=4997) delta282 delta283 (c282 h0 h1) (c284 h0 h1) (by decide) (by decide)
theorem c286 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829952000=1745939283 :=
  positive_midpoint (a:=40829706240) (b:=40829952000) (c:=40830197760) (lo:=1745929306) (mid:=1745939283) (hi:=1745949307) (u:=9977) (v:=10024) b284_286 b286_288 (c284 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c285 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40829829120=1745934339 :=
  positive_midpoint (a:=40829706240) (b:=40829829120) (c:=40829952000) (lo:=1745929306) (mid:=1745934339) (hi:=1745939283) (u:=5033) (v:=4944) delta284 delta285 (c284 h0 h1) (c286 h0 h1) (by decide) (by decide)
theorem c287 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830074880=1745944263 :=
  positive_midpoint (a:=40829952000) (b:=40830074880) (c:=40830197760) (lo:=1745939283) (mid:=1745944263) (hi:=1745949307) (u:=4980) (v:=5044) delta286 delta287 (c286 h0 h1) (c288 h0 h1) (by decide) (by decide)
theorem c304 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832163840=1746029752 :=
  positive_midpoint (a:=40830197760) (b:=40832163840) (c:=40833884160) (lo:=1745949307) (mid:=1746029752) (hi:=1746100257) (u:=80445) (v:=70505) b288_304 b304_320 (c288 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c296 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831180800=1745989321 :=
  positive_midpoint (a:=40830197760) (b:=40831180800) (c:=40832163840) (lo:=1745949307) (mid:=1745989321) (hi:=1746029752) (u:=40014) (v:=40431) b288_296 b296_304 (c288 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c292 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830689280=1745969296 :=
  positive_midpoint (a:=40830197760) (b:=40830689280) (c:=40831180800) (lo:=1745949307) (mid:=1745969296) (hi:=1745989321) (u:=19989) (v:=20025) b288_292 b292_296 (c288 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c290 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830443520=1745959244 :=
  positive_midpoint (a:=40830197760) (b:=40830443520) (c:=40830689280) (lo:=1745949307) (mid:=1745959244) (hi:=1745969296) (u:=9937) (v:=10052) b288_290 b290_292 (c288 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c289 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830320640=1745954242 :=
  positive_midpoint (a:=40830197760) (b:=40830320640) (c:=40830443520) (lo:=1745949307) (mid:=1745954242) (hi:=1745959244) (u:=4935) (v:=5002) delta288 delta289 (c288 h0 h1) (c290 h0 h1) (by decide) (by decide)
theorem c291 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830566400=1745964302 :=
  positive_midpoint (a:=40830443520) (b:=40830566400) (c:=40830689280) (lo:=1745959244) (mid:=1745964302) (hi:=1745969296) (u:=5058) (v:=4994) delta290 delta291 (c290 h0 h1) (c292 h0 h1) (by decide) (by decide)
theorem c294 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830935040=1745979328 :=
  positive_midpoint (a:=40830689280) (b:=40830935040) (c:=40831180800) (lo:=1745969296) (mid:=1745979328) (hi:=1745989321) (u:=10032) (v:=9993) b292_294 b294_296 (c292 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c293 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40830812160=1745974348 :=
  positive_midpoint (a:=40830689280) (b:=40830812160) (c:=40830935040) (lo:=1745969296) (mid:=1745974348) (hi:=1745979328) (u:=5052) (v:=4980) delta292 delta293 (c292 h0 h1) (c294 h0 h1) (by decide) (by decide)
theorem c295 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831057920=1745984338 :=
  positive_midpoint (a:=40830935040) (b:=40831057920) (c:=40831180800) (lo:=1745979328) (mid:=1745984338) (hi:=1745989321) (u:=5010) (v:=4983) delta294 delta295 (c294 h0 h1) (c296 h0 h1) (by decide) (by decide)
theorem c300 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831672320=1746009587 :=
  positive_midpoint (a:=40831180800) (b:=40831672320) (c:=40832163840) (lo:=1745989321) (mid:=1746009587) (hi:=1746029752) (u:=20266) (v:=20165) b296_300 b300_304 (c296 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c298 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831426560=1745999472 :=
  positive_midpoint (a:=40831180800) (b:=40831426560) (c:=40831672320) (lo:=1745989321) (mid:=1745999472) (hi:=1746009587) (u:=10151) (v:=10115) b296_298 b298_300 (c296 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c297 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831303680=1745994389 :=
  positive_midpoint (a:=40831180800) (b:=40831303680) (c:=40831426560) (lo:=1745989321) (mid:=1745994389) (hi:=1745999472) (u:=5068) (v:=5083) delta296 delta297 (c296 h0 h1) (c298 h0 h1) (by decide) (by decide)
theorem c299 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831549440=1746004546 :=
  positive_midpoint (a:=40831426560) (b:=40831549440) (c:=40831672320) (lo:=1745999472) (mid:=1746004546) (hi:=1746009587) (u:=5074) (v:=5041) delta298 delta299 (c298 h0 h1) (c300 h0 h1) (by decide) (by decide)
theorem c302 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831918080=1746019634 :=
  positive_midpoint (a:=40831672320) (b:=40831918080) (c:=40832163840) (lo:=1746009587) (mid:=1746019634) (hi:=1746029752) (u:=10047) (v:=10118) b300_302 b302_304 (c300 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c301 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40831795200=1746014636 :=
  positive_midpoint (a:=40831672320) (b:=40831795200) (c:=40831918080) (lo:=1746009587) (mid:=1746014636) (hi:=1746019634) (u:=5049) (v:=4998) delta300 delta301 (c300 h0 h1) (c302 h0 h1) (by decide) (by decide)
theorem c303 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832040960=1746024724 :=
  positive_midpoint (a:=40831918080) (b:=40832040960) (c:=40832163840) (lo:=1746019634) (mid:=1746024724) (hi:=1746029752) (u:=5090) (v:=5028) delta302 delta303 (c302 h0 h1) (c304 h0 h1) (by decide) (by decide)
theorem c312 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833024000=1746065049 :=
  positive_midpoint (a:=40832163840) (b:=40833024000) (c:=40833884160) (lo:=1746029752) (mid:=1746065049) (hi:=1746100257) (u:=35297) (v:=35208) b304_312 b312_320 (c304 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c308 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832655360=1746049871 :=
  positive_midpoint (a:=40832163840) (b:=40832655360) (c:=40833024000) (lo:=1746029752) (mid:=1746049871) (hi:=1746065049) (u:=20119) (v:=15178) b304_308 b308_312 (c304 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c306 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832409600=1746039761 :=
  positive_midpoint (a:=40832163840) (b:=40832409600) (c:=40832655360) (lo:=1746029752) (mid:=1746039761) (hi:=1746049871) (u:=10009) (v:=10110) b304_306 b306_308 (c304 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c305 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832286720=1746034797 :=
  positive_midpoint (a:=40832163840) (b:=40832286720) (c:=40832409600) (lo:=1746029752) (mid:=1746034797) (hi:=1746039761) (u:=5045) (v:=4964) delta304 delta305 (c304 h0 h1) (c306 h0 h1) (by decide) (by decide)
theorem c307 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832532480=1746044796 :=
  positive_midpoint (a:=40832409600) (b:=40832532480) (c:=40832655360) (lo:=1746039761) (mid:=1746044796) (hi:=1746049871) (u:=5035) (v:=5075) delta306 delta307 (c306 h0 h1) (c308 h0 h1) (by decide) (by decide)
theorem c310 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832826326=1746056837 :=
  positive_midpoint (a:=40832655360) (b:=40832826326) (c:=40833024000) (lo:=1746049871) (mid:=1746056837) (hi:=1746065049) (u:=6966) (v:=8212) b308_310 b310_312 (c308 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c309 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832778240=1746054930 :=
  positive_midpoint (a:=40832655360) (b:=40832778240) (c:=40832826326) (lo:=1746049871) (mid:=1746054930) (hi:=1746056837) (u:=5059) (v:=1907) delta308 delta309 (c308 h0 h1) (c310 h0 h1) (by decide) (by decide)
theorem c311 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40832901120=1746059953 :=
  positive_midpoint (a:=40832826326) (b:=40832901120) (c:=40833024000) (lo:=1746056837) (mid:=1746059953) (hi:=1746065049) (u:=3116) (v:=5096) delta310 delta311 (c310 h0 h1) (c312 h0 h1) (by decide) (by decide)
theorem c316 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833493265=1746084301 :=
  positive_midpoint (a:=40833024000) (b:=40833493265) (c:=40833884160) (lo:=1746065049) (mid:=1746084301) (hi:=1746100257) (u:=19252) (v:=15956) b312_316 b316_320 (c312 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c314 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833269760=1746075122 :=
  positive_midpoint (a:=40833024000) (b:=40833269760) (c:=40833493265) (lo:=1746065049) (mid:=1746075122) (hi:=1746084301) (u:=10073) (v:=9179) b312_314 b314_316 (c312 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c313 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833146880=1746070057 :=
  positive_midpoint (a:=40833024000) (b:=40833146880) (c:=40833269760) (lo:=1746065049) (mid:=1746070057) (hi:=1746075122) (u:=5008) (v:=5065) delta312 delta313 (c312 h0 h1) (c314 h0 h1) (by decide) (by decide)
theorem c315 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833392640=1746080158 :=
  positive_midpoint (a:=40833269760) (b:=40833392640) (c:=40833493265) (lo:=1746075122) (mid:=1746080158) (hi:=1746084301) (u:=5036) (v:=4143) delta314 delta315 (c314 h0 h1) (c316 h0 h1) (by decide) (by decide)
theorem c318 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833638400=1746090199 :=
  positive_midpoint (a:=40833493265) (b:=40833638400) (c:=40833884160) (lo:=1746084301) (mid:=1746090199) (hi:=1746100257) (u:=5898) (v:=10058) b316_318 b318_320 (c316 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem c317 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833515520=1746085204 :=
  positive_midpoint (a:=40833493265) (b:=40833515520) (c:=40833638400) (lo:=1746084301) (mid:=1746085204) (hi:=1746090199) (u:=903) (v:=4995) delta316 delta317 (c316 h0 h1) (c318 h0 h1) (by decide) (by decide)
theorem c319 (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : Nat.count Nat.Prime 40833761280=1746095205 :=
  positive_midpoint (a:=40833638400) (b:=40833761280) (c:=40833884160) (lo:=1746090199) (mid:=1746095205) (hi:=1746100257) (u:=5006) (v:=5052) delta318 delta319 (c318 h0 h1) (c320 h0 h1) (by decide) (by decide)
theorem rank244939FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40826491493:ℕ).primeCounting=1745798010 := c257 h0 h1
theorem rank244901FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40832826325:ℕ).primeCounting=1746056837 := c310 h0 h1
theorem rank244897FromCounts (h0 : Nat.count Nat.Prime 40796282880=1744561828) (h1 : Nat.count Nat.Prime 41299599360=1765153476) : (40833493264:ℕ).primeCounting=1746084301 := c316 h0 h1
end ConfirmedCensus40796282880To41299599360
