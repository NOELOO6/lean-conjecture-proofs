module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus13113876480To13617192960Boundaries
import ConfirmedCensus13113876480To13617192960Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus13113876480To13617192960
theorem c2080 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281923436=596669863 :=
  positive_midpoint (a:=13279272960) (b:=13281923436) (c:=13284252449) (lo:=596556664) (mid:=596669863) (hi:=596769691) (u:=113199) (v:=99828) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280501760=596609301 :=
  positive_midpoint (a:=13279272960) (b:=13280501760) (c:=13281923436) (lo:=596556664) (mid:=596609301) (hi:=596669863) (u:=52637) (v:=60562) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279887360=596582782 :=
  positive_midpoint (a:=13279272960) (b:=13279887360) (c:=13280501760) (lo:=596556664) (mid:=596582782) (hi:=596609301) (u:=26118) (v:=26519) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279665778=596573379 :=
  positive_midpoint (a:=13279272960) (b:=13279665778) (c:=13279887360) (lo:=596556664) (mid:=596573379) (hi:=596582782) (u:=16715) (v:=9403) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279518720=596567109 :=
  positive_midpoint (a:=13279272960) (b:=13279518720) (c:=13279665778) (lo:=596556664) (mid:=596567109) (hi:=596573379) (u:=10445) (v:=6270) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279395840=596561904 :=
  positive_midpoint (a:=13279272960) (b:=13279395840) (c:=13279518720) (lo:=596556664) (mid:=596561904) (hi:=596567109) (u:=5240) (v:=5205) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279641600=596572335 :=
  positive_midpoint (a:=13279518720) (b:=13279641600) (c:=13279665778) (lo:=596567109) (mid:=596572335) (hi:=596573379) (u:=5226) (v:=1044) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279806859=596579407 :=
  positive_midpoint (a:=13279665778) (b:=13279806859) (c:=13279887360) (lo:=596573379) (mid:=596579407) (hi:=596582782) (u:=6028) (v:=3375) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279764480=596577539 :=
  positive_midpoint (a:=13279665778) (b:=13279764480) (c:=13279806859) (lo:=596573379) (mid:=596577539) (hi:=596579407) (u:=4160) (v:=1868) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13279877401=596582396 :=
  positive_midpoint (a:=13279806859) (b:=13279877401) (c:=13279887360) (lo:=596579407) (mid:=596582396) (hi:=596582782) (u:=2989) (v:=386) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280194848=596596066 :=
  positive_midpoint (a:=13279887360) (b:=13280194848) (c:=13280501760) (lo:=596582782) (mid:=596596066) (hi:=596609301) (u:=13284) (v:=13235) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280089030=596591550 :=
  positive_midpoint (a:=13279887360) (b:=13280089030) (c:=13280194848) (lo:=596582782) (mid:=596591550) (hi:=596596066) (u:=8768) (v:=4516) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280010240=596588192 :=
  positive_midpoint (a:=13279887360) (b:=13280010240) (c:=13280089030) (lo:=596582782) (mid:=596588192) (hi:=596591550) (u:=5410) (v:=3358) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280133120=596593418 :=
  positive_midpoint (a:=13280089030) (b:=13280133120) (c:=13280194848) (lo:=596591550) (mid:=596593418) (hi:=596596066) (u:=1868) (v:=2648) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280335940=596602185 :=
  positive_midpoint (a:=13280194848) (b:=13280335940) (c:=13280501760) (lo:=596596066) (mid:=596602185) (hi:=596609301) (u:=6119) (v:=7116) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280256000=596598709 :=
  positive_midpoint (a:=13280194848) (b:=13280256000) (c:=13280335940) (lo:=596596066) (mid:=596598709) (hi:=596602185) (u:=2643) (v:=3476) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280378880=596604018 :=
  positive_midpoint (a:=13280335940) (b:=13280378880) (c:=13280501760) (lo:=596602185) (mid:=596604018) (hi:=596609301) (u:=1833) (v:=5283) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281361920=596646082 :=
  positive_midpoint (a:=13280501760) (b:=13281361920) (c:=13281923436) (lo:=596609301) (mid:=596646082) (hi:=596669863) (u:=36781) (v:=23781) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280870400=596625000 :=
  positive_midpoint (a:=13280501760) (b:=13280870400) (c:=13281361920) (lo:=596609301) (mid:=596625000) (hi:=596646082) (u:=15699) (v:=21082) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280624640=596614527 :=
  positive_midpoint (a:=13280501760) (b:=13280624640) (c:=13280870400) (lo:=596609301) (mid:=596614527) (hi:=596625000) (u:=5226) (v:=10473) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280618134=596614258 :=
  positive_midpoint (a:=13280501760) (b:=13280618134) (c:=13280624640) (lo:=596609301) (mid:=596614258) (hi:=596614527) (u:=4957) (v:=269) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280747520=596619763 :=
  positive_midpoint (a:=13280624640) (b:=13280747520) (c:=13280870400) (lo:=596614527) (mid:=596619763) (hi:=596625000) (u:=5236) (v:=5237) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281116160=596635517 :=
  positive_midpoint (a:=13280870400) (b:=13281116160) (c:=13281361920) (lo:=596625000) (mid:=596635517) (hi:=596646082) (u:=10517) (v:=10565) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13280993280=596630291 :=
  positive_midpoint (a:=13280870400) (b:=13280993280) (c:=13281116160) (lo:=596625000) (mid:=596630291) (hi:=596635517) (u:=5291) (v:=5226) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281239040=596640792 :=
  positive_midpoint (a:=13281116160) (b:=13281239040) (c:=13281361920) (lo:=596635517) (mid:=596640792) (hi:=596646082) (u:=5275) (v:=5290) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281607680=596656600 :=
  positive_midpoint (a:=13281361920) (b:=13281607680) (c:=13281923436) (lo:=596646082) (mid:=596656600) (hi:=596669863) (u:=10518) (v:=13263) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281464787=596650507 :=
  positive_midpoint (a:=13281361920) (b:=13281464787) (c:=13281607680) (lo:=596646082) (mid:=596650507) (hi:=596656600) (u:=4425) (v:=6093) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281394228=596647509 :=
  positive_midpoint (a:=13281361920) (b:=13281394228) (c:=13281464787) (lo:=596646082) (mid:=596647509) (hi:=596650507) (u:=1427) (v:=2998) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281484800=596651360 :=
  positive_midpoint (a:=13281464787) (b:=13281484800) (c:=13281607680) (lo:=596650507) (mid:=596651360) (hi:=596656600) (u:=853) (v:=5240) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281782309=596664021 :=
  positive_midpoint (a:=13281607680) (b:=13281782309) (c:=13281923436) (lo:=596656600) (mid:=596664021) (hi:=596669863) (u:=7421) (v:=5842) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281730560=596661799 :=
  positive_midpoint (a:=13281607680) (b:=13281730560) (c:=13281782309) (lo:=596656600) (mid:=596661799) (hi:=596664021) (u:=5199) (v:=2222) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281853440=596667002 :=
  positive_midpoint (a:=13281782309) (b:=13281853440) (c:=13281923436) (lo:=596664021) (mid:=596667002) (hi:=596669863) (u:=2981) (v:=2861) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283193705=596724013 :=
  positive_midpoint (a:=13281923436) (b:=13283193705) (c:=13284252449) (lo:=596669863) (mid:=596724013) (hi:=596769691) (u:=54150) (v:=45678) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282558540=596697060 :=
  positive_midpoint (a:=13281923436) (b:=13282558540) (c:=13283193705) (lo:=596669863) (mid:=596697060) (hi:=596724013) (u:=27197) (v:=26953) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282222080=596682639 :=
  positive_midpoint (a:=13281923436) (b:=13282222080) (c:=13282558540) (lo:=596669863) (mid:=596682639) (hi:=596697060) (u:=12776) (v:=14421) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282099200=596677416 :=
  positive_midpoint (a:=13281923436) (b:=13282099200) (c:=13282222080) (lo:=596669863) (mid:=596677416) (hi:=596682639) (u:=7553) (v:=5223) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13281976320=596672149 :=
  positive_midpoint (a:=13281923436) (b:=13281976320) (c:=13282099200) (lo:=596669863) (mid:=596672149) (hi:=596677416) (u:=2286) (v:=5267) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282135130=596678943 :=
  positive_midpoint (a:=13282099200) (b:=13282135130) (c:=13282222080) (lo:=596677416) (mid:=596678943) (hi:=596682639) (u:=1527) (v:=3696) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282344960=596687899 :=
  positive_midpoint (a:=13282222080) (b:=13282344960) (c:=13282558540) (lo:=596682639) (mid:=596687899) (hi:=596697060) (u:=5260) (v:=9161) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282311548=596686442 :=
  positive_midpoint (a:=13282222080) (b:=13282311548) (c:=13282344960) (lo:=596682639) (mid:=596686442) (hi:=596687899) (u:=3803) (v:=1457) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282467840=596693142 :=
  positive_midpoint (a:=13282344960) (b:=13282467840) (c:=13282558540) (lo:=596687899) (mid:=596693142) (hi:=596697060) (u:=5243) (v:=3918) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282836480=596708858 :=
  positive_midpoint (a:=13282558540) (b:=13282836480) (c:=13283193705) (lo:=596697060) (mid:=596708858) (hi:=596724013) (u:=11798) (v:=15155) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282664397=596701551 :=
  positive_midpoint (a:=13282558540) (b:=13282664397) (c:=13282836480) (lo:=596697060) (mid:=596701551) (hi:=596708858) (u:=4491) (v:=7307) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282590720=596698425 :=
  positive_midpoint (a:=13282558540) (b:=13282590720) (c:=13282664397) (lo:=596697060) (mid:=596698425) (hi:=596701551) (u:=1365) (v:=3126) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282713600=596703605 :=
  positive_midpoint (a:=13282664397) (b:=13282713600) (c:=13282836480) (lo:=596701551) (mid:=596703605) (hi:=596708858) (u:=2054) (v:=5253) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283082240=596719274 :=
  positive_midpoint (a:=13282836480) (b:=13283082240) (c:=13283193705) (lo:=596708858) (mid:=596719274) (hi:=596724013) (u:=10416) (v:=4739) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13282959360=596714066 :=
  positive_midpoint (a:=13282836480) (b:=13282959360) (c:=13283082240) (lo:=596708858) (mid:=596714066) (hi:=596719274) (u:=5208) (v:=5208) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283158417=596722529 :=
  positive_midpoint (a:=13283082240) (b:=13283158417) (c:=13283193705) (lo:=596719274) (mid:=596722529) (hi:=596724013) (u:=3255) (v:=1484) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283687765=596745375 :=
  positive_midpoint (a:=13283193705) (b:=13283687765) (c:=13284252449) (lo:=596724013) (mid:=596745375) (hi:=596769691) (u:=21362) (v:=24316) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283405441=596733164 :=
  positive_midpoint (a:=13283193705) (b:=13283405441) (c:=13283687765) (lo:=596724013) (mid:=596733164) (hi:=596745375) (u:=9151) (v:=12211) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283328000=596729818 :=
  positive_midpoint (a:=13283193705) (b:=13283328000) (c:=13283405441) (lo:=596724013) (mid:=596729818) (hi:=596733164) (u:=5805) (v:=3346) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283205120=596724485 :=
  positive_midpoint (a:=13283193705) (b:=13283205120) (c:=13283328000) (lo:=596724013) (mid:=596724485) (hi:=596729818) (u:=472) (v:=5333) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283370151=596731661 :=
  positive_midpoint (a:=13283328000) (b:=13283370151) (c:=13283405441) (lo:=596729818) (mid:=596731661) (hi:=596733164) (u:=1843) (v:=1503) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283573760=596740454 :=
  positive_midpoint (a:=13283405441) (b:=13283573760) (c:=13283687765) (lo:=596733164) (mid:=596740454) (hi:=596745375) (u:=7290) (v:=4921) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283450880=596735109 :=
  positive_midpoint (a:=13283405441) (b:=13283450880) (c:=13283573760) (lo:=596733164) (mid:=596735109) (hi:=596740454) (u:=1945) (v:=5345) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283581892=596740821 :=
  positive_midpoint (a:=13283573760) (b:=13283581892) (c:=13283687765) (lo:=596740454) (mid:=596740821) (hi:=596745375) (u:=367) (v:=4554) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283934808=596756072 :=
  positive_midpoint (a:=13283687765) (b:=13283934808) (c:=13284252449) (lo:=596745375) (mid:=596756072) (hi:=596769691) (u:=10697) (v:=13619) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283793639=596749963 :=
  positive_midpoint (a:=13283687765) (b:=13283793639) (c:=13283934808) (lo:=596745375) (mid:=596749963) (hi:=596756072) (u:=4588) (v:=6109) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283696640=596745744 :=
  positive_midpoint (a:=13283687765) (b:=13283696640) (c:=13283793639) (lo:=596745375) (mid:=596745744) (hi:=596749963) (u:=369) (v:=4219) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283819520=596751059 :=
  positive_midpoint (a:=13283793639) (b:=13283819520) (c:=13283934808) (lo:=596749963) (mid:=596751059) (hi:=596756072) (u:=1096) (v:=5013) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13284065280=596761641 :=
  positive_midpoint (a:=13283934808) (b:=13284065280) (c:=13284252449) (lo:=596756072) (mid:=596761641) (hi:=596769691) (u:=5569) (v:=8050) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13283942400=596756426 :=
  positive_midpoint (a:=13283934808) (b:=13283942400) (c:=13284065280) (lo:=596756072) (mid:=596756426) (hi:=596761641) (u:=354) (v:=5215) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : Nat.count Nat.Prime 13284188160=596766922 :=
  positive_midpoint (a:=13284065280) (b:=13284188160) (c:=13284252449) (lo:=596761641) (mid:=596766922) (hi:=596769691) (u:=5281) (v:=2769) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank753031FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13279665777:ℕ).primeCounting=596573379 := c2052 h0 h1
