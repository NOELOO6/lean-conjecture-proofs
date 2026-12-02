module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus19153674240To19656990720Boundaries
import ConfirmedCensus19153674240To19656990720Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus19153674240To19656990720
theorem c2080 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356303360=855050354 :=
  positive_midpoint (a:=19353231360) (b:=19356303360) (c:=19359252480) (lo:=854920846) (mid:=855050354) (hi:=855175221) (u:=129508) (v:=124867) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354601460=854978649 :=
  positive_midpoint (a:=19353231360) (b:=19354601460) (c:=19356303360) (lo:=854920846) (mid:=854978649) (hi:=855050354) (u:=57803) (v:=71705) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353968640=854952089 :=
  positive_midpoint (a:=19353231360) (b:=19353968640) (c:=19354601460) (lo:=854920846) (mid:=854952089) (hi:=854978649) (u:=31243) (v:=26560) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353552635=854934403 :=
  positive_midpoint (a:=19353231360) (b:=19353552635) (c:=19353968640) (lo:=854920846) (mid:=854934403) (hi:=854952089) (u:=13557) (v:=17686) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353354240=854926063 :=
  positive_midpoint (a:=19353231360) (b:=19353354240) (c:=19353552635) (lo:=854920846) (mid:=854926063) (hi:=854934403) (u:=5217) (v:=8340) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353252992=854921751 :=
  positive_midpoint (a:=19353231360) (b:=19353252992) (c:=19353354240) (lo:=854920846) (mid:=854921751) (hi:=854926063) (u:=905) (v:=4312) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353477120=854931250 :=
  positive_midpoint (a:=19353354240) (b:=19353477120) (c:=19353552635) (lo:=854926063) (mid:=854931250) (hi:=854934403) (u:=5187) (v:=3153) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353722880=854941669 :=
  positive_midpoint (a:=19353552635) (b:=19353722880) (c:=19353968640) (lo:=854934403) (mid:=854941669) (hi:=854952089) (u:=7266) (v:=10420) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353600000=854936448 :=
  positive_midpoint (a:=19353552635) (b:=19353600000) (c:=19353722880) (lo:=854934403) (mid:=854936448) (hi:=854941669) (u:=2045) (v:=5221) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19353845760=854946839 :=
  positive_midpoint (a:=19353722880) (b:=19353845760) (c:=19353968640) (lo:=854941669) (mid:=854946839) (hi:=854952089) (u:=5170) (v:=5250) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354337280=854967588 :=
  positive_midpoint (a:=19353968640) (b:=19354337280) (c:=19354601460) (lo:=854952089) (mid:=854967588) (hi:=854978649) (u:=15499) (v:=11061) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354091520=854957271 :=
  positive_midpoint (a:=19353968640) (b:=19354091520) (c:=19354337280) (lo:=854952089) (mid:=854957271) (hi:=854967588) (u:=5182) (v:=10317) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354002118=854953501 :=
  positive_midpoint (a:=19353968640) (b:=19354002118) (c:=19354091520) (lo:=854952089) (mid:=854953501) (hi:=854957271) (u:=1412) (v:=3770) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354214400=854962461 :=
  positive_midpoint (a:=19354091520) (b:=19354214400) (c:=19354337280) (lo:=854957271) (mid:=854962461) (hi:=854967588) (u:=5190) (v:=5127) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354460160=854972737 :=
  positive_midpoint (a:=19354337280) (b:=19354460160) (c:=19354601460) (lo:=854967588) (mid:=854972737) (hi:=854978649) (u:=5149) (v:=5912) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354376702=854969242 :=
  positive_midpoint (a:=19354337280) (b:=19354376702) (c:=19354460160) (lo:=854967588) (mid:=854969242) (hi:=854972737) (u:=1654) (v:=3495) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354583040=854977889 :=
  positive_midpoint (a:=19354460160) (b:=19354583040) (c:=19354601460) (lo:=854972737) (mid:=854977889) (hi:=854978649) (u:=5152) (v:=760) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355443200=855014121 :=
  positive_midpoint (a:=19354601460) (b:=19355443200) (c:=19356303360) (lo:=854978649) (mid:=855014121) (hi:=855050354) (u:=35472) (v:=36233) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355074560=854998603 :=
  positive_midpoint (a:=19354601460) (b:=19355074560) (c:=19355443200) (lo:=854978649) (mid:=854998603) (hi:=855014121) (u:=19954) (v:=15518) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354828800=854988284 :=
  positive_midpoint (a:=19354601460) (b:=19354828800) (c:=19355074560) (lo:=854978649) (mid:=854988284) (hi:=854998603) (u:=9635) (v:=10319) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354705920=854983054 :=
  positive_midpoint (a:=19354601460) (b:=19354705920) (c:=19354828800) (lo:=854978649) (mid:=854983054) (hi:=854988284) (u:=4405) (v:=5230) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19354951680=854993433 :=
  positive_midpoint (a:=19354828800) (b:=19354951680) (c:=19355074560) (lo:=854988284) (mid:=854993433) (hi:=854998603) (u:=5149) (v:=5170) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355320320=855008954 :=
  positive_midpoint (a:=19355074560) (b:=19355320320) (c:=19355443200) (lo:=854998603) (mid:=855008954) (hi:=855014121) (u:=10351) (v:=5167) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355197440=855003804 :=
  positive_midpoint (a:=19355074560) (b:=19355197440) (c:=19355320320) (lo:=854998603) (mid:=855003804) (hi:=855008954) (u:=5201) (v:=5150) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355350690=855010228 :=
  positive_midpoint (a:=19355320320) (b:=19355350690) (c:=19355443200) (lo:=855008954) (mid:=855010228) (hi:=855014121) (u:=1274) (v:=3893) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355811840=855029673 :=
  positive_midpoint (a:=19355443200) (b:=19355811840) (c:=19356303360) (lo:=855014121) (mid:=855029673) (hi:=855050354) (u:=15552) (v:=20681) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355688960=855024512 :=
  positive_midpoint (a:=19355443200) (b:=19355688960) (c:=19355811840) (lo:=855014121) (mid:=855024512) (hi:=855029673) (u:=10391) (v:=5161) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355566080=855019310 :=
  positive_midpoint (a:=19355443200) (b:=19355566080) (c:=19355688960) (lo:=855014121) (mid:=855019310) (hi:=855024512) (u:=5189) (v:=5202) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355725327=855026052 :=
  positive_midpoint (a:=19355688960) (b:=19355725327) (c:=19355811840) (lo:=855024512) (mid:=855026052) (hi:=855029673) (u:=1540) (v:=3621) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356057600=855040030 :=
  positive_midpoint (a:=19355811840) (b:=19356057600) (c:=19356303360) (lo:=855029673) (mid:=855040030) (hi:=855050354) (u:=10357) (v:=10324) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19355934720=855034894 :=
  positive_midpoint (a:=19355811840) (b:=19355934720) (c:=19356057600) (lo:=855029673) (mid:=855034894) (hi:=855040030) (u:=5221) (v:=5136) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356180480=855045203 :=
  positive_midpoint (a:=19356057600) (b:=19356180480) (c:=19356303360) (lo:=855040030) (mid:=855045203) (hi:=855050354) (u:=5173) (v:=5151) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357655040=855107508 :=
  positive_midpoint (a:=19356303360) (b:=19357655040) (c:=19359252480) (lo:=855050354) (mid:=855107508) (hi:=855175221) (u:=57154) (v:=67713) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356917760=855076564 :=
  positive_midpoint (a:=19356303360) (b:=19356917760) (c:=19357655040) (lo:=855050354) (mid:=855076564) (hi:=855107508) (u:=26210) (v:=30944) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356624515=855064135 :=
  positive_midpoint (a:=19356303360) (b:=19356624515) (c:=19356917760) (lo:=855050354) (mid:=855064135) (hi:=855076564) (u:=13781) (v:=12429) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356474644=855057764 :=
  positive_midpoint (a:=19356303360) (b:=19356474644) (c:=19356624515) (lo:=855050354) (mid:=855057764) (hi:=855064135) (u:=7410) (v:=6371) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356426240=855055641 :=
  positive_midpoint (a:=19356303360) (b:=19356426240) (c:=19356474644) (lo:=855050354) (mid:=855055641) (hi:=855057764) (u:=5287) (v:=2123) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356549120=855060898 :=
  positive_midpoint (a:=19356474644) (b:=19356549120) (c:=19356624515) (lo:=855057764) (mid:=855060898) (hi:=855064135) (u:=3134) (v:=3237) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356699451=855067256 :=
  positive_midpoint (a:=19356624515) (b:=19356699451) (c:=19356917760) (lo:=855064135) (mid:=855067256) (hi:=855076564) (u:=3121) (v:=9308) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356672000=855066142 :=
  positive_midpoint (a:=19356624515) (b:=19356672000) (c:=19356699451) (lo:=855064135) (mid:=855066142) (hi:=855067256) (u:=2007) (v:=1114) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356794880=855071391 :=
  positive_midpoint (a:=19356699451) (b:=19356794880) (c:=19356917760) (lo:=855067256) (mid:=855071391) (hi:=855076564) (u:=4135) (v:=5173) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357286400=855092067 :=
  positive_midpoint (a:=19356917760) (b:=19357286400) (c:=19357655040) (lo:=855076564) (mid:=855092067) (hi:=855107508) (u:=15503) (v:=15441) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357040640=855081756 :=
  positive_midpoint (a:=19356917760) (b:=19357040640) (c:=19357286400) (lo:=855076564) (mid:=855081756) (hi:=855092067) (u:=5192) (v:=10311) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19356924263=855076836 :=
  positive_midpoint (a:=19356917760) (b:=19356924263) (c:=19357040640) (lo:=855076564) (mid:=855076836) (hi:=855081756) (u:=272) (v:=4920) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357163520=855086930 :=
  positive_midpoint (a:=19357040640) (b:=19357163520) (c:=19357286400) (lo:=855081756) (mid:=855086930) (hi:=855092067) (u:=5174) (v:=5137) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357409280=855097198 :=
  positive_midpoint (a:=19357286400) (b:=19357409280) (c:=19357655040) (lo:=855092067) (mid:=855097198) (hi:=855107508) (u:=5131) (v:=10310) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357373902=855095709 :=
  positive_midpoint (a:=19357286400) (b:=19357373902) (c:=19357409280) (lo:=855092067) (mid:=855095709) (hi:=855097198) (u:=3642) (v:=1489) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357532160=855102357 :=
  positive_midpoint (a:=19357409280) (b:=19357532160) (c:=19357655040) (lo:=855097198) (mid:=855102357) (hi:=855107508) (u:=5159) (v:=5151) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358392320=855138811 :=
  positive_midpoint (a:=19357655040) (b:=19358392320) (c:=19359252480) (lo:=855107508) (mid:=855138811) (hi:=855175221) (u:=31303) (v:=36410) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357900800=855117948 :=
  positive_midpoint (a:=19357655040) (b:=19357900800) (c:=19358392320) (lo:=855107508) (mid:=855117948) (hi:=855138811) (u:=10440) (v:=20863) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357777920=855112737 :=
  positive_midpoint (a:=19357655040) (b:=19357777920) (c:=19357900800) (lo:=855107508) (mid:=855112737) (hi:=855117948) (u:=5229) (v:=5211) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357748617=855111478 :=
  positive_midpoint (a:=19357655040) (b:=19357748617) (c:=19357777920) (lo:=855107508) (mid:=855111478) (hi:=855112737) (u:=3970) (v:=1259) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19357823562=855114679 :=
  positive_midpoint (a:=19357777920) (b:=19357823562) (c:=19357900800) (lo:=855112737) (mid:=855114679) (hi:=855117948) (u:=1942) (v:=3269) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358146560=855128362 :=
  positive_midpoint (a:=19357900800) (b:=19358146560) (c:=19358392320) (lo:=855117948) (mid:=855128362) (hi:=855138811) (u:=10414) (v:=10449) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358023680=855123187 :=
  positive_midpoint (a:=19357900800) (b:=19358023680) (c:=19358146560) (lo:=855117948) (mid:=855123187) (hi:=855128362) (u:=5239) (v:=5175) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358269440=855133609 :=
  positive_midpoint (a:=19358146560) (b:=19358269440) (c:=19358392320) (lo:=855128362) (mid:=855133609) (hi:=855138811) (u:=5247) (v:=5202) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358760960=855154318 :=
  positive_midpoint (a:=19358392320) (b:=19358760960) (c:=19359252480) (lo:=855138811) (mid:=855154318) (hi:=855175221) (u:=15507) (v:=20903) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358638080=855149123 :=
  positive_midpoint (a:=19358392320) (b:=19358638080) (c:=19358760960) (lo:=855138811) (mid:=855149123) (hi:=855154318) (u:=10312) (v:=5195) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358515200=855144016 :=
  positive_midpoint (a:=19358392320) (b:=19358515200) (c:=19358638080) (lo:=855138811) (mid:=855144016) (hi:=855149123) (u:=5205) (v:=5107) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358722944=855152700 :=
  positive_midpoint (a:=19358638080) (b:=19358722944) (c:=19358760960) (lo:=855149123) (mid:=855152700) (hi:=855154318) (u:=3577) (v:=1618) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19359006720=855164727 :=
  positive_midpoint (a:=19358760960) (b:=19359006720) (c:=19359252480) (lo:=855154318) (mid:=855164727) (hi:=855175221) (u:=10409) (v:=10494) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19358883840=855159506 :=
  positive_midpoint (a:=19358760960) (b:=19358883840) (c:=19359006720) (lo:=855154318) (mid:=855159506) (hi:=855164727) (u:=5188) (v:=5221) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : Nat.count Nat.Prime 19359129600=855170033 :=
  positive_midpoint (a:=19359006720) (b:=19359129600) (c:=19359252480) (lo:=855164727) (mid:=855170033) (hi:=855175221) (u:=5306) (v:=5188) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank516709FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19353252991:ℕ).primeCounting=854921751 := c2049 h0 h1
