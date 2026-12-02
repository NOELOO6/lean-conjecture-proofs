module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus26200104960To26703421440Boundaries
import ConfirmedCensus26200104960To26703421440Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus26200104960To26703421440
theorem c2080 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424360960=1151408581 :=
  positive_midpoint (a:=26420920320) (b:=26424360960) (c:=26428047360) (lo:=1151265305) (mid:=1151408581) (hi:=1151562466) (u:=143276) (v:=153885) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422662189=1151337890 :=
  positive_midpoint (a:=26420920320) (b:=26422662189) (c:=26424360960) (lo:=1151265305) (mid:=1151337890) (hi:=1151408581) (u:=72585) (v:=70691) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421903360=1151306123 :=
  positive_midpoint (a:=26420920320) (b:=26421903360) (c:=26422662189) (lo:=1151265305) (mid:=1151306123) (hi:=1151337890) (u:=40818) (v:=31767) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421411840=1151285853 :=
  positive_midpoint (a:=26420920320) (b:=26421411840) (c:=26421903360) (lo:=1151265305) (mid:=1151285853) (hi:=1151306123) (u:=20548) (v:=20270) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421166080=1151275562 :=
  positive_midpoint (a:=26420920320) (b:=26421166080) (c:=26421411840) (lo:=1151265305) (mid:=1151275562) (hi:=1151285853) (u:=10257) (v:=10291) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421043200=1151270463 :=
  positive_midpoint (a:=26420920320) (b:=26421043200) (c:=26421166080) (lo:=1151265305) (mid:=1151270463) (hi:=1151275562) (u:=5158) (v:=5099) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421288960=1151280711 :=
  positive_midpoint (a:=26421166080) (b:=26421288960) (c:=26421411840) (lo:=1151275562) (mid:=1151280711) (hi:=1151285853) (u:=5149) (v:=5142) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421657600=1151296021 :=
  positive_midpoint (a:=26421411840) (b:=26421657600) (c:=26421903360) (lo:=1151285853) (mid:=1151296021) (hi:=1151306123) (u:=10168) (v:=10102) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421534720=1151291002 :=
  positive_midpoint (a:=26421411840) (b:=26421534720) (c:=26421657600) (lo:=1151285853) (mid:=1151291002) (hi:=1151296021) (u:=5149) (v:=5019) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26421780480=1151301113 :=
  positive_midpoint (a:=26421657600) (b:=26421780480) (c:=26421903360) (lo:=1151296021) (mid:=1151301113) (hi:=1151306123) (u:=5092) (v:=5010) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422382930=1151326185 :=
  positive_midpoint (a:=26421903360) (b:=26422382930) (c:=26422662189) (lo:=1151306123) (mid:=1151326185) (hi:=1151337890) (u:=20062) (v:=11705) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422149120=1151316352 :=
  positive_midpoint (a:=26421903360) (b:=26422149120) (c:=26422382930) (lo:=1151306123) (mid:=1151316352) (hi:=1151326185) (u:=10229) (v:=9833) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422026240=1151311303 :=
  positive_midpoint (a:=26421903360) (b:=26422026240) (c:=26422149120) (lo:=1151306123) (mid:=1151311303) (hi:=1151316352) (u:=5180) (v:=5049) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422272000=1151321553 :=
  positive_midpoint (a:=26422149120) (b:=26422272000) (c:=26422382930) (lo:=1151316352) (mid:=1151321553) (hi:=1151326185) (u:=5201) (v:=4632) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422517760=1151331861 :=
  positive_midpoint (a:=26422382930) (b:=26422517760) (c:=26422662189) (lo:=1151326185) (mid:=1151331861) (hi:=1151337890) (u:=5676) (v:=6029) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422394880=1151326701 :=
  positive_midpoint (a:=26422382930) (b:=26422394880) (c:=26422517760) (lo:=1151326185) (mid:=1151326701) (hi:=1151331861) (u:=516) (v:=5160) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422640640=1151336968 :=
  positive_midpoint (a:=26422517760) (b:=26422640640) (c:=26422662189) (lo:=1151331861) (mid:=1151336968) (hi:=1151337890) (u:=5107) (v:=922) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423623680=1151377959 :=
  positive_midpoint (a:=26422662189) (b:=26423623680) (c:=26424360960) (lo:=1151337890) (mid:=1151377959) (hi:=1151408581) (u:=40069) (v:=30622) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423132160=1151357389 :=
  positive_midpoint (a:=26422662189) (b:=26423132160) (c:=26423623680) (lo:=1151337890) (mid:=1151357389) (hi:=1151377959) (u:=19499) (v:=20570) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422886400=1151347168 :=
  positive_midpoint (a:=26422662189) (b:=26422886400) (c:=26423132160) (lo:=1151337890) (mid:=1151347168) (hi:=1151357389) (u:=9278) (v:=10221) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26422763520=1151342024 :=
  positive_midpoint (a:=26422662189) (b:=26422763520) (c:=26422886400) (lo:=1151337890) (mid:=1151342024) (hi:=1151347168) (u:=4134) (v:=5144) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423009280=1151352305 :=
  positive_midpoint (a:=26422886400) (b:=26423009280) (c:=26423132160) (lo:=1151347168) (mid:=1151352305) (hi:=1151357389) (u:=5137) (v:=5084) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423377920=1151367557 :=
  positive_midpoint (a:=26423132160) (b:=26423377920) (c:=26423623680) (lo:=1151357389) (mid:=1151367557) (hi:=1151377959) (u:=10168) (v:=10402) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423255040=1151362467 :=
  positive_midpoint (a:=26423132160) (b:=26423255040) (c:=26423377920) (lo:=1151357389) (mid:=1151362467) (hi:=1151367557) (u:=5078) (v:=5090) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423500800=1151372713 :=
  positive_midpoint (a:=26423377920) (b:=26423500800) (c:=26423623680) (lo:=1151367557) (mid:=1151372713) (hi:=1151377959) (u:=5156) (v:=5246) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423992320=1151393320 :=
  positive_midpoint (a:=26423623680) (b:=26423992320) (c:=26424360960) (lo:=1151377959) (mid:=1151393320) (hi:=1151408581) (u:=15361) (v:=15261) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423746560=1151383066 :=
  positive_midpoint (a:=26423623680) (b:=26423746560) (c:=26423992320) (lo:=1151377959) (mid:=1151383066) (hi:=1151393320) (u:=5107) (v:=10254) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423639645=1151378618 :=
  positive_midpoint (a:=26423623680) (b:=26423639645) (c:=26423746560) (lo:=1151377959) (mid:=1151378618) (hi:=1151383066) (u:=659) (v:=4448) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26423869440=1151388197 :=
  positive_midpoint (a:=26423746560) (b:=26423869440) (c:=26423992320) (lo:=1151383066) (mid:=1151388197) (hi:=1151393320) (u:=5131) (v:=5123) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424238080=1151403400 :=
  positive_midpoint (a:=26423992320) (b:=26424238080) (c:=26424360960) (lo:=1151393320) (mid:=1151403400) (hi:=1151408581) (u:=10080) (v:=5181) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424115200=1151398381 :=
  positive_midpoint (a:=26423992320) (b:=26424115200) (c:=26424238080) (lo:=1151393320) (mid:=1151398381) (hi:=1151403400) (u:=5061) (v:=5019) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424337873=1151407625 :=
  positive_midpoint (a:=26424238080) (b:=26424337873) (c:=26424360960) (lo:=1151403400) (mid:=1151407625) (hi:=1151408581) (u:=4225) (v:=956) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426327040=1151490547 :=
  positive_midpoint (a:=26424360960) (b:=26426327040) (c:=26428047360) (lo:=1151408581) (mid:=1151490547) (hi:=1151562466) (u:=81966) (v:=71919) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425344000=1151449663 :=
  positive_midpoint (a:=26424360960) (b:=26425344000) (c:=26426327040) (lo:=1151408581) (mid:=1151449663) (hi:=1151490547) (u:=41082) (v:=40884) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424852480=1151429249 :=
  positive_midpoint (a:=26424360960) (b:=26424852480) (c:=26425344000) (lo:=1151408581) (mid:=1151429249) (hi:=1151449663) (u:=20668) (v:=20414) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424606720=1151419005 :=
  positive_midpoint (a:=26424360960) (b:=26424606720) (c:=26424852480) (lo:=1151408581) (mid:=1151419005) (hi:=1151429249) (u:=10424) (v:=10244) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424483840=1151413759 :=
  positive_midpoint (a:=26424360960) (b:=26424483840) (c:=26424606720) (lo:=1151408581) (mid:=1151413759) (hi:=1151419005) (u:=5178) (v:=5246) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424729600=1151424100 :=
  positive_midpoint (a:=26424606720) (b:=26424729600) (c:=26424852480) (lo:=1151419005) (mid:=1151424100) (hi:=1151429249) (u:=5095) (v:=5149) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425098240=1151439442 :=
  positive_midpoint (a:=26424852480) (b:=26425098240) (c:=26425344000) (lo:=1151429249) (mid:=1151439442) (hi:=1151449663) (u:=10193) (v:=10221) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26424975360=1151434386 :=
  positive_midpoint (a:=26424852480) (b:=26424975360) (c:=26425098240) (lo:=1151429249) (mid:=1151434386) (hi:=1151439442) (u:=5137) (v:=5056) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425221120=1151444558 :=
  positive_midpoint (a:=26425098240) (b:=26425221120) (c:=26425344000) (lo:=1151439442) (mid:=1151444558) (hi:=1151449663) (u:=5116) (v:=5105) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425835520=1151470082 :=
  positive_midpoint (a:=26425344000) (b:=26425835520) (c:=26426327040) (lo:=1151449663) (mid:=1151470082) (hi:=1151490547) (u:=20419) (v:=20465) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425589760=1151459850 :=
  positive_midpoint (a:=26425344000) (b:=26425589760) (c:=26425835520) (lo:=1151449663) (mid:=1151459850) (hi:=1151470082) (u:=10187) (v:=10232) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425466880=1151454730 :=
  positive_midpoint (a:=26425344000) (b:=26425466880) (c:=26425589760) (lo:=1151449663) (mid:=1151454730) (hi:=1151459850) (u:=5067) (v:=5120) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425712640=1151464908 :=
  positive_midpoint (a:=26425589760) (b:=26425712640) (c:=26425835520) (lo:=1151459850) (mid:=1151464908) (hi:=1151470082) (u:=5058) (v:=5174) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426081280=1151480247 :=
  positive_midpoint (a:=26425835520) (b:=26426081280) (c:=26426327040) (lo:=1151470082) (mid:=1151480247) (hi:=1151490547) (u:=10165) (v:=10300) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26425958400=1151475209 :=
  positive_midpoint (a:=26425835520) (b:=26425958400) (c:=26426081280) (lo:=1151470082) (mid:=1151475209) (hi:=1151480247) (u:=5127) (v:=5038) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426204160=1151485425 :=
  positive_midpoint (a:=26426081280) (b:=26426204160) (c:=26426327040) (lo:=1151480247) (mid:=1151485425) (hi:=1151490547) (u:=5178) (v:=5122) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427064320=1151521214 :=
  positive_midpoint (a:=26426327040) (b:=26427064320) (c:=26428047360) (lo:=1151490547) (mid:=1151521214) (hi:=1151562466) (u:=30667) (v:=41252) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426695680=1151505915 :=
  positive_midpoint (a:=26426327040) (b:=26426695680) (c:=26427064320) (lo:=1151490547) (mid:=1151505915) (hi:=1151521214) (u:=15368) (v:=15299) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426572448=1151500801 :=
  positive_midpoint (a:=26426327040) (b:=26426572448) (c:=26426695680) (lo:=1151490547) (mid:=1151500801) (hi:=1151505915) (u:=10254) (v:=5114) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426449920=1151495685 :=
  positive_midpoint (a:=26426327040) (b:=26426449920) (c:=26426572448) (lo:=1151490547) (mid:=1151495685) (hi:=1151500801) (u:=5138) (v:=5116) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426572800=1151500815 :=
  positive_midpoint (a:=26426572448) (b:=26426572800) (c:=26426695680) (lo:=1151500801) (mid:=1151500815) (hi:=1151505915) (u:=14) (v:=5100) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426941440=1151516178 :=
  positive_midpoint (a:=26426695680) (b:=26426941440) (c:=26427064320) (lo:=1151505915) (mid:=1151516178) (hi:=1151521214) (u:=10263) (v:=5036) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426818560=1151511002 :=
  positive_midpoint (a:=26426695680) (b:=26426818560) (c:=26426941440) (lo:=1151505915) (mid:=1151511002) (hi:=1151516178) (u:=5087) (v:=5176) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26426991473=1151518251 :=
  positive_midpoint (a:=26426941440) (b:=26426991473) (c:=26427064320) (lo:=1151516178) (mid:=1151518251) (hi:=1151521214) (u:=2073) (v:=2963) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427555840=1151541905 :=
  positive_midpoint (a:=26427064320) (b:=26427555840) (c:=26428047360) (lo:=1151521214) (mid:=1151541905) (hi:=1151562466) (u:=20691) (v:=20561) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427310080=1151531539 :=
  positive_midpoint (a:=26427064320) (b:=26427310080) (c:=26427555840) (lo:=1151521214) (mid:=1151531539) (hi:=1151541905) (u:=10325) (v:=10366) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427187200=1151526386 :=
  positive_midpoint (a:=26427064320) (b:=26427187200) (c:=26427310080) (lo:=1151521214) (mid:=1151526386) (hi:=1151531539) (u:=5172) (v:=5153) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427432960=1151536716 :=
  positive_midpoint (a:=26427310080) (b:=26427432960) (c:=26427555840) (lo:=1151531539) (mid:=1151536716) (hi:=1151541905) (u:=5177) (v:=5189) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427801600=1151552193 :=
  positive_midpoint (a:=26427555840) (b:=26427801600) (c:=26428047360) (lo:=1151541905) (mid:=1151552193) (hi:=1151562466) (u:=10288) (v:=10273) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427678720=1151547010 :=
  positive_midpoint (a:=26427555840) (b:=26427678720) (c:=26427801600) (lo:=1151541905) (mid:=1151547010) (hi:=1151552193) (u:=5105) (v:=5183) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : Nat.count Nat.Prime 26427924480=1151557287 :=
  positive_midpoint (a:=26427801600) (b:=26427924480) (c:=26428047360) (lo:=1151552193) (mid:=1151557287) (hi:=1151562466) (u:=5094) (v:=5179) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank378467FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26422382929:ℕ).primeCounting=1151326185 := c2060 h0 h1
theorem rank378463FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26422662188:ℕ).primeCounting=1151337890 := c2064 h0 h1
theorem rank378449FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26423639644:ℕ).primeCounting=1151378618 := c2073 h0 h1
theorem rank378439FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26424337872:ℕ).primeCounting=1151407625 := c2079 h0 h1
theorem rank378407FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26426572447:ℕ).primeCounting=1151500801 := c2098 h0 h1
theorem rank378401FromCounts (h0 : Nat.count Nat.Prime 26200104960=1142060462) (h1 : Nat.count Nat.Prime 26703421440=1163035551) : (26426991472:ℕ).primeCounting=1151518251 := c2103 h0 h1
end ConfirmedCensus26200104960To26703421440
