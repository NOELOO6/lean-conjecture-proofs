module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus18650357760To19153674240Boundaries
import ConfirmedCensus18650357760To19153674240Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus18650357760To19153674240
theorem c2080 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853847040=833823375 :=
  positive_midpoint (a:=18850406400) (b:=18853847040) (c:=18856919040) (lo:=833677810) (mid:=833823375) (hi:=833953624) (u:=145565) (v:=130249) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852166963=833752344 :=
  positive_midpoint (a:=18850406400) (b:=18852166963) (c:=18853847040) (lo:=833677810) (mid:=833752344) (hi:=833823375) (u:=74534) (v:=71031) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851389440=833719439 :=
  positive_midpoint (a:=18850406400) (b:=18851389440) (c:=18852166963) (lo:=833677810) (mid:=833719439) (hi:=833752344) (u:=41629) (v:=32905) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850897920=833698737 :=
  positive_midpoint (a:=18850406400) (b:=18850897920) (c:=18851389440) (lo:=833677810) (mid:=833698737) (hi:=833719439) (u:=20927) (v:=20702) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850652160=833688282 :=
  positive_midpoint (a:=18850406400) (b:=18850652160) (c:=18850897920) (lo:=833677810) (mid:=833688282) (hi:=833698737) (u:=10472) (v:=10455) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850529280=833683061 :=
  positive_midpoint (a:=18850406400) (b:=18850529280) (c:=18850652160) (lo:=833677810) (mid:=833683061) (hi:=833688282) (u:=5251) (v:=5221) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18850775040=833693493 :=
  positive_midpoint (a:=18850652160) (b:=18850775040) (c:=18850897920) (lo:=833688282) (mid:=833693493) (hi:=833698737) (u:=5211) (v:=5244) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851143680=833709114 :=
  positive_midpoint (a:=18850897920) (b:=18851143680) (c:=18851389440) (lo:=833698737) (mid:=833709114) (hi:=833719439) (u:=10377) (v:=10325) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851020800=833703915 :=
  positive_midpoint (a:=18850897920) (b:=18851020800) (c:=18851143680) (lo:=833698737) (mid:=833703915) (hi:=833709114) (u:=5178) (v:=5199) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851266560=833714268 :=
  positive_midpoint (a:=18851143680) (b:=18851266560) (c:=18851389440) (lo:=833709114) (mid:=833714268) (hi:=833719439) (u:=5154) (v:=5171) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851880960=833740207 :=
  positive_midpoint (a:=18851389440) (b:=18851880960) (c:=18852166963) (lo:=833719439) (mid:=833740207) (hi:=833752344) (u:=20768) (v:=12137) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851635200=833729798 :=
  positive_midpoint (a:=18851389440) (b:=18851635200) (c:=18851880960) (lo:=833719439) (mid:=833729798) (hi:=833740207) (u:=10359) (v:=10409) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851512320=833724594 :=
  positive_midpoint (a:=18851389440) (b:=18851512320) (c:=18851635200) (lo:=833719439) (mid:=833724594) (hi:=833729798) (u:=5155) (v:=5204) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18851758080=833735018 :=
  positive_midpoint (a:=18851635200) (b:=18851758080) (c:=18851880960) (lo:=833729798) (mid:=833735018) (hi:=833740207) (u:=5220) (v:=5189) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852024802=833746303 :=
  positive_midpoint (a:=18851880960) (b:=18852024802) (c:=18852166963) (lo:=833740207) (mid:=833746303) (hi:=833752344) (u:=6096) (v:=6041) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852003840=833745405 :=
  positive_midpoint (a:=18851880960) (b:=18852003840) (c:=18852024802) (lo:=833740207) (mid:=833745405) (hi:=833746303) (u:=5198) (v:=898) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852126720=833750619 :=
  positive_midpoint (a:=18852024802) (b:=18852126720) (c:=18852166963) (lo:=833746303) (mid:=833750619) (hi:=833752344) (u:=4316) (v:=1725) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852986880=833787009 :=
  positive_midpoint (a:=18852166963) (b:=18852986880) (c:=18853847040) (lo:=833752344) (mid:=833787009) (hi:=833823375) (u:=34665) (v:=36366) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852618240=833771475 :=
  positive_midpoint (a:=18852166963) (b:=18852618240) (c:=18852986880) (lo:=833752344) (mid:=833771475) (hi:=833787009) (u:=19131) (v:=15534) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852372480=833761104 :=
  positive_midpoint (a:=18852166963) (b:=18852372480) (c:=18852618240) (lo:=833752344) (mid:=833761104) (hi:=833771475) (u:=8760) (v:=10371) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852249600=833755823 :=
  positive_midpoint (a:=18852166963) (b:=18852249600) (c:=18852372480) (lo:=833752344) (mid:=833755823) (hi:=833761104) (u:=3479) (v:=5281) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852495360=833766351 :=
  positive_midpoint (a:=18852372480) (b:=18852495360) (c:=18852618240) (lo:=833761104) (mid:=833766351) (hi:=833771475) (u:=5247) (v:=5124) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852741120=833776654 :=
  positive_midpoint (a:=18852618240) (b:=18852741120) (c:=18852986880) (lo:=833771475) (mid:=833776654) (hi:=833787009) (u:=5179) (v:=10355) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852664542=833773410 :=
  positive_midpoint (a:=18852618240) (b:=18852664542) (c:=18852741120) (lo:=833771475) (mid:=833773410) (hi:=833776654) (u:=1935) (v:=3244) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18852864000=833781876 :=
  positive_midpoint (a:=18852741120) (b:=18852864000) (c:=18852986880) (lo:=833776654) (mid:=833781876) (hi:=833787009) (u:=5222) (v:=5133) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853478400=833807838 :=
  positive_midpoint (a:=18852986880) (b:=18853478400) (c:=18853847040) (lo:=833787009) (mid:=833807838) (hi:=833823375) (u:=20829) (v:=15537) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853232640=833797436 :=
  positive_midpoint (a:=18852986880) (b:=18853232640) (c:=18853478400) (lo:=833787009) (mid:=833797436) (hi:=833807838) (u:=10427) (v:=10402) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853109760=833792233 :=
  positive_midpoint (a:=18852986880) (b:=18853109760) (c:=18853232640) (lo:=833787009) (mid:=833792233) (hi:=833797436) (u:=5224) (v:=5203) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853355520=833802624 :=
  positive_midpoint (a:=18853232640) (b:=18853355520) (c:=18853478400) (lo:=833797436) (mid:=833802624) (hi:=833807838) (u:=5188) (v:=5214) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853659779=833815521 :=
  positive_midpoint (a:=18853478400) (b:=18853659779) (c:=18853847040) (lo:=833807838) (mid:=833815521) (hi:=833823375) (u:=7683) (v:=7854) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853601280=833813039 :=
  positive_midpoint (a:=18853478400) (b:=18853601280) (c:=18853659779) (lo:=833807838) (mid:=833813039) (hi:=833815521) (u:=5201) (v:=2482) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853724160=833818198 :=
  positive_midpoint (a:=18853659779) (b:=18853724160) (c:=18853847040) (lo:=833815521) (mid:=833818198) (hi:=833823375) (u:=2677) (v:=5177) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855366143=833887724 :=
  positive_midpoint (a:=18853847040) (b:=18855366143) (c:=18856919040) (lo:=833823375) (mid:=833887724) (hi:=833953624) (u:=64349) (v:=65900) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854584320=833854702 :=
  positive_midpoint (a:=18853847040) (b:=18854584320) (c:=18855366143) (lo:=833823375) (mid:=833854702) (hi:=833887724) (u:=31327) (v:=33022) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854092800=833833829 :=
  positive_midpoint (a:=18853847040) (b:=18854092800) (c:=18854584320) (lo:=833823375) (mid:=833833829) (hi:=833854702) (u:=10454) (v:=20873) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853969920=833828573 :=
  positive_midpoint (a:=18853847040) (b:=18853969920) (c:=18854092800) (lo:=833823375) (mid:=833828573) (hi:=833833829) (u:=5198) (v:=5256) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18853944151=833827481 :=
  positive_midpoint (a:=18853847040) (b:=18853944151) (c:=18853969920) (lo:=833823375) (mid:=833827481) (hi:=833828573) (u:=4106) (v:=1092) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854086341=833833549 :=
  positive_midpoint (a:=18853969920) (b:=18854086341) (c:=18854092800) (lo:=833828573) (mid:=833833549) (hi:=833833829) (u:=4976) (v:=280) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854338560=833844210 :=
  positive_midpoint (a:=18854092800) (b:=18854338560) (c:=18854584320) (lo:=833833829) (mid:=833844210) (hi:=833854702) (u:=10381) (v:=10492) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854215680=833839043 :=
  positive_midpoint (a:=18854092800) (b:=18854215680) (c:=18854338560) (lo:=833833829) (mid:=833839043) (hi:=833844210) (u:=5214) (v:=5167) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854461440=833849451 :=
  positive_midpoint (a:=18854338560) (b:=18854461440) (c:=18854584320) (lo:=833844210) (mid:=833849451) (hi:=833854702) (u:=5241) (v:=5251) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855075840=833875400 :=
  positive_midpoint (a:=18854584320) (b:=18855075840) (c:=18855366143) (lo:=833854702) (mid:=833875400) (hi:=833887724) (u:=20698) (v:=12324) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854830080=833865036 :=
  positive_midpoint (a:=18854584320) (b:=18854830080) (c:=18855075840) (lo:=833854702) (mid:=833865036) (hi:=833875400) (u:=10334) (v:=10364) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854707200=833859874 :=
  positive_midpoint (a:=18854584320) (b:=18854707200) (c:=18854830080) (lo:=833854702) (mid:=833859874) (hi:=833865036) (u:=5172) (v:=5162) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18854952960=833870245 :=
  positive_midpoint (a:=18854830080) (b:=18854952960) (c:=18855075840) (lo:=833865036) (mid:=833870245) (hi:=833875400) (u:=5209) (v:=5155) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855198720=833880583 :=
  positive_midpoint (a:=18855075840) (b:=18855198720) (c:=18855366143) (lo:=833875400) (mid:=833880583) (hi:=833887724) (u:=5183) (v:=7141) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855152831=833878665 :=
  positive_midpoint (a:=18855075840) (b:=18855152831) (c:=18855198720) (lo:=833875400) (mid:=833878665) (hi:=833880583) (u:=3265) (v:=1918) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855321600=833885797 :=
  positive_midpoint (a:=18855198720) (b:=18855321600) (c:=18855366143) (lo:=833880583) (mid:=833885797) (hi:=833887724) (u:=5214) (v:=1927) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856077220=833917824 :=
  positive_midpoint (a:=18855366143) (b:=18856077220) (c:=18856919040) (lo:=833887724) (mid:=833917824) (hi:=833953624) (u:=30100) (v:=35800) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855813120=833906643 :=
  positive_midpoint (a:=18855366143) (b:=18855813120) (c:=18856077220) (lo:=833887724) (mid:=833906643) (hi:=833917824) (u:=18919) (v:=11181) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855567360=833896336 :=
  positive_midpoint (a:=18855366143) (b:=18855567360) (c:=18855813120) (lo:=833887724) (mid:=833896336) (hi:=833906643) (u:=8612) (v:=10307) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855444480=833891076 :=
  positive_midpoint (a:=18855366143) (b:=18855444480) (c:=18855567360) (lo:=833887724) (mid:=833891076) (hi:=833896336) (u:=3352) (v:=5260) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855690240=833901478 :=
  positive_midpoint (a:=18855567360) (b:=18855690240) (c:=18855813120) (lo:=833896336) (mid:=833901478) (hi:=833906643) (u:=5142) (v:=5165) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855936000=833911867 :=
  positive_midpoint (a:=18855813120) (b:=18855936000) (c:=18856077220) (lo:=833906643) (mid:=833911867) (hi:=833917824) (u:=5224) (v:=5957) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18855863891=833908771 :=
  positive_midpoint (a:=18855813120) (b:=18855863891) (c:=18855936000) (lo:=833906643) (mid:=833908771) (hi:=833911867) (u:=2128) (v:=3096) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856058880=833917100 :=
  positive_midpoint (a:=18855936000) (b:=18856058880) (c:=18856077220) (lo:=833911867) (mid:=833917100) (hi:=833917824) (u:=5233) (v:=724) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856427520=833932740 :=
  positive_midpoint (a:=18856077220) (b:=18856427520) (c:=18856919040) (lo:=833917824) (mid:=833932740) (hi:=833953624) (u:=14916) (v:=20884) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856219442=833923783 :=
  positive_midpoint (a:=18856077220) (b:=18856219442) (c:=18856427520) (lo:=833917824) (mid:=833923783) (hi:=833932740) (u:=5959) (v:=8957) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856181760=833922195 :=
  positive_midpoint (a:=18856077220) (b:=18856181760) (c:=18856219442) (lo:=833917824) (mid:=833922195) (hi:=833923783) (u:=4371) (v:=1588) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856304640=833927449 :=
  positive_midpoint (a:=18856219442) (b:=18856304640) (c:=18856427520) (lo:=833923783) (mid:=833927449) (hi:=833932740) (u:=3666) (v:=5291) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856673280=833943221 :=
  positive_midpoint (a:=18856427520) (b:=18856673280) (c:=18856919040) (lo:=833932740) (mid:=833943221) (hi:=833953624) (u:=10481) (v:=10403) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856550400=833937932 :=
  positive_midpoint (a:=18856427520) (b:=18856550400) (c:=18856673280) (lo:=833932740) (mid:=833937932) (hi:=833943221) (u:=5192) (v:=5289) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : Nat.count Nat.Prime 18856796160=833948438 :=
  positive_midpoint (a:=18856673280) (b:=18856796160) (c:=18856919040) (lo:=833943221) (mid:=833948438) (hi:=833953624) (u:=5217) (v:=5186) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank530447FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18852024801:ℕ).primeCounting=833746303 := c2062 h0 h1
theorem rank530443FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18852166962:ℕ).primeCounting=833752344 := c2064 h0 h1
theorem rank530429FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18852664541:ℕ).primeCounting=833773410 := c2069 h0 h1
theorem rank530401FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18853659778:ℕ).primeCounting=833815521 := c2078 h0 h1
theorem rank530393FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18853944150:ℕ).primeCounting=833827481 := c2081 h0 h1
theorem rank530389FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18854086340:ℕ).primeCounting=833833549 := c2083 h0 h1
theorem rank530359FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18855152830:ℕ).primeCounting=833878665 := c2093 h0 h1
theorem rank530353FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18855366142:ℕ).primeCounting=833887724 := c2096 h0 h1
theorem rank530339FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18855863890:ℕ).primeCounting=833908771 := c2101 h0 h1
theorem rank530333FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18856077219:ℕ).primeCounting=833917824 := c2104 h0 h1
theorem rank530329FromCounts (h0 : Nat.count Nat.Prime 18650357760=825222430) (h1 : Nat.count Nat.Prime 19153674240=846493163) : (18856219441:ℕ).primeCounting=833923783 := c2106 h0 h1
end ConfirmedCensus18650357760To19153674240
