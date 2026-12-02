module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus37776384000To38279700480Boundaries
import ConfirmedCensus37776384000To38279700480Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus37776384000To38279700480
theorem c32 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780193280=1620920894 :=
  positive_midpoint (a:=37776384000) (b:=37780193280) (c:=37784125440) (lo:=1620764716) (mid:=1620920894) (hi:=1621082147) (u:=156178) (v:=161253) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778350080=1620845403 :=
  positive_midpoint (a:=37776384000) (b:=37778350080) (c:=37780193280) (lo:=1620764716) (mid:=1620845403) (hi:=1620920894) (u:=80687) (v:=75491) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777367040=1620804974 :=
  positive_midpoint (a:=37776384000) (b:=37777367040) (c:=37778350080) (lo:=1620764716) (mid:=1620804974) (hi:=1620845403) (u:=40258) (v:=40429) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37776875520=1620784757 :=
  positive_midpoint (a:=37776384000) (b:=37776875520) (c:=37777367040) (lo:=1620764716) (mid:=1620784757) (hi:=1620804974) (u:=20041) (v:=20217) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37776629760=1620774808 :=
  positive_midpoint (a:=37776384000) (b:=37776629760) (c:=37776875520) (lo:=1620764716) (mid:=1620774808) (hi:=1620784757) (u:=10092) (v:=9949) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37776506880=1620769766 :=
  positive_midpoint (a:=37776384000) (b:=37776506880) (c:=37776629760) (lo:=1620764716) (mid:=1620769766) (hi:=1620774808) (u:=5050) (v:=5042) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37776752640=1620779823 :=
  positive_midpoint (a:=37776629760) (b:=37776752640) (c:=37776875520) (lo:=1620774808) (mid:=1620779823) (hi:=1620784757) (u:=5015) (v:=4934) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777121280=1620794852 :=
  positive_midpoint (a:=37776875520) (b:=37777121280) (c:=37777367040) (lo:=1620784757) (mid:=1620794852) (hi:=1620804974) (u:=10095) (v:=10122) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37776998400=1620789838 :=
  positive_midpoint (a:=37776875520) (b:=37776998400) (c:=37777121280) (lo:=1620784757) (mid:=1620789838) (hi:=1620794852) (u:=5081) (v:=5014) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777244160=1620799894 :=
  positive_midpoint (a:=37777121280) (b:=37777244160) (c:=37777367040) (lo:=1620794852) (mid:=1620799894) (hi:=1620804974) (u:=5042) (v:=5080) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777858560=1620825017 :=
  positive_midpoint (a:=37777367040) (b:=37777858560) (c:=37778350080) (lo:=1620804974) (mid:=1620825017) (hi:=1620845403) (u:=20043) (v:=20386) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777612800=1620814966 :=
  positive_midpoint (a:=37777367040) (b:=37777612800) (c:=37777858560) (lo:=1620804974) (mid:=1620814966) (hi:=1620825017) (u:=9992) (v:=10051) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777489920=1620809994 :=
  positive_midpoint (a:=37777367040) (b:=37777489920) (c:=37777612800) (lo:=1620804974) (mid:=1620809994) (hi:=1620814966) (u:=5020) (v:=4972) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777735680=1620819970 :=
  positive_midpoint (a:=37777612800) (b:=37777735680) (c:=37777858560) (lo:=1620814966) (mid:=1620819970) (hi:=1620825017) (u:=5004) (v:=5047) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778104320=1620835219 :=
  positive_midpoint (a:=37777858560) (b:=37778104320) (c:=37778350080) (lo:=1620825017) (mid:=1620835219) (hi:=1620845403) (u:=10202) (v:=10184) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37777981440=1620830137 :=
  positive_midpoint (a:=37777858560) (b:=37777981440) (c:=37778104320) (lo:=1620825017) (mid:=1620830137) (hi:=1620835219) (u:=5120) (v:=5082) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778227200=1620840271 :=
  positive_midpoint (a:=37778104320) (b:=37778227200) (c:=37778350080) (lo:=1620835219) (mid:=1620840271) (hi:=1620845403) (u:=5052) (v:=5132) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779210240=1620880659 :=
  positive_midpoint (a:=37778350080) (b:=37779210240) (c:=37780193280) (lo:=1620845403) (mid:=1620880659) (hi:=1620920894) (u:=35256) (v:=40235) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778841600=1620865509 :=
  positive_midpoint (a:=37778350080) (b:=37778841600) (c:=37779210240) (lo:=1620845403) (mid:=1620865509) (hi:=1620880659) (u:=20106) (v:=15150) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778595840=1620855387 :=
  positive_midpoint (a:=37778350080) (b:=37778595840) (c:=37778841600) (lo:=1620845403) (mid:=1620855387) (hi:=1620865509) (u:=9984) (v:=10122) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778472960=1620850388 :=
  positive_midpoint (a:=37778350080) (b:=37778472960) (c:=37778595840) (lo:=1620845403) (mid:=1620850388) (hi:=1620855387) (u:=4985) (v:=4999) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778718720=1620860440 :=
  positive_midpoint (a:=37778595840) (b:=37778718720) (c:=37778841600) (lo:=1620855387) (mid:=1620860440) (hi:=1620865509) (u:=5053) (v:=5069) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779045475=1620873946 :=
  positive_midpoint (a:=37778841600) (b:=37779045475) (c:=37779210240) (lo:=1620865509) (mid:=1620873946) (hi:=1620880659) (u:=8437) (v:=6713) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37778964480=1620870586 :=
  positive_midpoint (a:=37778841600) (b:=37778964480) (c:=37779045475) (lo:=1620865509) (mid:=1620870586) (hi:=1620873946) (u:=5077) (v:=3360) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779087360=1620875652 :=
  positive_midpoint (a:=37779045475) (b:=37779087360) (c:=37779210240) (lo:=1620873946) (mid:=1620875652) (hi:=1620880659) (u:=1706) (v:=5007) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779701760=1620900839 :=
  positive_midpoint (a:=37779210240) (b:=37779701760) (c:=37780193280) (lo:=1620880659) (mid:=1620900839) (hi:=1620920894) (u:=20180) (v:=20055) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779456000=1620890802 :=
  positive_midpoint (a:=37779210240) (b:=37779456000) (c:=37779701760) (lo:=1620880659) (mid:=1620890802) (hi:=1620900839) (u:=10143) (v:=10037) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779333120=1620885711 :=
  positive_midpoint (a:=37779210240) (b:=37779333120) (c:=37779456000) (lo:=1620880659) (mid:=1620885711) (hi:=1620890802) (u:=5052) (v:=5091) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779578880=1620895865 :=
  positive_midpoint (a:=37779456000) (b:=37779578880) (c:=37779701760) (lo:=1620890802) (mid:=1620895865) (hi:=1620900839) (u:=5063) (v:=4974) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779947520=1620910896 :=
  positive_midpoint (a:=37779701760) (b:=37779947520) (c:=37780193280) (lo:=1620900839) (mid:=1620910896) (hi:=1620920894) (u:=10057) (v:=9998) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37779824640=1620905870 :=
  positive_midpoint (a:=37779701760) (b:=37779824640) (c:=37779947520) (lo:=1620900839) (mid:=1620905870) (hi:=1620910896) (u:=5031) (v:=5026) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780070400=1620915905 :=
  positive_midpoint (a:=37779947520) (b:=37780070400) (c:=37780193280) (lo:=1620910896) (mid:=1620915905) (hi:=1620920894) (u:=5009) (v:=4989) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782159360=1621001524 :=
  positive_midpoint (a:=37780193280) (b:=37782159360) (c:=37784125440) (lo:=1620920894) (mid:=1621001524) (hi:=1621082147) (u:=80630) (v:=80623) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781176320=1620961270 :=
  positive_midpoint (a:=37780193280) (b:=37781176320) (c:=37782159360) (lo:=1620920894) (mid:=1620961270) (hi:=1621001524) (u:=40376) (v:=40254) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780684800=1620941159 :=
  positive_midpoint (a:=37780193280) (b:=37780684800) (c:=37781176320) (lo:=1620920894) (mid:=1620941159) (hi:=1620961270) (u:=20265) (v:=20111) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780439040=1620931044 :=
  positive_midpoint (a:=37780193280) (b:=37780439040) (c:=37780684800) (lo:=1620920894) (mid:=1620931044) (hi:=1620941159) (u:=10150) (v:=10115) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780316160=1620926001 :=
  positive_midpoint (a:=37780193280) (b:=37780316160) (c:=37780439040) (lo:=1620920894) (mid:=1620926001) (hi:=1620931044) (u:=5107) (v:=5043) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780561920=1620936101 :=
  positive_midpoint (a:=37780439040) (b:=37780561920) (c:=37780684800) (lo:=1620931044) (mid:=1620936101) (hi:=1620941159) (u:=5057) (v:=5058) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780930560=1620951207 :=
  positive_midpoint (a:=37780684800) (b:=37780930560) (c:=37781176320) (lo:=1620941159) (mid:=1620951207) (hi:=1620961270) (u:=10048) (v:=10063) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37780807680=1620946168 :=
  positive_midpoint (a:=37780684800) (b:=37780807680) (c:=37780930560) (lo:=1620941159) (mid:=1620946168) (hi:=1620951207) (u:=5009) (v:=5039) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781053440=1620956289 :=
  positive_midpoint (a:=37780930560) (b:=37781053440) (c:=37781176320) (lo:=1620951207) (mid:=1620956289) (hi:=1620961270) (u:=5082) (v:=4981) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781667840=1620981365 :=
  positive_midpoint (a:=37781176320) (b:=37781667840) (c:=37782159360) (lo:=1620961270) (mid:=1620981365) (hi:=1621001524) (u:=20095) (v:=20159) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781422080=1620971201 :=
  positive_midpoint (a:=37781176320) (b:=37781422080) (c:=37781667840) (lo:=1620961270) (mid:=1620971201) (hi:=1620981365) (u:=9931) (v:=10164) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781299200=1620966248 :=
  positive_midpoint (a:=37781176320) (b:=37781299200) (c:=37781422080) (lo:=1620961270) (mid:=1620966248) (hi:=1620971201) (u:=4978) (v:=4953) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781544960=1620976345 :=
  positive_midpoint (a:=37781422080) (b:=37781544960) (c:=37781667840) (lo:=1620971201) (mid:=1620976345) (hi:=1620981365) (u:=5144) (v:=5020) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781913600=1620991467 :=
  positive_midpoint (a:=37781667840) (b:=37781913600) (c:=37782159360) (lo:=1620981365) (mid:=1620991467) (hi:=1621001524) (u:=10102) (v:=10057) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37781790720=1620986403 :=
  positive_midpoint (a:=37781667840) (b:=37781790720) (c:=37781913600) (lo:=1620981365) (mid:=1620986403) (hi:=1620991467) (u:=5038) (v:=5064) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782036480=1620996475 :=
  positive_midpoint (a:=37781913600) (b:=37782036480) (c:=37782159360) (lo:=1620991467) (mid:=1620996475) (hi:=1621001524) (u:=5008) (v:=5049) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783142400=1621041960 :=
  positive_midpoint (a:=37782159360) (b:=37783142400) (c:=37784125440) (lo:=1621001524) (mid:=1621041960) (hi:=1621082147) (u:=40436) (v:=40187) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782650880=1621021695 :=
  positive_midpoint (a:=37782159360) (b:=37782650880) (c:=37783142400) (lo:=1621001524) (mid:=1621021695) (hi:=1621041960) (u:=20171) (v:=20265) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782405120=1621011684 :=
  positive_midpoint (a:=37782159360) (b:=37782405120) (c:=37782650880) (lo:=1621001524) (mid:=1621011684) (hi:=1621021695) (u:=10160) (v:=10011) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782282240=1621006649 :=
  positive_midpoint (a:=37782159360) (b:=37782282240) (c:=37782405120) (lo:=1621001524) (mid:=1621006649) (hi:=1621011684) (u:=5125) (v:=5035) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782528000=1621016730 :=
  positive_midpoint (a:=37782405120) (b:=37782528000) (c:=37782650880) (lo:=1621011684) (mid:=1621016730) (hi:=1621021695) (u:=5046) (v:=4965) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782896640=1621031825 :=
  positive_midpoint (a:=37782650880) (b:=37782896640) (c:=37783142400) (lo:=1621021695) (mid:=1621031825) (hi:=1621041960) (u:=10130) (v:=10135) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37782773760=1621026808 :=
  positive_midpoint (a:=37782650880) (b:=37782773760) (c:=37782896640) (lo:=1621021695) (mid:=1621026808) (hi:=1621031825) (u:=5113) (v:=5017) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783019520=1621036883 :=
  positive_midpoint (a:=37782896640) (b:=37783019520) (c:=37783142400) (lo:=1621031825) (mid:=1621036883) (hi:=1621041960) (u:=5058) (v:=5077) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783633920=1621062137 :=
  positive_midpoint (a:=37783142400) (b:=37783633920) (c:=37784125440) (lo:=1621041960) (mid:=1621062137) (hi:=1621082147) (u:=20177) (v:=20010) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783388160=1621052041 :=
  positive_midpoint (a:=37783142400) (b:=37783388160) (c:=37783633920) (lo:=1621041960) (mid:=1621052041) (hi:=1621062137) (u:=10081) (v:=10096) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783265280=1621046987 :=
  positive_midpoint (a:=37783142400) (b:=37783265280) (c:=37783388160) (lo:=1621041960) (mid:=1621046987) (hi:=1621052041) (u:=5027) (v:=5054) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783511040=1621057104 :=
  positive_midpoint (a:=37783388160) (b:=37783511040) (c:=37783633920) (lo:=1621052041) (mid:=1621057104) (hi:=1621062137) (u:=5063) (v:=5033) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783879680=1621072146 :=
  positive_midpoint (a:=37783633920) (b:=37783879680) (c:=37784125440) (lo:=1621062137) (mid:=1621072146) (hi:=1621082147) (u:=10009) (v:=10001) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37783756800=1621067179 :=
  positive_midpoint (a:=37783633920) (b:=37783756800) (c:=37783879680) (lo:=1621062137) (mid:=1621067179) (hi:=1621072146) (u:=5042) (v:=4967) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : Nat.count Nat.Prime 37784002560=1621077206 :=
  positive_midpoint (a:=37783879680) (b:=37784002560) (c:=37784125440) (lo:=1621072146) (mid:=1621077206) (hi:=1621082147) (u:=5060) (v:=4941) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank264697FromCounts (h0 : Nat.count Nat.Prime 37776384000=1620764716) (h1 : Nat.count Nat.Prime 38279700480=1641426989) : (37779045474:ℕ).primeCounting=1620873946 := c22 h0 h1
end ConfirmedCensus37776384000To38279700480
