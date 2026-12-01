module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus14120509440To14623825920Boundaries
import ConfirmedCensus14120509440To14623825920Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus14120509440To14623825920
theorem c2080 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295373875=640077251 :=
  positive_midpoint (a:=14292787200) (b:=14295373875) (c:=14298071040) (lo:=639966749) (mid:=640077251) (hi:=640192658) (u:=110502) (v:=115407) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294261760=640029710 :=
  positive_midpoint (a:=14292787200) (b:=14294261760) (c:=14295373875) (lo:=639966749) (mid:=640029710) (hi:=640077251) (u:=62961) (v:=47541) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293401600=639992930 :=
  positive_midpoint (a:=14292787200) (b:=14293401600) (c:=14294261760) (lo:=639966749) (mid:=639992930) (hi:=640029710) (u:=26181) (v:=36780) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293044576=639977830 :=
  positive_midpoint (a:=14292787200) (b:=14293044576) (c:=14293401600) (lo:=639966749) (mid:=639977830) (hi:=639992930) (u:=11081) (v:=15100) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292910080=639972016 :=
  positive_midpoint (a:=14292787200) (b:=14292910080) (c:=14293044576) (lo:=639966749) (mid:=639972016) (hi:=639977830) (u:=5267) (v:=5814) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14292881145=639970783 :=
  positive_midpoint (a:=14292787200) (b:=14292881145) (c:=14292910080) (lo:=639966749) (mid:=639970783) (hi:=639972016) (u:=4034) (v:=1233) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293032960=639977329 :=
  positive_midpoint (a:=14292910080) (b:=14293032960) (c:=14293044576) (lo:=639972016) (mid:=639977329) (hi:=639977830) (u:=5313) (v:=501) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293248870=639986494 :=
  positive_midpoint (a:=14293044576) (b:=14293248870) (c:=14293401600) (lo:=639977830) (mid:=639986494) (hi:=639992930) (u:=8664) (v:=6436) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293155840=639982514 :=
  positive_midpoint (a:=14293044576) (b:=14293155840) (c:=14293248870) (lo:=639977830) (mid:=639982514) (hi:=639986494) (u:=4684) (v:=3980) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293278720=639987732 :=
  positive_midpoint (a:=14293248870) (b:=14293278720) (c:=14293401600) (lo:=639986494) (mid:=639987732) (hi:=639992930) (u:=1238) (v:=5198) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293770240=640008719 :=
  positive_midpoint (a:=14293401600) (b:=14293770240) (c:=14294261760) (lo:=639992930) (mid:=640008719) (hi:=640029710) (u:=15789) (v:=20991) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293534892=639998630 :=
  positive_midpoint (a:=14293401600) (b:=14293534892) (c:=14293770240) (lo:=639992930) (mid:=639998630) (hi:=640008719) (u:=5700) (v:=10089) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293524480=639998183 :=
  positive_midpoint (a:=14293401600) (b:=14293524480) (c:=14293534892) (lo:=639992930) (mid:=639998183) (hi:=639998630) (u:=5253) (v:=447) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293647360=640003480 :=
  positive_midpoint (a:=14293534892) (b:=14293647360) (c:=14293770240) (lo:=639998630) (mid:=640003480) (hi:=640008719) (u:=4850) (v:=5239) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294016000=640019216 :=
  positive_midpoint (a:=14293770240) (b:=14294016000) (c:=14294261760) (lo:=640008719) (mid:=640019216) (hi:=640029710) (u:=10497) (v:=10494) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14293893120=640013978 :=
  positive_midpoint (a:=14293770240) (b:=14293893120) (c:=14294016000) (lo:=640008719) (mid:=640013978) (hi:=640019216) (u:=5259) (v:=5238) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294138880=640024479 :=
  positive_midpoint (a:=14294016000) (b:=14294138880) (c:=14294261760) (lo:=640019216) (mid:=640024479) (hi:=640029710) (u:=5263) (v:=5231) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294876160=640056017 :=
  positive_midpoint (a:=14294261760) (b:=14294876160) (c:=14295373875) (lo:=640029710) (mid:=640056017) (hi:=640077251) (u:=26307) (v:=21234) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294507520=640040231 :=
  positive_midpoint (a:=14294261760) (b:=14294507520) (c:=14294876160) (lo:=640029710) (mid:=640040231) (hi:=640056017) (u:=10521) (v:=15786) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294384640=640034946 :=
  positive_midpoint (a:=14294261760) (b:=14294384640) (c:=14294507520) (lo:=640029710) (mid:=640034946) (hi:=640040231) (u:=5236) (v:=5285) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294270428=640030081 :=
  positive_midpoint (a:=14294261760) (b:=14294270428) (c:=14294384640) (lo:=640029710) (mid:=640030081) (hi:=640034946) (u:=371) (v:=4865) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294474757=640038788 :=
  positive_midpoint (a:=14294384640) (b:=14294474757) (c:=14294507520) (lo:=640034946) (mid:=640038788) (hi:=640040231) (u:=3842) (v:=1443) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294753280=640050756 :=
  positive_midpoint (a:=14294507520) (b:=14294753280) (c:=14294876160) (lo:=640040231) (mid:=640050756) (hi:=640056017) (u:=10525) (v:=5261) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294630400=640045541 :=
  positive_midpoint (a:=14294507520) (b:=14294630400) (c:=14294753280) (lo:=640040231) (mid:=640045541) (hi:=640050756) (u:=5310) (v:=5215) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294760828=640051064 :=
  positive_midpoint (a:=14294753280) (b:=14294760828) (c:=14294876160) (lo:=640050756) (mid:=640051064) (hi:=640056017) (u:=308) (v:=4953) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295128650=640066792 :=
  positive_midpoint (a:=14294876160) (b:=14295128650) (c:=14295373875) (lo:=640056017) (mid:=640066792) (hi:=640077251) (u:=10775) (v:=10459) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295087779=640065040 :=
  positive_midpoint (a:=14294876160) (b:=14295087779) (c:=14295128650) (lo:=640056017) (mid:=640065040) (hi:=640066792) (u:=9023) (v:=1752) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14294999040=640061203 :=
  positive_midpoint (a:=14294876160) (b:=14294999040) (c:=14295087779) (lo:=640056017) (mid:=640061203) (hi:=640065040) (u:=5186) (v:=3837) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295121920=640066502 :=
  positive_midpoint (a:=14295087779) (b:=14295121920) (c:=14295128650) (lo:=640065040) (mid:=640066502) (hi:=640066792) (u:=1462) (v:=290) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295333003=640075498 :=
  positive_midpoint (a:=14295128650) (b:=14295333003) (c:=14295373875) (lo:=640066792) (mid:=640075498) (hi:=640077251) (u:=8706) (v:=1753) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295244800=640071725 :=
  positive_midpoint (a:=14295128650) (b:=14295244800) (c:=14295333003) (lo:=640066792) (mid:=640071725) (hi:=640075498) (u:=4933) (v:=3773) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295367680=640076977 :=
  positive_midpoint (a:=14295333003) (b:=14295367680) (c:=14295373875) (lo:=640075498) (mid:=640076977) (hi:=640077251) (u:=1479) (v:=274) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296719360=640134850 :=
  positive_midpoint (a:=14295373875) (b:=14296719360) (c:=14298071040) (lo:=640077251) (mid:=640134850) (hi:=640192658) (u:=57599) (v:=57808) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296068725=640107010 :=
  positive_midpoint (a:=14295373875) (b:=14296068725) (c:=14296719360) (lo:=640077251) (mid:=640107010) (hi:=640134850) (u:=29759) (v:=27840) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295700854=640091300 :=
  positive_midpoint (a:=14295373875) (b:=14295700854) (c:=14296068725) (lo:=640077251) (mid:=640091300) (hi:=640107010) (u:=14049) (v:=15710) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295496490=640082482 :=
  positive_midpoint (a:=14295373875) (b:=14295496490) (c:=14295700854) (lo:=640077251) (mid:=640082482) (hi:=640091300) (u:=5231) (v:=8818) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295490560=640082221 :=
  positive_midpoint (a:=14295373875) (b:=14295490560) (c:=14295496490) (lo:=640077251) (mid:=640082221) (hi:=640082482) (u:=4970) (v:=261) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295613440=640087592 :=
  positive_midpoint (a:=14295496490) (b:=14295613440) (c:=14295700854) (lo:=640082482) (mid:=640087592) (hi:=640091300) (u:=5110) (v:=3708) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295859200=640098034 :=
  positive_midpoint (a:=14295700854) (b:=14295859200) (c:=14296068725) (lo:=640091300) (mid:=640098034) (hi:=640107010) (u:=6734) (v:=8976) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295736320=640092785 :=
  positive_midpoint (a:=14295700854) (b:=14295736320) (c:=14295859200) (lo:=640091300) (mid:=640092785) (hi:=640098034) (u:=1485) (v:=5249) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14295982080=640103221 :=
  positive_midpoint (a:=14295859200) (b:=14295982080) (c:=14296068725) (lo:=640098034) (mid:=640103221) (hi:=640107010) (u:=5187) (v:=3789) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296473600=640124338 :=
  positive_midpoint (a:=14296068725) (b:=14296473600) (c:=14296719360) (lo:=640107010) (mid:=640124338) (hi:=640134850) (u:=17328) (v:=10512) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296227840=640113791 :=
  positive_midpoint (a:=14296068725) (b:=14296227840) (c:=14296473600) (lo:=640107010) (mid:=640113791) (hi:=640124338) (u:=6781) (v:=10547) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296104960=640108530 :=
  positive_midpoint (a:=14296068725) (b:=14296104960) (c:=14296227840) (lo:=640107010) (mid:=640108530) (hi:=640113791) (u:=1520) (v:=5261) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296350720=640119062 :=
  positive_midpoint (a:=14296227840) (b:=14296350720) (c:=14296473600) (lo:=640113791) (mid:=640119062) (hi:=640124338) (u:=5271) (v:=5276) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296596480=640129603 :=
  positive_midpoint (a:=14296473600) (b:=14296596480) (c:=14296719360) (lo:=640124338) (mid:=640129603) (hi:=640134850) (u:=5265) (v:=5247) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296559248=640128021 :=
  positive_midpoint (a:=14296473600) (b:=14296559248) (c:=14296596480) (lo:=640124338) (mid:=640128021) (hi:=640129603) (u:=3683) (v:=1582) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296681884=640133242 :=
  positive_midpoint (a:=14296596480) (b:=14296681884) (c:=14296719360) (lo:=640129603) (mid:=640133242) (hi:=640134850) (u:=3639) (v:=1608) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297333760=640161017 :=
  positive_midpoint (a:=14296719360) (b:=14297333760) (c:=14298071040) (lo:=640134850) (mid:=640161017) (hi:=640192658) (u:=26167) (v:=31641) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297088000=640150453 :=
  positive_midpoint (a:=14296719360) (b:=14297088000) (c:=14297333760) (lo:=640134850) (mid:=640150453) (hi:=640161017) (u:=15603) (v:=10564) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296965120=640145223 :=
  positive_midpoint (a:=14296719360) (b:=14296965120) (c:=14297088000) (lo:=640134850) (mid:=640145223) (hi:=640150453) (u:=10373) (v:=5230) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296842240=640140037 :=
  positive_midpoint (a:=14296719360) (b:=14296842240) (c:=14296965120) (lo:=640134850) (mid:=640140037) (hi:=640145223) (u:=5187) (v:=5186) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14296968042=640145340 :=
  positive_midpoint (a:=14296965120) (b:=14296968042) (c:=14297088000) (lo:=640145223) (mid:=640145340) (hi:=640150453) (u:=117) (v:=5113) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297210880=640155733 :=
  positive_midpoint (a:=14297088000) (b:=14297210880) (c:=14297333760) (lo:=640150453) (mid:=640155733) (hi:=640161017) (u:=5280) (v:=5284) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297090686=640150583 :=
  positive_midpoint (a:=14297088000) (b:=14297090686) (c:=14297210880) (lo:=640150453) (mid:=640150583) (hi:=640155733) (u:=130) (v:=5150) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297213331=640155864 :=
  positive_midpoint (a:=14297210880) (b:=14297213331) (c:=14297333760) (lo:=640155733) (mid:=640155864) (hi:=640161017) (u:=131) (v:=5153) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297702400=640176839 :=
  positive_midpoint (a:=14297333760) (b:=14297702400) (c:=14298071040) (lo:=640161017) (mid:=640176839) (hi:=640192658) (u:=15822) (v:=15819) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297456640=640166291 :=
  positive_midpoint (a:=14297333760) (b:=14297456640) (c:=14297702400) (lo:=640161017) (mid:=640166291) (hi:=640176839) (u:=5274) (v:=10548) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297417744=640164609 :=
  positive_midpoint (a:=14297333760) (b:=14297417744) (c:=14297456640) (lo:=640161017) (mid:=640164609) (hi:=640166291) (u:=3592) (v:=1682) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297579520=640171584 :=
  positive_midpoint (a:=14297456640) (b:=14297579520) (c:=14297702400) (lo:=640166291) (mid:=640171584) (hi:=640176839) (u:=5293) (v:=5255) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297948160=640187362 :=
  positive_midpoint (a:=14297702400) (b:=14297948160) (c:=14298071040) (lo:=640176839) (mid:=640187362) (hi:=640192658) (u:=10523) (v:=5296) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297825280=640182083 :=
  positive_midpoint (a:=14297702400) (b:=14297825280) (c:=14297948160) (lo:=640176839) (mid:=640182083) (hi:=640187362) (u:=5244) (v:=5279) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : Nat.count Nat.Prime 14297949246=640187409 :=
  positive_midpoint (a:=14297948160) (b:=14297949246) (c:=14298071040) (lo:=640187362) (mid:=640187409) (hi:=640192658) (u:=47) (v:=5249) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank699649FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14292881144:ℕ).primeCounting=639970783 := c2049 h0 h1
