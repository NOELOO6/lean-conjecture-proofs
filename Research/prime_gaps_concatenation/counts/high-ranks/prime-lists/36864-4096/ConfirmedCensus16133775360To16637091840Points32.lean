module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c2080 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322519040=726520730 :=
  positive_midpoint (a:=16319523209) (b:=16322519040) (c:=16325468160) (lo:=726393376) (mid:=726520730) (hi:=726645662) (u:=127354) (v:=124932) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320854952=726449982 :=
  positive_midpoint (a:=16319523209) (b:=16320854952) (c:=16322519040) (lo:=726393376) (mid:=726449982) (hi:=726520730) (u:=56606) (v:=70748) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320215688=726422766 :=
  positive_midpoint (a:=16319523209) (b:=16320215688) (c:=16320854952) (lo:=726393376) (mid:=726422766) (hi:=726449982) (u:=29390) (v:=27216) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319842808=726406942 :=
  positive_midpoint (a:=16319523209) (b:=16319842808) (c:=16320215688) (lo:=726393376) (mid:=726406942) (hi:=726422766) (u:=13566) (v:=15824) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319692800=726400576 :=
  positive_midpoint (a:=16319523209) (b:=16319692800) (c:=16319842808) (lo:=726393376) (mid:=726400576) (hi:=726406942) (u:=7200) (v:=6366) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319569920=726395344 :=
  positive_midpoint (a:=16319523209) (b:=16319569920) (c:=16319692800) (lo:=726393376) (mid:=726395344) (hi:=726400576) (u:=1968) (v:=5232) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319815680=726405800 :=
  positive_midpoint (a:=16319692800) (b:=16319815680) (c:=16319842808) (lo:=726400576) (mid:=726405800) (hi:=726406942) (u:=5224) (v:=1142) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320061440=726416310 :=
  positive_midpoint (a:=16319842808) (b:=16320061440) (c:=16320215688) (lo:=726406942) (mid:=726416310) (hi:=726422766) (u:=9368) (v:=6456) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16319938560=726411050 :=
  positive_midpoint (a:=16319842808) (b:=16319938560) (c:=16320061440) (lo:=726406942) (mid:=726411050) (hi:=726416310) (u:=4108) (v:=5260) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320184320=726421428 :=
  positive_midpoint (a:=16320061440) (b:=16320184320) (c:=16320215688) (lo:=726416310) (mid:=726421428) (hi:=726422766) (u:=5118) (v:=1338) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320552960=726437160 :=
  positive_midpoint (a:=16320215688) (b:=16320552960) (c:=16320854952) (lo:=726422766) (mid:=726437160) (hi:=726449982) (u:=14394) (v:=12822) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320430080=726431892 :=
  positive_midpoint (a:=16320215688) (b:=16320430080) (c:=16320552960) (lo:=726422766) (mid:=726431892) (hi:=726437160) (u:=9126) (v:=5268) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320307200=726426651 :=
  positive_midpoint (a:=16320215688) (b:=16320307200) (c:=16320430080) (lo:=726422766) (mid:=726426651) (hi:=726431892) (u:=3885) (v:=5241) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320482042=726434116 :=
  positive_midpoint (a:=16320430080) (b:=16320482042) (c:=16320552960) (lo:=726431892) (mid:=726434116) (hi:=726437160) (u:=2224) (v:=3044) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320695132=726443234 :=
  positive_midpoint (a:=16320552960) (b:=16320695132) (c:=16320854952) (lo:=726437160) (mid:=726443234) (hi:=726449982) (u:=6074) (v:=6748) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320675840=726442406 :=
  positive_midpoint (a:=16320552960) (b:=16320675840) (c:=16320695132) (lo:=726437160) (mid:=726442406) (hi:=726443234) (u:=5246) (v:=828) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320798720=726447607 :=
  positive_midpoint (a:=16320695132) (b:=16320798720) (c:=16320854952) (lo:=726443234) (mid:=726447607) (hi:=726449982) (u:=4373) (v:=2375) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321760661=726488413 :=
  positive_midpoint (a:=16320854952) (b:=16321760661) (c:=16322519040) (lo:=726449982) (mid:=726488413) (hi:=726520730) (u:=38431) (v:=32317) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321290240=726468569 :=
  positive_midpoint (a:=16320854952) (b:=16321290240) (c:=16321760661) (lo:=726449982) (mid:=726468569) (hi:=726488413) (u:=18587) (v:=19844) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321044480=726458103 :=
  positive_midpoint (a:=16320854952) (b:=16321044480) (c:=16321290240) (lo:=726449982) (mid:=726458103) (hi:=726468569) (u:=8121) (v:=10466) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16320921600=726452860 :=
  positive_midpoint (a:=16320854952) (b:=16320921600) (c:=16321044480) (lo:=726449982) (mid:=726452860) (hi:=726458103) (u:=2878) (v:=5243) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321167360=726463339 :=
  positive_midpoint (a:=16321044480) (b:=16321167360) (c:=16321290240) (lo:=726458103) (mid:=726463339) (hi:=726468569) (u:=5236) (v:=5230) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321536000=726478944 :=
  positive_midpoint (a:=16321290240) (b:=16321536000) (c:=16321760661) (lo:=726468569) (mid:=726478944) (hi:=726488413) (u:=10375) (v:=9469) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321413120=726473749 :=
  positive_midpoint (a:=16321290240) (b:=16321413120) (c:=16321536000) (lo:=726468569) (mid:=726473749) (hi:=726478944) (u:=5180) (v:=5195) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321658880=726484186 :=
  positive_midpoint (a:=16321536000) (b:=16321658880) (c:=16321760661) (lo:=726478944) (mid:=726484186) (hi:=726488413) (u:=5242) (v:=4227) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322027520=726499729 :=
  positive_midpoint (a:=16321760661) (b:=16322027520) (c:=16322519040) (lo:=726488413) (mid:=726499729) (hi:=726520730) (u:=11316) (v:=21001) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321904640=726494487 :=
  positive_midpoint (a:=16321760661) (b:=16321904640) (c:=16322027520) (lo:=726488413) (mid:=726494487) (hi:=726499729) (u:=6074) (v:=5242) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321781760=726489311 :=
  positive_midpoint (a:=16321760661) (b:=16321781760) (c:=16321904640) (lo:=726488413) (mid:=726489311) (hi:=726494487) (u:=898) (v:=5176) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16321973784=726497460 :=
  positive_midpoint (a:=16321904640) (b:=16321973784) (c:=16322027520) (lo:=726494487) (mid:=726497460) (hi:=726499729) (u:=2973) (v:=2269) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322273280=726510275 :=
  positive_midpoint (a:=16322027520) (b:=16322273280) (c:=16322519040) (lo:=726499729) (mid:=726510275) (hi:=726520730) (u:=10546) (v:=10455) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322150400=726504987 :=
  positive_midpoint (a:=16322027520) (b:=16322150400) (c:=16322273280) (lo:=726499729) (mid:=726504987) (hi:=726510275) (u:=5258) (v:=5288) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322396160=726515545 :=
  positive_midpoint (a:=16322273280) (b:=16322396160) (c:=16322519040) (lo:=726510275) (mid:=726515545) (hi:=726520730) (u:=5270) (v:=5185) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323870720=726578077 :=
  positive_midpoint (a:=16322519040) (b:=16323870720) (c:=16325468160) (lo:=726520730) (mid:=726578077) (hi:=726645662) (u:=57347) (v:=67585) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323133440=726546841 :=
  positive_midpoint (a:=16322519040) (b:=16323133440) (c:=16323870720) (lo:=726520730) (mid:=726546841) (hi:=726578077) (u:=26111) (v:=31236) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322764800=726531204 :=
  positive_midpoint (a:=16322519040) (b:=16322764800) (c:=16323133440) (lo:=726520730) (mid:=726531204) (hi:=726546841) (u:=10474) (v:=15637) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322641920=726525989 :=
  positive_midpoint (a:=16322519040) (b:=16322641920) (c:=16322764800) (lo:=726520730) (mid:=726525989) (hi:=726531204) (u:=5259) (v:=5215) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322559900=726522461 :=
  positive_midpoint (a:=16322519040) (b:=16322559900) (c:=16322641920) (lo:=726520730) (mid:=726522461) (hi:=726525989) (u:=1731) (v:=3528) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322719757=726529268 :=
  positive_midpoint (a:=16322641920) (b:=16322719757) (c:=16322764800) (lo:=726525989) (mid:=726529268) (hi:=726531204) (u:=3279) (v:=1936) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322887680=726536433 :=
  positive_midpoint (a:=16322764800) (b:=16322887680) (c:=16323133440) (lo:=726531204) (mid:=726536433) (hi:=726546841) (u:=5229) (v:=10408) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16322879618=726536089 :=
  positive_midpoint (a:=16322764800) (b:=16322879618) (c:=16322887680) (lo:=726531204) (mid:=726536089) (hi:=726536433) (u:=4885) (v:=344) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323010560=726541628 :=
  positive_midpoint (a:=16322887680) (b:=16323010560) (c:=16323133440) (lo:=726536433) (mid:=726541628) (hi:=726546841) (u:=5195) (v:=5213) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323519090=726563185 :=
  positive_midpoint (a:=16323133440) (b:=16323519090) (c:=16323870720) (lo:=726546841) (mid:=726563185) (hi:=726578077) (u:=16344) (v:=14892) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323379200=726557322 :=
  positive_midpoint (a:=16323133440) (b:=16323379200) (c:=16323519090) (lo:=726546841) (mid:=726557322) (hi:=726563185) (u:=10481) (v:=5863) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323256320=726552063 :=
  positive_midpoint (a:=16323133440) (b:=16323256320) (c:=16323379200) (lo:=726546841) (mid:=726552063) (hi:=726557322) (u:=5222) (v:=5259) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323502080=726562491 :=
  positive_midpoint (a:=16323379200) (b:=16323502080) (c:=16323519090) (lo:=726557322) (mid:=726562491) (hi:=726563185) (u:=5169) (v:=694) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323624960=726567626 :=
  positive_midpoint (a:=16323519090) (b:=16323624960) (c:=16323870720) (lo:=726563185) (mid:=726567626) (hi:=726578077) (u:=4441) (v:=10451) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323572382=726565416 :=
  positive_midpoint (a:=16323519090) (b:=16323572382) (c:=16323624960) (lo:=726563185) (mid:=726565416) (hi:=726567626) (u:=2231) (v:=2210) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323747840=726572834 :=
  positive_midpoint (a:=16323624960) (b:=16323747840) (c:=16323870720) (lo:=726567626) (mid:=726572834) (hi:=726578077) (u:=5208) (v:=5243) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324608000=726609393 :=
  positive_midpoint (a:=16323870720) (b:=16324608000) (c:=16325468160) (lo:=726578077) (mid:=726609393) (hi:=726645662) (u:=31316) (v:=36269) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324239360=726593640 :=
  positive_midpoint (a:=16323870720) (b:=16324239360) (c:=16324608000) (lo:=726578077) (mid:=726593640) (hi:=726609393) (u:=15563) (v:=15753) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324116480=726588425 :=
  positive_midpoint (a:=16323870720) (b:=16324116480) (c:=16324239360) (lo:=726578077) (mid:=726588425) (hi:=726593640) (u:=10348) (v:=5215) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16323993600=726583184 :=
  positive_midpoint (a:=16323870720) (b:=16323993600) (c:=16324116480) (lo:=726578077) (mid:=726583184) (hi:=726588425) (u:=5107) (v:=5241) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324158613=726590263 :=
  positive_midpoint (a:=16324116480) (b:=16324158613) (c:=16324239360) (lo:=726588425) (mid:=726590263) (hi:=726593640) (u:=1838) (v:=3377) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324362240=726598912 :=
  positive_midpoint (a:=16324239360) (b:=16324362240) (c:=16324608000) (lo:=726593640) (mid:=726598912) (hi:=726609393) (u:=5272) (v:=10481) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324318501=726597015 :=
  positive_midpoint (a:=16324239360) (b:=16324318501) (c:=16324362240) (lo:=726593640) (mid:=726597015) (hi:=726598912) (u:=3375) (v:=1897) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324485120=726604183 :=
  positive_midpoint (a:=16324362240) (b:=16324485120) (c:=16324608000) (lo:=726598912) (mid:=726604183) (hi:=726609393) (u:=5271) (v:=5210) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16325099520=726630140 :=
  positive_midpoint (a:=16324608000) (b:=16325099520) (c:=16325468160) (lo:=726609393) (mid:=726630140) (hi:=726645662) (u:=20747) (v:=15522) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324853760=726619858 :=
  positive_midpoint (a:=16324608000) (b:=16324853760) (c:=16325099520) (lo:=726609393) (mid:=726619858) (hi:=726630140) (u:=10465) (v:=10282) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324730880=726614605 :=
  positive_midpoint (a:=16324608000) (b:=16324730880) (c:=16324853760) (lo:=726609393) (mid:=726614605) (hi:=726619858) (u:=5212) (v:=5253) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16324976640=726624999 :=
  positive_midpoint (a:=16324853760) (b:=16324976640) (c:=16325099520) (lo:=726619858) (mid:=726624999) (hi:=726630140) (u:=5141) (v:=5141) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16325222400=726635296 :=
  positive_midpoint (a:=16325099520) (b:=16325222400) (c:=16325468160) (lo:=726630140) (mid:=726635296) (hi:=726645662) (u:=5156) (v:=10366) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16325117990=726630940 :=
  positive_midpoint (a:=16325099520) (b:=16325117990) (c:=16325222400) (lo:=726630140) (mid:=726630940) (hi:=726635296) (u:=800) (v:=4356) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16325345280=726640450 :=
  positive_midpoint (a:=16325222400) (b:=16325345280) (c:=16325468160) (lo:=726635296) (mid:=726640450) (hi:=726645662) (u:=5154) (v:=5212) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank612763FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16319523208:ℕ).primeCounting=726393376 := c2048 h0 h1
