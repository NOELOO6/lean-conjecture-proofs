module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus43816181760To44319498240Boundaries
import ConfirmedCensus43816181760To44319498240Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus43816181760To44319498240
theorem c224 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842232320=1869044959 :=
  positive_midpoint (a:=43838545920) (b:=43842232320) (c:=43846041600) (lo:=1868894501) (mid:=1869044959) (hi:=1869200504) (u:=150458) (v:=155545) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840389120=1868969611 :=
  positive_midpoint (a:=43838545920) (b:=43840389120) (c:=43842232320) (lo:=1868894501) (mid:=1868969611) (hi:=1869044959) (u:=75110) (v:=75348) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839528960=1868934468 :=
  positive_midpoint (a:=43838545920) (b:=43839528960) (c:=43840389120) (lo:=1868894501) (mid:=1868934468) (hi:=1868969611) (u:=39967) (v:=35143) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839037440=1868914474 :=
  positive_midpoint (a:=43838545920) (b:=43839037440) (c:=43839528960) (lo:=1868894501) (mid:=1868914474) (hi:=1868934468) (u:=19973) (v:=19994) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838791680=1868904388 :=
  positive_midpoint (a:=43838545920) (b:=43838791680) (c:=43839037440) (lo:=1868894501) (mid:=1868904388) (hi:=1868914474) (u:=9887) (v:=10086) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838668800=1868899413 :=
  positive_midpoint (a:=43838545920) (b:=43838668800) (c:=43838791680) (lo:=1868894501) (mid:=1868899413) (hi:=1868904388) (u:=4912) (v:=4975) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43838914560=1868909407 :=
  positive_midpoint (a:=43838791680) (b:=43838914560) (c:=43839037440) (lo:=1868904388) (mid:=1868909407) (hi:=1868914474) (u:=5019) (v:=5067) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839283200=1868924420 :=
  positive_midpoint (a:=43839037440) (b:=43839283200) (c:=43839528960) (lo:=1868914474) (mid:=1868924420) (hi:=1868934468) (u:=9946) (v:=10048) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839160320=1868919417 :=
  positive_midpoint (a:=43839037440) (b:=43839160320) (c:=43839283200) (lo:=1868914474) (mid:=1868919417) (hi:=1868924420) (u:=4943) (v:=5003) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839406080=1868929451 :=
  positive_midpoint (a:=43839283200) (b:=43839406080) (c:=43839528960) (lo:=1868924420) (mid:=1868929451) (hi:=1868934468) (u:=5031) (v:=5017) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839897600=1868949506 :=
  positive_midpoint (a:=43839528960) (b:=43839897600) (c:=43840389120) (lo:=1868934468) (mid:=1868949506) (hi:=1868969611) (u:=15038) (v:=20105) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839774720=1868944522 :=
  positive_midpoint (a:=43839528960) (b:=43839774720) (c:=43839897600) (lo:=1868934468) (mid:=1868944522) (hi:=1868949506) (u:=10054) (v:=4984) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839651840=1868939522 :=
  positive_midpoint (a:=43839528960) (b:=43839651840) (c:=43839774720) (lo:=1868934468) (mid:=1868939522) (hi:=1868944522) (u:=5054) (v:=5000) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43839844281=1868947350 :=
  positive_midpoint (a:=43839774720) (b:=43839844281) (c:=43839897600) (lo:=1868944522) (mid:=1868947350) (hi:=1868949506) (u:=2828) (v:=2156) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840143360=1868959558 :=
  positive_midpoint (a:=43839897600) (b:=43840143360) (c:=43840389120) (lo:=1868949506) (mid:=1868959558) (hi:=1868969611) (u:=10052) (v:=10053) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840020480=1868954555 :=
  positive_midpoint (a:=43839897600) (b:=43840020480) (c:=43840143360) (lo:=1868949506) (mid:=1868954555) (hi:=1868959558) (u:=5049) (v:=5003) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840266240=1868964579 :=
  positive_midpoint (a:=43840143360) (b:=43840266240) (c:=43840389120) (lo:=1868959558) (mid:=1868964579) (hi:=1868969611) (u:=5021) (v:=5032) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841249280=1869004837 :=
  positive_midpoint (a:=43840389120) (b:=43841249280) (c:=43842232320) (lo:=1868969611) (mid:=1869004837) (hi:=1869044959) (u:=35226) (v:=40122) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840880640=1868989688 :=
  positive_midpoint (a:=43840389120) (b:=43840880640) (c:=43841249280) (lo:=1868969611) (mid:=1868989688) (hi:=1869004837) (u:=20077) (v:=15149) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840634880=1868979636 :=
  positive_midpoint (a:=43840389120) (b:=43840634880) (c:=43840880640) (lo:=1868969611) (mid:=1868979636) (hi:=1868989688) (u:=10025) (v:=10052) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840512000=1868974625 :=
  positive_midpoint (a:=43840389120) (b:=43840512000) (c:=43840634880) (lo:=1868969611) (mid:=1868974625) (hi:=1868979636) (u:=5014) (v:=5011) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840757760=1868984675 :=
  positive_midpoint (a:=43840634880) (b:=43840757760) (c:=43840880640) (lo:=1868979636) (mid:=1868984675) (hi:=1868989688) (u:=5039) (v:=5013) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841003520=1868994713 :=
  positive_midpoint (a:=43840880640) (b:=43841003520) (c:=43841249280) (lo:=1868989688) (mid:=1868994713) (hi:=1869004837) (u:=5025) (v:=10124) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43840997471=1868994466 :=
  positive_midpoint (a:=43840880640) (b:=43840997471) (c:=43841003520) (lo:=1868989688) (mid:=1868994466) (hi:=1868994713) (u:=4778) (v:=247) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841126400=1868999773 :=
  positive_midpoint (a:=43841003520) (b:=43841126400) (c:=43841249280) (lo:=1868994713) (mid:=1868999773) (hi:=1869004837) (u:=5060) (v:=5064) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841740800=1869024892 :=
  positive_midpoint (a:=43841249280) (b:=43841740800) (c:=43842232320) (lo:=1869004837) (mid:=1869024892) (hi:=1869044959) (u:=20055) (v:=20067) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841495040=1869014898 :=
  positive_midpoint (a:=43841249280) (b:=43841495040) (c:=43841740800) (lo:=1869004837) (mid:=1869014898) (hi:=1869024892) (u:=10061) (v:=9994) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841372160=1869009883 :=
  positive_midpoint (a:=43841249280) (b:=43841372160) (c:=43841495040) (lo:=1869004837) (mid:=1869009883) (hi:=1869014898) (u:=5046) (v:=5015) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841617920=1869019920 :=
  positive_midpoint (a:=43841495040) (b:=43841617920) (c:=43841740800) (lo:=1869014898) (mid:=1869019920) (hi:=1869024892) (u:=5022) (v:=4972) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841986560=1869034935 :=
  positive_midpoint (a:=43841740800) (b:=43841986560) (c:=43842232320) (lo:=1869024892) (mid:=1869034935) (hi:=1869044959) (u:=10043) (v:=10024) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43841863680=1869029925 :=
  positive_midpoint (a:=43841740800) (b:=43841863680) (c:=43841986560) (lo:=1869024892) (mid:=1869029925) (hi:=1869034935) (u:=5033) (v:=5010) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842109440=1869039985 :=
  positive_midpoint (a:=43841986560) (b:=43842109440) (c:=43842232320) (lo:=1869034935) (mid:=1869039985) (hi:=1869044959) (u:=5050) (v:=4974) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844198400=1869125213 :=
  positive_midpoint (a:=43842232320) (b:=43844198400) (c:=43846041600) (lo:=1869044959) (mid:=1869125213) (hi:=1869200504) (u:=80254) (v:=75291) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843215360=1869085144 :=
  positive_midpoint (a:=43842232320) (b:=43843215360) (c:=43844198400) (lo:=1869044959) (mid:=1869085144) (hi:=1869125213) (u:=40185) (v:=40069) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842723840=1869065066 :=
  positive_midpoint (a:=43842232320) (b:=43842723840) (c:=43843215360) (lo:=1869044959) (mid:=1869065066) (hi:=1869085144) (u:=20107) (v:=20078) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842478080=1869054976 :=
  positive_midpoint (a:=43842232320) (b:=43842478080) (c:=43842723840) (lo:=1869044959) (mid:=1869054976) (hi:=1869065066) (u:=10017) (v:=10090) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842355200=1869049961 :=
  positive_midpoint (a:=43842232320) (b:=43842355200) (c:=43842478080) (lo:=1869044959) (mid:=1869049961) (hi:=1869054976) (u:=5002) (v:=5015) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842600960=1869060038 :=
  positive_midpoint (a:=43842478080) (b:=43842600960) (c:=43842723840) (lo:=1869054976) (mid:=1869060038) (hi:=1869065066) (u:=5062) (v:=5028) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842969600=1869075144 :=
  positive_midpoint (a:=43842723840) (b:=43842969600) (c:=43843215360) (lo:=1869065066) (mid:=1869075144) (hi:=1869085144) (u:=10078) (v:=10000) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43842846720=1869070158 :=
  positive_midpoint (a:=43842723840) (b:=43842846720) (c:=43842969600) (lo:=1869065066) (mid:=1869070158) (hi:=1869075144) (u:=5092) (v:=4986) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843092480=1869080145 :=
  positive_midpoint (a:=43842969600) (b:=43843092480) (c:=43843215360) (lo:=1869075144) (mid:=1869080145) (hi:=1869085144) (u:=5001) (v:=4999) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843706880=1869105308 :=
  positive_midpoint (a:=43843215360) (b:=43843706880) (c:=43844198400) (lo:=1869085144) (mid:=1869105308) (hi:=1869125213) (u:=20164) (v:=19905) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843461120=1869095195 :=
  positive_midpoint (a:=43843215360) (b:=43843461120) (c:=43843706880) (lo:=1869085144) (mid:=1869095195) (hi:=1869105308) (u:=10051) (v:=10113) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843338240=1869090163 :=
  positive_midpoint (a:=43843215360) (b:=43843338240) (c:=43843461120) (lo:=1869085144) (mid:=1869090163) (hi:=1869095195) (u:=5019) (v:=5032) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843584000=1869100207 :=
  positive_midpoint (a:=43843461120) (b:=43843584000) (c:=43843706880) (lo:=1869095195) (mid:=1869100207) (hi:=1869105308) (u:=5012) (v:=5101) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843952640=1869115320 :=
  positive_midpoint (a:=43843706880) (b:=43843952640) (c:=43844198400) (lo:=1869105308) (mid:=1869115320) (hi:=1869125213) (u:=10012) (v:=9893) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43843829760=1869110310 :=
  positive_midpoint (a:=43843706880) (b:=43843829760) (c:=43843952640) (lo:=1869105308) (mid:=1869110310) (hi:=1869115320) (u:=5002) (v:=5010) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844075520=1869120173 :=
  positive_midpoint (a:=43843952640) (b:=43844075520) (c:=43844198400) (lo:=1869115320) (mid:=1869120173) (hi:=1869125213) (u:=4853) (v:=5040) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845058560=1869160171 :=
  positive_midpoint (a:=43844198400) (b:=43845058560) (c:=43846041600) (lo:=1869125213) (mid:=1869160171) (hi:=1869200504) (u:=34958) (v:=40333) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844689920=1869145202 :=
  positive_midpoint (a:=43844198400) (b:=43844689920) (c:=43845058560) (lo:=1869125213) (mid:=1869145202) (hi:=1869160171) (u:=19989) (v:=14969) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844444160=1869135192 :=
  positive_midpoint (a:=43844198400) (b:=43844444160) (c:=43844689920) (lo:=1869125213) (mid:=1869135192) (hi:=1869145202) (u:=9979) (v:=10010) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844321280=1869130182 :=
  positive_midpoint (a:=43844198400) (b:=43844321280) (c:=43844444160) (lo:=1869125213) (mid:=1869130182) (hi:=1869135192) (u:=4969) (v:=5010) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844567040=1869140175 :=
  positive_midpoint (a:=43844444160) (b:=43844567040) (c:=43844689920) (lo:=1869135192) (mid:=1869140175) (hi:=1869145202) (u:=4983) (v:=5027) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844841874=1869151353 :=
  positive_midpoint (a:=43844689920) (b:=43844841874) (c:=43845058560) (lo:=1869145202) (mid:=1869151353) (hi:=1869160171) (u:=6151) (v:=8818) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844812800=1869150193 :=
  positive_midpoint (a:=43844689920) (b:=43844812800) (c:=43844841874) (lo:=1869145202) (mid:=1869150193) (hi:=1869151353) (u:=4991) (v:=1160) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43844935680=1869155151 :=
  positive_midpoint (a:=43844841874) (b:=43844935680) (c:=43845058560) (lo:=1869151353) (mid:=1869155151) (hi:=1869160171) (u:=3798) (v:=5020) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845550080=1869180429 :=
  positive_midpoint (a:=43845058560) (b:=43845550080) (c:=43846041600) (lo:=1869160171) (mid:=1869180429) (hi:=1869200504) (u:=20258) (v:=20075) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845304320=1869170278 :=
  positive_midpoint (a:=43845058560) (b:=43845304320) (c:=43845550080) (lo:=1869160171) (mid:=1869170278) (hi:=1869180429) (u:=10107) (v:=10151) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845181440=1869165278 :=
  positive_midpoint (a:=43845058560) (b:=43845181440) (c:=43845304320) (lo:=1869160171) (mid:=1869165278) (hi:=1869170278) (u:=5107) (v:=5000) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845427200=1869175344 :=
  positive_midpoint (a:=43845304320) (b:=43845427200) (c:=43845550080) (lo:=1869170278) (mid:=1869175344) (hi:=1869180429) (u:=5066) (v:=5085) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845795840=1869190391 :=
  positive_midpoint (a:=43845550080) (b:=43845795840) (c:=43846041600) (lo:=1869180429) (mid:=1869190391) (hi:=1869200504) (u:=9962) (v:=10113) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845672960=1869185397 :=
  positive_midpoint (a:=43845550080) (b:=43845672960) (c:=43845795840) (lo:=1869180429) (mid:=1869185397) (hi:=1869190391) (u:=4968) (v:=4994) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : Nat.count Nat.Prime 43845918720=1869195481 :=
  positive_midpoint (a:=43845795840) (b:=43845918720) (c:=43846041600) (lo:=1869190391) (mid:=1869195481) (hi:=1869200504) (u:=5090) (v:=5023) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank228103FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43839844280:ℕ).primeCounting=1868947350 := c203 h0 h1
theorem rank228097FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43840997470:ℕ).primeCounting=1868994466 := c213 h0 h1
theorem rank228077FromCounts (h0 : Nat.count Nat.Prime 43816181760=1867981604) (h1 : Nat.count Nat.Prime 44319498240=1888518244) : (43844841873:ℕ).primeCounting=1869151353 := c246 h0 h1
end ConfirmedCensus43816181760To44319498240