theorem rank699641FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14293044575:ℕ).primeCounting=639977830 := c2052 h0 h1
theorem rank699631FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14293248869:ℕ).primeCounting=639986494 := c2054 h0 h1
theorem rank699617FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14293534891:ℕ).primeCounting=639998630 := c2058 h0 h1
theorem rank699581FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14294270427:ℕ).primeCounting=640030081 := c2065 h0 h1
theorem rank699571FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14294474756:ℕ).primeCounting=640038788 := c2067 h0 h1
theorem rank699557FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14294760827:ℕ).primeCounting=640051064 := c2071 h0 h1
theorem rank699541FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14295087778:ℕ).primeCounting=640065040 := c2074 h0 h1
theorem rank699539FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14295128649:ℕ).primeCounting=640066792 := c2076 h0 h1
theorem rank699529FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14295333002:ℕ).primeCounting=640075498 := c2078 h0 h1
theorem rank699527FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14295373874:ℕ).primeCounting=640077251 := c2080 h0 h1
theorem rank699521FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14295496489:ℕ).primeCounting=640082482 := c2082 h0 h1
theorem rank699511FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14295700853:ℕ).primeCounting=640091300 := c2084 h0 h1
theorem rank699493FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14296068724:ℕ).primeCounting=640107010 := c2088 h0 h1
theorem rank699469FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14296559247:ℕ).primeCounting=640128021 := c2093 h0 h1
theorem rank699463FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14296681883:ℕ).primeCounting=640133242 := c2095 h0 h1
theorem rank699449FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14296968041:ℕ).primeCounting=640145340 := c2099 h0 h1
theorem rank699443FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14297090685:ℕ).primeCounting=640150583 := c2101 h0 h1
theorem rank699437FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14297213330:ℕ).primeCounting=640155864 := c2103 h0 h1
theorem rank699427FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14297417743:ℕ).primeCounting=640164609 := c2105 h0 h1
theorem rank699401FromCounts (h0 : Nat.count Nat.Prime 14120509440=632595889) (h1 : Nat.count Nat.Prime 14623825920=654117226) : (14297949245:ℕ).primeCounting=640187409 := c2111 h0 h1
end ConfirmedCensus14120509440To14623825920