theorem rank753023FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13279806858:ℕ).primeCounting=596579407 := c2054 h0 h1
theorem rank753019FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13279877400:ℕ).primeCounting=596582396 := c2055 h0 h1
theorem rank753007FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13280089029:ℕ).primeCounting=596591550 := c2058 h0 h1
theorem rank753001FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13280194847:ℕ).primeCounting=596596066 := c2060 h0 h1
theorem rank752993FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13280335939:ℕ).primeCounting=596602185 := c2062 h0 h1
theorem rank752977FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13280618133:ℕ).primeCounting=596614258 := c2065 h0 h1
theorem rank752933FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13281394227:ℕ).primeCounting=596647509 := c2073 h0 h1
theorem rank752929FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13281464786:ℕ).primeCounting=596650507 := c2074 h0 h1
theorem rank752911FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13281782308:ℕ).primeCounting=596664021 := c2078 h0 h1
theorem rank752903FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13281923435:ℕ).primeCounting=596669863 := c2080 h0 h1
theorem rank752891FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13282135129:ℕ).primeCounting=596678943 := c2083 h0 h1
theorem rank752881FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13282311547:ℕ).primeCounting=596686442 := c2085 h0 h1
theorem rank752867FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13282558539:ℕ).primeCounting=596697060 := c2088 h0 h1
theorem rank752861FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13282664396:ℕ).primeCounting=596701551 := c2090 h0 h1
theorem rank752833FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283158416:ℕ).primeCounting=596722529 := c2095 h0 h1
theorem rank752831FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283193704:ℕ).primeCounting=596724013 := c2096 h0 h1
theorem rank752821FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283370150:ℕ).primeCounting=596731661 := c2099 h0 h1
theorem rank752819FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283405440:ℕ).primeCounting=596733164 := c2100 h0 h1
theorem rank752809FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283581891:ℕ).primeCounting=596740821 := c2103 h0 h1
theorem rank752803FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283687764:ℕ).primeCounting=596745375 := c2104 h0 h1
theorem rank752797FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283793638:ℕ).primeCounting=596749963 := c2106 h0 h1
theorem rank752789FromCounts (h0 : Nat.count Nat.Prime 13113876480=589458154) (h1 : Nat.count Nat.Prime 13617192960=611045559) : (13283934807:ℕ).primeCounting=596756072 := c2108 h0 h1
end ConfirmedCensus13113876480To13617192960
