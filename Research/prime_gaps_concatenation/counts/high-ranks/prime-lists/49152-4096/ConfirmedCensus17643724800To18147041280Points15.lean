module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus17643724800To18147041280Boundaries
import ConfirmedCensus17643724800To18147041280Bounds15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus17643724800To18147041280
theorem c992 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737482240=786582798 :=
  positive_midpoint (a:=17734410240) (b:=17737482240) (c:=17740922880) (lo:=786452543) (mid:=786582798) (hi:=786728828) (u:=130255) (v:=146030) b960_992 b992_1024 (c960 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c976 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735884800=786515232 :=
  positive_midpoint (a:=17734410240) (b:=17735884800) (c:=17737482240) (lo:=786452543) (mid:=786515232) (hi:=786582798) (u:=62689) (v:=67566) b960_976 b976_992 (c960 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c968 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735181813=786485232 :=
  positive_midpoint (a:=17734410240) (b:=17735181813) (c:=17735884800) (lo:=786452543) (mid:=786485232) (hi:=786515232) (u:=32689) (v:=30000) b960_968 b968_976 (c960 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c964 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17734778880=786468225 :=
  positive_midpoint (a:=17734410240) (b:=17734778880) (c:=17735181813) (lo:=786452543) (mid:=786468225) (hi:=786485232) (u:=15682) (v:=17007) b960_964 b964_968 (c960 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c962 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17734615665=786461353 :=
  positive_midpoint (a:=17734410240) (b:=17734615665) (c:=17734778880) (lo:=786452543) (mid:=786461353) (hi:=786468225) (u:=8810) (v:=6872) b960_962 b962_964 (c960 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c961 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17734533120=786457806 :=
  positive_midpoint (a:=17734410240) (b:=17734533120) (c:=17734615665) (lo:=786452543) (mid:=786457806) (hi:=786461353) (u:=5263) (v:=3547) delta960 delta961 (c960 h0 h1) (c962 h0 h1) (by decide) (by decide)
theorem c963 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17734656000=786463085 :=
  positive_midpoint (a:=17734615665) (b:=17734656000) (c:=17734778880) (lo:=786461353) (mid:=786463085) (hi:=786468225) (u:=1732) (v:=5140) delta962 delta963 (c962 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c966 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735024640=786478626 :=
  positive_midpoint (a:=17734778880) (b:=17735024640) (c:=17735181813) (lo:=786468225) (mid:=786478626) (hi:=786485232) (u:=10401) (v:=6606) b964_966 b966_968 (c964 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c965 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17734901760=786473449 :=
  positive_midpoint (a:=17734778880) (b:=17734901760) (c:=17735024640) (lo:=786468225) (mid:=786473449) (hi:=786478626) (u:=5224) (v:=5177) delta964 delta965 (c964 h0 h1) (c966 h0 h1) (by decide) (by decide)
theorem c967 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735147520=786483814 :=
  positive_midpoint (a:=17735024640) (b:=17735147520) (c:=17735181813) (lo:=786478626) (mid:=786483814) (hi:=786485232) (u:=5188) (v:=1418) delta966 delta967 (c966 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c972 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735622175=786504000 :=
  positive_midpoint (a:=17735181813) (b:=17735622175) (c:=17735884800) (lo:=786485232) (mid:=786504000) (hi:=786515232) (u:=18768) (v:=11232) b968_972 b972_976 (c968 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c970 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735393280=786494263 :=
  positive_midpoint (a:=17735181813) (b:=17735393280) (c:=17735622175) (lo:=786485232) (mid:=786494263) (hi:=786504000) (u:=9031) (v:=9737) b968_970 b970_972 (c968 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c969 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735270400=786489012 :=
  positive_midpoint (a:=17735181813) (b:=17735270400) (c:=17735393280) (lo:=786485232) (mid:=786489012) (hi:=786494263) (u:=3780) (v:=5251) delta968 delta969 (c968 h0 h1) (c970 h0 h1) (by decide) (by decide)
theorem c971 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735516160=786499525 :=
  positive_midpoint (a:=17735393280) (b:=17735516160) (c:=17735622175) (lo:=786494263) (mid:=786499525) (hi:=786504000) (u:=5262) (v:=4475) delta970 delta971 (c970 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c974 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735761920=786509966 :=
  positive_midpoint (a:=17735622175) (b:=17735761920) (c:=17735884800) (lo:=786504000) (mid:=786509966) (hi:=786515232) (u:=5966) (v:=5266) b972_974 b974_976 (c972 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c973 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735639040=786504718 :=
  positive_midpoint (a:=17735622175) (b:=17735639040) (c:=17735761920) (lo:=786504000) (mid:=786504718) (hi:=786509966) (u:=718) (v:=5248) delta972 delta973 (c972 h0 h1) (c974 h0 h1) (by decide) (by decide)
theorem c975 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17735810908=786512083 :=
  positive_midpoint (a:=17735761920) (b:=17735810908) (c:=17735884800) (lo:=786509966) (mid:=786512083) (hi:=786515232) (u:=2117) (v:=3149) delta974 delta975 (c974 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c984 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736502965=786541270 :=
  positive_midpoint (a:=17735884800) (b:=17736502965) (c:=17737482240) (lo:=786515232) (mid:=786541270) (hi:=786582798) (u:=26038) (v:=41528) b976_984 b984_992 (c976 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c980 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736253440=786530849 :=
  positive_midpoint (a:=17735884800) (b:=17736253440) (c:=17736502965) (lo:=786515232) (mid:=786530849) (hi:=786541270) (u:=15617) (v:=10421) b976_980 b980_984 (c976 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c978 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736125473=786525469 :=
  positive_midpoint (a:=17735884800) (b:=17736125473) (c:=17736253440) (lo:=786515232) (mid:=786525469) (hi:=786530849) (u:=10237) (v:=5380) b976_978 b978_980 (c976 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c977 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736007680=786520425 :=
  positive_midpoint (a:=17735884800) (b:=17736007680) (c:=17736125473) (lo:=786515232) (mid:=786520425) (hi:=786525469) (u:=5193) (v:=5044) delta976 delta977 (c976 h0 h1) (c978 h0 h1) (by decide) (by decide)
theorem c979 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736130560=786525681 :=
  positive_midpoint (a:=17736125473) (b:=17736130560) (c:=17736253440) (lo:=786525469) (mid:=786525681) (hi:=786530849) (u:=212) (v:=5168) delta978 delta979 (c978 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c982 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736377133=786535987 :=
  positive_midpoint (a:=17736253440) (b:=17736377133) (c:=17736502965) (lo:=786530849) (mid:=786535987) (hi:=786541270) (u:=5138) (v:=5283) b980_982 b982_984 (c980 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c981 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736376320=786535953 :=
  positive_midpoint (a:=17736253440) (b:=17736376320) (c:=17736377133) (lo:=786530849) (mid:=786535953) (hi:=786535987) (u:=5104) (v:=34) delta980 delta981 (c980 h0 h1) (c982 h0 h1) (by decide) (by decide)
theorem c983 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736499200=786541115 :=
  positive_midpoint (a:=17736377133) (b:=17736499200) (c:=17736502965) (lo:=786535987) (mid:=786541115) (hi:=786541270) (u:=5128) (v:=155) delta982 delta983 (c982 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c988 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736990720=786561913 :=
  positive_midpoint (a:=17736502965) (b:=17736990720) (c:=17737482240) (lo:=786541270) (mid:=786561913) (hi:=786582798) (u:=20643) (v:=20885) b984_988 b988_992 (c984 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c986 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736744960=786551482 :=
  positive_midpoint (a:=17736502965) (b:=17736744960) (c:=17736990720) (lo:=786541270) (mid:=786551482) (hi:=786561913) (u:=10212) (v:=10431) b984_986 b986_988 (c984 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c985 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736622080=786546326 :=
  positive_midpoint (a:=17736502965) (b:=17736622080) (c:=17736744960) (lo:=786541270) (mid:=786546326) (hi:=786551482) (u:=5056) (v:=5156) delta984 delta985 (c984 h0 h1) (c986 h0 h1) (by decide) (by decide)
theorem c987 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17736867840=786556671 :=
  positive_midpoint (a:=17736744960) (b:=17736867840) (c:=17736990720) (lo:=786551482) (mid:=786556671) (hi:=786561913) (u:=5189) (v:=5242) delta986 delta987 (c986 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c990 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737236480=786572386 :=
  positive_midpoint (a:=17736990720) (b:=17737236480) (c:=17737482240) (lo:=786561913) (mid:=786572386) (hi:=786582798) (u:=10473) (v:=10412) b988_990 b990_992 (c988 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c989 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737113600=786567210 :=
  positive_midpoint (a:=17736990720) (b:=17737113600) (c:=17737236480) (lo:=786561913) (mid:=786567210) (hi:=786572386) (u:=5297) (v:=5176) delta988 delta989 (c988 h0 h1) (c990 h0 h1) (by decide) (by decide)
theorem c991 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737359360=786577524 :=
  positive_midpoint (a:=17737236480) (b:=17737359360) (c:=17737482240) (lo:=786572386) (mid:=786577524) (hi:=786582798) (u:=5138) (v:=5274) delta990 delta991 (c990 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c1008 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739079680=786650620 :=
  positive_midpoint (a:=17737482240) (b:=17739079680) (c:=17740922880) (lo:=786582798) (mid:=786650620) (hi:=786728828) (u:=67822) (v:=78208) b992_1008 b1008_1024 (c992 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1000 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738342400=786619448 :=
  positive_midpoint (a:=17737482240) (b:=17738342400) (c:=17739079680) (lo:=786582798) (mid:=786619448) (hi:=786650620) (u:=36650) (v:=31172) b992_1000 b1000_1008 (c992 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c996 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737850880=786598373 :=
  positive_midpoint (a:=17737482240) (b:=17737850880) (c:=17738342400) (lo:=786582798) (mid:=786598373) (hi:=786619448) (u:=15575) (v:=21075) b992_996 b996_1000 (c992 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c994 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737605120=786588024 :=
  positive_midpoint (a:=17737482240) (b:=17737605120) (c:=17737850880) (lo:=786582798) (mid:=786588024) (hi:=786598373) (u:=5226) (v:=10349) b992_994 b994_996 (c992 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c993 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737509690=786583947 :=
  positive_midpoint (a:=17737482240) (b:=17737509690) (c:=17737605120) (lo:=786582798) (mid:=786583947) (hi:=786588024) (u:=1149) (v:=4077) delta992 delta993 (c992 h0 h1) (c994 h0 h1) (by decide) (by decide)
theorem c995 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737728000=786593168 :=
  positive_midpoint (a:=17737605120) (b:=17737728000) (c:=17737850880) (lo:=786588024) (mid:=786593168) (hi:=786598373) (u:=5144) (v:=5205) delta994 delta995 (c994 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c998 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738096640=786608958 :=
  positive_midpoint (a:=17737850880) (b:=17738096640) (c:=17738342400) (lo:=786598373) (mid:=786608958) (hi:=786619448) (u:=10585) (v:=10490) b996_998 b998_1000 (c996 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c997 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17737973760=786603652 :=
  positive_midpoint (a:=17737850880) (b:=17737973760) (c:=17738096640) (lo:=786598373) (mid:=786603652) (hi:=786608958) (u:=5279) (v:=5306) delta996 delta997 (c996 h0 h1) (c998 h0 h1) (by decide) (by decide)
theorem c999 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738219520=786614161 :=
  positive_midpoint (a:=17738096640) (b:=17738219520) (c:=17738342400) (lo:=786608958) (mid:=786614161) (hi:=786619448) (u:=5203) (v:=5287) delta998 delta999 (c998 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c1004 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738588160=786629852 :=
  positive_midpoint (a:=17738342400) (b:=17738588160) (c:=17739079680) (lo:=786619448) (mid:=786629852) (hi:=786650620) (u:=10404) (v:=20768) b1000_1004 b1004_1008 (c1000 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1002 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738465280=786624680 :=
  positive_midpoint (a:=17738342400) (b:=17738465280) (c:=17738588160) (lo:=786619448) (mid:=786624680) (hi:=786629852) (u:=5232) (v:=5172) b1000_1002 b1002_1004 (c1000 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1001 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738453598=786624172 :=
  positive_midpoint (a:=17738342400) (b:=17738453598) (c:=17738465280) (lo:=786619448) (mid:=786624172) (hi:=786624680) (u:=4724) (v:=508) delta1000 delta1001 (c1000 h0 h1) (c1002 h0 h1) (by decide) (by decide)
theorem c1003 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738579460=786629479 :=
  positive_midpoint (a:=17738465280) (b:=17738579460) (c:=17738588160) (lo:=786624680) (mid:=786629479) (hi:=786629852) (u:=4799) (v:=373) delta1002 delta1003 (c1002 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1006 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738833920=786640258 :=
  positive_midpoint (a:=17738588160) (b:=17738833920) (c:=17739079680) (lo:=786629852) (mid:=786640258) (hi:=786650620) (u:=10406) (v:=10362) b1004_1006 b1006_1008 (c1004 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1005 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738711040=786635085 :=
  positive_midpoint (a:=17738588160) (b:=17738711040) (c:=17738833920) (lo:=786629852) (mid:=786635085) (hi:=786640258) (u:=5233) (v:=5173) delta1004 delta1005 (c1004 h0 h1) (c1006 h0 h1) (by decide) (by decide)
theorem c1007 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17738956800=786645427 :=
  positive_midpoint (a:=17738833920) (b:=17738956800) (c:=17739079680) (lo:=786640258) (mid:=786645427) (hi:=786650620) (u:=5169) (v:=5193) delta1006 delta1007 (c1006 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1016 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739939840=786687080 :=
  positive_midpoint (a:=17739079680) (b:=17739939840) (c:=17740922880) (lo:=786650620) (mid:=786687080) (hi:=786728828) (u:=36460) (v:=41748) b1008_1016 b1016_1024 (c1008 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1012 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739448320=786666339 :=
  positive_midpoint (a:=17739079680) (b:=17739448320) (c:=17739939840) (lo:=786650620) (mid:=786666339) (hi:=786687080) (u:=15719) (v:=20741) b1008_1012 b1012_1016 (c1008 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1010 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739208796=786656108 :=
  positive_midpoint (a:=17739079680) (b:=17739208796) (c:=17739448320) (lo:=786650620) (mid:=786656108) (hi:=786666339) (u:=5488) (v:=10231) b1008_1010 b1010_1012 (c1008 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1009 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739202560=786655853 :=
  positive_midpoint (a:=17739079680) (b:=17739202560) (c:=17739208796) (lo:=786650620) (mid:=786655853) (hi:=786656108) (u:=5233) (v:=255) delta1008 delta1009 (c1008 h0 h1) (c1010 h0 h1) (by decide) (by decide)
theorem c1011 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739325440=786661074 :=
  positive_midpoint (a:=17739208796) (b:=17739325440) (c:=17739448320) (lo:=786656108) (mid:=786661074) (hi:=786666339) (u:=4966) (v:=5265) delta1010 delta1011 (c1010 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1014 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739694080=786676668 :=
  positive_midpoint (a:=17739448320) (b:=17739694080) (c:=17739939840) (lo:=786666339) (mid:=786676668) (hi:=786687080) (u:=10329) (v:=10412) b1012_1014 b1014_1016 (c1012 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1013 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739571200=786671497 :=
  positive_midpoint (a:=17739448320) (b:=17739571200) (c:=17739694080) (lo:=786666339) (mid:=786671497) (hi:=786676668) (u:=5158) (v:=5171) delta1012 delta1013 (c1012 h0 h1) (c1014 h0 h1) (by decide) (by decide)
theorem c1015 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17739816960=786681848 :=
  positive_midpoint (a:=17739694080) (b:=17739816960) (c:=17739939840) (lo:=786676668) (mid:=786681848) (hi:=786687080) (u:=5180) (v:=5232) delta1014 delta1015 (c1014 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1020 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740431360=786707900 :=
  positive_midpoint (a:=17739939840) (b:=17740431360) (c:=17740922880) (lo:=786687080) (mid:=786707900) (hi:=786728828) (u:=20820) (v:=20928) b1016_1020 b1020_1024 (c1016 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1018 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740185600=786697578 :=
  positive_midpoint (a:=17739939840) (b:=17740185600) (c:=17740431360) (lo:=786687080) (mid:=786697578) (hi:=786707900) (u:=10498) (v:=10322) b1016_1018 b1018_1020 (c1016 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1017 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740062720=786692433 :=
  positive_midpoint (a:=17739939840) (b:=17740062720) (c:=17740185600) (lo:=786687080) (mid:=786692433) (hi:=786697578) (u:=5353) (v:=5145) delta1016 delta1017 (c1016 h0 h1) (c1018 h0 h1) (by decide) (by decide)
theorem c1019 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740308480=786702718 :=
  positive_midpoint (a:=17740185600) (b:=17740308480) (c:=17740431360) (lo:=786697578) (mid:=786702718) (hi:=786707900) (u:=5140) (v:=5182) delta1018 delta1019 (c1018 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1022 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740677120=786718342 :=
  positive_midpoint (a:=17740431360) (b:=17740677120) (c:=17740922880) (lo:=786707900) (mid:=786718342) (hi:=786728828) (u:=10442) (v:=10486) b1020_1022 b1022_1024 (c1020 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1021 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740554240=786713159 :=
  positive_midpoint (a:=17740431360) (b:=17740554240) (c:=17740677120) (lo:=786707900) (mid:=786713159) (hi:=786718342) (u:=5259) (v:=5183) delta1020 delta1021 (c1020 h0 h1) (c1022 h0 h1) (by decide) (by decide)
theorem c1023 (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : Nat.count Nat.Prime 17740800000=786723528 :=
  positive_midpoint (a:=17740677120) (b:=17740800000) (c:=17740922880) (lo:=786718342) (mid:=786723528) (hi:=786728828) (u:=5186) (v:=5300) delta1022 delta1023 (c1022 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem rank563869FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17734615664:ℕ).primeCounting=786461353 := c962 h0 h1
theorem rank563851FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17735181812:ℕ).primeCounting=786485232 := c968 h0 h1
theorem rank563837FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17735622174:ℕ).primeCounting=786504000 := c972 h0 h1
theorem rank563831FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17735810907:ℕ).primeCounting=786512083 := c975 h0 h1
theorem rank563821FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17736125472:ℕ).primeCounting=786525469 := c978 h0 h1
theorem rank563813FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17736377132:ℕ).primeCounting=786535987 := c982 h0 h1
theorem rank563809FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17736502964:ℕ).primeCounting=786541270 := c984 h0 h1
theorem rank563777FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17737509689:ℕ).primeCounting=786583947 := c993 h0 h1
theorem rank563747FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17738453597:ℕ).primeCounting=786624172 := c1001 h0 h1
theorem rank563743FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17738579459:ℕ).primeCounting=786629479 := c1003 h0 h1
theorem rank563723FromCounts (h0 : Nat.count Nat.Prime 17643724800=782608710) (h1 : Nat.count Nat.Prime 18147041280=803927634) : (17739208795:ℕ).primeCounting=786656108 := c1010 h0 h1
end ConfirmedCensus17643724800To18147041280