theorem rank612751FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16319842807:ℕ).primeCounting=726406942 := c2052 h0 h1
theorem rank612737FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16320215687:ℕ).primeCounting=726422766 := c2056 h0 h1
theorem rank612727FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16320482041:ℕ).primeCounting=726434116 := c2059 h0 h1
theorem rank612719FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16320695131:ℕ).primeCounting=726443234 := c2062 h0 h1
theorem rank612713FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16320854951:ℕ).primeCounting=726449982 := c2064 h0 h1
theorem rank612679FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16321760660:ℕ).primeCounting=726488413 := c2072 h0 h1
theorem rank612671FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16321973783:ℕ).primeCounting=726497460 := c2075 h0 h1
theorem rank612649FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16322559899:ℕ).primeCounting=726522461 := c2081 h0 h1
theorem rank612643FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16322719756:ℕ).primeCounting=726529268 := c2083 h0 h1
theorem rank612637FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16322879617:ℕ).primeCounting=726536089 := c2085 h0 h1
theorem rank612613FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16323519089:ℕ).primeCounting=726563185 := c2092 h0 h1
theorem rank612611FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16323572381:ℕ).primeCounting=726565416 := c2093 h0 h1
theorem rank612589FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16324158612:ℕ).primeCounting=726590263 := c2099 h0 h1
theorem rank612583FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16324318500:ℕ).primeCounting=726597015 := c2101 h0 h1
theorem rank612553FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16325117989:ℕ).primeCounting=726630940 := c2109 h0 h1
end ConfirmedCensus16133775360To16637091840
