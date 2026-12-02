module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17140408320To17643724800Boundaries
import ConfirmedCensus17140408320To17643724800Bounds15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17140408320To17643724800
theorem c992 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232691200=765180234 :=
  positive_midpoint (a:=17229987840) (b:=17232691200) (c:=17235822244) (lo:=765065876) (mid:=765180234) (hi:=765313092) (u:=114358) (v:=132858) b960_992 b992_1024 (c960 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c976 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231216640=765118098 :=
  positive_midpoint (a:=17229987840) (b:=17231216640) (c:=17232691200) (lo:=765065876) (mid:=765118098) (hi:=765180234) (u:=52222) (v:=62136) b960_976 b976_992 (c960 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c968 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230602240=765092059 :=
  positive_midpoint (a:=17229987840) (b:=17230602240) (c:=17231216640) (lo:=765065876) (mid:=765092059) (hi:=765118098) (u:=26183) (v:=26039) b960_968 b968_976 (c960 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c964 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230233600=765076242 :=
  positive_midpoint (a:=17229987840) (b:=17230233600) (c:=17230602240) (lo:=765065876) (mid:=765076242) (hi:=765092059) (u:=10366) (v:=15817) b960_964 b964_968 (c960 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c962 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230110720=765071150 :=
  positive_midpoint (a:=17229987840) (b:=17230110720) (c:=17230233600) (lo:=765065876) (mid:=765071150) (hi:=765076242) (u:=5274) (v:=5092) b960_962 b962_964 (c960 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c961 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230060943=765069032 :=
  positive_midpoint (a:=17229987840) (b:=17230060943) (c:=17230110720) (lo:=765065876) (mid:=765069032) (hi:=765071150) (u:=3156) (v:=2118) delta960 delta961 (c960 h0 h1) (c962 h0 h1) (by decide) (by decide)
theorem c963 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230120318=765071541 :=
  positive_midpoint (a:=17230110720) (b:=17230120318) (c:=17230233600) (lo:=765071150) (mid:=765071541) (hi:=765076242) (u:=391) (v:=4701) delta962 delta963 (c962 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c966 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230356480=765081489 :=
  positive_midpoint (a:=17230233600) (b:=17230356480) (c:=17230602240) (lo:=765076242) (mid:=765081489) (hi:=765092059) (u:=5247) (v:=10570) b964_966 b966_968 (c964 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c965 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230298446=765079016 :=
  positive_midpoint (a:=17230233600) (b:=17230298446) (c:=17230356480) (lo:=765076242) (mid:=765079016) (hi:=765081489) (u:=2774) (v:=2473) delta964 delta965 (c964 h0 h1) (c966 h0 h1) (by decide) (by decide)
theorem c967 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230479360=765086782 :=
  positive_midpoint (a:=17230356480) (b:=17230479360) (c:=17230602240) (lo:=765081489) (mid:=765086782) (hi:=765092059) (u:=5293) (v:=5277) delta966 delta967 (c966 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c972 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230848000=765102457 :=
  positive_midpoint (a:=17230602240) (b:=17230848000) (c:=17231216640) (lo:=765092059) (mid:=765102457) (hi:=765118098) (u:=10398) (v:=15641) b968_972 b972_976 (c968 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c970 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230725120=765097245 :=
  positive_midpoint (a:=17230602240) (b:=17230725120) (c:=17230848000) (lo:=765092059) (mid:=765097245) (hi:=765102457) (u:=5186) (v:=5212) b968_970 b970_972 (c968 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c969 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230654714=765094273 :=
  positive_midpoint (a:=17230602240) (b:=17230654714) (c:=17230725120) (lo:=765092059) (mid:=765094273) (hi:=765097245) (u:=2214) (v:=2972) delta968 delta969 (c968 h0 h1) (c970 h0 h1) (by decide) (by decide)
theorem c971 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230773473=765099265 :=
  positive_midpoint (a:=17230725120) (b:=17230773473) (c:=17230848000) (lo:=765097245) (mid:=765099265) (hi:=765102457) (u:=2020) (v:=3192) delta970 delta971 (c970 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c974 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231093760=765112910 :=
  positive_midpoint (a:=17230848000) (b:=17231093760) (c:=17231216640) (lo:=765102457) (mid:=765112910) (hi:=765118098) (u:=10453) (v:=5188) b972_974 b974_976 (c972 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c973 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17230970880=765107685 :=
  positive_midpoint (a:=17230848000) (b:=17230970880) (c:=17231093760) (lo:=765102457) (mid:=765107685) (hi:=765112910) (u:=5228) (v:=5225) delta972 delta973 (c972 h0 h1) (c974 h0 h1) (by decide) (by decide)
theorem c975 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231189142=765116940 :=
  positive_midpoint (a:=17231093760) (b:=17231189142) (c:=17231216640) (lo:=765112910) (mid:=765116940) (hi:=765118098) (u:=4030) (v:=1158) delta974 delta975 (c974 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c984 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231953920=765149163 :=
  positive_midpoint (a:=17231216640) (b:=17231953920) (c:=17232691200) (lo:=765118098) (mid:=765149163) (hi:=765180234) (u:=31065) (v:=31071) b976_984 b984_992 (c976 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c980 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231545446=765131926 :=
  positive_midpoint (a:=17231216640) (b:=17231545446) (c:=17231953920) (lo:=765118098) (mid:=765131926) (hi:=765149163) (u:=13828) (v:=17237) b976_980 b980_984 (c976 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c978 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231339520=765123296 :=
  positive_midpoint (a:=17231216640) (b:=17231339520) (c:=17231545446) (lo:=765118098) (mid:=765123296) (hi:=765131926) (u:=5198) (v:=8630) b976_978 b978_980 (c976 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c977 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231307908=765121933 :=
  positive_midpoint (a:=17231216640) (b:=17231307908) (c:=17231339520) (lo:=765118098) (mid:=765121933) (hi:=765123296) (u:=3835) (v:=1363) delta976 delta977 (c976 h0 h1) (c978 h0 h1) (by decide) (by decide)
theorem c979 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231462400=765128506 :=
  positive_midpoint (a:=17231339520) (b:=17231462400) (c:=17231545446) (lo:=765123296) (mid:=765128506) (hi:=765131926) (u:=5210) (v:=3420) delta978 delta979 (c978 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c982 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231708160=765138830 :=
  positive_midpoint (a:=17231545446) (b:=17231708160) (c:=17231953920) (lo:=765131926) (mid:=765138830) (hi:=765149163) (u:=6904) (v:=10333) b980_982 b982_984 (c980 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c981 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231585280=765133629 :=
  positive_midpoint (a:=17231545446) (b:=17231585280) (c:=17231708160) (lo:=765131926) (mid:=765133629) (hi:=765138830) (u:=1703) (v:=5201) delta980 delta981 (c980 h0 h1) (c982 h0 h1) (by decide) (by decide)
theorem c983 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17231831040=765143964 :=
  positive_midpoint (a:=17231708160) (b:=17231831040) (c:=17231953920) (lo:=765138830) (mid:=765143964) (hi:=765149163) (u:=5134) (v:=5199) delta982 delta983 (c982 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c988 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232376879=765167032 :=
  positive_midpoint (a:=17231953920) (b:=17232376879) (c:=17232691200) (lo:=765149163) (mid:=765167032) (hi:=765180234) (u:=17869) (v:=13202) b984_988 b988_992 (c984 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c986 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232199680=765159551 :=
  positive_midpoint (a:=17231953920) (b:=17232199680) (c:=17232376879) (lo:=765149163) (mid:=765159551) (hi:=765167032) (u:=10388) (v:=7481) b984_986 b986_988 (c984 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c985 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232076800=765154308 :=
  positive_midpoint (a:=17231953920) (b:=17232076800) (c:=17232199680) (lo:=765149163) (mid:=765154308) (hi:=765159551) (u:=5145) (v:=5243) delta984 delta985 (c984 h0 h1) (c986 h0 h1) (by decide) (by decide)
theorem c987 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232322560=765164762 :=
  positive_midpoint (a:=17232199680) (b:=17232322560) (c:=17232376879) (lo:=765159551) (mid:=765164762) (hi:=765167032) (u:=5211) (v:=2270) delta986 delta987 (c986 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c990 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232445440=765169894 :=
  positive_midpoint (a:=17232376879) (b:=17232445440) (c:=17232691200) (lo:=765167032) (mid:=765169894) (hi:=765180234) (u:=2862) (v:=10340) b988_990 b990_992 (c988 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c989 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232436271=765169510 :=
  positive_midpoint (a:=17232376879) (b:=17232436271) (c:=17232445440) (lo:=765167032) (mid:=765169510) (hi:=765169894) (u:=2478) (v:=384) delta988 delta989 (c988 h0 h1) (c990 h0 h1) (by decide) (by decide)
theorem c991 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232568320=765175075 :=
  positive_midpoint (a:=17232445440) (b:=17232568320) (c:=17232691200) (lo:=765169894) (mid:=765175075) (hi:=765180234) (u:=5181) (v:=5159) delta990 delta991 (c990 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c1008 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234411520=765253325 :=
  positive_midpoint (a:=17232691200) (b:=17234411520) (c:=17235822244) (lo:=765180234) (mid:=765253325) (hi:=765313092) (u:=73091) (v:=59767) b992_1008 b1008_1024 (c992 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1000 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233551360=765216728 :=
  positive_midpoint (a:=17232691200) (b:=17233551360) (c:=17234411520) (lo:=765180234) (mid:=765216728) (hi:=765253325) (u:=36494) (v:=36597) b992_1000 b1000_1008 (c992 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c996 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233059840=765195938 :=
  positive_midpoint (a:=17232691200) (b:=17233059840) (c:=17233551360) (lo:=765180234) (mid:=765195938) (hi:=765216728) (u:=15704) (v:=20790) b992_996 b996_1000 (c992 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c994 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232814080=765185487 :=
  positive_midpoint (a:=17232691200) (b:=17232814080) (c:=17233059840) (lo:=765180234) (mid:=765185487) (hi:=765195938) (u:=5253) (v:=10451) b992_994 b994_996 (c992 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c993 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232733233=765182016 :=
  positive_midpoint (a:=17232691200) (b:=17232733233) (c:=17232814080) (lo:=765180234) (mid:=765182016) (hi:=765185487) (u:=1782) (v:=3471) delta992 delta993 (c992 h0 h1) (c994 h0 h1) (by decide) (by decide)
theorem c995 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17232936960=765190719 :=
  positive_midpoint (a:=17232814080) (b:=17232936960) (c:=17233059840) (lo:=765185487) (mid:=765190719) (hi:=765195938) (u:=5232) (v:=5219) delta994 delta995 (c994 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c998 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233305600=765206315 :=
  positive_midpoint (a:=17233059840) (b:=17233305600) (c:=17233551360) (lo:=765195938) (mid:=765206315) (hi:=765216728) (u:=10377) (v:=10413) b996_998 b998_1000 (c996 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c997 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233182720=765201153 :=
  positive_midpoint (a:=17233059840) (b:=17233182720) (c:=17233305600) (lo:=765195938) (mid:=765201153) (hi:=765206315) (u:=5215) (v:=5162) delta996 delta997 (c996 h0 h1) (c998 h0 h1) (by decide) (by decide)
theorem c999 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233428480=765211565 :=
  positive_midpoint (a:=17233305600) (b:=17233428480) (c:=17233551360) (lo:=765206315) (mid:=765211565) (hi:=765216728) (u:=5250) (v:=5163) delta998 delta999 (c998 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c1004 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233920000=765232404 :=
  positive_midpoint (a:=17233551360) (b:=17233920000) (c:=17234411520) (lo:=765216728) (mid:=765232404) (hi:=765253325) (u:=15676) (v:=20921) b1000_1004 b1004_1008 (c1000 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1002 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233683580=765222310 :=
  positive_midpoint (a:=17233551360) (b:=17233683580) (c:=17233920000) (lo:=765216728) (mid:=765222310) (hi:=765232404) (u:=5582) (v:=10094) b1000_1002 b1002_1004 (c1000 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1001 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233674240=765221909 :=
  positive_midpoint (a:=17233551360) (b:=17233674240) (c:=17233683580) (lo:=765216728) (mid:=765221909) (hi:=765222310) (u:=5181) (v:=401) delta1000 delta1001 (c1000 h0 h1) (c1002 h0 h1) (by decide) (by decide)
theorem c1003 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17233797120=765227132 :=
  positive_midpoint (a:=17233683580) (b:=17233797120) (c:=17233920000) (lo:=765222310) (mid:=765227132) (hi:=765232404) (u:=4822) (v:=5272) delta1002 delta1003 (c1002 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1006 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234165760=765242836 :=
  positive_midpoint (a:=17233920000) (b:=17234165760) (c:=17234411520) (lo:=765232404) (mid:=765242836) (hi:=765253325) (u:=10432) (v:=10489) b1004_1006 b1006_1008 (c1004 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1005 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234042880=765237601 :=
  positive_midpoint (a:=17233920000) (b:=17234042880) (c:=17234165760) (lo:=765232404) (mid:=765237601) (hi:=765242836) (u:=5197) (v:=5235) delta1004 delta1005 (c1004 h0 h1) (c1006 h0 h1) (by decide) (by decide)
theorem c1007 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234288640=765248028 :=
  positive_midpoint (a:=17234165760) (b:=17234288640) (c:=17234411520) (lo:=765242836) (mid:=765248028) (hi:=765253325) (u:=5192) (v:=5297) delta1006 delta1007 (c1006 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1016 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235049887=765280423 :=
  positive_midpoint (a:=17234411520) (b:=17235049887) (c:=17235822244) (lo:=765253325) (mid:=765280423) (hi:=765313092) (u:=27098) (v:=32669) b1008_1016 b1016_1024 (c1008 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1012 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234780160=765269012 :=
  positive_midpoint (a:=17234411520) (b:=17234780160) (c:=17235049887) (lo:=765253325) (mid:=765269012) (hi:=765280423) (u:=15687) (v:=11411) b1008_1012 b1012_1016 (c1008 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1010 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234534400=765258539 :=
  positive_midpoint (a:=17234411520) (b:=17234534400) (c:=17234780160) (lo:=765253325) (mid:=765258539) (hi:=765269012) (u:=5214) (v:=10473) b1008_1010 b1010_1012 (c1008 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1009 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234515219=765257715 :=
  positive_midpoint (a:=17234411520) (b:=17234515219) (c:=17234534400) (lo:=765253325) (mid:=765257715) (hi:=765258539) (u:=4390) (v:=824) delta1008 delta1009 (c1008 h0 h1) (c1010 h0 h1) (by decide) (by decide)
theorem c1011 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234657280=765263739 :=
  positive_midpoint (a:=17234534400) (b:=17234657280) (c:=17234780160) (lo:=765258539) (mid:=765263739) (hi:=765269012) (u:=5200) (v:=5273) delta1010 delta1011 (c1010 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1014 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234903040=765274192 :=
  positive_midpoint (a:=17234780160) (b:=17234903040) (c:=17235049887) (lo:=765269012) (mid:=765274192) (hi:=765280423) (u:=5180) (v:=6231) b1012_1014 b1014_1016 (c1012 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1013 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17234871661=765272878 :=
  positive_midpoint (a:=17234780160) (b:=17234871661) (c:=17234903040) (lo:=765269012) (mid:=765272878) (hi:=765274192) (u:=3866) (v:=1314) delta1012 delta1013 (c1012 h0 h1) (c1014 h0 h1) (by decide) (by decide)
theorem c1015 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235025920=765279438 :=
  positive_midpoint (a:=17234903040) (b:=17235025920) (c:=17235049887) (lo:=765274192) (mid:=765279438) (hi:=765280423) (u:=5246) (v:=985) delta1014 delta1015 (c1014 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1020 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235406351=765295520 :=
  positive_midpoint (a:=17235049887) (b:=17235406351) (c:=17235822244) (lo:=765280423) (mid:=765295520) (hi:=765313092) (u:=15097) (v:=17572) b1016_1020 b1020_1024 (c1016 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1018 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235271680=765289749 :=
  positive_midpoint (a:=17235049887) (b:=17235271680) (c:=17235406351) (lo:=765280423) (mid:=765289749) (hi:=765295520) (u:=9326) (v:=5771) b1016_1018 b1018_1020 (c1016 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1017 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235148800=765284584 :=
  positive_midpoint (a:=17235049887) (b:=17235148800) (c:=17235271680) (lo:=765280423) (mid:=765284584) (hi:=765289749) (u:=4161) (v:=5165) delta1016 delta1017 (c1016 h0 h1) (c1018 h0 h1) (by decide) (by decide)
theorem c1019 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235394560=765295015 :=
  positive_midpoint (a:=17235271680) (b:=17235394560) (c:=17235406351) (lo:=765289749) (mid:=765295015) (hi:=765295520) (u:=5266) (v:=505) delta1018 delta1019 (c1018 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1022 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235640320=765305482 :=
  positive_midpoint (a:=17235406351) (b:=17235640320) (c:=17235822244) (lo:=765295520) (mid:=765305482) (hi:=765313092) (u:=9962) (v:=7610) b1020_1022 b1022_1024 (c1020 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1021 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235517440=765300240 :=
  positive_midpoint (a:=17235406351) (b:=17235517440) (c:=17235640320) (lo:=765295520) (mid:=765300240) (hi:=765305482) (u:=4720) (v:=5242) delta1020 delta1021 (c1020 h0 h1) (c1022 h0 h1) (by decide) (by decide)
theorem c1023 (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : Nat.count Nat.Prime 17235763200=765310670 :=
  positive_midpoint (a:=17235640320) (b:=17235763200) (c:=17235822244) (lo:=765305482) (mid:=765310670) (hi:=765313092) (u:=5188) (v:=2422) delta1022 delta1023 (c1022 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem rank580381FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17230060942:ℕ).primeCounting=765069032 := c961 h0 h1
theorem rank580379FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17230120317:ℕ).primeCounting=765071541 := c963 h0 h1
theorem rank580373FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17230298445:ℕ).primeCounting=765079016 := c965 h0 h1
theorem rank580361FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17230654713:ℕ).primeCounting=765094273 := c969 h0 h1
theorem rank580357FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17230773472:ℕ).primeCounting=765099265 := c971 h0 h1
theorem rank580343FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17231189141:ℕ).primeCounting=765116940 := c975 h0 h1
theorem rank580339FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17231307907:ℕ).primeCounting=765121933 := c977 h0 h1
theorem rank580331FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17231545445:ℕ).primeCounting=765131926 := c980 h0 h1
theorem rank580303FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17232376878:ℕ).primeCounting=765167032 := c988 h0 h1
theorem rank580301FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17232436270:ℕ).primeCounting=765169510 := c989 h0 h1
theorem rank580291FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17232733232:ℕ).primeCounting=765182016 := c993 h0 h1
theorem rank580259FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17233683579:ℕ).primeCounting=765222310 := c1002 h0 h1
theorem rank580231FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17234515218:ℕ).primeCounting=765257715 := c1009 h0 h1
theorem rank580219FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17234871660:ℕ).primeCounting=765272878 := c1013 h0 h1
theorem rank580213FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17235049886:ℕ).primeCounting=765280423 := c1016 h0 h1
theorem rank580201FromCounts (h0 : Nat.count Nat.Prime 17140408320=761264306) (h1 : Nat.count Nat.Prime 17643724800=782608710) : (17235406350:ℕ).primeCounting=765295520 := c1020 h0 h1
end ConfirmedCensus17140408320To17643724800
