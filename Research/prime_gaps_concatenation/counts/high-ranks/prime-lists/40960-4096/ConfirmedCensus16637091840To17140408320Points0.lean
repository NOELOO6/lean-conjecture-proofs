module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16637091840To17140408320Boundaries
import ConfirmedCensus16637091840To17140408320Bounds0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16637091840To17140408320
theorem c32 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639918080=740011487 :=
  positive_midpoint (a:=16637091840) (b:=16639918080) (c:=16642621440) (lo:=739891358) (mid:=740011487) (hi:=740126256) (u:=120129) (v:=114769) b0_32 b32_64 (c0 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c16 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638353735=739944844 :=
  positive_midpoint (a:=16637091840) (b:=16638353735) (c:=16639918080) (lo:=739891358) (mid:=739944844) (hi:=740011487) (u:=53486) (v:=66643) b0_16 b16_32 (c0 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c8 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637829120=739922558 :=
  positive_midpoint (a:=16637091840) (b:=16637829120) (c:=16638353735) (lo:=739891358) (mid:=739922558) (hi:=739944844) (u:=31200) (v:=22286) b0_8 b8_16 (c0 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c4 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637460480=739906850 :=
  positive_midpoint (a:=16637091840) (b:=16637460480) (c:=16637829120) (lo:=739891358) (mid:=739906850) (hi:=739922558) (u:=15492) (v:=15708) b0_4 b4_8 (c0 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c2 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637246470=739897778 :=
  positive_midpoint (a:=16637091840) (b:=16637246470) (c:=16637460480) (lo:=739891358) (mid:=739897778) (hi:=739906850) (u:=6420) (v:=9072) b0_2 b2_4 (c0 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c1 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637214720=739896451 :=
  positive_midpoint (a:=16637091840) (b:=16637214720) (c:=16637246470) (lo:=739891358) (mid:=739896451) (hi:=739897778) (u:=5093) (v:=1327) delta0 delta1 (c0 h0 h1) (c2 h0 h1) (by decide) (by decide)
theorem c3 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637337600=739901622 :=
  positive_midpoint (a:=16637246470) (b:=16637337600) (c:=16637460480) (lo:=739897778) (mid:=739901622) (hi:=739906850) (u:=3844) (v:=5228) delta2 delta3 (c2 h0 h1) (c4 h0 h1) (by decide) (by decide)
theorem c6 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637706240=739917285 :=
  positive_midpoint (a:=16637460480) (b:=16637706240) (c:=16637829120) (lo:=739906850) (mid:=739917285) (hi:=739922558) (u:=10435) (v:=5273) b4_6 b6_8 (c4 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c5 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637583360=739912068 :=
  positive_midpoint (a:=16637460480) (b:=16637583360) (c:=16637706240) (lo:=739906850) (mid:=739912068) (hi:=739917285) (u:=5218) (v:=5217) delta4 delta5 (c4 h0 h1) (c6 h0 h1) (by decide) (by decide)
theorem c7 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637744721=739918920 :=
  positive_midpoint (a:=16637706240) (b:=16637744721) (c:=16637829120) (lo:=739917285) (mid:=739918920) (hi:=739922558) (u:=1635) (v:=3638) delta6 delta7 (c6 h0 h1) (c8 h0 h1) (by decide) (by decide)
theorem c12 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638074880=739932911 :=
  positive_midpoint (a:=16637829120) (b:=16638074880) (c:=16638353735) (lo:=739922558) (mid:=739932911) (hi:=739944844) (u:=10353) (v:=11933) b8_12 b12_16 (c8 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c10 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637910811=739926056 :=
  positive_midpoint (a:=16637829120) (b:=16637910811) (c:=16638074880) (lo:=739922558) (mid:=739926056) (hi:=739932911) (u:=3498) (v:=6855) b8_10 b10_12 (c8 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c9 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637855447=739923689 :=
  positive_midpoint (a:=16637829120) (b:=16637855447) (c:=16637910811) (lo:=739922558) (mid:=739923689) (hi:=739926056) (u:=1131) (v:=2367) delta8 delta9 (c8 h0 h1) (c10 h0 h1) (by decide) (by decide)
theorem c11 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16637952000=739927773 :=
  positive_midpoint (a:=16637910811) (b:=16637952000) (c:=16638074880) (lo:=739926056) (mid:=739927773) (hi:=739932911) (u:=1717) (v:=5138) delta10 delta11 (c10 h0 h1) (c12 h0 h1) (by decide) (by decide)
theorem c14 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638197760=739938204 :=
  positive_midpoint (a:=16638074880) (b:=16638197760) (c:=16638353735) (lo:=739932911) (mid:=739938204) (hi:=739944844) (u:=5293) (v:=6640) b12_14 b14_16 (c12 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c13 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638076905=739933004 :=
  positive_midpoint (a:=16638074880) (b:=16638076905) (c:=16638197760) (lo:=739932911) (mid:=739933004) (hi:=739938204) (u:=93) (v:=5200) delta12 delta13 (c12 h0 h1) (c14 h0 h1) (by decide) (by decide)
theorem c15 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638320640=739943449 :=
  positive_midpoint (a:=16638197760) (b:=16638320640) (c:=16638353735) (lo:=739938204) (mid:=739943449) (hi:=739944844) (u:=5245) (v:=1395) delta14 delta15 (c14 h0 h1) (c16 h0 h1) (by decide) (by decide)
theorem c24 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639303680=739985303 :=
  positive_midpoint (a:=16638353735) (b:=16639303680) (c:=16639918080) (lo:=739944844) (mid:=739985303) (hi:=740011487) (u:=40459) (v:=26184) b16_24 b24_32 (c16 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c20 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638812160=739964436 :=
  positive_midpoint (a:=16638353735) (b:=16638812160) (c:=16639303680) (lo:=739944844) (mid:=739964436) (hi:=739985303) (u:=19592) (v:=20867) b16_20 b20_24 (c16 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c18 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638566400=739954032 :=
  positive_midpoint (a:=16638353735) (b:=16638566400) (c:=16638812160) (lo:=739944844) (mid:=739954032) (hi:=739964436) (u:=9188) (v:=10404) b16_18 b18_20 (c16 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c17 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638443520=739948737 :=
  positive_midpoint (a:=16638353735) (b:=16638443520) (c:=16638566400) (lo:=739944844) (mid:=739948737) (hi:=739954032) (u:=3893) (v:=5295) delta16 delta17 (c16 h0 h1) (c18 h0 h1) (by decide) (by decide)
theorem c19 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638689280=739959215 :=
  positive_midpoint (a:=16638566400) (b:=16638689280) (c:=16638812160) (lo:=739954032) (mid:=739959215) (hi:=739964436) (u:=5183) (v:=5221) delta18 delta19 (c18 h0 h1) (c20 h0 h1) (by decide) (by decide)
theorem c22 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639057920=739974870 :=
  positive_midpoint (a:=16638812160) (b:=16639057920) (c:=16639303680) (lo:=739964436) (mid:=739974870) (hi:=739985303) (u:=10434) (v:=10433) b20_22 b22_24 (c20 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c21 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16638935040=739969641 :=
  positive_midpoint (a:=16638812160) (b:=16638935040) (c:=16639057920) (lo:=739964436) (mid:=739969641) (hi:=739974870) (u:=5205) (v:=5229) delta20 delta21 (c20 h0 h1) (c22 h0 h1) (by decide) (by decide)
theorem c23 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639180800=739980078 :=
  positive_midpoint (a:=16639057920) (b:=16639180800) (c:=16639303680) (lo:=739974870) (mid:=739980078) (hi:=739985303) (u:=5208) (v:=5225) delta22 delta23 (c22 h0 h1) (c24 h0 h1) (by decide) (by decide)
theorem c28 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639549440=739995800 :=
  positive_midpoint (a:=16639303680) (b:=16639549440) (c:=16639918080) (lo:=739985303) (mid:=739995800) (hi:=740011487) (u:=10497) (v:=15687) b24_28 b28_32 (c24 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c26 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639426560=739990524 :=
  positive_midpoint (a:=16639303680) (b:=16639426560) (c:=16639549440) (lo:=739985303) (mid:=739990524) (hi:=739995800) (u:=5221) (v:=5276) b24_26 b26_28 (c24 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c25 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639405774=739989630 :=
  positive_midpoint (a:=16639303680) (b:=16639405774) (c:=16639426560) (lo:=739985303) (mid:=739989630) (hi:=739990524) (u:=4327) (v:=894) delta24 delta25 (c24 h0 h1) (c26 h0 h1) (by decide) (by decide)
theorem c27 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639516523=739994333 :=
  positive_midpoint (a:=16639426560) (b:=16639516523) (c:=16639549440) (lo:=739990524) (mid:=739994333) (hi:=739995800) (u:=3809) (v:=1467) delta26 delta27 (c26 h0 h1) (c28 h0 h1) (by decide) (by decide)
theorem c30 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639682648=740001454 :=
  positive_midpoint (a:=16639549440) (b:=16639682648) (c:=16639918080) (lo:=739995800) (mid:=740001454) (hi:=740011487) (u:=5654) (v:=10033) b28_30 b30_32 (c28 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c29 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639672320=740000995 :=
  positive_midpoint (a:=16639549440) (b:=16639672320) (c:=16639682648) (lo:=739995800) (mid:=740000995) (hi:=740001454) (u:=5195) (v:=459) delta28 delta29 (c28 h0 h1) (c30 h0 h1) (by decide) (by decide)
theorem c31 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16639795200=740006233 :=
  positive_midpoint (a:=16639682648) (b:=16639795200) (c:=16639918080) (lo:=740001454) (mid:=740006233) (hi:=740011487) (u:=4779) (v:=5254) delta30 delta31 (c30 h0 h1) (c32 h0 h1) (by decide) (by decide)
theorem c48 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641269760=740068922 :=
  positive_midpoint (a:=16639918080) (b:=16641269760) (c:=16642621440) (lo:=740011487) (mid:=740068922) (hi:=740126256) (u:=57435) (v:=57334) b32_48 b48_64 (c32 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c40 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640409600=740032328 :=
  positive_midpoint (a:=16639918080) (b:=16640409600) (c:=16641269760) (lo:=740011487) (mid:=740032328) (hi:=740068922) (u:=20841) (v:=36594) b32_40 b40_48 (c32 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c36 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640163840=740021891 :=
  positive_midpoint (a:=16639918080) (b:=16640163840) (c:=16640409600) (lo:=740011487) (mid:=740021891) (hi:=740032328) (u:=10404) (v:=10437) b32_36 b36_40 (c32 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c34 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640040960=740016697 :=
  positive_midpoint (a:=16639918080) (b:=16640040960) (c:=16640163840) (lo:=740011487) (mid:=740016697) (hi:=740021891) (u:=5210) (v:=5194) b32_34 b34_36 (c32 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c33 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640014910=740015588 :=
  positive_midpoint (a:=16639918080) (b:=16640014910) (c:=16640040960) (lo:=740011487) (mid:=740015588) (hi:=740016697) (u:=4101) (v:=1109) delta32 delta33 (c32 h0 h1) (c34 h0 h1) (by decide) (by decide)
theorem c35 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640070288=740017911 :=
  positive_midpoint (a:=16640040960) (b:=16640070288) (c:=16640163840) (lo:=740016697) (mid:=740017911) (hi:=740021891) (u:=1214) (v:=3980) delta34 delta35 (c34 h0 h1) (c36 h0 h1) (by decide) (by decide)
theorem c38 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640347185=740029696 :=
  positive_midpoint (a:=16640163840) (b:=16640347185) (c:=16640409600) (lo:=740021891) (mid:=740029696) (hi:=740032328) (u:=7805) (v:=2632) b36_38 b38_40 (c36 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c37 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640286720=740027105 :=
  positive_midpoint (a:=16640163840) (b:=16640286720) (c:=16640347185) (lo:=740021891) (mid:=740027105) (hi:=740029696) (u:=5214) (v:=2591) delta36 delta37 (c36 h0 h1) (c38 h0 h1) (by decide) (by decide)
theorem c39 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640402565=740032020 :=
  positive_midpoint (a:=16640347185) (b:=16640402565) (c:=16640409600) (lo:=740029696) (mid:=740032020) (hi:=740032328) (u:=2324) (v:=308) delta38 delta39 (c38 h0 h1) (c40 h0 h1) (by decide) (by decide)
theorem c44 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640845622=740050859 :=
  positive_midpoint (a:=16640409600) (b:=16640845622) (c:=16641269760) (lo:=740032328) (mid:=740050859) (hi:=740068922) (u:=18531) (v:=18063) b40_44 b44_48 (c40 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c42 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640655360=740042710 :=
  positive_midpoint (a:=16640409600) (b:=16640655360) (c:=16640845622) (lo:=740032328) (mid:=740042710) (hi:=740050859) (u:=10382) (v:=8149) b40_42 b42_44 (c40 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c41 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640532480=740037535 :=
  positive_midpoint (a:=16640409600) (b:=16640532480) (c:=16640655360) (lo:=740032328) (mid:=740037535) (hi:=740042710) (u:=5207) (v:=5175) delta40 delta41 (c40 h0 h1) (c42 h0 h1) (by decide) (by decide)
theorem c43 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640778240=740047948 :=
  positive_midpoint (a:=16640655360) (b:=16640778240) (c:=16640845622) (lo:=740042710) (mid:=740047948) (hi:=740050859) (u:=5238) (v:=2911) delta42 delta43 (c42 h0 h1) (c44 h0 h1) (by decide) (by decide)
theorem c46 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641024000=740058365 :=
  positive_midpoint (a:=16640845622) (b:=16641024000) (c:=16641269760) (lo:=740050859) (mid:=740058365) (hi:=740068922) (u:=7506) (v:=10557) b44_46 b46_48 (c44 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c45 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16640901120=740053176 :=
  positive_midpoint (a:=16640845622) (b:=16640901120) (c:=16641024000) (lo:=740050859) (mid:=740053176) (hi:=740058365) (u:=2317) (v:=5189) delta44 delta45 (c44 h0 h1) (c46 h0 h1) (by decide) (by decide)
theorem c47 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641146880=740063704 :=
  positive_midpoint (a:=16641024000) (b:=16641146880) (c:=16641269760) (lo:=740058365) (mid:=740063704) (hi:=740068922) (u:=5339) (v:=5218) delta46 delta47 (c46 h0 h1) (c48 h0 h1) (by decide) (by decide)
theorem c56 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642008758=740100260 :=
  positive_midpoint (a:=16641269760) (b:=16642008758) (c:=16642621440) (lo:=740068922) (mid:=740100260) (hi:=740126256) (u:=31338) (v:=25996) b48_56 b56_64 (c48 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c52 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641761280=740089715 :=
  positive_midpoint (a:=16641269760) (b:=16641761280) (c:=16642008758) (lo:=740068922) (mid:=740089715) (hi:=740100260) (u:=20793) (v:=10545) b48_52 b52_56 (c48 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c50 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641515520=740079353 :=
  positive_midpoint (a:=16641269760) (b:=16641515520) (c:=16641761280) (lo:=740068922) (mid:=740079353) (hi:=740089715) (u:=10431) (v:=10362) b48_50 b50_52 (c48 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c49 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641392640=740074138 :=
  positive_midpoint (a:=16641269760) (b:=16641392640) (c:=16641515520) (lo:=740068922) (mid:=740074138) (hi:=740079353) (u:=5216) (v:=5215) delta48 delta49 (c48 h0 h1) (c50 h0 h1) (by decide) (by decide)
theorem c51 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641638400=740084577 :=
  positive_midpoint (a:=16641515520) (b:=16641638400) (c:=16641761280) (lo:=740079353) (mid:=740084577) (hi:=740089715) (u:=5224) (v:=5138) delta50 delta51 (c50 h0 h1) (c52 h0 h1) (by decide) (by decide)
theorem c54 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641897976=740095530 :=
  positive_midpoint (a:=16641761280) (b:=16641897976) (c:=16642008758) (lo:=740089715) (mid:=740095530) (hi:=740100260) (u:=5815) (v:=4730) b52_54 b54_56 (c52 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c53 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16641884160=740094936 :=
  positive_midpoint (a:=16641761280) (b:=16641884160) (c:=16641897976) (lo:=740089715) (mid:=740094936) (hi:=740095530) (u:=5221) (v:=594) delta52 delta53 (c52 h0 h1) (c54 h0 h1) (by decide) (by decide)
theorem c55 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642007040=740100173 :=
  positive_midpoint (a:=16641897976) (b:=16642007040) (c:=16642008758) (lo:=740095530) (mid:=740100173) (hi:=740100260) (u:=4643) (v:=87) delta54 delta55 (c54 h0 h1) (c56 h0 h1) (by decide) (by decide)
theorem c60 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642252800=740110621 :=
  positive_midpoint (a:=16642008758) (b:=16642252800) (c:=16642621440) (lo:=740100260) (mid:=740110621) (hi:=740126256) (u:=10361) (v:=15635) b56_60 b60_64 (c56 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c58 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642174933=740107329 :=
  positive_midpoint (a:=16642008758) (b:=16642174933) (c:=16642252800) (lo:=740100260) (mid:=740107329) (hi:=740110621) (u:=7069) (v:=3292) b56_58 b58_60 (c56 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c57 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642129920=740105418 :=
  positive_midpoint (a:=16642008758) (b:=16642129920) (c:=16642174933) (lo:=740100260) (mid:=740105418) (hi:=740107329) (u:=5158) (v:=1911) delta56 delta57 (c56 h0 h1) (c58 h0 h1) (by decide) (by decide)
theorem c59 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642230326=740109648 :=
  positive_midpoint (a:=16642174933) (b:=16642230326) (c:=16642252800) (lo:=740107329) (mid:=740109648) (hi:=740110621) (u:=2319) (v:=973) delta58 delta59 (c58 h0 h1) (c60 h0 h1) (by decide) (by decide)
theorem c62 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642375680=740115838 :=
  positive_midpoint (a:=16642252800) (b:=16642375680) (c:=16642621440) (lo:=740110621) (mid:=740115838) (hi:=740126256) (u:=5217) (v:=10418) b60_62 b62_64 (c60 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem c61 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642341112=740114358 :=
  positive_midpoint (a:=16642252800) (b:=16642341112) (c:=16642375680) (lo:=740110621) (mid:=740114358) (hi:=740115838) (u:=3737) (v:=1480) delta60 delta61 (c60 h0 h1) (c62 h0 h1) (by decide) (by decide)
theorem c63 (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : Nat.count Nat.Prime 16642498560=740121067 :=
  positive_midpoint (a:=16642375680) (b:=16642498560) (c:=16642621440) (lo:=740115838) (mid:=740121067) (hi:=740126256) (u:=5229) (v:=5189) delta62 delta63 (c62 h0 h1) (c64 h0 h1) (by decide) (by decide)
theorem rank601061FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16637246469:ℕ).primeCounting=739897778 := c2 h0 h1
theorem rank601043FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16637744720:ℕ).primeCounting=739918920 := c7 h0 h1
theorem rank601039FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16637855446:ℕ).primeCounting=739923689 := c9 h0 h1
theorem rank601037FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16637910810:ℕ).primeCounting=739926056 := c10 h0 h1
theorem rank601031FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16638076904:ℕ).primeCounting=739933004 := c13 h0 h1
theorem rank601021FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16638353734:ℕ).primeCounting=739944844 := c16 h0 h1
theorem rank600983FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16639405773:ℕ).primeCounting=739989630 := c25 h0 h1
theorem rank600979FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16639516522:ℕ).primeCounting=739994333 := c27 h0 h1
theorem rank600973FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16639682647:ℕ).primeCounting=740001454 := c30 h0 h1
theorem rank600961FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16640014909:ℕ).primeCounting=740015588 := c33 h0 h1
theorem rank600959FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16640070287:ℕ).primeCounting=740017911 := c35 h0 h1
theorem rank600949FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16640347184:ℕ).primeCounting=740029696 := c38 h0 h1
theorem rank600947FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16640402564:ℕ).primeCounting=740032020 := c39 h0 h1
theorem rank600931FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16640845621:ℕ).primeCounting=740050859 := c44 h0 h1
theorem rank600893FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16641897975:ℕ).primeCounting=740095530 := c54 h0 h1
theorem rank600889FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16642008757:ℕ).primeCounting=740100260 := c56 h0 h1
theorem rank600883FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16642174932:ℕ).primeCounting=740107329 := c58 h0 h1
theorem rank600881FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16642230325:ℕ).primeCounting=740109648 := c59 h0 h1
theorem rank600877FromCounts (h0 : Nat.count Nat.Prime 16637091840=739891358) (h1 : Nat.count Nat.Prime 17140408320=761264306) : (16642341111:ℕ).primeCounting=740114358 := c61 h0 h1
end ConfirmedCensus16637091840To17140408320