theorem rank516701FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19353552634:ℕ).primeCounting=854934403 := c2052 h0 h1
theorem rank516689FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19354002117:ℕ).primeCounting=854953501 := c2057 h0 h1
theorem rank516679FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19354376701:ℕ).primeCounting=854969242 := c2061 h0 h1
theorem rank516673FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19354601459:ℕ).primeCounting=854978649 := c2064 h0 h1
theorem rank516653FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19355350689:ℕ).primeCounting=855010228 := c2071 h0 h1
theorem rank516643FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19355725326:ℕ).primeCounting=855026052 := c2075 h0 h1
theorem rank516623FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19356474643:ℕ).primeCounting=855057764 := c2082 h0 h1
theorem rank516619FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19356624514:ℕ).primeCounting=855064135 := c2084 h0 h1
theorem rank516617FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19356699450:ℕ).primeCounting=855067256 := c2086 h0 h1
theorem rank516611FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19356924262:ℕ).primeCounting=855076836 := c2089 h0 h1
theorem rank516599FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19357373901:ℕ).primeCounting=855095709 := c2093 h0 h1
theorem rank516589FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19357748616:ℕ).primeCounting=855111478 := c2097 h0 h1
theorem rank516587FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19357823561:ℕ).primeCounting=855114679 := c2099 h0 h1
theorem rank516563FromCounts (h0 : Nat.count Nat.Prime 19153674240=846493163) (h1 : Nat.count Nat.Prime 19656990720=867740741) : (19358722943:ℕ).primeCounting=855152700 := c2107 h0 h1
end ConfirmedCensus19153674240To19656990720
