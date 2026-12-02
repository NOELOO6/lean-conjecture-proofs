module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus41802915840To42306232320Boundaries
import ConfirmedCensus41802915840To42306232320Bounds2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus41802915840To42306232320
theorem c160 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821716480=1786509225 :=
  positive_midpoint (a:=41817907200) (b:=41821716480) (c:=41825648640) (lo:=1786353723) (mid:=1786509225) (hi:=1786669986) (u:=155502) (v:=160761) b128_160 b160_192 (c128 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c144 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819873280=1786433784 :=
  positive_midpoint (a:=41817907200) (b:=41819873280) (c:=41821716480) (lo:=1786353723) (mid:=1786433784) (hi:=1786509225) (u:=80061) (v:=75441) b128_144 b144_160 (c128 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c136 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818890240=1786393792 :=
  positive_midpoint (a:=41817907200) (b:=41818890240) (c:=41819873280) (lo:=1786353723) (mid:=1786393792) (hi:=1786433784) (u:=40069) (v:=39992) b128_136 b136_144 (c128 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c132 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818398720=1786373789 :=
  positive_midpoint (a:=41817907200) (b:=41818398720) (c:=41818890240) (lo:=1786353723) (mid:=1786373789) (hi:=1786393792) (u:=20066) (v:=20003) b128_132 b132_136 (c128 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c130 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818152960=1786363730 :=
  positive_midpoint (a:=41817907200) (b:=41818152960) (c:=41818398720) (lo:=1786353723) (mid:=1786363730) (hi:=1786373789) (u:=10007) (v:=10059) b128_130 b130_132 (c128 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c129 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818030080=1786358706 :=
  positive_midpoint (a:=41817907200) (b:=41818030080) (c:=41818152960) (lo:=1786353723) (mid:=1786358706) (hi:=1786363730) (u:=4983) (v:=5024) delta128 delta129 (c128 h0 h1) (c130 h0 h1) (by decide) (by decide)
theorem c131 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818275840=1786368696 :=
  positive_midpoint (a:=41818152960) (b:=41818275840) (c:=41818398720) (lo:=1786363730) (mid:=1786368696) (hi:=1786373789) (u:=4966) (v:=5093) delta130 delta131 (c130 h0 h1) (c132 h0 h1) (by decide) (by decide)
theorem c134 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818644480=1786383816 :=
  positive_midpoint (a:=41818398720) (b:=41818644480) (c:=41818890240) (lo:=1786373789) (mid:=1786383816) (hi:=1786393792) (u:=10027) (v:=9976) b132_134 b134_136 (c132 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c133 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818521600=1786378822 :=
  positive_midpoint (a:=41818398720) (b:=41818521600) (c:=41818644480) (lo:=1786373789) (mid:=1786378822) (hi:=1786383816) (u:=5033) (v:=4994) delta132 delta133 (c132 h0 h1) (c134 h0 h1) (by decide) (by decide)
theorem c135 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41818767360=1786388799 :=
  positive_midpoint (a:=41818644480) (b:=41818767360) (c:=41818890240) (lo:=1786383816) (mid:=1786388799) (hi:=1786393792) (u:=4983) (v:=4993) delta134 delta135 (c134 h0 h1) (c136 h0 h1) (by decide) (by decide)
theorem c140 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819381760=1786413807 :=
  positive_midpoint (a:=41818890240) (b:=41819381760) (c:=41819873280) (lo:=1786393792) (mid:=1786413807) (hi:=1786433784) (u:=20015) (v:=19977) b136_140 b140_144 (c136 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c138 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819136000=1786403867 :=
  positive_midpoint (a:=41818890240) (b:=41819136000) (c:=41819381760) (lo:=1786393792) (mid:=1786403867) (hi:=1786413807) (u:=10075) (v:=9940) b136_138 b138_140 (c136 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c137 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819013120=1786398785 :=
  positive_midpoint (a:=41818890240) (b:=41819013120) (c:=41819136000) (lo:=1786393792) (mid:=1786398785) (hi:=1786403867) (u:=4993) (v:=5082) delta136 delta137 (c136 h0 h1) (c138 h0 h1) (by decide) (by decide)
theorem c139 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819258880=1786408840 :=
  positive_midpoint (a:=41819136000) (b:=41819258880) (c:=41819381760) (lo:=1786403867) (mid:=1786408840) (hi:=1786413807) (u:=4973) (v:=4967) delta138 delta139 (c138 h0 h1) (c140 h0 h1) (by decide) (by decide)
theorem c142 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819627520=1786423775 :=
  positive_midpoint (a:=41819381760) (b:=41819627520) (c:=41819873280) (lo:=1786413807) (mid:=1786423775) (hi:=1786433784) (u:=9968) (v:=10009) b140_142 b142_144 (c140 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c141 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819504640=1786418772 :=
  positive_midpoint (a:=41819381760) (b:=41819504640) (c:=41819627520) (lo:=1786413807) (mid:=1786418772) (hi:=1786423775) (u:=4965) (v:=5003) delta140 delta141 (c140 h0 h1) (c142 h0 h1) (by decide) (by decide)
theorem c143 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819750400=1786428800 :=
  positive_midpoint (a:=41819627520) (b:=41819750400) (c:=41819873280) (lo:=1786423775) (mid:=1786428800) (hi:=1786433784) (u:=5025) (v:=4984) delta142 delta143 (c142 h0 h1) (c144 h0 h1) (by decide) (by decide)
theorem c152 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820733440=1786469079 :=
  positive_midpoint (a:=41819873280) (b:=41820733440) (c:=41821716480) (lo:=1786433784) (mid:=1786469079) (hi:=1786509225) (u:=35295) (v:=40146) b144_152 b152_160 (c144 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c148 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820241920=1786448976 :=
  positive_midpoint (a:=41819873280) (b:=41820241920) (c:=41820733440) (lo:=1786433784) (mid:=1786448976) (hi:=1786469079) (u:=15192) (v:=20103) b144_148 b148_152 (c144 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c146 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820119040=1786443879 :=
  positive_midpoint (a:=41819873280) (b:=41820119040) (c:=41820241920) (lo:=1786433784) (mid:=1786443879) (hi:=1786448976) (u:=10095) (v:=5097) b144_146 b146_148 (c144 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c145 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41819996160=1786438872 :=
  positive_midpoint (a:=41819873280) (b:=41819996160) (c:=41820119040) (lo:=1786433784) (mid:=1786438872) (hi:=1786443879) (u:=5088) (v:=5007) delta144 delta145 (c144 h0 h1) (c146 h0 h1) (by decide) (by decide)
theorem c147 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820181584=1786446475 :=
  positive_midpoint (a:=41820119040) (b:=41820181584) (c:=41820241920) (lo:=1786443879) (mid:=1786446475) (hi:=1786448976) (u:=2596) (v:=2501) delta146 delta147 (c146 h0 h1) (c148 h0 h1) (by decide) (by decide)
theorem c150 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820487680=1786458865 :=
  positive_midpoint (a:=41820241920) (b:=41820487680) (c:=41820733440) (lo:=1786448976) (mid:=1786458865) (hi:=1786469079) (u:=9889) (v:=10214) b148_150 b150_152 (c148 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c149 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820364800=1786453948 :=
  positive_midpoint (a:=41820241920) (b:=41820364800) (c:=41820487680) (lo:=1786448976) (mid:=1786453948) (hi:=1786458865) (u:=4972) (v:=4917) delta148 delta149 (c148 h0 h1) (c150 h0 h1) (by decide) (by decide)
theorem c151 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820610560=1786463938 :=
  positive_midpoint (a:=41820487680) (b:=41820610560) (c:=41820733440) (lo:=1786458865) (mid:=1786463938) (hi:=1786469079) (u:=5073) (v:=5141) delta150 delta151 (c150 h0 h1) (c152 h0 h1) (by decide) (by decide)
theorem c156 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821224960=1786489274 :=
  positive_midpoint (a:=41820733440) (b:=41821224960) (c:=41821716480) (lo:=1786469079) (mid:=1786489274) (hi:=1786509225) (u:=20195) (v:=19951) b152_156 b156_160 (c152 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c154 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820979200=1786479210 :=
  positive_midpoint (a:=41820733440) (b:=41820979200) (c:=41821224960) (lo:=1786469079) (mid:=1786479210) (hi:=1786489274) (u:=10131) (v:=10064) b152_154 b154_156 (c152 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c153 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41820856320=1786474181 :=
  positive_midpoint (a:=41820733440) (b:=41820856320) (c:=41820979200) (lo:=1786469079) (mid:=1786474181) (hi:=1786479210) (u:=5102) (v:=5029) delta152 delta153 (c152 h0 h1) (c154 h0 h1) (by decide) (by decide)
theorem c155 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821102080=1786484256 :=
  positive_midpoint (a:=41820979200) (b:=41821102080) (c:=41821224960) (lo:=1786479210) (mid:=1786484256) (hi:=1786489274) (u:=5046) (v:=5018) delta154 delta155 (c154 h0 h1) (c156 h0 h1) (by decide) (by decide)
theorem c158 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821470720=1786499193 :=
  positive_midpoint (a:=41821224960) (b:=41821470720) (c:=41821716480) (lo:=1786489274) (mid:=1786499193) (hi:=1786509225) (u:=9919) (v:=10032) b156_158 b158_160 (c156 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c157 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821347840=1786494255 :=
  positive_midpoint (a:=41821224960) (b:=41821347840) (c:=41821470720) (lo:=1786489274) (mid:=1786494255) (hi:=1786499193) (u:=4981) (v:=4938) delta156 delta157 (c156 h0 h1) (c158 h0 h1) (by decide) (by decide)
theorem c159 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821593600=1786504253 :=
  positive_midpoint (a:=41821470720) (b:=41821593600) (c:=41821716480) (lo:=1786499193) (mid:=1786504253) (hi:=1786509225) (u:=5060) (v:=4972) delta158 delta159 (c158 h0 h1) (c160 h0 h1) (by decide) (by decide)
theorem c176 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823682560=1786589579 :=
  positive_midpoint (a:=41821716480) (b:=41823682560) (c:=41825648640) (lo:=1786509225) (mid:=1786589579) (hi:=1786669986) (u:=80354) (v:=80407) b160_176 b176_192 (c160 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c168 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822699520=1786549386 :=
  positive_midpoint (a:=41821716480) (b:=41822699520) (c:=41823682560) (lo:=1786509225) (mid:=1786549386) (hi:=1786589579) (u:=40161) (v:=40193) b160_168 b168_176 (c160 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c164 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822208000=1786529326 :=
  positive_midpoint (a:=41821716480) (b:=41822208000) (c:=41822699520) (lo:=1786509225) (mid:=1786529326) (hi:=1786549386) (u:=20101) (v:=20060) b160_164 b164_168 (c160 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c162 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821962240=1786519277 :=
  positive_midpoint (a:=41821716480) (b:=41821962240) (c:=41822208000) (lo:=1786509225) (mid:=1786519277) (hi:=1786529326) (u:=10052) (v:=10049) b160_162 b162_164 (c160 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c161 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41821839360=1786514283 :=
  positive_midpoint (a:=41821716480) (b:=41821839360) (c:=41821962240) (lo:=1786509225) (mid:=1786514283) (hi:=1786519277) (u:=5058) (v:=4994) delta160 delta161 (c160 h0 h1) (c162 h0 h1) (by decide) (by decide)
theorem c163 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822085120=1786524281 :=
  positive_midpoint (a:=41821962240) (b:=41822085120) (c:=41822208000) (lo:=1786519277) (mid:=1786524281) (hi:=1786529326) (u:=5004) (v:=5045) delta162 delta163 (c162 h0 h1) (c164 h0 h1) (by decide) (by decide)
theorem c166 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822453760=1786539401 :=
  positive_midpoint (a:=41822208000) (b:=41822453760) (c:=41822699520) (lo:=1786529326) (mid:=1786539401) (hi:=1786549386) (u:=10075) (v:=9985) b164_166 b166_168 (c164 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c165 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822330880=1786534355 :=
  positive_midpoint (a:=41822208000) (b:=41822330880) (c:=41822453760) (lo:=1786529326) (mid:=1786534355) (hi:=1786539401) (u:=5029) (v:=5046) delta164 delta165 (c164 h0 h1) (c166 h0 h1) (by decide) (by decide)
theorem c167 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822576640=1786544297 :=
  positive_midpoint (a:=41822453760) (b:=41822576640) (c:=41822699520) (lo:=1786539401) (mid:=1786544297) (hi:=1786549386) (u:=4896) (v:=5089) delta166 delta167 (c166 h0 h1) (c168 h0 h1) (by decide) (by decide)
theorem c172 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823191040=1786569440 :=
  positive_midpoint (a:=41822699520) (b:=41823191040) (c:=41823682560) (lo:=1786549386) (mid:=1786569440) (hi:=1786589579) (u:=20054) (v:=20139) b168_172 b172_176 (c168 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c170 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822945280=1786559415 :=
  positive_midpoint (a:=41822699520) (b:=41822945280) (c:=41823191040) (lo:=1786549386) (mid:=1786559415) (hi:=1786569440) (u:=10029) (v:=10025) b168_170 b170_172 (c168 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c169 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41822822400=1786554390 :=
  positive_midpoint (a:=41822699520) (b:=41822822400) (c:=41822945280) (lo:=1786549386) (mid:=1786554390) (hi:=1786559415) (u:=5004) (v:=5025) delta168 delta169 (c168 h0 h1) (c170 h0 h1) (by decide) (by decide)
theorem c171 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823068160=1786564403 :=
  positive_midpoint (a:=41822945280) (b:=41823068160) (c:=41823191040) (lo:=1786559415) (mid:=1786564403) (hi:=1786569440) (u:=4988) (v:=5037) delta170 delta171 (c170 h0 h1) (c172 h0 h1) (by decide) (by decide)
theorem c174 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823436800=1786579455 :=
  positive_midpoint (a:=41823191040) (b:=41823436800) (c:=41823682560) (lo:=1786569440) (mid:=1786579455) (hi:=1786589579) (u:=10015) (v:=10124) b172_174 b174_176 (c172 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c173 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823313920=1786574418 :=
  positive_midpoint (a:=41823191040) (b:=41823313920) (c:=41823436800) (lo:=1786569440) (mid:=1786574418) (hi:=1786579455) (u:=4978) (v:=5037) delta172 delta173 (c172 h0 h1) (c174 h0 h1) (by decide) (by decide)
theorem c175 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823559680=1786584574 :=
  positive_midpoint (a:=41823436800) (b:=41823559680) (c:=41823682560) (lo:=1786579455) (mid:=1786584574) (hi:=1786589579) (u:=5119) (v:=5005) delta174 delta175 (c174 h0 h1) (c176 h0 h1) (by decide) (by decide)
theorem c184 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824665600=1786629790 :=
  positive_midpoint (a:=41823682560) (b:=41824665600) (c:=41825648640) (lo:=1786589579) (mid:=1786629790) (hi:=1786669986) (u:=40211) (v:=40196) b176_184 b184_192 (c176 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c180 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824174080=1786609746 :=
  positive_midpoint (a:=41823682560) (b:=41824174080) (c:=41824665600) (lo:=1786589579) (mid:=1786609746) (hi:=1786629790) (u:=20167) (v:=20044) b176_180 b180_184 (c176 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c178 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823928320=1786599729 :=
  positive_midpoint (a:=41823682560) (b:=41823928320) (c:=41824174080) (lo:=1786589579) (mid:=1786599729) (hi:=1786609746) (u:=10150) (v:=10017) b176_178 b178_180 (c176 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c177 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41823805440=1786594666 :=
  positive_midpoint (a:=41823682560) (b:=41823805440) (c:=41823928320) (lo:=1786589579) (mid:=1786594666) (hi:=1786599729) (u:=5087) (v:=5063) delta176 delta177 (c176 h0 h1) (c178 h0 h1) (by decide) (by decide)
theorem c179 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824051200=1786604771 :=
  positive_midpoint (a:=41823928320) (b:=41824051200) (c:=41824174080) (lo:=1786599729) (mid:=1786604771) (hi:=1786609746) (u:=5042) (v:=4975) delta178 delta179 (c178 h0 h1) (c180 h0 h1) (by decide) (by decide)
theorem c182 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824419840=1786619777 :=
  positive_midpoint (a:=41824174080) (b:=41824419840) (c:=41824665600) (lo:=1786609746) (mid:=1786619777) (hi:=1786629790) (u:=10031) (v:=10013) b180_182 b182_184 (c180 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c181 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824296960=1786614790 :=
  positive_midpoint (a:=41824174080) (b:=41824296960) (c:=41824419840) (lo:=1786609746) (mid:=1786614790) (hi:=1786619777) (u:=5044) (v:=4987) delta180 delta181 (c180 h0 h1) (c182 h0 h1) (by decide) (by decide)
theorem c183 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824542720=1786624788 :=
  positive_midpoint (a:=41824419840) (b:=41824542720) (c:=41824665600) (lo:=1786619777) (mid:=1786624788) (hi:=1786629790) (u:=5011) (v:=5002) delta182 delta183 (c182 h0 h1) (c184 h0 h1) (by decide) (by decide)
theorem c188 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825157120=1786649803 :=
  positive_midpoint (a:=41824665600) (b:=41825157120) (c:=41825648640) (lo:=1786629790) (mid:=1786649803) (hi:=1786669986) (u:=20013) (v:=20183) b184_188 b188_192 (c184 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c186 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824911360=1786639783 :=
  positive_midpoint (a:=41824665600) (b:=41824911360) (c:=41825157120) (lo:=1786629790) (mid:=1786639783) (hi:=1786649803) (u:=9993) (v:=10020) b184_186 b186_188 (c184 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c185 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41824788480=1786634771 :=
  positive_midpoint (a:=41824665600) (b:=41824788480) (c:=41824911360) (lo:=1786629790) (mid:=1786634771) (hi:=1786639783) (u:=4981) (v:=5012) delta184 delta185 (c184 h0 h1) (c186 h0 h1) (by decide) (by decide)
theorem c187 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825034240=1786644771 :=
  positive_midpoint (a:=41824911360) (b:=41825034240) (c:=41825157120) (lo:=1786639783) (mid:=1786644771) (hi:=1786649803) (u:=4988) (v:=5032) delta186 delta187 (c186 h0 h1) (c188 h0 h1) (by decide) (by decide)
theorem c190 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825402880=1786659919 :=
  positive_midpoint (a:=41825157120) (b:=41825402880) (c:=41825648640) (lo:=1786649803) (mid:=1786659919) (hi:=1786669986) (u:=10116) (v:=10067) b188_190 b190_192 (c188 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem c189 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825280000=1786654899 :=
  positive_midpoint (a:=41825157120) (b:=41825280000) (c:=41825402880) (lo:=1786649803) (mid:=1786654899) (hi:=1786659919) (u:=5096) (v:=5020) delta188 delta189 (c188 h0 h1) (c190 h0 h1) (by decide) (by decide)
theorem c191 (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : Nat.count Nat.Prime 41825525760=1786664974 :=
  positive_midpoint (a:=41825402880) (b:=41825525760) (c:=41825648640) (lo:=1786659919) (mid:=1786664974) (hi:=1786669986) (u:=5055) (v:=5012) delta190 delta191 (c190 h0 h1) (c192 h0 h1) (by decide) (by decide)
theorem rank239119FromCounts (h0 : Nat.count Nat.Prime 41802915840=1785740913) (h1 : Nat.count Nat.Prime 42306232320=1806317230) : (41820181583:ℕ).primeCounting=1786446475 := c147 h0 h1
end ConfirmedCensus41802915840To42306232320
