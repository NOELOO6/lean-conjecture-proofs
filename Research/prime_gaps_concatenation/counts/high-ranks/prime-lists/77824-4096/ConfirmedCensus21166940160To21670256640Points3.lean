module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus21166940160To21670256640Boundaries
import ConfirmedCensus21166940160To21670256640Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus21166940160To21670256640
theorem c224 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189550080=932298908 :=
  positive_midpoint (a:=21186232320) (b:=21189550080) (c:=21192744960) (lo:=932159488) (mid:=932298908) (hi:=932433417) (u:=139420) (v:=134509) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188075520=932237029 :=
  positive_midpoint (a:=21186232320) (b:=21188075520) (c:=21189550080) (lo:=932159488) (mid:=932237029) (hi:=932298908) (u:=77541) (v:=61879) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187092480=932195636 :=
  positive_midpoint (a:=21186232320) (b:=21187092480) (c:=21188075520) (lo:=932159488) (mid:=932195636) (hi:=932237029) (u:=36148) (v:=41393) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186600960=932174958 :=
  positive_midpoint (a:=21186232320) (b:=21186600960) (c:=21187092480) (lo:=932159488) (mid:=932174958) (hi:=932195636) (u:=15470) (v:=20678) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186478080=932169819 :=
  positive_midpoint (a:=21186232320) (b:=21186478080) (c:=21186600960) (lo:=932159488) (mid:=932169819) (hi:=932174958) (u:=10331) (v:=5139) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186355200=932164662 :=
  positive_midpoint (a:=21186232320) (b:=21186355200) (c:=21186478080) (lo:=932159488) (mid:=932164662) (hi:=932169819) (u:=5174) (v:=5157) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186575339=932173875 :=
  positive_midpoint (a:=21186478080) (b:=21186575339) (c:=21186600960) (lo:=932169819) (mid:=932173875) (hi:=932174958) (u:=4056) (v:=1083) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186846720=932185257 :=
  positive_midpoint (a:=21186600960) (b:=21186846720) (c:=21187092480) (lo:=932174958) (mid:=932185257) (hi:=932195636) (u:=10299) (v:=10379) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186723840=932180149 :=
  positive_midpoint (a:=21186600960) (b:=21186723840) (c:=21186846720) (lo:=932174958) (mid:=932180149) (hi:=932185257) (u:=5191) (v:=5108) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21186969600=932190424 :=
  positive_midpoint (a:=21186846720) (b:=21186969600) (c:=21187092480) (lo:=932185257) (mid:=932190424) (hi:=932195636) (u:=5167) (v:=5212) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187584000=932216375 :=
  positive_midpoint (a:=21187092480) (b:=21187584000) (c:=21188075520) (lo:=932195636) (mid:=932216375) (hi:=932237029) (u:=20739) (v:=20654) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187338240=932205996 :=
  positive_midpoint (a:=21187092480) (b:=21187338240) (c:=21187584000) (lo:=932195636) (mid:=932205996) (hi:=932216375) (u:=10360) (v:=10379) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187215360=932200829 :=
  positive_midpoint (a:=21187092480) (b:=21187215360) (c:=21187338240) (lo:=932195636) (mid:=932200829) (hi:=932205996) (u:=5193) (v:=5167) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187461120=932211205 :=
  positive_midpoint (a:=21187338240) (b:=21187461120) (c:=21187584000) (lo:=932205996) (mid:=932211205) (hi:=932216375) (u:=5209) (v:=5170) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187829760=932226658 :=
  positive_midpoint (a:=21187584000) (b:=21187829760) (c:=21188075520) (lo:=932216375) (mid:=932226658) (hi:=932237029) (u:=10283) (v:=10371) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187706880=932221472 :=
  positive_midpoint (a:=21187584000) (b:=21187706880) (c:=21187829760) (lo:=932216375) (mid:=932221472) (hi:=932226658) (u:=5097) (v:=5186) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21187952640=932231871 :=
  positive_midpoint (a:=21187829760) (b:=21187952640) (c:=21188075520) (lo:=932226658) (mid:=932231871) (hi:=932237029) (u:=5213) (v:=5158) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188812800=932267882 :=
  positive_midpoint (a:=21188075520) (b:=21188812800) (c:=21189550080) (lo:=932237029) (mid:=932267882) (hi:=932298908) (u:=30853) (v:=31026) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188444160=932252416 :=
  positive_midpoint (a:=21188075520) (b:=21188444160) (c:=21188812800) (lo:=932237029) (mid:=932252416) (hi:=932267882) (u:=15387) (v:=15466) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188281186=932245661 :=
  positive_midpoint (a:=21188075520) (b:=21188281186) (c:=21188444160) (lo:=932237029) (mid:=932245661) (hi:=932252416) (u:=8632) (v:=6755) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188198400=932242234 :=
  positive_midpoint (a:=21188075520) (b:=21188198400) (c:=21188281186) (lo:=932237029) (mid:=932242234) (hi:=932245661) (u:=5205) (v:=3427) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188321280=932247297 :=
  positive_midpoint (a:=21188281186) (b:=21188321280) (c:=21188444160) (lo:=932245661) (mid:=932247297) (hi:=932252416) (u:=1636) (v:=5119) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188689920=932262745 :=
  positive_midpoint (a:=21188444160) (b:=21188689920) (c:=21188812800) (lo:=932252416) (mid:=932262745) (hi:=932267882) (u:=10329) (v:=5137) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188567040=932257620 :=
  positive_midpoint (a:=21188444160) (b:=21188567040) (c:=21188689920) (lo:=932252416) (mid:=932257620) (hi:=932262745) (u:=5204) (v:=5125) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188730139=932264444 :=
  positive_midpoint (a:=21188689920) (b:=21188730139) (c:=21188812800) (lo:=932262745) (mid:=932264444) (hi:=932267882) (u:=1699) (v:=3438) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189181440=932283432 :=
  positive_midpoint (a:=21188812800) (b:=21189181440) (c:=21189550080) (lo:=932267882) (mid:=932283432) (hi:=932298908) (u:=15550) (v:=15476) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188999520=932275702 :=
  positive_midpoint (a:=21188812800) (b:=21188999520) (c:=21189181440) (lo:=932267882) (mid:=932275702) (hi:=932283432) (u:=7820) (v:=7730) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21188935680=932272987 :=
  positive_midpoint (a:=21188812800) (b:=21188935680) (c:=21188999520) (lo:=932267882) (mid:=932272987) (hi:=932275702) (u:=5105) (v:=2715) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189058560=932278203 :=
  positive_midpoint (a:=21188999520) (b:=21189058560) (c:=21189181440) (lo:=932275702) (mid:=932278203) (hi:=932283432) (u:=2501) (v:=5229) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189427200=932293759 :=
  positive_midpoint (a:=21189181440) (b:=21189427200) (c:=21189550080) (lo:=932283432) (mid:=932293759) (hi:=932298908) (u:=10327) (v:=5149) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189304320=932288567 :=
  positive_midpoint (a:=21189181440) (b:=21189304320) (c:=21189427200) (lo:=932283432) (mid:=932288567) (hi:=932293759) (u:=5135) (v:=5192) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189538302=932298420 :=
  positive_midpoint (a:=21189427200) (b:=21189538302) (c:=21189550080) (lo:=932293759) (mid:=932298420) (hi:=932298908) (u:=4661) (v:=488) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191024640=932361055 :=
  positive_midpoint (a:=21189550080) (b:=21191024640) (c:=21192744960) (lo:=932298908) (mid:=932361055) (hi:=932433417) (u:=62147) (v:=72362) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190287360=932329820 :=
  positive_midpoint (a:=21189550080) (b:=21190287360) (c:=21191024640) (lo:=932298908) (mid:=932329820) (hi:=932361055) (u:=30912) (v:=31235) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189897505=932313462 :=
  positive_midpoint (a:=21189550080) (b:=21189897505) (c:=21190287360) (lo:=932298908) (mid:=932313462) (hi:=932329820) (u:=14554) (v:=16358) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189672960=932304117 :=
  positive_midpoint (a:=21189550080) (b:=21189672960) (c:=21189897505) (lo:=932298908) (mid:=932304117) (hi:=932313462) (u:=5209) (v:=9345) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189628101=932302223 :=
  positive_midpoint (a:=21189550080) (b:=21189628101) (c:=21189672960) (lo:=932298908) (mid:=932302223) (hi:=932304117) (u:=3315) (v:=1894) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189795840=932309240 :=
  positive_midpoint (a:=21189672960) (b:=21189795840) (c:=21189897505) (lo:=932304117) (mid:=932309240) (hi:=932313462) (u:=5123) (v:=4222) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190041600=932319530 :=
  positive_midpoint (a:=21189897505) (b:=21190041600) (c:=21190287360) (lo:=932313462) (mid:=932319530) (hi:=932329820) (u:=6068) (v:=10290) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21189918720=932314367 :=
  positive_midpoint (a:=21189897505) (b:=21189918720) (c:=21190041600) (lo:=932313462) (mid:=932314367) (hi:=932319530) (u:=905) (v:=5163) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190164480=932324675 :=
  positive_midpoint (a:=21190041600) (b:=21190164480) (c:=21190287360) (lo:=932319530) (mid:=932324675) (hi:=932329820) (u:=5145) (v:=5145) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190656000=932345347 :=
  positive_midpoint (a:=21190287360) (b:=21190656000) (c:=21191024640) (lo:=932329820) (mid:=932345347) (hi:=932361055) (u:=15527) (v:=15708) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190533120=932340138 :=
  positive_midpoint (a:=21190287360) (b:=21190533120) (c:=21190656000) (lo:=932329820) (mid:=932340138) (hi:=932345347) (u:=10318) (v:=5209) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190410240=932334990 :=
  positive_midpoint (a:=21190287360) (b:=21190410240) (c:=21190533120) (lo:=932329820) (mid:=932334990) (hi:=932340138) (u:=5170) (v:=5148) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190615948=932343708 :=
  positive_midpoint (a:=21190533120) (b:=21190615948) (c:=21190656000) (lo:=932340138) (mid:=932343708) (hi:=932345347) (u:=3570) (v:=1639) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190885377=932355122 :=
  positive_midpoint (a:=21190656000) (b:=21190885377) (c:=21191024640) (lo:=932345347) (mid:=932355122) (hi:=932361055) (u:=9775) (v:=5933) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190778880=932350594 :=
  positive_midpoint (a:=21190656000) (b:=21190778880) (c:=21190885377) (lo:=932345347) (mid:=932350594) (hi:=932355122) (u:=5247) (v:=4528) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21190901760=932355816 :=
  positive_midpoint (a:=21190885377) (b:=21190901760) (c:=21191024640) (lo:=932355122) (mid:=932355816) (hi:=932361055) (u:=694) (v:=5239) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191884800=932397251 :=
  positive_midpoint (a:=21191024640) (b:=21191884800) (c:=21192744960) (lo:=932361055) (mid:=932397251) (hi:=932433417) (u:=36196) (v:=36166) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191393280=932376439 :=
  positive_midpoint (a:=21191024640) (b:=21191393280) (c:=21191884800) (lo:=932361055) (mid:=932376439) (hi:=932397251) (u:=15384) (v:=20812) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191244626=932370223 :=
  positive_midpoint (a:=21191024640) (b:=21191244626) (c:=21191393280) (lo:=932361055) (mid:=932370223) (hi:=932376439) (u:=9168) (v:=6216) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191147520=932366188 :=
  positive_midpoint (a:=21191024640) (b:=21191147520) (c:=21191244626) (lo:=932361055) (mid:=932366188) (hi:=932370223) (u:=5133) (v:=4035) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191270400=932371258 :=
  positive_midpoint (a:=21191244626) (b:=21191270400) (c:=21191393280) (lo:=932370223) (mid:=932371258) (hi:=932376439) (u:=1035) (v:=5181) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191639040=932386817 :=
  positive_midpoint (a:=21191393280) (b:=21191639040) (c:=21191884800) (lo:=932376439) (mid:=932386817) (hi:=932397251) (u:=10378) (v:=10434) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191516160=932381599 :=
  positive_midpoint (a:=21191393280) (b:=21191516160) (c:=21191639040) (lo:=932376439) (mid:=932381599) (hi:=932386817) (u:=5160) (v:=5218) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21191761920=932391980 :=
  positive_midpoint (a:=21191639040) (b:=21191761920) (c:=21191884800) (lo:=932386817) (mid:=932391980) (hi:=932397251) (u:=5163) (v:=5271) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192253440=932412861 :=
  positive_midpoint (a:=21191884800) (b:=21192253440) (c:=21192744960) (lo:=932397251) (mid:=932412861) (hi:=932433417) (u:=15610) (v:=20556) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192130560=932407691 :=
  positive_midpoint (a:=21191884800) (b:=21192130560) (c:=21192253440) (lo:=932397251) (mid:=932407691) (hi:=932412861) (u:=10440) (v:=5170) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192007680=932402496 :=
  positive_midpoint (a:=21191884800) (b:=21192007680) (c:=21192130560) (lo:=932397251) (mid:=932402496) (hi:=932407691) (u:=5245) (v:=5195) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192232623=932411958 :=
  positive_midpoint (a:=21192130560) (b:=21192232623) (c:=21192253440) (lo:=932407691) (mid:=932411958) (hi:=932412861) (u:=4267) (v:=903) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192499200=932423190 :=
  positive_midpoint (a:=21192253440) (b:=21192499200) (c:=21192744960) (lo:=932412861) (mid:=932423190) (hi:=932433417) (u:=10329) (v:=10227) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192376320=932418012 :=
  positive_midpoint (a:=21192253440) (b:=21192376320) (c:=21192499200) (lo:=932412861) (mid:=932418012) (hi:=932423190) (u:=5151) (v:=5178) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : Nat.count Nat.Prime 21192622080=932428325 :=
  positive_midpoint (a:=21192499200) (b:=21192622080) (c:=21192744960) (lo:=932423190) (mid:=932428325) (hi:=932433417) (u:=5135) (v:=5092) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank471997FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21186575338:ℕ).primeCounting=932173875 := c195 h0 h1
theorem rank471959FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21188281185:ℕ).primeCounting=932245661 := c210 h0 h1
theorem rank471949FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21188730138:ℕ).primeCounting=932264444 := c215 h0 h1
theorem rank471943FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21188999519:ℕ).primeCounting=932275702 := c218 h0 h1
theorem rank471931FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21189538301:ℕ).primeCounting=932298420 := c223 h0 h1
theorem rank471929FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21189628100:ℕ).primeCounting=932302223 := c225 h0 h1
theorem rank471923FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21189897504:ℕ).primeCounting=932313462 := c228 h0 h1
theorem rank471907FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21190615947:ℕ).primeCounting=932343708 := c235 h0 h1
theorem rank471901FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21190885376:ℕ).primeCounting=932355122 := c238 h0 h1
theorem rank471893FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21191244625:ℕ).primeCounting=932370223 := c242 h0 h1
theorem rank471871FromCounts (h0 : Nat.count Nat.Prime 21166940160=931348210) (h1 : Nat.count Nat.Prime 21670256640=952508335) : (21192232622:ℕ).primeCounting=932411958 := c251 h0 h1
end ConfirmedCensus21166940160To21670256640
