module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c2080 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335050240=769522832 :=
  positive_midpoint (a:=17331978240) (b:=17335050240) (c:=17338490880) (lo:=769392393) (mid:=769522832) (hi:=769669003) (u:=130439) (v:=146171) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333575680=769460235 :=
  positive_midpoint (a:=17331978240) (b:=17333575680) (c:=17335050240) (lo:=769392393) (mid:=769460235) (hi:=769522832) (u:=67842) (v:=62597) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332715520=769423745 :=
  positive_midpoint (a:=17331978240) (b:=17332715520) (c:=17333575680) (lo:=769392393) (mid:=769423745) (hi:=769460235) (u:=31352) (v:=36490) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332346880=769408040 :=
  positive_midpoint (a:=17331978240) (b:=17332346880) (c:=17332715520) (lo:=769392393) (mid:=769408040) (hi:=769423745) (u:=15647) (v:=15705) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332101120=769397648 :=
  positive_midpoint (a:=17331978240) (b:=17332101120) (c:=17332346880) (lo:=769392393) (mid:=769397648) (hi:=769408040) (u:=5255) (v:=10392) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332013790=769393897 :=
  positive_midpoint (a:=17331978240) (b:=17332013790) (c:=17332101120) (lo:=769392393) (mid:=769393897) (hi:=769397648) (u:=1504) (v:=3751) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332224000=769402794 :=
  positive_midpoint (a:=17332101120) (b:=17332224000) (c:=17332346880) (lo:=769397648) (mid:=769402794) (hi:=769408040) (u:=5146) (v:=5246) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332554524=769416870 :=
  positive_midpoint (a:=17332346880) (b:=17332554524) (c:=17332715520) (lo:=769408040) (mid:=769416870) (hi:=769423745) (u:=8830) (v:=6875) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332469760=769413216 :=
  positive_midpoint (a:=17332346880) (b:=17332469760) (c:=17332554524) (lo:=769408040) (mid:=769413216) (hi:=769416870) (u:=5176) (v:=3654) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332592640=769418475 :=
  positive_midpoint (a:=17332554524) (b:=17332592640) (c:=17332715520) (lo:=769416870) (mid:=769418475) (hi:=769423745) (u:=1605) (v:=5270) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333084160=769439350 :=
  positive_midpoint (a:=17332715520) (b:=17333084160) (c:=17333575680) (lo:=769423745) (mid:=769439350) (hi:=769460235) (u:=15605) (v:=20885) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332838400=769428989 :=
  positive_midpoint (a:=17332715520) (b:=17332838400) (c:=17333084160) (lo:=769423745) (mid:=769428989) (hi:=769439350) (u:=5244) (v:=10361) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332734777=769424597 :=
  positive_midpoint (a:=17332715520) (b:=17332734777) (c:=17332838400) (lo:=769423745) (mid:=769424597) (hi:=769428989) (u:=852) (v:=4392) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17332961280=769434178 :=
  positive_midpoint (a:=17332838400) (b:=17332961280) (c:=17333084160) (lo:=769428989) (mid:=769434178) (hi:=769439350) (u:=5189) (v:=5172) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333329920=769449745 :=
  positive_midpoint (a:=17333084160) (b:=17333329920) (c:=17333575680) (lo:=769439350) (mid:=769449745) (hi:=769460235) (u:=10395) (v:=10490) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333207040=769444552 :=
  positive_midpoint (a:=17333084160) (b:=17333207040) (c:=17333329920) (lo:=769439350) (mid:=769444552) (hi:=769449745) (u:=5202) (v:=5193) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333452800=769455016 :=
  positive_midpoint (a:=17333329920) (b:=17333452800) (c:=17333575680) (lo:=769449745) (mid:=769455016) (hi:=769460235) (u:=5271) (v:=5219) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334357217=769493536 :=
  positive_midpoint (a:=17333575680) (b:=17334357217) (c:=17335050240) (lo:=769460235) (mid:=769493536) (hi:=769522832) (u:=33301) (v:=29296) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334056742=769480679 :=
  positive_midpoint (a:=17333575680) (b:=17334056742) (c:=17334357217) (lo:=769460235) (mid:=769480679) (hi:=769493536) (u:=20444) (v:=12857) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333821440=769470671 :=
  positive_midpoint (a:=17333575680) (b:=17333821440) (c:=17334056742) (lo:=769460235) (mid:=769470671) (hi:=769480679) (u:=10436) (v:=10008) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333698560=769465492 :=
  positive_midpoint (a:=17333575680) (b:=17333698560) (c:=17333821440) (lo:=769460235) (mid:=769465492) (hi:=769470671) (u:=5257) (v:=5179) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17333944320=769475928 :=
  positive_midpoint (a:=17333821440) (b:=17333944320) (c:=17334056742) (lo:=769470671) (mid:=769475928) (hi:=769480679) (u:=5257) (v:=4751) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334190080=769486400 :=
  positive_midpoint (a:=17334056742) (b:=17334190080) (c:=17334357217) (lo:=769480679) (mid:=769486400) (hi:=769493536) (u:=5721) (v:=7136) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334067200=769481166 :=
  positive_midpoint (a:=17334056742) (b:=17334067200) (c:=17334190080) (lo:=769480679) (mid:=769481166) (hi:=769486400) (u:=487) (v:=5234) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334312960=769491624 :=
  positive_midpoint (a:=17334190080) (b:=17334312960) (c:=17334357217) (lo:=769486400) (mid:=769491624) (hi:=769493536) (u:=5224) (v:=1912) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334597604=769503590 :=
  positive_midpoint (a:=17334357217) (b:=17334597604) (c:=17335050240) (lo:=769493536) (mid:=769503590) (hi:=769522832) (u:=10054) (v:=19242) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334537506=769501042 :=
  positive_midpoint (a:=17334357217) (b:=17334537506) (c:=17334597604) (lo:=769493536) (mid:=769501042) (hi:=769503590) (u:=7506) (v:=2548) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334435840=769496814 :=
  positive_midpoint (a:=17334357217) (b:=17334435840) (c:=17334537506) (lo:=769493536) (mid:=769496814) (hi:=769501042) (u:=3278) (v:=4228) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334558720=769501919 :=
  positive_midpoint (a:=17334537506) (b:=17334558720) (c:=17334597604) (lo:=769501042) (mid:=769501919) (hi:=769503590) (u:=877) (v:=1671) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334804480=769512454 :=
  positive_midpoint (a:=17334597604) (b:=17334804480) (c:=17335050240) (lo:=769503590) (mid:=769512454) (hi:=769522832) (u:=8864) (v:=10378) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334681600=769507198 :=
  positive_midpoint (a:=17334597604) (b:=17334681600) (c:=17334804480) (lo:=769503590) (mid:=769507198) (hi:=769512454) (u:=3608) (v:=5256) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17334927360=769517643 :=
  positive_midpoint (a:=17334804480) (b:=17334927360) (c:=17335050240) (lo:=769512454) (mid:=769517643) (hi:=769522832) (u:=5189) (v:=5189) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337016320=769606120 :=
  positive_midpoint (a:=17335050240) (b:=17337016320) (c:=17338490880) (lo:=769522832) (mid:=769606120) (hi:=769669003) (u:=83288) (v:=62883) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336033280=769564513 :=
  positive_midpoint (a:=17335050240) (b:=17336033280) (c:=17337016320) (lo:=769522832) (mid:=769564513) (hi:=769606120) (u:=41681) (v:=41607) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335541760=769543660 :=
  positive_midpoint (a:=17335050240) (b:=17335541760) (c:=17336033280) (lo:=769522832) (mid:=769543660) (hi:=769564513) (u:=20828) (v:=20853) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335296000=769533259 :=
  positive_midpoint (a:=17335050240) (b:=17335296000) (c:=17335541760) (lo:=769522832) (mid:=769533259) (hi:=769543660) (u:=10427) (v:=10401) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335173120=769528071 :=
  positive_midpoint (a:=17335050240) (b:=17335173120) (c:=17335296000) (lo:=769522832) (mid:=769528071) (hi:=769533259) (u:=5239) (v:=5188) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335418880=769538439 :=
  positive_midpoint (a:=17335296000) (b:=17335418880) (c:=17335541760) (lo:=769533259) (mid:=769538439) (hi:=769543660) (u:=5180) (v:=5221) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335787520=769554103 :=
  positive_midpoint (a:=17335541760) (b:=17335787520) (c:=17336033280) (lo:=769543660) (mid:=769554103) (hi:=769564513) (u:=10443) (v:=10410) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335664640=769548890 :=
  positive_midpoint (a:=17335541760) (b:=17335664640) (c:=17335787520) (lo:=769543660) (mid:=769548890) (hi:=769554103) (u:=5230) (v:=5213) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17335910400=769559329 :=
  positive_midpoint (a:=17335787520) (b:=17335910400) (c:=17336033280) (lo:=769554103) (mid:=769559329) (hi:=769564513) (u:=5226) (v:=5184) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336524800=769585190 :=
  positive_midpoint (a:=17336033280) (b:=17336524800) (c:=17337016320) (lo:=769564513) (mid:=769585190) (hi:=769606120) (u:=20677) (v:=20930) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336279040=769574769 :=
  positive_midpoint (a:=17336033280) (b:=17336279040) (c:=17336524800) (lo:=769564513) (mid:=769574769) (hi:=769585190) (u:=10256) (v:=10421) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336156160=769569661 :=
  positive_midpoint (a:=17336033280) (b:=17336156160) (c:=17336279040) (lo:=769564513) (mid:=769569661) (hi:=769574769) (u:=5148) (v:=5108) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336401920=769579980 :=
  positive_midpoint (a:=17336279040) (b:=17336401920) (c:=17336524800) (lo:=769574769) (mid:=769579980) (hi:=769585190) (u:=5211) (v:=5210) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336770560=769595651 :=
  positive_midpoint (a:=17336524800) (b:=17336770560) (c:=17337016320) (lo:=769585190) (mid:=769595651) (hi:=769606120) (u:=10461) (v:=10469) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336647680=769590444 :=
  positive_midpoint (a:=17336524800) (b:=17336647680) (c:=17336770560) (lo:=769585190) (mid:=769590444) (hi:=769595651) (u:=5254) (v:=5207) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17336893440=769600918 :=
  positive_midpoint (a:=17336770560) (b:=17336893440) (c:=17337016320) (lo:=769595651) (mid:=769600918) (hi:=769606120) (u:=5267) (v:=5202) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337753600=769637604 :=
  positive_midpoint (a:=17337016320) (b:=17337753600) (c:=17338490880) (lo:=769606120) (mid:=769637604) (hi:=769669003) (u:=31484) (v:=31399) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337384960=769621837 :=
  positive_midpoint (a:=17337016320) (b:=17337384960) (c:=17337753600) (lo:=769606120) (mid:=769621837) (hi:=769637604) (u:=15717) (v:=15767) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337262080=769616641 :=
  positive_midpoint (a:=17337016320) (b:=17337262080) (c:=17337384960) (lo:=769606120) (mid:=769616641) (hi:=769621837) (u:=10521) (v:=5196) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337139200=769611338 :=
  positive_midpoint (a:=17337016320) (b:=17337139200) (c:=17337262080) (lo:=769606120) (mid:=769611338) (hi:=769616641) (u:=5218) (v:=5303) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337302420=769618365 :=
  positive_midpoint (a:=17337262080) (b:=17337302420) (c:=17337384960) (lo:=769616641) (mid:=769618365) (hi:=769621837) (u:=1724) (v:=3472) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337507840=769627121 :=
  positive_midpoint (a:=17337384960) (b:=17337507840) (c:=17337753600) (lo:=769621837) (mid:=769627121) (hi:=769637604) (u:=5284) (v:=10483) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337422654=769623447 :=
  positive_midpoint (a:=17337384960) (b:=17337422654) (c:=17337507840) (lo:=769621837) (mid:=769623447) (hi:=769627121) (u:=1610) (v:=3674) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337630720=769632349 :=
  positive_midpoint (a:=17337507840) (b:=17337630720) (c:=17337753600) (lo:=769627121) (mid:=769632349) (hi:=769637604) (u:=5228) (v:=5255) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17338122240=769653322 :=
  positive_midpoint (a:=17337753600) (b:=17338122240) (c:=17338490880) (lo:=769637604) (mid:=769653322) (hi:=769669003) (u:=15718) (v:=15681) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337963726=769646596 :=
  positive_midpoint (a:=17337753600) (b:=17337963726) (c:=17338122240) (lo:=769637604) (mid:=769646596) (hi:=769653322) (u:=8992) (v:=6726) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337876480=769642842 :=
  positive_midpoint (a:=17337753600) (b:=17337876480) (c:=17337963726) (lo:=769637604) (mid:=769642842) (hi:=769646596) (u:=5238) (v:=3754) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17337999360=769648140 :=
  positive_midpoint (a:=17337963726) (b:=17337999360) (c:=17338122240) (lo:=769646596) (mid:=769648140) (hi:=769653322) (u:=1544) (v:=5182) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17338324460=769661925 :=
  positive_midpoint (a:=17338122240) (b:=17338324460) (c:=17338490880) (lo:=769653322) (mid:=769661925) (hi:=769669003) (u:=8603) (v:=7078) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17338245120=769658537 :=
  positive_midpoint (a:=17338122240) (b:=17338245120) (c:=17338324460) (lo:=769653322) (mid:=769658537) (hi:=769661925) (u:=5215) (v:=3388) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17338368000=769663746 :=
  positive_midpoint (a:=17338324460) (b:=17338368000) (c:=17338490880) (lo:=769661925) (mid:=769663746) (hi:=769669003) (u:=1821) (v:=5257) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank576967FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17332013789:ℕ).primeCounting=769393897 := c2049 h0 h1
theorem rank576949FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17332554523:ℕ).primeCounting=769416870 := c2054 h0 h1
theorem rank576943FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17332734776:ℕ).primeCounting=769424597 := c2057 h0 h1
theorem rank576899FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17334056741:ℕ).primeCounting=769480679 := c2068 h0 h1
theorem rank576889FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17334357216:ℕ).primeCounting=769493536 := c2072 h0 h1
theorem rank576883FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17334537505:ℕ).primeCounting=769501042 := c2074 h0 h1
theorem rank576881FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17334597603:ℕ).primeCounting=769503590 := c2076 h0 h1
theorem rank576791FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17337302419:ℕ).primeCounting=769618365 := c2099 h0 h1
theorem rank576787FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17337422653:ℕ).primeCounting=769623447 := c2101 h0 h1
theorem rank576769FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17337963725:ℕ).primeCounting=769646596 := c2106 h0 h1
theorem rank576757FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17338324459:ℕ).primeCounting=769661925 := c2110 h0 h1
end ConfirmedCensus17140408320To17643724800
