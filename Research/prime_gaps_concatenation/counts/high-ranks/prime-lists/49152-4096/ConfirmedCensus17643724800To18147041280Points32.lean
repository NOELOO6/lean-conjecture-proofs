module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds32
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c2080 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841945343=791007928 :=
  positive_midpoint (a:=17839226880) (b:=17841945343) (c:=17845125120) (lo:=790892560) (mid:=791007928) (hi:=791142979) (u:=115368) (v:=135051) b2048_2080 b2080_2112 (c2048 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2064 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840701440=790955125 :=
  positive_midpoint (a:=17839226880) (b:=17840701440) (c:=17841945343) (lo:=790892560) (mid:=790955125) (hi:=791007928) (u:=62565) (v:=52803) b2048_2064 b2064_2080 (c2048 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2056 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839844580=790918576 :=
  positive_midpoint (a:=17839226880) (b:=17839844580) (c:=17840701440) (lo:=790892560) (mid:=790918576) (hi:=790955125) (u:=26016) (v:=36549) b2048_2056 b2056_2064 (c2048 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2052 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839589975=790907918 :=
  positive_midpoint (a:=17839226880) (b:=17839589975) (c:=17839844580) (lo:=790892560) (mid:=790907918) (hi:=790918576) (u:=15358) (v:=10658) b2048_2052 b2052_2056 (c2048 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2050 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839349760=790897760 :=
  positive_midpoint (a:=17839226880) (b:=17839349760) (c:=17839589975) (lo:=790892560) (mid:=790897760) (hi:=790907918) (u:=5200) (v:=10158) b2048_2050 b2050_2052 (c2048 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2049 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839271730=790894481 :=
  positive_midpoint (a:=17839226880) (b:=17839271730) (c:=17839349760) (lo:=790892560) (mid:=790894481) (hi:=790897760) (u:=1921) (v:=3279) delta2048 delta2049 (c2048 h0 h1) (c2050 h0 h1) (by decide) (by decide)
theorem c2051 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839472640=790902933 :=
  positive_midpoint (a:=17839349760) (b:=17839472640) (c:=17839589975) (lo:=790897760) (mid:=790902933) (hi:=790907918) (u:=5173) (v:=4985) delta2050 delta2051 (c2050 h0 h1) (c2052 h0 h1) (by decide) (by decide)
theorem c2054 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839718400=790913305 :=
  positive_midpoint (a:=17839589975) (b:=17839718400) (c:=17839844580) (lo:=790907918) (mid:=790913305) (hi:=790918576) (u:=5387) (v:=5271) b2052_2054 b2054_2056 (c2052 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2053 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839595520=790908164 :=
  positive_midpoint (a:=17839589975) (b:=17839595520) (c:=17839718400) (lo:=790907918) (mid:=790908164) (hi:=790913305) (u:=246) (v:=5141) delta2052 delta2053 (c2052 h0 h1) (c2054 h0 h1) (by decide) (by decide)
theorem c2055 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839841280=790918448 :=
  positive_midpoint (a:=17839718400) (b:=17839841280) (c:=17839844580) (lo:=790913305) (mid:=790918448) (hi:=790918576) (u:=5143) (v:=128) delta2054 delta2055 (c2054 h0 h1) (c2056 h0 h1) (by decide) (by decide)
theorem c2060 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840226500=790934967 :=
  positive_midpoint (a:=17839844580) (b:=17840226500) (c:=17840701440) (lo:=790918576) (mid:=790934967) (hi:=790955125) (u:=16391) (v:=20158) b2056_2060 b2060_2064 (c2056 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2058 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840087040=790928923 :=
  positive_midpoint (a:=17839844580) (b:=17840087040) (c:=17840226500) (lo:=790918576) (mid:=790928923) (hi:=790934967) (u:=10347) (v:=6044) b2056_2058 b2058_2060 (c2056 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2057 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17839964160=790923746 :=
  positive_midpoint (a:=17839844580) (b:=17839964160) (c:=17840087040) (lo:=790918576) (mid:=790923746) (hi:=790928923) (u:=5170) (v:=5177) delta2056 delta2057 (c2056 h0 h1) (c2058 h0 h1) (by decide) (by decide)
theorem c2059 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840209920=790934264 :=
  positive_midpoint (a:=17840087040) (b:=17840209920) (c:=17840226500) (lo:=790928923) (mid:=790934264) (hi:=790934967) (u:=5341) (v:=703) delta2058 delta2059 (c2058 h0 h1) (c2060 h0 h1) (by decide) (by decide)
theorem c2062 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840455680=790944749 :=
  positive_midpoint (a:=17840226500) (b:=17840455680) (c:=17840701440) (lo:=790934967) (mid:=790944749) (hi:=790955125) (u:=9782) (v:=10376) b2060_2062 b2062_2064 (c2060 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2061 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840332800=790939478 :=
  positive_midpoint (a:=17840226500) (b:=17840332800) (c:=17840455680) (lo:=790934967) (mid:=790939478) (hi:=790944749) (u:=4511) (v:=5271) delta2060 delta2061 (c2060 h0 h1) (c2062 h0 h1) (by decide) (by decide)
theorem c2063 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840578560=790949915 :=
  positive_midpoint (a:=17840455680) (b:=17840578560) (c:=17840701440) (lo:=790944749) (mid:=790949915) (hi:=790955125) (u:=5166) (v:=5210) delta2062 delta2063 (c2062 h0 h1) (c2064 h0 h1) (by decide) (by decide)
theorem c2072 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841438720=790986458 :=
  positive_midpoint (a:=17840701440) (b:=17841438720) (c:=17841945343) (lo:=790955125) (mid:=790986458) (hi:=791007928) (u:=31333) (v:=21470) b2064_2072 b2072_2080 (c2064 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2068 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841117711=790972799 :=
  positive_midpoint (a:=17840701440) (b:=17841117711) (c:=17841438720) (lo:=790955125) (mid:=790972799) (hi:=790986458) (u:=17674) (v:=13659) b2064_2068 b2068_2072 (c2064 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2066 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840947200=790965562 :=
  positive_midpoint (a:=17840701440) (b:=17840947200) (c:=17841117711) (lo:=790955125) (mid:=790965562) (hi:=790972799) (u:=10437) (v:=7237) b2064_2066 b2066_2068 (c2064 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2065 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17840824320=790960329 :=
  positive_midpoint (a:=17840701440) (b:=17840824320) (c:=17840947200) (lo:=790955125) (mid:=790960329) (hi:=790965562) (u:=5204) (v:=5233) delta2064 delta2065 (c2064 h0 h1) (c2066 h0 h1) (by decide) (by decide)
theorem c2067 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841070080=790970741 :=
  positive_midpoint (a:=17840947200) (b:=17841070080) (c:=17841117711) (lo:=790965562) (mid:=790970741) (hi:=790972799) (u:=5179) (v:=2058) delta2066 delta2067 (c2066 h0 h1) (c2068 h0 h1) (by decide) (by decide)
theorem c2070 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841192960=790976005 :=
  positive_midpoint (a:=17841117711) (b:=17841192960) (c:=17841438720) (lo:=790972799) (mid:=790976005) (hi:=790986458) (u:=3206) (v:=10453) b2068_2070 b2070_2072 (c2068 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2069 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841181372=790975514 :=
  positive_midpoint (a:=17841117711) (b:=17841181372) (c:=17841192960) (lo:=790972799) (mid:=790975514) (hi:=790976005) (u:=2715) (v:=491) delta2068 delta2069 (c2068 h0 h1) (c2070 h0 h1) (by decide) (by decide)
theorem c2071 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841315840=790981249 :=
  positive_midpoint (a:=17841192960) (b:=17841315840) (c:=17841438720) (lo:=790976005) (mid:=790981249) (hi:=790986458) (u:=5244) (v:=5209) delta2070 delta2071 (c2070 h0 h1) (c2072 h0 h1) (by decide) (by decide)
theorem c2076 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841684480=790996941 :=
  positive_midpoint (a:=17841438720) (b:=17841684480) (c:=17841945343) (lo:=790986458) (mid:=790996941) (hi:=791007928) (u:=10483) (v:=10987) b2072_2076 b2076_2080 (c2072 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2074 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841561600=790991715 :=
  positive_midpoint (a:=17841438720) (b:=17841561600) (c:=17841684480) (lo:=790986458) (mid:=790991715) (hi:=790996941) (u:=5257) (v:=5226) b2072_2074 b2074_2076 (c2072 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2073 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841499686=790989073 :=
  positive_midpoint (a:=17841438720) (b:=17841499686) (c:=17841561600) (lo:=790986458) (mid:=790989073) (hi:=790991715) (u:=2615) (v:=2642) delta2072 delta2073 (c2072 h0 h1) (c2074 h0 h1) (by decide) (by decide)
theorem c2075 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841563350=790991780 :=
  positive_midpoint (a:=17841561600) (b:=17841563350) (c:=17841684480) (lo:=790991715) (mid:=790991780) (hi:=790996941) (u:=65) (v:=5161) delta2074 delta2075 (c2074 h0 h1) (c2076 h0 h1) (by decide) (by decide)
theorem c2078 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841881677=791005257 :=
  positive_midpoint (a:=17841684480) (b:=17841881677) (c:=17841945343) (lo:=790996941) (mid:=791005257) (hi:=791007928) (u:=8316) (v:=2671) b2076_2078 b2078_2080 (c2076 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2077 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841807360=791002139 :=
  positive_midpoint (a:=17841684480) (b:=17841807360) (c:=17841881677) (lo:=790996941) (mid:=791002139) (hi:=791005257) (u:=5198) (v:=3118) delta2076 delta2077 (c2076 h0 h1) (c2078 h0 h1) (by decide) (by decide)
theorem c2079 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17841930240=791007285 :=
  positive_midpoint (a:=17841881677) (b:=17841930240) (c:=17841945343) (lo:=791005257) (mid:=791007285) (hi:=791007928) (u:=2028) (v:=643) delta2078 delta2079 (c2078 h0 h1) (c2080 h0 h1) (by decide) (by decide)
theorem c2096 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843404800=791069964 :=
  positive_midpoint (a:=17841945343) (b:=17843404800) (c:=17845125120) (lo:=791007928) (mid:=791069964) (hi:=791142979) (u:=62036) (v:=73015) b2080_2096 b2096_2112 (c2080 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2088 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842667520=791038612 :=
  positive_midpoint (a:=17841945343) (b:=17842667520) (c:=17843404800) (lo:=791007928) (mid:=791038612) (hi:=791069964) (u:=30684) (v:=31352) b2080_2088 b2088_2096 (c2080 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2084 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842298880=791022958 :=
  positive_midpoint (a:=17841945343) (b:=17842298880) (c:=17842667520) (lo:=791007928) (mid:=791022958) (hi:=791038612) (u:=15030) (v:=15654) b2080_2084 b2084_2088 (c2080 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2082 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842136347=791016029 :=
  positive_midpoint (a:=17841945343) (b:=17842136347) (c:=17842298880) (lo:=791007928) (mid:=791016029) (hi:=791022958) (u:=8101) (v:=6929) b2080_2082 b2082_2084 (c2080 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2081 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842053120=791012522 :=
  positive_midpoint (a:=17841945343) (b:=17842053120) (c:=17842136347) (lo:=791007928) (mid:=791012522) (hi:=791016029) (u:=4594) (v:=3507) delta2080 delta2081 (c2080 h0 h1) (c2082 h0 h1) (by decide) (by decide)
theorem c2083 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842176000=791017738 :=
  positive_midpoint (a:=17842136347) (b:=17842176000) (c:=17842298880) (lo:=791016029) (mid:=791017738) (hi:=791022958) (u:=1709) (v:=5220) delta2082 delta2083 (c2082 h0 h1) (c2084 h0 h1) (by decide) (by decide)
theorem c2086 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842518365=791032233 :=
  positive_midpoint (a:=17842298880) (b:=17842518365) (c:=17842667520) (lo:=791022958) (mid:=791032233) (hi:=791038612) (u:=9275) (v:=6379) b2084_2086 b2086_2088 (c2084 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2085 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842421760=791028136 :=
  positive_midpoint (a:=17842298880) (b:=17842421760) (c:=17842518365) (lo:=791022958) (mid:=791028136) (hi:=791032233) (u:=5178) (v:=4097) delta2084 delta2085 (c2084 h0 h1) (c2086 h0 h1) (by decide) (by decide)
theorem c2087 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842544640=791033338 :=
  positive_midpoint (a:=17842518365) (b:=17842544640) (c:=17842667520) (lo:=791032233) (mid:=791033338) (hi:=791038612) (u:=1105) (v:=5274) delta2086 delta2087 (c2086 h0 h1) (c2088 h0 h1) (by decide) (by decide)
theorem c2092 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843036160=791054253 :=
  positive_midpoint (a:=17842667520) (b:=17843036160) (c:=17843404800) (lo:=791038612) (mid:=791054253) (hi:=791069964) (u:=15641) (v:=15711) b2088_2092 b2092_2096 (c2088 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2090 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842900400=791048536 :=
  positive_midpoint (a:=17842667520) (b:=17842900400) (c:=17843036160) (lo:=791038612) (mid:=791048536) (hi:=791054253) (u:=9924) (v:=5717) b2088_2090 b2090_2092 (c2088 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2089 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842790400=791043836 :=
  positive_midpoint (a:=17842667520) (b:=17842790400) (c:=17842900400) (lo:=791038612) (mid:=791043836) (hi:=791048536) (u:=5224) (v:=4700) delta2088 delta2089 (c2088 h0 h1) (c2090 h0 h1) (by decide) (by decide)
theorem c2091 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17842913280=791049079 :=
  positive_midpoint (a:=17842900400) (b:=17842913280) (c:=17843036160) (lo:=791048536) (mid:=791049079) (hi:=791054253) (u:=543) (v:=5174) delta2090 delta2091 (c2090 h0 h1) (c2092 h0 h1) (by decide) (by decide)
theorem c2094 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843218774=791062019 :=
  positive_midpoint (a:=17843036160) (b:=17843218774) (c:=17843404800) (lo:=791054253) (mid:=791062019) (hi:=791069964) (u:=7766) (v:=7945) b2092_2094 b2094_2096 (c2092 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2093 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843159040=791059461 :=
  positive_midpoint (a:=17843036160) (b:=17843159040) (c:=17843218774) (lo:=791054253) (mid:=791059461) (hi:=791062019) (u:=5208) (v:=2558) delta2092 delta2093 (c2092 h0 h1) (c2094 h0 h1) (by decide) (by decide)
theorem c2095 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843281920=791064727 :=
  positive_midpoint (a:=17843218774) (b:=17843281920) (c:=17843404800) (lo:=791062019) (mid:=791064727) (hi:=791069964) (u:=2708) (v:=5237) delta2094 delta2095 (c2094 h0 h1) (c2096 h0 h1) (by decide) (by decide)
theorem c2104 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844264960=791106361 :=
  positive_midpoint (a:=17843404800) (b:=17844264960) (c:=17845125120) (lo:=791069964) (mid:=791106361) (hi:=791142979) (u:=36397) (v:=36618) b2096_2104 b2104_2112 (c2096 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2100 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843896320=791090654 :=
  positive_midpoint (a:=17843404800) (b:=17843896320) (c:=17844264960) (lo:=791069964) (mid:=791090654) (hi:=791106361) (u:=20690) (v:=15707) b2096_2100 b2100_2104 (c2096 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2098 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843650560=791080385 :=
  positive_midpoint (a:=17843404800) (b:=17843650560) (c:=17843896320) (lo:=791069964) (mid:=791080385) (hi:=791090654) (u:=10421) (v:=10269) b2096_2098 b2098_2100 (c2096 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2097 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843527680=791075203 :=
  positive_midpoint (a:=17843404800) (b:=17843527680) (c:=17843650560) (lo:=791069964) (mid:=791075203) (hi:=791080385) (u:=5239) (v:=5182) delta2096 delta2097 (c2096 h0 h1) (c2098 h0 h1) (by decide) (by decide)
theorem c2099 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17843773440=791085536 :=
  positive_midpoint (a:=17843650560) (b:=17843773440) (c:=17843896320) (lo:=791080385) (mid:=791085536) (hi:=791090654) (u:=5151) (v:=5118) delta2098 delta2099 (c2098 h0 h1) (c2100 h0 h1) (by decide) (by decide)
theorem c2102 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844046602=791097024 :=
  positive_midpoint (a:=17843896320) (b:=17844046602) (c:=17844264960) (lo:=791090654) (mid:=791097024) (hi:=791106361) (u:=6370) (v:=9337) b2100_2102 b2102_2104 (c2100 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2101 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844019200=791095886 :=
  positive_midpoint (a:=17843896320) (b:=17844019200) (c:=17844046602) (lo:=791090654) (mid:=791095886) (hi:=791097024) (u:=5232) (v:=1138) delta2100 delta2101 (c2100 h0 h1) (c2102 h0 h1) (by decide) (by decide)
theorem c2103 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844142080=791101083 :=
  positive_midpoint (a:=17844046602) (b:=17844142080) (c:=17844264960) (lo:=791097024) (mid:=791101083) (hi:=791106361) (u:=4059) (v:=5278) delta2102 delta2103 (c2102 h0 h1) (c2104 h0 h1) (by decide) (by decide)
theorem c2108 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844633600=791121998 :=
  positive_midpoint (a:=17844264960) (b:=17844633600) (c:=17845125120) (lo:=791106361) (mid:=791121998) (hi:=791142979) (u:=15637) (v:=20981) b2104_2108 b2108_2112 (c2104 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2106 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844510720=791116818 :=
  positive_midpoint (a:=17844264960) (b:=17844510720) (c:=17844633600) (lo:=791106361) (mid:=791116818) (hi:=791121998) (u:=10457) (v:=5180) b2104_2106 b2106_2108 (c2104 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2105 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844387840=791111535 :=
  positive_midpoint (a:=17844264960) (b:=17844387840) (c:=17844510720) (lo:=791106361) (mid:=791111535) (hi:=791116818) (u:=5174) (v:=5283) delta2104 delta2105 (c2104 h0 h1) (c2106 h0 h1) (by decide) (by decide)
theorem c2107 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844619758=791121450 :=
  positive_midpoint (a:=17844510720) (b:=17844619758) (c:=17844633600) (lo:=791116818) (mid:=791121450) (hi:=791121998) (u:=4632) (v:=548) delta2106 delta2107 (c2106 h0 h1) (c2108 h0 h1) (by decide) (by decide)
theorem c2110 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844879360=791132494 :=
  positive_midpoint (a:=17844633600) (b:=17844879360) (c:=17845125120) (lo:=791121998) (mid:=791132494) (hi:=791142979) (u:=10496) (v:=10485) b2108_2110 b2110_2112 (c2108 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem c2109 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17844756480=791127304 :=
  positive_midpoint (a:=17844633600) (b:=17844756480) (c:=17844879360) (lo:=791121998) (mid:=791127304) (hi:=791132494) (u:=5306) (v:=5190) delta2108 delta2109 (c2108 h0 h1) (c2110 h0 h1) (by decide) (by decide)
theorem c2111 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17845002240=791137722 :=
  positive_midpoint (a:=17844879360) (b:=17845002240) (c:=17845125120) (lo:=791132494) (mid:=791137722) (hi:=791142979) (u:=5228) (v:=5257) delta2110 delta2111 (c2110 h0 h1) (c2112 h0 h1) (by decide) (by decide)
theorem rank560561FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17839271729:ℕ).primeCounting=790894481 := c2049 h0 h1
theorem rank560551FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17839589974:ℕ).primeCounting=790907918 := c2052 h0 h1
theorem rank560543FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17839844579:ℕ).primeCounting=790918576 := c2056 h0 h1
theorem rank560531FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17840226499:ℕ).primeCounting=790934967 := c2060 h0 h1
theorem rank560503FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17841117710:ℕ).primeCounting=790972799 := c2068 h0 h1
theorem rank560501FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17841181371:ℕ).primeCounting=790975514 := c2069 h0 h1
theorem rank560491FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17841499685:ℕ).primeCounting=790989073 := c2073 h0 h1
theorem rank560489FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17841563349:ℕ).primeCounting=790991780 := c2075 h0 h1
theorem rank560479FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17841881676:ℕ).primeCounting=791005257 := c2078 h0 h1
theorem rank560477FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17841945342:ℕ).primeCounting=791007928 := c2080 h0 h1
theorem rank560471FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17842136346:ℕ).primeCounting=791016029 := c2082 h0 h1
theorem rank560459FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17842518364:ℕ).primeCounting=791032233 := c2086 h0 h1
theorem rank560447FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17842900399:ℕ).primeCounting=791048536 := c2090 h0 h1
theorem rank560437FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17843218773:ℕ).primeCounting=791062019 := c2094 h0 h1
theorem rank560411FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17844046601:ℕ).primeCounting=791097024 := c2102 h0 h1
theorem rank560393FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17844619757:ℕ).primeCounting=791121450 := c2107 h0 h1
end ConfirmedCensus17643724800To18147041280
