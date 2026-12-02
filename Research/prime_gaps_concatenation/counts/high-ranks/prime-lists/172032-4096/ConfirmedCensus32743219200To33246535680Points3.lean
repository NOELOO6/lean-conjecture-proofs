module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus32743219200To33246535680Boundaries
import ConfirmedCensus32743219200To33246535680Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus32743219200To33246535680
theorem c224 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768778240=1414565916 :=
  positive_midpoint (a:=32764846080) (b:=32768778240) (c:=32772464640) (lo:=1414403483) (mid:=1414565916) (hi:=1414717651) (u:=162433) (v:=151735) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766812160=1414484665 :=
  positive_midpoint (a:=32764846080) (b:=32766812160) (c:=32768778240) (lo:=1414403483) (mid:=1414484665) (hi:=1414565916) (u:=81182) (v:=81251) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765829120=1414444099 :=
  positive_midpoint (a:=32764846080) (b:=32765829120) (c:=32766812160) (lo:=1414403483) (mid:=1414444099) (hi:=1414484665) (u:=40616) (v:=40566) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765337600=1414423876 :=
  positive_midpoint (a:=32764846080) (b:=32765337600) (c:=32765829120) (lo:=1414403483) (mid:=1414423876) (hi:=1414444099) (u:=20393) (v:=20223) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765091840=1414413699 :=
  positive_midpoint (a:=32764846080) (b:=32765091840) (c:=32765337600) (lo:=1414403483) (mid:=1414413699) (hi:=1414423876) (u:=10216) (v:=10177) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32764968960=1414408589 :=
  positive_midpoint (a:=32764846080) (b:=32764968960) (c:=32765091840) (lo:=1414403483) (mid:=1414408589) (hi:=1414413699) (u:=5106) (v:=5110) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765214720=1414418779 :=
  positive_midpoint (a:=32765091840) (b:=32765214720) (c:=32765337600) (lo:=1414413699) (mid:=1414418779) (hi:=1414423876) (u:=5080) (v:=5097) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765583360=1414434026 :=
  positive_midpoint (a:=32765337600) (b:=32765583360) (c:=32765829120) (lo:=1414423876) (mid:=1414434026) (hi:=1414444099) (u:=10150) (v:=10073) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765460480=1414428959 :=
  positive_midpoint (a:=32765337600) (b:=32765460480) (c:=32765583360) (lo:=1414423876) (mid:=1414428959) (hi:=1414434026) (u:=5083) (v:=5067) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765706240=1414439071 :=
  positive_midpoint (a:=32765583360) (b:=32765706240) (c:=32765829120) (lo:=1414434026) (mid:=1414439071) (hi:=1414444099) (u:=5045) (v:=5028) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766320640=1414464405 :=
  positive_midpoint (a:=32765829120) (b:=32766320640) (c:=32766812160) (lo:=1414444099) (mid:=1414464405) (hi:=1414484665) (u:=20306) (v:=20260) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766074880=1414454206 :=
  positive_midpoint (a:=32765829120) (b:=32766074880) (c:=32766320640) (lo:=1414444099) (mid:=1414454206) (hi:=1414464405) (u:=10107) (v:=10199) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32765952000=1414449170 :=
  positive_midpoint (a:=32765829120) (b:=32765952000) (c:=32766074880) (lo:=1414444099) (mid:=1414449170) (hi:=1414454206) (u:=5071) (v:=5036) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766197760=1414459380 :=
  positive_midpoint (a:=32766074880) (b:=32766197760) (c:=32766320640) (lo:=1414454206) (mid:=1414459380) (hi:=1414464405) (u:=5174) (v:=5025) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766566400=1414474499 :=
  positive_midpoint (a:=32766320640) (b:=32766566400) (c:=32766812160) (lo:=1414464405) (mid:=1414474499) (hi:=1414484665) (u:=10094) (v:=10166) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766443520=1414469465 :=
  positive_midpoint (a:=32766320640) (b:=32766443520) (c:=32766566400) (lo:=1414464405) (mid:=1414469465) (hi:=1414474499) (u:=5060) (v:=5034) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766689280=1414479595 :=
  positive_midpoint (a:=32766566400) (b:=32766689280) (c:=32766812160) (lo:=1414474499) (mid:=1414479595) (hi:=1414484665) (u:=5096) (v:=5070) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767795200=1414525254 :=
  positive_midpoint (a:=32766812160) (b:=32767795200) (c:=32768778240) (lo:=1414484665) (mid:=1414525254) (hi:=1414565916) (u:=40589) (v:=40662) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767303680=1414505032 :=
  positive_midpoint (a:=32766812160) (b:=32767303680) (c:=32767795200) (lo:=1414484665) (mid:=1414505032) (hi:=1414525254) (u:=20367) (v:=20222) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767057920=1414494850 :=
  positive_midpoint (a:=32766812160) (b:=32767057920) (c:=32767303680) (lo:=1414484665) (mid:=1414494850) (hi:=1414505032) (u:=10185) (v:=10182) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32766935040=1414489718 :=
  positive_midpoint (a:=32766812160) (b:=32766935040) (c:=32767057920) (lo:=1414484665) (mid:=1414489718) (hi:=1414494850) (u:=5053) (v:=5132) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767180800=1414499929 :=
  positive_midpoint (a:=32767057920) (b:=32767180800) (c:=32767303680) (lo:=1414494850) (mid:=1414499929) (hi:=1414505032) (u:=5079) (v:=5103) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767549440=1414515137 :=
  positive_midpoint (a:=32767303680) (b:=32767549440) (c:=32767795200) (lo:=1414505032) (mid:=1414515137) (hi:=1414525254) (u:=10105) (v:=10117) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767426560=1414510005 :=
  positive_midpoint (a:=32767303680) (b:=32767426560) (c:=32767549440) (lo:=1414505032) (mid:=1414510005) (hi:=1414515137) (u:=4973) (v:=5132) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767672320=1414520255 :=
  positive_midpoint (a:=32767549440) (b:=32767672320) (c:=32767795200) (lo:=1414515137) (mid:=1414520255) (hi:=1414525254) (u:=5118) (v:=4999) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768286720=1414545599 :=
  positive_midpoint (a:=32767795200) (b:=32768286720) (c:=32768778240) (lo:=1414525254) (mid:=1414545599) (hi:=1414565916) (u:=20345) (v:=20317) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768040960=1414535494 :=
  positive_midpoint (a:=32767795200) (b:=32768040960) (c:=32768286720) (lo:=1414525254) (mid:=1414535494) (hi:=1414545599) (u:=10240) (v:=10105) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32767918080=1414530344 :=
  positive_midpoint (a:=32767795200) (b:=32767918080) (c:=32768040960) (lo:=1414525254) (mid:=1414530344) (hi:=1414535494) (u:=5090) (v:=5150) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768163840=1414540573 :=
  positive_midpoint (a:=32768040960) (b:=32768163840) (c:=32768286720) (lo:=1414535494) (mid:=1414540573) (hi:=1414545599) (u:=5079) (v:=5026) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768532480=1414555770 :=
  positive_midpoint (a:=32768286720) (b:=32768532480) (c:=32768778240) (lo:=1414545599) (mid:=1414555770) (hi:=1414565916) (u:=10171) (v:=10146) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768409600=1414550652 :=
  positive_midpoint (a:=32768286720) (b:=32768409600) (c:=32768532480) (lo:=1414545599) (mid:=1414550652) (hi:=1414555770) (u:=5053) (v:=5118) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768655360=1414560877 :=
  positive_midpoint (a:=32768532480) (b:=32768655360) (c:=32768778240) (lo:=1414555770) (mid:=1414560877) (hi:=1414565916) (u:=5107) (v:=5039) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770744320=1414646989 :=
  positive_midpoint (a:=32768778240) (b:=32770744320) (c:=32772464640) (lo:=1414565916) (mid:=1414646989) (hi:=1414717651) (u:=81073) (v:=70662) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769761280=1414606270 :=
  positive_midpoint (a:=32768778240) (b:=32769761280) (c:=32770744320) (lo:=1414565916) (mid:=1414606270) (hi:=1414646989) (u:=40354) (v:=40719) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769269760=1414585997 :=
  positive_midpoint (a:=32768778240) (b:=32769269760) (c:=32769761280) (lo:=1414565916) (mid:=1414585997) (hi:=1414606270) (u:=20081) (v:=20273) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769024000=1414575926 :=
  positive_midpoint (a:=32768778240) (b:=32769024000) (c:=32769269760) (lo:=1414565916) (mid:=1414575926) (hi:=1414585997) (u:=10010) (v:=10071) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32768901120=1414570927 :=
  positive_midpoint (a:=32768778240) (b:=32768901120) (c:=32769024000) (lo:=1414565916) (mid:=1414570927) (hi:=1414575926) (u:=5011) (v:=4999) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769146880=1414580947 :=
  positive_midpoint (a:=32769024000) (b:=32769146880) (c:=32769269760) (lo:=1414575926) (mid:=1414580947) (hi:=1414585997) (u:=5021) (v:=5050) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769515520=1414596035 :=
  positive_midpoint (a:=32769269760) (b:=32769515520) (c:=32769761280) (lo:=1414585997) (mid:=1414596035) (hi:=1414606270) (u:=10038) (v:=10235) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769392640=1414590999 :=
  positive_midpoint (a:=32769269760) (b:=32769392640) (c:=32769515520) (lo:=1414585997) (mid:=1414590999) (hi:=1414596035) (u:=5002) (v:=5036) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769638400=1414601123 :=
  positive_midpoint (a:=32769515520) (b:=32769638400) (c:=32769761280) (lo:=1414596035) (mid:=1414601123) (hi:=1414606270) (u:=5088) (v:=5147) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770252800=1414626614 :=
  positive_midpoint (a:=32769761280) (b:=32770252800) (c:=32770744320) (lo:=1414606270) (mid:=1414626614) (hi:=1414646989) (u:=20344) (v:=20375) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770007040=1414616551 :=
  positive_midpoint (a:=32769761280) (b:=32770007040) (c:=32770252800) (lo:=1414606270) (mid:=1414616551) (hi:=1414626614) (u:=10281) (v:=10063) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32769884160=1414611405 :=
  positive_midpoint (a:=32769761280) (b:=32769884160) (c:=32770007040) (lo:=1414606270) (mid:=1414611405) (hi:=1414616551) (u:=5135) (v:=5146) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770129920=1414621539 :=
  positive_midpoint (a:=32770007040) (b:=32770129920) (c:=32770252800) (lo:=1414616551) (mid:=1414621539) (hi:=1414626614) (u:=4988) (v:=5075) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770498560=1414636775 :=
  positive_midpoint (a:=32770252800) (b:=32770498560) (c:=32770744320) (lo:=1414626614) (mid:=1414636775) (hi:=1414646989) (u:=10161) (v:=10214) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770375680=1414631651 :=
  positive_midpoint (a:=32770252800) (b:=32770375680) (c:=32770498560) (lo:=1414626614) (mid:=1414631651) (hi:=1414636775) (u:=5037) (v:=5124) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770621440=1414641886 :=
  positive_midpoint (a:=32770498560) (b:=32770621440) (c:=32770744320) (lo:=1414636775) (mid:=1414641886) (hi:=1414646989) (u:=5111) (v:=5103) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771520239=1414678833 :=
  positive_midpoint (a:=32770744320) (b:=32771520239) (c:=32772464640) (lo:=1414646989) (mid:=1414678833) (hi:=1414717651) (u:=31844) (v:=38818) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771112960=1414662057 :=
  positive_midpoint (a:=32770744320) (b:=32771112960) (c:=32771520239) (lo:=1414646989) (mid:=1414662057) (hi:=1414678833) (u:=15068) (v:=16776) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770990080=1414656987 :=
  positive_midpoint (a:=32770744320) (b:=32770990080) (c:=32771112960) (lo:=1414646989) (mid:=1414656987) (hi:=1414662057) (u:=9998) (v:=5070) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32770867200=1414651989 :=
  positive_midpoint (a:=32770744320) (b:=32770867200) (c:=32770990080) (lo:=1414646989) (mid:=1414651989) (hi:=1414656987) (u:=5000) (v:=4998) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771090655=1414661127 :=
  positive_midpoint (a:=32770990080) (b:=32771090655) (c:=32771112960) (lo:=1414656987) (mid:=1414661127) (hi:=1414662057) (u:=4140) (v:=930) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771358720=1414672096 :=
  positive_midpoint (a:=32771112960) (b:=32771358720) (c:=32771520239) (lo:=1414662057) (mid:=1414672096) (hi:=1414678833) (u:=10039) (v:=6737) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771235840=1414667052 :=
  positive_midpoint (a:=32771112960) (b:=32771235840) (c:=32771358720) (lo:=1414662057) (mid:=1414667052) (hi:=1414672096) (u:=4995) (v:=5044) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771481600=1414677213 :=
  positive_midpoint (a:=32771358720) (b:=32771481600) (c:=32771520239) (lo:=1414672096) (mid:=1414677213) (hi:=1414678833) (u:=5117) (v:=1620) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771973120=1414697444 :=
  positive_midpoint (a:=32771520239) (b:=32771973120) (c:=32772464640) (lo:=1414678833) (mid:=1414697444) (hi:=1414717651) (u:=18611) (v:=20207) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771727360=1414687343 :=
  positive_midpoint (a:=32771520239) (b:=32771727360) (c:=32771973120) (lo:=1414678833) (mid:=1414687343) (hi:=1414697444) (u:=8510) (v:=10101) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771604480=1414682291 :=
  positive_midpoint (a:=32771520239) (b:=32771604480) (c:=32771727360) (lo:=1414678833) (mid:=1414682291) (hi:=1414687343) (u:=3458) (v:=5052) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32771850240=1414692420 :=
  positive_midpoint (a:=32771727360) (b:=32771850240) (c:=32771973120) (lo:=1414687343) (mid:=1414692420) (hi:=1414697444) (u:=5077) (v:=5024) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32772218880=1414707557 :=
  positive_midpoint (a:=32771973120) (b:=32772218880) (c:=32772464640) (lo:=1414697444) (mid:=1414707557) (hi:=1414717651) (u:=10113) (v:=10094) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32772096000=1414702482 :=
  positive_midpoint (a:=32771973120) (b:=32772096000) (c:=32772218880) (lo:=1414697444) (mid:=1414702482) (hi:=1414707557) (u:=5038) (v:=5075) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : Nat.count Nat.Prime 32772341760=1414712565 :=
  positive_midpoint (a:=32772218880) (b:=32772341760) (c:=32772464640) (lo:=1414707557) (mid:=1414712565) (hi:=1414717651) (u:=5008) (v:=5086) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank305147FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32771090654:ℕ).primeCounting=1414661127 := c243 h0 h1
theorem rank305143FromCounts (h0 : Nat.count Nat.Prime 32743219200=1413509260) (h1 : Nat.count Nat.Prime 33246535680=1434292890) : (32771520238:ℕ).primeCounting=1414678833 := c248 h0 h1
end ConfirmedCensus32743219200To33246535680
