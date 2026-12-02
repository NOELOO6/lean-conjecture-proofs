module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c2080 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829030400=748046044 :=
  positive_midpoint (a:=16826150531) (b:=16829030400) (c:=16831733760) (lo:=747923628) (mid:=748046044) (hi:=748160992) (u:=122416) (v:=114948) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827339716=747974261 :=
  positive_midpoint (a:=16826150531) (b:=16827339716) (c:=16829030400) (lo:=747923628) (mid:=747974261) (hi:=748046044) (u:=50633) (v:=71783) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826818560=747952095 :=
  positive_midpoint (a:=16826150531) (b:=16826818560) (c:=16827339716) (lo:=747923628) (mid:=747952095) (hi:=747974261) (u:=28467) (v:=22166) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826449920=747936370 :=
  positive_midpoint (a:=16826150531) (b:=16826449920) (c:=16826818560) (lo:=747923628) (mid:=747936370) (hi:=747952095) (u:=12742) (v:=15725) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826207155=747925984 :=
  positive_midpoint (a:=16826150531) (b:=16826207155) (c:=16826449920) (lo:=747923628) (mid:=747925984) (hi:=747936370) (u:=2356) (v:=10386) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826204160=747925851 :=
  positive_midpoint (a:=16826150531) (b:=16826204160) (c:=16826207155) (lo:=747923628) (mid:=747925851) (hi:=747925984) (u:=2223) (v:=133) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826327040=747931118 :=
  positive_midpoint (a:=16826207155) (b:=16826327040) (c:=16826449920) (lo:=747925984) (mid:=747931118) (hi:=747936370) (u:=5134) (v:=5252) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826572800=747941628 :=
  positive_midpoint (a:=16826449920) (b:=16826572800) (c:=16826818560) (lo:=747936370) (mid:=747941628) (hi:=747952095) (u:=5258) (v:=10467) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826546907=747940501 :=
  positive_midpoint (a:=16826449920) (b:=16826546907) (c:=16826572800) (lo:=747936370) (mid:=747940501) (hi:=747941628) (u:=4131) (v:=1127) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826695680=747946868 :=
  positive_midpoint (a:=16826572800) (b:=16826695680) (c:=16826818560) (lo:=747941628) (mid:=747946868) (hi:=747952095) (u:=5240) (v:=5227) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827056561=747962252 :=
  positive_midpoint (a:=16826818560) (b:=16827056561) (c:=16827339716) (lo:=747952095) (mid:=747962252) (hi:=747974261) (u:=10157) (v:=12009) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826941440=747957337 :=
  positive_midpoint (a:=16826818560) (b:=16826941440) (c:=16827056561) (lo:=747952095) (mid:=747957337) (hi:=747962252) (u:=5242) (v:=4915) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826886673=747955023 :=
  positive_midpoint (a:=16826818560) (b:=16826886673) (c:=16826941440) (lo:=747952095) (mid:=747955023) (hi:=747957337) (u:=2928) (v:=2314) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16826999932=747959826 :=
  positive_midpoint (a:=16826941440) (b:=16826999932) (c:=16827056561) (lo:=747957337) (mid:=747959826) (hi:=747962252) (u:=2489) (v:=2426) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827187200=747967805 :=
  positive_midpoint (a:=16827056561) (b:=16827187200) (c:=16827339716) (lo:=747962252) (mid:=747967805) (hi:=747974261) (u:=5553) (v:=6456) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827064320=747962601 :=
  positive_midpoint (a:=16827056561) (b:=16827064320) (c:=16827187200) (lo:=747962252) (mid:=747962601) (hi:=747967805) (u:=349) (v:=5204) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827310080=747973026 :=
  positive_midpoint (a:=16827187200) (b:=16827310080) (c:=16827339716) (lo:=747967805) (mid:=747973026) (hi:=747974261) (u:=5221) (v:=1235) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828189237=748010292 :=
  positive_midpoint (a:=16827339716) (b:=16828189237) (c:=16829030400) (lo:=747974261) (mid:=748010292) (hi:=748046044) (u:=36031) (v:=35752) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827801600=747993758 :=
  positive_midpoint (a:=16827339716) (b:=16827801600) (c:=16828189237) (lo:=747974261) (mid:=747993758) (hi:=748010292) (u:=19497) (v:=16534) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827555840=747983402 :=
  positive_midpoint (a:=16827339716) (b:=16827555840) (c:=16827801600) (lo:=747974261) (mid:=747983402) (hi:=747993758) (u:=9141) (v:=10356) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827432960=747978176 :=
  positive_midpoint (a:=16827339716) (b:=16827432960) (c:=16827555840) (lo:=747974261) (mid:=747978176) (hi:=747983402) (u:=3915) (v:=5226) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827678720=747988646 :=
  positive_midpoint (a:=16827555840) (b:=16827678720) (c:=16827801600) (lo:=747983402) (mid:=747988646) (hi:=747993758) (u:=5244) (v:=5112) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828047360=748004178 :=
  positive_midpoint (a:=16827801600) (b:=16828047360) (c:=16828189237) (lo:=747993758) (mid:=748004178) (hi:=748010292) (u:=10420) (v:=6114) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16827924480=747998968 :=
  positive_midpoint (a:=16827801600) (b:=16827924480) (c:=16828047360) (lo:=747993758) (mid:=747998968) (hi:=748004178) (u:=5210) (v:=5210) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828170240=748009453 :=
  positive_midpoint (a:=16828047360) (b:=16828170240) (c:=16828189237) (lo:=748004178) (mid:=748009453) (hi:=748010292) (u:=5275) (v:=839) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828585709=748027114 :=
  positive_midpoint (a:=16828189237) (b:=16828585709) (c:=16829030400) (lo:=748010292) (mid:=748027114) (hi:=748046044) (u:=16822) (v:=18930) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828416000=748019927 :=
  positive_midpoint (a:=16828189237) (b:=16828416000) (c:=16828585709) (lo:=748010292) (mid:=748019927) (hi:=748027114) (u:=9635) (v:=7187) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828293120=748014767 :=
  positive_midpoint (a:=16828189237) (b:=16828293120) (c:=16828416000) (lo:=748010292) (mid:=748014767) (hi:=748019927) (u:=4475) (v:=5160) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828538880=748025138 :=
  positive_midpoint (a:=16828416000) (b:=16828538880) (c:=16828585709) (lo:=748019927) (mid:=748025138) (hi:=748027114) (u:=5211) (v:=1976) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828784640=748035543 :=
  positive_midpoint (a:=16828585709) (b:=16828784640) (c:=16829030400) (lo:=748027114) (mid:=748035543) (hi:=748046044) (u:=8429) (v:=10501) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828661760=748030336 :=
  positive_midpoint (a:=16828585709) (b:=16828661760) (c:=16828784640) (lo:=748027114) (mid:=748030336) (hi:=748035543) (u:=3222) (v:=5207) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16828907520=748040772 :=
  positive_midpoint (a:=16828784640) (b:=16828907520) (c:=16829030400) (lo:=748035543) (mid:=748040772) (hi:=748046044) (u:=5229) (v:=5272) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830398393=748104224 :=
  positive_midpoint (a:=16829030400) (b:=16830398393) (c:=16831733760) (lo:=748046044) (mid:=748104224) (hi:=748160992) (u:=58180) (v:=56768) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829644800=748072237 :=
  positive_midpoint (a:=16829030400) (b:=16829644800) (c:=16830398393) (lo:=748046044) (mid:=748072237) (hi:=748104224) (u:=26193) (v:=31987) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829276160=748056486 :=
  positive_midpoint (a:=16829030400) (b:=16829276160) (c:=16829644800) (lo:=748046044) (mid:=748056486) (hi:=748072237) (u:=10442) (v:=15751) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829153280=748051317 :=
  positive_midpoint (a:=16829030400) (b:=16829153280) (c:=16829276160) (lo:=748046044) (mid:=748051317) (hi:=748056486) (u:=5273) (v:=5169) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829038844=748046410 :=
  positive_midpoint (a:=16829030400) (b:=16829038844) (c:=16829153280) (lo:=748046044) (mid:=748046410) (hi:=748051317) (u:=366) (v:=4907) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829265420=748056023 :=
  positive_midpoint (a:=16829153280) (b:=16829265420) (c:=16829276160) (lo:=748051317) (mid:=748056023) (hi:=748056486) (u:=4706) (v:=463) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829521920=748066943 :=
  positive_midpoint (a:=16829276160) (b:=16829521920) (c:=16829644800) (lo:=748056486) (mid:=748066943) (hi:=748072237) (u:=10457) (v:=5294) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829399040=748061786 :=
  positive_midpoint (a:=16829276160) (b:=16829399040) (c:=16829521920) (lo:=748056486) (mid:=748061786) (hi:=748066943) (u:=5300) (v:=5157) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829548649=748068098 :=
  positive_midpoint (a:=16829521920) (b:=16829548649) (c:=16829644800) (lo:=748066943) (mid:=748068098) (hi:=748072237) (u:=1155) (v:=4139) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830013440=748087944 :=
  positive_midpoint (a:=16829644800) (b:=16830013440) (c:=16830398393) (lo:=748072237) (mid:=748087944) (hi:=748104224) (u:=15707) (v:=16280) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829890560=748082653 :=
  positive_midpoint (a:=16829644800) (b:=16829890560) (c:=16830013440) (lo:=748072237) (mid:=748082653) (hi:=748087944) (u:=10416) (v:=5291) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829767680=748077498 :=
  positive_midpoint (a:=16829644800) (b:=16829767680) (c:=16829890560) (lo:=748072237) (mid:=748077498) (hi:=748082653) (u:=5261) (v:=5155) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16829945185=748085004 :=
  positive_midpoint (a:=16829890560) (b:=16829945185) (c:=16830013440) (lo:=748082653) (mid:=748085004) (hi:=748087944) (u:=2351) (v:=2940) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830259200=748098356 :=
  positive_midpoint (a:=16830013440) (b:=16830259200) (c:=16830398393) (lo:=748087944) (mid:=748098356) (hi:=748104224) (u:=10412) (v:=5868) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830136320=748093128 :=
  positive_midpoint (a:=16830013440) (b:=16830136320) (c:=16830259200) (lo:=748087944) (mid:=748093128) (hi:=748098356) (u:=5184) (v:=5228) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830382080=748103526 :=
  positive_midpoint (a:=16830259200) (b:=16830382080) (c:=16830398393) (lo:=748098356) (mid:=748103526) (hi:=748104224) (u:=5170) (v:=698) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830996480=748129556 :=
  positive_midpoint (a:=16830398393) (b:=16830996480) (c:=16831733760) (lo:=748104224) (mid:=748129556) (hi:=748160992) (u:=25332) (v:=31436) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830627840=748113840 :=
  positive_midpoint (a:=16830398393) (b:=16830627840) (c:=16830996480) (lo:=748104224) (mid:=748113840) (hi:=748129556) (u:=9616) (v:=15716) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830504960=748108771 :=
  positive_midpoint (a:=16830398393) (b:=16830504960) (c:=16830627840) (lo:=748104224) (mid:=748108771) (hi:=748113840) (u:=4547) (v:=5069) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830455046=748106657 :=
  positive_midpoint (a:=16830398393) (b:=16830455046) (c:=16830504960) (lo:=748104224) (mid:=748106657) (hi:=748108771) (u:=2433) (v:=2114) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830568352=748111346 :=
  positive_midpoint (a:=16830504960) (b:=16830568352) (c:=16830627840) (lo:=748108771) (mid:=748111346) (hi:=748113840) (u:=2575) (v:=2494) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830750720=748119015 :=
  positive_midpoint (a:=16830627840) (b:=16830750720) (c:=16830996480) (lo:=748113840) (mid:=748119015) (hi:=748129556) (u:=5175) (v:=10541) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830738314=748118493 :=
  positive_midpoint (a:=16830627840) (b:=16830738314) (c:=16830750720) (lo:=748113840) (mid:=748118493) (hi:=748119015) (u:=4653) (v:=522) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16830873600=748124323 :=
  positive_midpoint (a:=16830750720) (b:=16830873600) (c:=16830996480) (lo:=748119015) (mid:=748124323) (hi:=748129556) (u:=5308) (v:=5233) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831365120=748145309 :=
  positive_midpoint (a:=16830996480) (b:=16831365120) (c:=16831733760) (lo:=748129556) (mid:=748145309) (hi:=748160992) (u:=15753) (v:=15683) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831134907=748135460 :=
  positive_midpoint (a:=16830996480) (b:=16831134907) (c:=16831365120) (lo:=748129556) (mid:=748135460) (hi:=748145309) (u:=5904) (v:=9849) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831119360=748134791 :=
  positive_midpoint (a:=16830996480) (b:=16831119360) (c:=16831134907) (lo:=748129556) (mid:=748134791) (hi:=748135460) (u:=5235) (v:=669) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831242240=748140090 :=
  positive_midpoint (a:=16831134907) (b:=16831242240) (c:=16831365120) (lo:=748135460) (mid:=748140090) (hi:=748145309) (u:=4630) (v:=5219) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831610880=748155794 :=
  positive_midpoint (a:=16831365120) (b:=16831610880) (c:=16831733760) (lo:=748145309) (mid:=748155794) (hi:=748160992) (u:=10485) (v:=5198) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831488000=748150611 :=
  positive_midpoint (a:=16831365120) (b:=16831488000) (c:=16831610880) (lo:=748145309) (mid:=748150611) (hi:=748155794) (u:=5302) (v:=5183) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16831644839=748157189 :=
  positive_midpoint (a:=16831610880) (b:=16831644839) (c:=16831733760) (lo:=748155794) (mid:=748157189) (hi:=748160992) (u:=1395) (v:=3803) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank594313FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16826150530:ℕ).primeCounting=747923628 := c2048 h0 h1
