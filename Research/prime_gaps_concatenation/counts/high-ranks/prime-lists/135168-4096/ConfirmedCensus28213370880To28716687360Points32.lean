module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus28213370880To28716687360Boundaries
import ConfirmedCensus28213370880To28716687360Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus28213370880To28716687360
theorem c2080 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440698880=1235299596 :=
  positive_midpoint (a:=28437012480) (b:=28440698880) (c:=28444385280) (lo:=1235146430) (mid:=1235299596) (hi:=1235453019) (u:=153166) (v:=153423) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438732800=1235218042 :=
  positive_midpoint (a:=28437012480) (b:=28438732800) (c:=28440698880) (lo:=1235146430) (mid:=1235218042) (hi:=1235299596) (u:=71612) (v:=81554) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437872640=1235182176 :=
  positive_midpoint (a:=28437012480) (b:=28437872640) (c:=28438732800) (lo:=1235146430) (mid:=1235182176) (hi:=1235218042) (u:=35746) (v:=35866) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437381120=1235161719 :=
  positive_midpoint (a:=28437012480) (b:=28437381120) (c:=28437872640) (lo:=1235146430) (mid:=1235161719) (hi:=1235182176) (u:=15289) (v:=20457) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437135360=1235151563 :=
  positive_midpoint (a:=28437012480) (b:=28437135360) (c:=28437381120) (lo:=1235146430) (mid:=1235151563) (hi:=1235161719) (u:=5133) (v:=10156) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437124097=1235151078 :=
  positive_midpoint (a:=28437012480) (b:=28437124097) (c:=28437135360) (lo:=1235146430) (mid:=1235151078) (hi:=1235151563) (u:=4648) (v:=485) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437258240=1235156650 :=
  positive_midpoint (a:=28437135360) (b:=28437258240) (c:=28437381120) (lo:=1235151563) (mid:=1235156650) (hi:=1235161719) (u:=5087) (v:=5069) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437626880=1235171939 :=
  positive_midpoint (a:=28437381120) (b:=28437626880) (c:=28437872640) (lo:=1235161719) (mid:=1235171939) (hi:=1235182176) (u:=10220) (v:=10237) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437504000=1235166900 :=
  positive_midpoint (a:=28437381120) (b:=28437504000) (c:=28437626880) (lo:=1235161719) (mid:=1235166900) (hi:=1235171939) (u:=5181) (v:=5039) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437749760=1235177046 :=
  positive_midpoint (a:=28437626880) (b:=28437749760) (c:=28437872640) (lo:=1235171939) (mid:=1235177046) (hi:=1235182176) (u:=5107) (v:=5130) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438241280=1235197535 :=
  positive_midpoint (a:=28437872640) (b:=28438241280) (c:=28438732800) (lo:=1235182176) (mid:=1235197535) (hi:=1235218042) (u:=15359) (v:=20507) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437995520=1235187307 :=
  positive_midpoint (a:=28437872640) (b:=28437995520) (c:=28438241280) (lo:=1235182176) (mid:=1235187307) (hi:=1235197535) (u:=5131) (v:=10228) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28437932790=1235184694 :=
  positive_midpoint (a:=28437872640) (b:=28437932790) (c:=28437995520) (lo:=1235182176) (mid:=1235184694) (hi:=1235187307) (u:=2518) (v:=2613) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438118400=1235192435 :=
  positive_midpoint (a:=28437995520) (b:=28438118400) (c:=28438241280) (lo:=1235187307) (mid:=1235192435) (hi:=1235197535) (u:=5128) (v:=5100) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438487040=1235207723 :=
  positive_midpoint (a:=28438241280) (b:=28438487040) (c:=28438732800) (lo:=1235197535) (mid:=1235207723) (hi:=1235218042) (u:=10188) (v:=10319) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438364160=1235202620 :=
  positive_midpoint (a:=28438241280) (b:=28438364160) (c:=28438487040) (lo:=1235197535) (mid:=1235202620) (hi:=1235207723) (u:=5085) (v:=5103) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438609920=1235212867 :=
  positive_midpoint (a:=28438487040) (b:=28438609920) (c:=28438732800) (lo:=1235207723) (mid:=1235212867) (hi:=1235218042) (u:=5144) (v:=5175) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439715840=1235258712 :=
  positive_midpoint (a:=28438732800) (b:=28439715840) (c:=28440698880) (lo:=1235218042) (mid:=1235258712) (hi:=1235299596) (u:=40670) (v:=40884) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439224320=1235238385 :=
  positive_midpoint (a:=28438732800) (b:=28439224320) (c:=28439715840) (lo:=1235218042) (mid:=1235238385) (hi:=1235258712) (u:=20343) (v:=20327) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438978560=1235228173 :=
  positive_midpoint (a:=28438732800) (b:=28438978560) (c:=28439224320) (lo:=1235218042) (mid:=1235228173) (hi:=1235238385) (u:=10131) (v:=10212) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28438855680=1235223074 :=
  positive_midpoint (a:=28438732800) (b:=28438855680) (c:=28438978560) (lo:=1235218042) (mid:=1235223074) (hi:=1235228173) (u:=5032) (v:=5099) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439101440=1235233238 :=
  positive_midpoint (a:=28438978560) (b:=28439101440) (c:=28439224320) (lo:=1235228173) (mid:=1235233238) (hi:=1235238385) (u:=5065) (v:=5147) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439470080=1235248614 :=
  positive_midpoint (a:=28439224320) (b:=28439470080) (c:=28439715840) (lo:=1235238385) (mid:=1235248614) (hi:=1235258712) (u:=10229) (v:=10098) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439347200=1235243515 :=
  positive_midpoint (a:=28439224320) (b:=28439347200) (c:=28439470080) (lo:=1235238385) (mid:=1235243515) (hi:=1235248614) (u:=5130) (v:=5099) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439592960=1235253609 :=
  positive_midpoint (a:=28439470080) (b:=28439592960) (c:=28439715840) (lo:=1235248614) (mid:=1235253609) (hi:=1235258712) (u:=4995) (v:=5103) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440207360=1235279130 :=
  positive_midpoint (a:=28439715840) (b:=28440207360) (c:=28440698880) (lo:=1235258712) (mid:=1235279130) (hi:=1235299596) (u:=20418) (v:=20466) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439961600=1235268969 :=
  positive_midpoint (a:=28439715840) (b:=28439961600) (c:=28440207360) (lo:=1235258712) (mid:=1235268969) (hi:=1235279130) (u:=10257) (v:=10161) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28439838720=1235263847 :=
  positive_midpoint (a:=28439715840) (b:=28439838720) (c:=28439961600) (lo:=1235258712) (mid:=1235263847) (hi:=1235268969) (u:=5135) (v:=5122) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440084480=1235273956 :=
  positive_midpoint (a:=28439961600) (b:=28440084480) (c:=28440207360) (lo:=1235268969) (mid:=1235273956) (hi:=1235279130) (u:=4987) (v:=5174) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440453120=1235289305 :=
  positive_midpoint (a:=28440207360) (b:=28440453120) (c:=28440698880) (lo:=1235279130) (mid:=1235289305) (hi:=1235299596) (u:=10175) (v:=10291) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440330240=1235284192 :=
  positive_midpoint (a:=28440207360) (b:=28440330240) (c:=28440453120) (lo:=1235279130) (mid:=1235284192) (hi:=1235289305) (u:=5062) (v:=5113) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440576000=1235294428 :=
  positive_midpoint (a:=28440453120) (b:=28440576000) (c:=28440698880) (lo:=1235289305) (mid:=1235294428) (hi:=1235299596) (u:=5123) (v:=5168) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442462321=1235372913 :=
  positive_midpoint (a:=28440698880) (b:=28442462321) (c:=28444385280) (lo:=1235299596) (mid:=1235372913) (hi:=1235453019) (u:=73317) (v:=80106) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441559040=1235335326 :=
  positive_midpoint (a:=28440698880) (b:=28441559040) (c:=28442462321) (lo:=1235299596) (mid:=1235335326) (hi:=1235372913) (u:=35730) (v:=37587) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441190400=1235320132 :=
  positive_midpoint (a:=28440698880) (b:=28441190400) (c:=28441559040) (lo:=1235299596) (mid:=1235320132) (hi:=1235335326) (u:=20536) (v:=15194) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440944640=1235309919 :=
  positive_midpoint (a:=28440698880) (b:=28440944640) (c:=28441190400) (lo:=1235299596) (mid:=1235309919) (hi:=1235320132) (u:=10323) (v:=10213) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28440821760=1235304797 :=
  positive_midpoint (a:=28440698880) (b:=28440821760) (c:=28440944640) (lo:=1235299596) (mid:=1235304797) (hi:=1235309919) (u:=5201) (v:=5122) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441067520=1235315021 :=
  positive_midpoint (a:=28440944640) (b:=28441067520) (c:=28441190400) (lo:=1235309919) (mid:=1235315021) (hi:=1235320132) (u:=5102) (v:=5111) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441436160=1235330272 :=
  positive_midpoint (a:=28441190400) (b:=28441436160) (c:=28441559040) (lo:=1235320132) (mid:=1235330272) (hi:=1235335326) (u:=10140) (v:=5054) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441313280=1235325216 :=
  positive_midpoint (a:=28441190400) (b:=28441313280) (c:=28441436160) (lo:=1235320132) (mid:=1235325216) (hi:=1235330272) (u:=5084) (v:=5056) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441491586=1235332566 :=
  positive_midpoint (a:=28441436160) (b:=28441491586) (c:=28441559040) (lo:=1235330272) (mid:=1235332566) (hi:=1235335326) (u:=2294) (v:=2760) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442050560=1235355857 :=
  positive_midpoint (a:=28441559040) (b:=28442050560) (c:=28442462321) (lo:=1235335326) (mid:=1235355857) (hi:=1235372913) (u:=20531) (v:=17056) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441804800=1235345652 :=
  positive_midpoint (a:=28441559040) (b:=28441804800) (c:=28442050560) (lo:=1235335326) (mid:=1235345652) (hi:=1235355857) (u:=10326) (v:=10205) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441681920=1235340432 :=
  positive_midpoint (a:=28441559040) (b:=28441681920) (c:=28441804800) (lo:=1235335326) (mid:=1235340432) (hi:=1235345652) (u:=5106) (v:=5220) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28441927680=1235350788 :=
  positive_midpoint (a:=28441804800) (b:=28441927680) (c:=28442050560) (lo:=1235345652) (mid:=1235350788) (hi:=1235355857) (u:=5136) (v:=5069) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442296320=1235365968 :=
  positive_midpoint (a:=28442050560) (b:=28442296320) (c:=28442462321) (lo:=1235355857) (mid:=1235365968) (hi:=1235372913) (u:=10111) (v:=6945) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442173440=1235360911 :=
  positive_midpoint (a:=28442050560) (b:=28442173440) (c:=28442296320) (lo:=1235355857) (mid:=1235360911) (hi:=1235365968) (u:=5054) (v:=5057) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442419200=1235371127 :=
  positive_midpoint (a:=28442296320) (b:=28442419200) (c:=28442462321) (lo:=1235365968) (mid:=1235371127) (hi:=1235372913) (u:=5159) (v:=1786) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443402240=1235412279 :=
  positive_midpoint (a:=28442462321) (b:=28443402240) (c:=28444385280) (lo:=1235372913) (mid:=1235412279) (hi:=1235453019) (u:=39366) (v:=40740) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442910720=1235391674 :=
  positive_midpoint (a:=28442462321) (b:=28442910720) (c:=28443402240) (lo:=1235372913) (mid:=1235391674) (hi:=1235412279) (u:=18761) (v:=20605) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442664960=1235381368 :=
  positive_midpoint (a:=28442462321) (b:=28442664960) (c:=28442910720) (lo:=1235372913) (mid:=1235381368) (hi:=1235391674) (u:=8455) (v:=10306) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442542080=1235376257 :=
  positive_midpoint (a:=28442462321) (b:=28442542080) (c:=28442664960) (lo:=1235372913) (mid:=1235376257) (hi:=1235381368) (u:=3344) (v:=5111) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28442787840=1235386505 :=
  positive_midpoint (a:=28442664960) (b:=28442787840) (c:=28442910720) (lo:=1235381368) (mid:=1235386505) (hi:=1235391674) (u:=5137) (v:=5169) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443156480=1235401932 :=
  positive_midpoint (a:=28442910720) (b:=28443156480) (c:=28443402240) (lo:=1235391674) (mid:=1235401932) (hi:=1235412279) (u:=10258) (v:=10347) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443033600=1235396746 :=
  positive_midpoint (a:=28442910720) (b:=28443033600) (c:=28443156480) (lo:=1235391674) (mid:=1235396746) (hi:=1235401932) (u:=5072) (v:=5186) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443279360=1235407147 :=
  positive_midpoint (a:=28443156480) (b:=28443279360) (c:=28443402240) (lo:=1235401932) (mid:=1235407147) (hi:=1235412279) (u:=5215) (v:=5132) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443893760=1235432600 :=
  positive_midpoint (a:=28443402240) (b:=28443893760) (c:=28444385280) (lo:=1235412279) (mid:=1235432600) (hi:=1235453019) (u:=20321) (v:=20419) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443648000=1235422368 :=
  positive_midpoint (a:=28443402240) (b:=28443648000) (c:=28443893760) (lo:=1235412279) (mid:=1235422368) (hi:=1235432600) (u:=10089) (v:=10232) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443525120=1235417342 :=
  positive_midpoint (a:=28443402240) (b:=28443525120) (c:=28443648000) (lo:=1235412279) (mid:=1235417342) (hi:=1235422368) (u:=5063) (v:=5026) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28443770880=1235427509 :=
  positive_midpoint (a:=28443648000) (b:=28443770880) (c:=28443893760) (lo:=1235422368) (mid:=1235427509) (hi:=1235432600) (u:=5141) (v:=5091) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28444139520=1235442777 :=
  positive_midpoint (a:=28443893760) (b:=28444139520) (c:=28444385280) (lo:=1235432600) (mid:=1235442777) (hi:=1235453019) (u:=10177) (v:=10242) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28444016640=1235437681 :=
  positive_midpoint (a:=28443893760) (b:=28444016640) (c:=28444139520) (lo:=1235432600) (mid:=1235437681) (hi:=1235442777) (u:=5081) (v:=5096) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : Nat.count Nat.Prime 28444262400=1235447903 :=
  positive_midpoint (a:=28444139520) (b:=28444262400) (c:=28444385280) (lo:=1235442777) (mid:=1235447903) (hi:=1235453019) (u:=5126) (v:=5116) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank351653FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28437124096:ℕ).primeCounting=1235151078 := c2049 h0 h1
theorem rank351643FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28437932789:ℕ).primeCounting=1235184694 := c2057 h0 h1
theorem rank351599FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28441491585:ℕ).primeCounting=1235332566 := c2087 h0 h1
theorem rank351587FromCounts (h0 : Nat.count Nat.Prime 28213370880=1225856640) (h1 : Nat.count Nat.Prime 28716687360=1246764152) : (28442462320:ℕ).primeCounting=1235372913 := c2096 h0 h1
end ConfirmedCensus28213370880To28716687360
