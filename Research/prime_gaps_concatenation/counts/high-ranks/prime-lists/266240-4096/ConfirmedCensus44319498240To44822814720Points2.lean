module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus44319498240To44822814720Boundaries
import ConfirmedCensus44319498240To44822814720Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus44319498240To44822814720
theorem c160 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338176000=1889279112 :=
  positive_midpoint (a:=44334243840) (b:=44338176000) (c:=44341739520) (lo:=1889119017) (mid:=1889279112) (hi:=1889424389) (u:=160095) (v:=145277) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336209920=1889199053 :=
  positive_midpoint (a:=44334243840) (b:=44336209920) (c:=44338176000) (lo:=1889119017) (mid:=1889199053) (hi:=1889279112) (u:=80036) (v:=80059) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335226880=1889158892 :=
  positive_midpoint (a:=44334243840) (b:=44335226880) (c:=44336209920) (lo:=1889119017) (mid:=1889158892) (hi:=1889199053) (u:=39875) (v:=40161) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334735360=1889138996 :=
  positive_midpoint (a:=44334243840) (b:=44334735360) (c:=44335226880) (lo:=1889119017) (mid:=1889138996) (hi:=1889158892) (u:=19979) (v:=19896) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334489600=1889128958 :=
  positive_midpoint (a:=44334243840) (b:=44334489600) (c:=44334735360) (lo:=1889119017) (mid:=1889128958) (hi:=1889138996) (u:=9941) (v:=10038) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334366720=1889123994 :=
  positive_midpoint (a:=44334243840) (b:=44334366720) (c:=44334489600) (lo:=1889119017) (mid:=1889123994) (hi:=1889128958) (u:=4977) (v:=4964) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334612480=1889134007 :=
  positive_midpoint (a:=44334489600) (b:=44334612480) (c:=44334735360) (lo:=1889128958) (mid:=1889134007) (hi:=1889138996) (u:=5049) (v:=4989) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334981120=1889148974 :=
  positive_midpoint (a:=44334735360) (b:=44334981120) (c:=44335226880) (lo:=1889138996) (mid:=1889148974) (hi:=1889158892) (u:=9978) (v:=9918) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44334858240=1889143972 :=
  positive_midpoint (a:=44334735360) (b:=44334858240) (c:=44334981120) (lo:=1889138996) (mid:=1889143972) (hi:=1889148974) (u:=4976) (v:=5002) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335104000=1889153900 :=
  positive_midpoint (a:=44334981120) (b:=44335104000) (c:=44335226880) (lo:=1889148974) (mid:=1889153900) (hi:=1889158892) (u:=4926) (v:=4992) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335718400=1889178906 :=
  positive_midpoint (a:=44335226880) (b:=44335718400) (c:=44336209920) (lo:=1889158892) (mid:=1889178906) (hi:=1889199053) (u:=20014) (v:=20147) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335472640=1889168896 :=
  positive_midpoint (a:=44335226880) (b:=44335472640) (c:=44335718400) (lo:=1889158892) (mid:=1889168896) (hi:=1889178906) (u:=10004) (v:=10010) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335349760=1889163929 :=
  positive_midpoint (a:=44335226880) (b:=44335349760) (c:=44335472640) (lo:=1889158892) (mid:=1889163929) (hi:=1889168896) (u:=5037) (v:=4967) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335595520=1889173888 :=
  positive_midpoint (a:=44335472640) (b:=44335595520) (c:=44335718400) (lo:=1889168896) (mid:=1889173888) (hi:=1889178906) (u:=4992) (v:=5018) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335964160=1889189054 :=
  positive_midpoint (a:=44335718400) (b:=44335964160) (c:=44336209920) (lo:=1889178906) (mid:=1889189054) (hi:=1889199053) (u:=10148) (v:=9999) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44335841280=1889183944 :=
  positive_midpoint (a:=44335718400) (b:=44335841280) (c:=44335964160) (lo:=1889178906) (mid:=1889183944) (hi:=1889189054) (u:=5038) (v:=5110) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336087040=1889194058 :=
  positive_midpoint (a:=44335964160) (b:=44336087040) (c:=44336209920) (lo:=1889189054) (mid:=1889194058) (hi:=1889199053) (u:=5004) (v:=4995) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337192960=1889239118 :=
  positive_midpoint (a:=44336209920) (b:=44337192960) (c:=44338176000) (lo:=1889199053) (mid:=1889239118) (hi:=1889279112) (u:=40065) (v:=39994) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336701440=1889219204 :=
  positive_midpoint (a:=44336209920) (b:=44336701440) (c:=44337192960) (lo:=1889199053) (mid:=1889219204) (hi:=1889239118) (u:=20151) (v:=19914) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336455680=1889209119 :=
  positive_midpoint (a:=44336209920) (b:=44336455680) (c:=44336701440) (lo:=1889199053) (mid:=1889209119) (hi:=1889219204) (u:=10066) (v:=10085) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336332800=1889204123 :=
  positive_midpoint (a:=44336209920) (b:=44336332800) (c:=44336455680) (lo:=1889199053) (mid:=1889204123) (hi:=1889209119) (u:=5070) (v:=4996) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336578560=1889214147 :=
  positive_midpoint (a:=44336455680) (b:=44336578560) (c:=44336701440) (lo:=1889209119) (mid:=1889214147) (hi:=1889219204) (u:=5028) (v:=5057) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336947200=1889229095 :=
  positive_midpoint (a:=44336701440) (b:=44336947200) (c:=44337192960) (lo:=1889219204) (mid:=1889229095) (hi:=1889239118) (u:=9891) (v:=10023) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44336824320=1889224213 :=
  positive_midpoint (a:=44336701440) (b:=44336824320) (c:=44336947200) (lo:=1889219204) (mid:=1889224213) (hi:=1889229095) (u:=5009) (v:=4882) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337070080=1889234130 :=
  positive_midpoint (a:=44336947200) (b:=44337070080) (c:=44337192960) (lo:=1889229095) (mid:=1889234130) (hi:=1889239118) (u:=5035) (v:=4988) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337684480=1889259120 :=
  positive_midpoint (a:=44337192960) (b:=44337684480) (c:=44338176000) (lo:=1889239118) (mid:=1889259120) (hi:=1889279112) (u:=20002) (v:=19992) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337438720=1889249099 :=
  positive_midpoint (a:=44337192960) (b:=44337438720) (c:=44337684480) (lo:=1889239118) (mid:=1889249099) (hi:=1889259120) (u:=9981) (v:=10021) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337315840=1889244113 :=
  positive_midpoint (a:=44337192960) (b:=44337315840) (c:=44337438720) (lo:=1889239118) (mid:=1889244113) (hi:=1889249099) (u:=4995) (v:=4986) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337561600=1889254110 :=
  positive_midpoint (a:=44337438720) (b:=44337561600) (c:=44337684480) (lo:=1889249099) (mid:=1889254110) (hi:=1889259120) (u:=5011) (v:=5010) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337930240=1889269134 :=
  positive_midpoint (a:=44337684480) (b:=44337930240) (c:=44338176000) (lo:=1889259120) (mid:=1889269134) (hi:=1889279112) (u:=10014) (v:=9978) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44337807360=1889264156 :=
  positive_midpoint (a:=44337684480) (b:=44337807360) (c:=44337930240) (lo:=1889259120) (mid:=1889264156) (hi:=1889269134) (u:=5036) (v:=4978) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338053120=1889274073 :=
  positive_midpoint (a:=44337930240) (b:=44338053120) (c:=44338176000) (lo:=1889269134) (mid:=1889274073) (hi:=1889279112) (u:=4939) (v:=5039) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340142080=1889359241 :=
  positive_midpoint (a:=44338176000) (b:=44340142080) (c:=44341739520) (lo:=1889279112) (mid:=1889359241) (hi:=1889424389) (u:=80129) (v:=65148) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339159040=1889319145 :=
  positive_midpoint (a:=44338176000) (b:=44339159040) (c:=44340142080) (lo:=1889279112) (mid:=1889319145) (hi:=1889359241) (u:=40033) (v:=40096) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338667520=1889299036 :=
  positive_midpoint (a:=44338176000) (b:=44338667520) (c:=44339159040) (lo:=1889279112) (mid:=1889299036) (hi:=1889319145) (u:=19924) (v:=20109) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338421760=1889289117 :=
  positive_midpoint (a:=44338176000) (b:=44338421760) (c:=44338667520) (lo:=1889279112) (mid:=1889289117) (hi:=1889299036) (u:=10005) (v:=9919) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338298880=1889284053 :=
  positive_midpoint (a:=44338176000) (b:=44338298880) (c:=44338421760) (lo:=1889279112) (mid:=1889284053) (hi:=1889289117) (u:=4941) (v:=5064) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338544640=1889294069 :=
  positive_midpoint (a:=44338421760) (b:=44338544640) (c:=44338667520) (lo:=1889289117) (mid:=1889294069) (hi:=1889299036) (u:=4952) (v:=4967) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338913280=1889309097 :=
  positive_midpoint (a:=44338667520) (b:=44338913280) (c:=44339159040) (lo:=1889299036) (mid:=1889309097) (hi:=1889319145) (u:=10061) (v:=10048) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44338790400=1889304060 :=
  positive_midpoint (a:=44338667520) (b:=44338790400) (c:=44338913280) (lo:=1889299036) (mid:=1889304060) (hi:=1889309097) (u:=5024) (v:=5037) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339036160=1889314141 :=
  positive_midpoint (a:=44338913280) (b:=44339036160) (c:=44339159040) (lo:=1889309097) (mid:=1889314141) (hi:=1889319145) (u:=5044) (v:=5004) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339650560=1889339220 :=
  positive_midpoint (a:=44339159040) (b:=44339650560) (c:=44340142080) (lo:=1889319145) (mid:=1889339220) (hi:=1889359241) (u:=20075) (v:=20021) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339404800=1889329155 :=
  positive_midpoint (a:=44339159040) (b:=44339404800) (c:=44339650560) (lo:=1889319145) (mid:=1889329155) (hi:=1889339220) (u:=10010) (v:=10065) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339281920=1889324124 :=
  positive_midpoint (a:=44339159040) (b:=44339281920) (c:=44339404800) (lo:=1889319145) (mid:=1889324124) (hi:=1889329155) (u:=4979) (v:=5031) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339527680=1889334141 :=
  positive_midpoint (a:=44339404800) (b:=44339527680) (c:=44339650560) (lo:=1889329155) (mid:=1889334141) (hi:=1889339220) (u:=4986) (v:=5079) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339896320=1889349206 :=
  positive_midpoint (a:=44339650560) (b:=44339896320) (c:=44340142080) (lo:=1889339220) (mid:=1889349206) (hi:=1889359241) (u:=9986) (v:=10035) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44339773440=1889344223 :=
  positive_midpoint (a:=44339650560) (b:=44339773440) (c:=44339896320) (lo:=1889339220) (mid:=1889344223) (hi:=1889349206) (u:=5003) (v:=4983) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340019200=1889354270 :=
  positive_midpoint (a:=44339896320) (b:=44340019200) (c:=44340142080) (lo:=1889349206) (mid:=1889354270) (hi:=1889359241) (u:=5064) (v:=4971) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340879360=1889389316 :=
  positive_midpoint (a:=44340142080) (b:=44340879360) (c:=44341739520) (lo:=1889359241) (mid:=1889389316) (hi:=1889424389) (u:=30075) (v:=35073) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340510720=1889374201 :=
  positive_midpoint (a:=44340142080) (b:=44340510720) (c:=44340879360) (lo:=1889359241) (mid:=1889374201) (hi:=1889389316) (u:=14960) (v:=15115) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340264960=1889364254 :=
  positive_midpoint (a:=44340142080) (b:=44340264960) (c:=44340510720) (lo:=1889359241) (mid:=1889364254) (hi:=1889374201) (u:=5013) (v:=9947) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340195718=1889361445 :=
  positive_midpoint (a:=44340142080) (b:=44340195718) (c:=44340264960) (lo:=1889359241) (mid:=1889361445) (hi:=1889364254) (u:=2204) (v:=2809) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340387840=1889369298 :=
  positive_midpoint (a:=44340264960) (b:=44340387840) (c:=44340510720) (lo:=1889364254) (mid:=1889369298) (hi:=1889374201) (u:=5044) (v:=4903) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340633600=1889379280 :=
  positive_midpoint (a:=44340510720) (b:=44340633600) (c:=44340879360) (lo:=1889374201) (mid:=1889379280) (hi:=1889389316) (u:=5079) (v:=10036) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340588932=1889377442 :=
  positive_midpoint (a:=44340510720) (b:=44340588932) (c:=44340633600) (lo:=1889374201) (mid:=1889377442) (hi:=1889379280) (u:=3241) (v:=1838) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44340756480=1889384311 :=
  positive_midpoint (a:=44340633600) (b:=44340756480) (c:=44340879360) (lo:=1889379280) (mid:=1889384311) (hi:=1889389316) (u:=5031) (v:=5005) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341370880=1889409377 :=
  positive_midpoint (a:=44340879360) (b:=44341370880) (c:=44341739520) (lo:=1889389316) (mid:=1889409377) (hi:=1889424389) (u:=20061) (v:=15012) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341125120=1889399283 :=
  positive_midpoint (a:=44340879360) (b:=44341125120) (c:=44341370880) (lo:=1889389316) (mid:=1889399283) (hi:=1889409377) (u:=9967) (v:=10094) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341002240=1889394302 :=
  positive_midpoint (a:=44340879360) (b:=44341002240) (c:=44341125120) (lo:=1889389316) (mid:=1889394302) (hi:=1889399283) (u:=4986) (v:=4981) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341248000=1889404346 :=
  positive_midpoint (a:=44341125120) (b:=44341248000) (c:=44341370880) (lo:=1889399283) (mid:=1889404346) (hi:=1889409377) (u:=5063) (v:=5031) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341493760=1889414392 :=
  positive_midpoint (a:=44341370880) (b:=44341493760) (c:=44341739520) (lo:=1889409377) (mid:=1889414392) (hi:=1889424389) (u:=5015) (v:=9997) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341375381=1889409559 :=
  positive_midpoint (a:=44341370880) (b:=44341375381) (c:=44341493760) (lo:=1889409377) (mid:=1889409559) (hi:=1889414392) (u:=182) (v:=4833) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : Nat.count Nat.Prime 44341616640=1889419393 :=
  positive_midpoint (a:=44341493760) (b:=44341616640) (c:=44341739520) (lo:=1889414392) (mid:=1889419393) (hi:=1889424389) (u:=5001) (v:=4996) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank225529FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44340195717:ℕ).primeCounting=1889361445 := c177 h0 h1
theorem rank225527FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44340588931:ℕ).primeCounting=1889377442 := c181 h0 h1
theorem rank225523FromCounts (h0 : Nat.count Nat.Prime 44319498240=1888518244) (h1 : Nat.count Nat.Prime 44822814720=1909045923) : (44341375380:ℕ).primeCounting=1889409559 := c189 h0 h1
end ConfirmedCensus44319498240To44822814720