theorem rank594311FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16826207154:ℕ).primeCounting=747925984 := c2050 h0 h1
theorem rank594299FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16826546906:ℕ).primeCounting=747940501 := c2053 h0 h1
theorem rank594287FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16826886672:ℕ).primeCounting=747955023 := c2057 h0 h1
theorem rank594283FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16826999931:ℕ).primeCounting=747959826 := c2059 h0 h1
theorem rank594281FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16827056560:ℕ).primeCounting=747962252 := c2060 h0 h1
theorem rank594271FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16827339715:ℕ).primeCounting=747974261 := c2064 h0 h1
theorem rank594241FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16828189236:ℕ).primeCounting=748010292 := c2072 h0 h1
theorem rank594227FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16828585708:ℕ).primeCounting=748027114 := c2076 h0 h1
theorem rank594211FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16829038843:ℕ).primeCounting=748046410 := c2081 h0 h1
theorem rank594203FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16829265419:ℕ).primeCounting=748056023 := c2083 h0 h1
theorem rank594193FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16829548648:ℕ).primeCounting=748068098 := c2087 h0 h1
theorem rank594179FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16829945184:ℕ).primeCounting=748085004 := c2091 h0 h1
theorem rank594163FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16830398392:ℕ).primeCounting=748104224 := c2096 h0 h1
theorem rank594161FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16830455045:ℕ).primeCounting=748106657 := c2097 h0 h1
theorem rank594157FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16830568351:ℕ).primeCounting=748111346 := c2099 h0 h1
theorem rank594151FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16830738313:ℕ).primeCounting=748118493 := c2101 h0 h1
theorem rank594137FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16831134906:ℕ).primeCounting=748135460 := c2106 h0 h1
theorem rank594119FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16831644838:ℕ).primeCounting=748157189 := c2111 h0 h1
end ConfirmedCensus16637091840To17140408320
