module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c224 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829212160=1786815729 :=
  positive_midpoint (a:=41825648640) (b:=41829212160) (c:=41833021440) (lo:=1786669986) (mid:=1786815729) (hi:=1786971329) (u:=145743) (v:=155600) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827368960=1786740479 :=
  positive_midpoint (a:=41825648640) (b:=41827368960) (c:=41829212160) (lo:=1786669986) (mid:=1786740479) (hi:=1786815729) (u:=70493) (v:=75250) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826508800=1786705294 :=
  positive_midpoint (a:=41825648640) (b:=41826508800) (c:=41827368960) (lo:=1786669986) (mid:=1786705294) (hi:=1786740479) (u:=35308) (v:=35185) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826017280=1786685157 :=
  positive_midpoint (a:=41825648640) (b:=41826017280) (c:=41826508800) (lo:=1786669986) (mid:=1786685157) (hi:=1786705294) (u:=15171) (v:=20137) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825778901=1786675393 :=
  positive_midpoint (a:=41825648640) (b:=41825778901) (c:=41826017280) (lo:=1786669986) (mid:=1786675393) (hi:=1786685157) (u:=5407) (v:=9764) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825771520=1786675089 :=
  positive_midpoint (a:=41825648640) (b:=41825771520) (c:=41825778901) (lo:=1786669986) (mid:=1786675089) (hi:=1786675393) (u:=5103) (v:=304) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825894400=1786680145 :=
  positive_midpoint (a:=41825778901) (b:=41825894400) (c:=41826017280) (lo:=1786675393) (mid:=1786680145) (hi:=1786685157) (u:=4752) (v:=5012) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826263040=1786695241 :=
  positive_midpoint (a:=41826017280) (b:=41826263040) (c:=41826508800) (lo:=1786685157) (mid:=1786695241) (hi:=1786705294) (u:=10084) (v:=10053) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826140160=1786690126 :=
  positive_midpoint (a:=41826017280) (b:=41826140160) (c:=41826263040) (lo:=1786685157) (mid:=1786690126) (hi:=1786695241) (u:=4969) (v:=5115) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826385920=1786700278 :=
  positive_midpoint (a:=41826263040) (b:=41826385920) (c:=41826508800) (lo:=1786695241) (mid:=1786700278) (hi:=1786705294) (u:=5037) (v:=5016) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826877440=1786720355 :=
  positive_midpoint (a:=41826508800) (b:=41826877440) (c:=41827368960) (lo:=1786705294) (mid:=1786720355) (hi:=1786740479) (u:=15061) (v:=20124) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826754560=1786715309 :=
  positive_midpoint (a:=41826508800) (b:=41826754560) (c:=41826877440) (lo:=1786705294) (mid:=1786715309) (hi:=1786720355) (u:=10015) (v:=5046) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826631680=1786710344 :=
  positive_midpoint (a:=41826508800) (b:=41826631680) (c:=41826754560) (lo:=1786705294) (mid:=1786710344) (hi:=1786715309) (u:=5050) (v:=4965) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41826828565=1786718348 :=
  positive_midpoint (a:=41826754560) (b:=41826828565) (c:=41826877440) (lo:=1786715309) (mid:=1786718348) (hi:=1786720355) (u:=3039) (v:=2007) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827123200=1786730440 :=
  positive_midpoint (a:=41826877440) (b:=41827123200) (c:=41827368960) (lo:=1786720355) (mid:=1786730440) (hi:=1786740479) (u:=10085) (v:=10039) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827000320=1786725389 :=
  positive_midpoint (a:=41826877440) (b:=41827000320) (c:=41827123200) (lo:=1786720355) (mid:=1786725389) (hi:=1786730440) (u:=5034) (v:=5051) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827246080=1786735419 :=
  positive_midpoint (a:=41827123200) (b:=41827246080) (c:=41827368960) (lo:=1786730440) (mid:=1786735419) (hi:=1786740479) (u:=4979) (v:=5060) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828352000=1786780735 :=
  positive_midpoint (a:=41827368960) (b:=41828352000) (c:=41829212160) (lo:=1786740479) (mid:=1786780735) (hi:=1786815729) (u:=40256) (v:=34994) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827860480=1786760728 :=
  positive_midpoint (a:=41827368960) (b:=41827860480) (c:=41828352000) (lo:=1786740479) (mid:=1786760728) (hi:=1786780735) (u:=20249) (v:=20007) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827614720=1786750576 :=
  positive_midpoint (a:=41827368960) (b:=41827614720) (c:=41827860480) (lo:=1786740479) (mid:=1786750576) (hi:=1786760728) (u:=10097) (v:=10152) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827491840=1786745562 :=
  positive_midpoint (a:=41827368960) (b:=41827491840) (c:=41827614720) (lo:=1786740479) (mid:=1786745562) (hi:=1786750576) (u:=5083) (v:=5014) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827737600=1786755644 :=
  positive_midpoint (a:=41827614720) (b:=41827737600) (c:=41827860480) (lo:=1786750576) (mid:=1786755644) (hi:=1786760728) (u:=5068) (v:=5084) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828106240=1786770671 :=
  positive_midpoint (a:=41827860480) (b:=41828106240) (c:=41828352000) (lo:=1786760728) (mid:=1786770671) (hi:=1786780735) (u:=9943) (v:=10064) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41827983360=1786765664 :=
  positive_midpoint (a:=41827860480) (b:=41827983360) (c:=41828106240) (lo:=1786760728) (mid:=1786765664) (hi:=1786770671) (u:=4936) (v:=5007) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828229120=1786775735 :=
  positive_midpoint (a:=41828106240) (b:=41828229120) (c:=41828352000) (lo:=1786770671) (mid:=1786775735) (hi:=1786780735) (u:=5064) (v:=5000) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828843520=1786800690 :=
  positive_midpoint (a:=41828352000) (b:=41828843520) (c:=41829212160) (lo:=1786780735) (mid:=1786800690) (hi:=1786815729) (u:=19955) (v:=15039) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828597760=1786790675 :=
  positive_midpoint (a:=41828352000) (b:=41828597760) (c:=41828843520) (lo:=1786780735) (mid:=1786790675) (hi:=1786800690) (u:=9940) (v:=10015) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828474880=1786785707 :=
  positive_midpoint (a:=41828352000) (b:=41828474880) (c:=41828597760) (lo:=1786780735) (mid:=1786785707) (hi:=1786790675) (u:=4972) (v:=4968) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828720640=1786795676 :=
  positive_midpoint (a:=41828597760) (b:=41828720640) (c:=41828843520) (lo:=1786790675) (mid:=1786795676) (hi:=1786800690) (u:=5001) (v:=5014) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828966400=1786805686 :=
  positive_midpoint (a:=41828843520) (b:=41828966400) (c:=41829212160) (lo:=1786800690) (mid:=1786805686) (hi:=1786815729) (u:=4996) (v:=10043) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41828928051=1786804107 :=
  positive_midpoint (a:=41828843520) (b:=41828928051) (c:=41828966400) (lo:=1786800690) (mid:=1786804107) (hi:=1786805686) (u:=3417) (v:=1579) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829089280=1786810704 :=
  positive_midpoint (a:=41828966400) (b:=41829089280) (c:=41829212160) (lo:=1786805686) (mid:=1786810704) (hi:=1786815729) (u:=5018) (v:=5025) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831178240=1786896221 :=
  positive_midpoint (a:=41829212160) (b:=41831178240) (c:=41833021440) (lo:=1786815729) (mid:=1786896221) (hi:=1786971329) (u:=80492) (v:=75108) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830195200=1786856028 :=
  positive_midpoint (a:=41829212160) (b:=41830195200) (c:=41831178240) (lo:=1786815729) (mid:=1786856028) (hi:=1786896221) (u:=40299) (v:=40193) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829703680=1786835899 :=
  positive_midpoint (a:=41829212160) (b:=41829703680) (c:=41830195200) (lo:=1786815729) (mid:=1786835899) (hi:=1786856028) (u:=20170) (v:=20129) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829457920=1786825760 :=
  positive_midpoint (a:=41829212160) (b:=41829457920) (c:=41829703680) (lo:=1786815729) (mid:=1786825760) (hi:=1786835899) (u:=10031) (v:=10139) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829335040=1786820699 :=
  positive_midpoint (a:=41829212160) (b:=41829335040) (c:=41829457920) (lo:=1786815729) (mid:=1786820699) (hi:=1786825760) (u:=4970) (v:=5061) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829580800=1786830790 :=
  positive_midpoint (a:=41829457920) (b:=41829580800) (c:=41829703680) (lo:=1786825760) (mid:=1786830790) (hi:=1786835899) (u:=5030) (v:=5109) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829949440=1786845954 :=
  positive_midpoint (a:=41829703680) (b:=41829949440) (c:=41830195200) (lo:=1786835899) (mid:=1786845954) (hi:=1786856028) (u:=10055) (v:=10074) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41829826560=1786840972 :=
  positive_midpoint (a:=41829703680) (b:=41829826560) (c:=41829949440) (lo:=1786835899) (mid:=1786840972) (hi:=1786845954) (u:=5073) (v:=4982) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830072320=1786850965 :=
  positive_midpoint (a:=41829949440) (b:=41830072320) (c:=41830195200) (lo:=1786845954) (mid:=1786850965) (hi:=1786856028) (u:=5011) (v:=5063) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830686720=1786876032 :=
  positive_midpoint (a:=41830195200) (b:=41830686720) (c:=41831178240) (lo:=1786856028) (mid:=1786876032) (hi:=1786896221) (u:=20004) (v:=20189) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830440960=1786865938 :=
  positive_midpoint (a:=41830195200) (b:=41830440960) (c:=41830686720) (lo:=1786856028) (mid:=1786865938) (hi:=1786876032) (u:=9910) (v:=10094) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830318080=1786860942 :=
  positive_midpoint (a:=41830195200) (b:=41830318080) (c:=41830440960) (lo:=1786856028) (mid:=1786860942) (hi:=1786865938) (u:=4914) (v:=4996) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830563840=1786870954 :=
  positive_midpoint (a:=41830440960) (b:=41830563840) (c:=41830686720) (lo:=1786865938) (mid:=1786870954) (hi:=1786876032) (u:=5016) (v:=5078) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830932480=1786886059 :=
  positive_midpoint (a:=41830686720) (b:=41830932480) (c:=41831178240) (lo:=1786876032) (mid:=1786886059) (hi:=1786896221) (u:=10027) (v:=10162) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41830809600=1786881096 :=
  positive_midpoint (a:=41830686720) (b:=41830809600) (c:=41830932480) (lo:=1786876032) (mid:=1786881096) (hi:=1786886059) (u:=5064) (v:=4963) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831055360=1786891099 :=
  positive_midpoint (a:=41830932480) (b:=41831055360) (c:=41831178240) (lo:=1786886059) (mid:=1786891099) (hi:=1786896221) (u:=5040) (v:=5122) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832038400=1786931237 :=
  positive_midpoint (a:=41831178240) (b:=41832038400) (c:=41833021440) (lo:=1786896221) (mid:=1786931237) (hi:=1786971329) (u:=35016) (v:=40092) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831669760=1786916322 :=
  positive_midpoint (a:=41831178240) (b:=41831669760) (c:=41832038400) (lo:=1786896221) (mid:=1786916322) (hi:=1786931237) (u:=20101) (v:=14915) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831424000=1786906337 :=
  positive_midpoint (a:=41831178240) (b:=41831424000) (c:=41831669760) (lo:=1786896221) (mid:=1786906337) (hi:=1786916322) (u:=10116) (v:=9985) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831301120=1786901268 :=
  positive_midpoint (a:=41831178240) (b:=41831301120) (c:=41831424000) (lo:=1786896221) (mid:=1786901268) (hi:=1786906337) (u:=5047) (v:=5069) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831546880=1786911329 :=
  positive_midpoint (a:=41831424000) (b:=41831546880) (c:=41831669760) (lo:=1786906337) (mid:=1786911329) (hi:=1786916322) (u:=4992) (v:=4993) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831792640=1786921278 :=
  positive_midpoint (a:=41831669760) (b:=41831792640) (c:=41832038400) (lo:=1786916322) (mid:=1786921278) (hi:=1786931237) (u:=4956) (v:=9959) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831727693=1786918674 :=
  positive_midpoint (a:=41831669760) (b:=41831727693) (c:=41831792640) (lo:=1786916322) (mid:=1786918674) (hi:=1786921278) (u:=2352) (v:=2604) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41831915520=1786926308 :=
  positive_midpoint (a:=41831792640) (b:=41831915520) (c:=41832038400) (lo:=1786921278) (mid:=1786926308) (hi:=1786931237) (u:=5030) (v:=4929) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832529920=1786951387 :=
  positive_midpoint (a:=41832038400) (b:=41832529920) (c:=41833021440) (lo:=1786931237) (mid:=1786951387) (hi:=1786971329) (u:=20150) (v:=19942) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832284160=1786941316 :=
  positive_midpoint (a:=41832038400) (b:=41832284160) (c:=41832529920) (lo:=1786931237) (mid:=1786941316) (hi:=1786951387) (u:=10079) (v:=10071) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832161280=1786936297 :=
  positive_midpoint (a:=41832038400) (b:=41832161280) (c:=41832284160) (lo:=1786931237) (mid:=1786936297) (hi:=1786941316) (u:=5060) (v:=5019) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832407040=1786946343 :=
  positive_midpoint (a:=41832284160) (b:=41832407040) (c:=41832529920) (lo:=1786941316) (mid:=1786946343) (hi:=1786951387) (u:=5027) (v:=5044) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832775680=1786961405 :=
  positive_midpoint (a:=41832529920) (b:=41832775680) (c:=41833021440) (lo:=1786951387) (mid:=1786961405) (hi:=1786971329) (u:=10018) (v:=9924) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832652800=1786956438 :=
  positive_midpoint (a:=41832529920) (b:=41832652800) (c:=41832775680) (lo:=1786951387) (mid:=1786956438) (hi:=1786961405) (u:=5051) (v:=4967) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41832898560=1786966382 :=
  positive_midpoint (a:=41832775680) (b:=41832898560) (c:=41833021440) (lo:=1786961405) (mid:=1786966382) (hi:=1786971329) (u:=4977) (v:=4947) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank239087FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41825778900:ℕ).primeCounting=1786675393 := c194 h0 h1
theorem rank239081FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41826828564:ℕ).primeCounting=1786718348 := c203 h0 h1
theorem rank239069FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41828928050:ℕ).primeCounting=1786804107 := c221 h0 h1
theorem rank239053FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41831727692:ℕ).primeCounting=1786918674 := c245 h0 h1
end ConfirmedCensus41802915840To42306232320
