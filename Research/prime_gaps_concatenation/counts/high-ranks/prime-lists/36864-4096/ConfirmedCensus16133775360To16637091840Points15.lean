module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c992 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223600640=722313500 :=
  positive_midpoint (a:=16220897280) (b:=16223600640) (c:=16226549760) (lo:=722198444) (mid:=722313500) (hi:=722438986) (u:=115056) (v:=125486) b960_992 b992_1024 (c960 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c976 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222363177=722260764 :=
  positive_midpoint (a:=16220897280) (b:=16222363177) (c:=16223600640) (lo:=722198444) (mid:=722260764) (hi:=722313500) (u:=62320) (v:=52736) b960_976 b976_992 (c960 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c968 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221634560=722229762 :=
  positive_midpoint (a:=16220897280) (b:=16221634560) (c:=16222363177) (lo:=722198444) (mid:=722229762) (hi:=722260764) (u:=31318) (v:=31002) b960_968 b968_976 (c960 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c964 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221265920=722214081 :=
  positive_midpoint (a:=16220897280) (b:=16221265920) (c:=16221634560) (lo:=722198444) (mid:=722214081) (hi:=722229762) (u:=15637) (v:=15681) b960_964 b964_968 (c960 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c962 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221100083=722207055 :=
  positive_midpoint (a:=16220897280) (b:=16221100083) (c:=16221265920) (lo:=722198444) (mid:=722207055) (hi:=722214081) (u:=8611) (v:=7026) b960_962 b962_964 (c960 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c961 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221020160=722203686 :=
  positive_midpoint (a:=16220897280) (b:=16221020160) (c:=16221100083) (lo:=722198444) (mid:=722203686) (hi:=722207055) (u:=5242) (v:=3369) delta960 delta961 (c960 h0 h1) (c962 h0 h1) (by decide) (by decide)
theorem c963 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221143040=722208872 :=
  positive_midpoint (a:=16221100083) (b:=16221143040) (c:=16221265920) (lo:=722207055) (mid:=722208872) (hi:=722214081) (u:=1817) (v:=5209) delta962 delta963 (c962 h0 h1) (c964 h0 h1) (by decide) (by decide)
theorem c966 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221511680=722224623 :=
  positive_midpoint (a:=16221265920) (b:=16221511680) (c:=16221634560) (lo:=722214081) (mid:=722224623) (hi:=722229762) (u:=10542) (v:=5139) b964_966 b966_968 (c964 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c965 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221388800=722219339 :=
  positive_midpoint (a:=16221265920) (b:=16221388800) (c:=16221511680) (lo:=722214081) (mid:=722219339) (hi:=722224623) (u:=5258) (v:=5284) delta964 delta965 (c964 h0 h1) (c966 h0 h1) (by decide) (by decide)
theorem c967 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221573720=722227195 :=
  positive_midpoint (a:=16221511680) (b:=16221573720) (c:=16221634560) (lo:=722224623) (mid:=722227195) (hi:=722229762) (u:=2572) (v:=2567) delta966 delta967 (c966 h0 h1) (c968 h0 h1) (by decide) (by decide)
theorem c972 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222003200=722245441 :=
  positive_midpoint (a:=16221634560) (b:=16222003200) (c:=16222363177) (lo:=722229762) (mid:=722245441) (hi:=722260764) (u:=15679) (v:=15323) b968_972 b972_976 (c968 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c970 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221757440=722235068 :=
  positive_midpoint (a:=16221634560) (b:=16221757440) (c:=16222003200) (lo:=722229762) (mid:=722235068) (hi:=722245441) (u:=5306) (v:=10373) b968_970 b970_972 (c968 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c969 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221678977=722231667 :=
  positive_midpoint (a:=16221634560) (b:=16221678977) (c:=16221757440) (lo:=722229762) (mid:=722231667) (hi:=722235068) (u:=1905) (v:=3401) delta968 delta969 (c968 h0 h1) (c970 h0 h1) (by decide) (by decide)
theorem c971 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16221880320=722240214 :=
  positive_midpoint (a:=16221757440) (b:=16221880320) (c:=16222003200) (lo:=722235068) (mid:=722240214) (hi:=722245441) (u:=5146) (v:=5227) delta970 delta971 (c970 h0 h1) (c972 h0 h1) (by decide) (by decide)
theorem c974 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222205280=722254046 :=
  positive_midpoint (a:=16222003200) (b:=16222205280) (c:=16222363177) (lo:=722245441) (mid:=722254046) (hi:=722260764) (u:=8605) (v:=6718) b972_974 b974_976 (c972 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c973 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222126080=722250652 :=
  positive_midpoint (a:=16222003200) (b:=16222126080) (c:=16222205280) (lo:=722245441) (mid:=722250652) (hi:=722254046) (u:=5211) (v:=3394) delta972 delta973 (c972 h0 h1) (c974 h0 h1) (by decide) (by decide)
theorem c975 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222248960=722255921 :=
  positive_midpoint (a:=16222205280) (b:=16222248960) (c:=16222363177) (lo:=722254046) (mid:=722255921) (hi:=722260764) (u:=1875) (v:=4843) delta974 delta975 (c974 h0 h1) (c976 h0 h1) (by decide) (by decide)
theorem c984 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222994798=722287703 :=
  positive_midpoint (a:=16222363177) (b:=16222994798) (c:=16223600640) (lo:=722260764) (mid:=722287703) (hi:=722313500) (u:=26939) (v:=25797) b976_984 b984_992 (c976 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c980 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222740480=722276893 :=
  positive_midpoint (a:=16222363177) (b:=16222740480) (c:=16222994798) (lo:=722260764) (mid:=722276893) (hi:=722287703) (u:=16129) (v:=10810) b976_980 b980_984 (c976 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c978 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222494720=722266414 :=
  positive_midpoint (a:=16222363177) (b:=16222494720) (c:=16222740480) (lo:=722260764) (mid:=722266414) (hi:=722276893) (u:=5650) (v:=10479) b976_978 b978_980 (c976 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c977 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222371840=722261146 :=
  positive_midpoint (a:=16222363177) (b:=16222371840) (c:=16222494720) (lo:=722260764) (mid:=722261146) (hi:=722266414) (u:=382) (v:=5268) delta976 delta977 (c976 h0 h1) (c978 h0 h1) (by decide) (by decide)
theorem c979 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222617600=722271692 :=
  positive_midpoint (a:=16222494720) (b:=16222617600) (c:=16222740480) (lo:=722266414) (mid:=722271692) (hi:=722276893) (u:=5278) (v:=5201) delta978 delta979 (c978 h0 h1) (c980 h0 h1) (by decide) (by decide)
theorem c982 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222942161=722285442 :=
  positive_midpoint (a:=16222740480) (b:=16222942161) (c:=16222994798) (lo:=722276893) (mid:=722285442) (hi:=722287703) (u:=8549) (v:=2261) b980_982 b982_984 (c980 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c981 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222863360=722282145 :=
  positive_midpoint (a:=16222740480) (b:=16222863360) (c:=16222942161) (lo:=722276893) (mid:=722282145) (hi:=722285442) (u:=5252) (v:=3297) delta980 delta981 (c980 h0 h1) (c982 h0 h1) (by decide) (by decide)
theorem c983 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16222986240=722287347 :=
  positive_midpoint (a:=16222942161) (b:=16222986240) (c:=16222994798) (lo:=722285442) (mid:=722287347) (hi:=722287703) (u:=1905) (v:=356) delta982 delta983 (c982 h0 h1) (c984 h0 h1) (by decide) (by decide)
theorem c988 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223415906=722305598 :=
  positive_midpoint (a:=16222994798) (b:=16223415906) (c:=16223600640) (lo:=722287703) (mid:=722305598) (hi:=722313500) (u:=17895) (v:=7902) b984_988 b988_992 (c984 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c986 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223232000=722297741 :=
  positive_midpoint (a:=16222994798) (b:=16223232000) (c:=16223415906) (lo:=722287703) (mid:=722297741) (hi:=722305598) (u:=10038) (v:=7857) b984_986 b986_988 (c984 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c985 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223109120=722292573 :=
  positive_midpoint (a:=16222994798) (b:=16223109120) (c:=16223232000) (lo:=722287703) (mid:=722292573) (hi:=722297741) (u:=4870) (v:=5168) delta984 delta985 (c984 h0 h1) (c986 h0 h1) (by decide) (by decide)
theorem c987 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223354880=722303012 :=
  positive_midpoint (a:=16223232000) (b:=16223354880) (c:=16223415906) (lo:=722297741) (mid:=722303012) (hi:=722305598) (u:=5271) (v:=2586) delta986 delta987 (c986 h0 h1) (c988 h0 h1) (by decide) (by decide)
theorem c990 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223477760=722308241 :=
  positive_midpoint (a:=16223415906) (b:=16223477760) (c:=16223600640) (lo:=722305598) (mid:=722308241) (hi:=722313500) (u:=2643) (v:=5259) b988_990 b990_992 (c988 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c989 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223468546=722307858 :=
  positive_midpoint (a:=16223415906) (b:=16223468546) (c:=16223477760) (lo:=722305598) (mid:=722307858) (hi:=722308241) (u:=2260) (v:=383) delta988 delta989 (c988 h0 h1) (c990 h0 h1) (by decide) (by decide)
theorem c991 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223573827=722312326 :=
  positive_midpoint (a:=16223477760) (b:=16223573827) (c:=16223600640) (lo:=722308241) (mid:=722312326) (hi:=722313500) (u:=4085) (v:=1174) delta990 delta991 (c990 h0 h1) (c992 h0 h1) (by decide) (by decide)
theorem c1008 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225198080=722381280 :=
  positive_midpoint (a:=16223600640) (b:=16225198080) (c:=16226549760) (lo:=722313500) (mid:=722381280) (hi:=722438986) (u:=67780) (v:=57706) b992_1008 b1008_1024 (c992 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1000 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224337920=722344738 :=
  positive_midpoint (a:=16223600640) (b:=16224337920) (c:=16225198080) (lo:=722313500) (mid:=722344738) (hi:=722381280) (u:=31238) (v:=36542) b992_1000 b1000_1008 (c992 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c996 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224092160=722334305 :=
  positive_midpoint (a:=16223600640) (b:=16224092160) (c:=16224337920) (lo:=722313500) (mid:=722334305) (hi:=722344738) (u:=20805) (v:=10433) b992_996 b996_1000 (c992 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c994 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223846400=722323967 :=
  positive_midpoint (a:=16223600640) (b:=16223846400) (c:=16224092160) (lo:=722313500) (mid:=722323967) (hi:=722334305) (u:=10467) (v:=10338) b992_994 b994_996 (c992 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c993 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223723520=722318697 :=
  positive_midpoint (a:=16223600640) (b:=16223723520) (c:=16223846400) (lo:=722313500) (mid:=722318697) (hi:=722323967) (u:=5197) (v:=5270) delta992 delta993 (c992 h0 h1) (c994 h0 h1) (by decide) (by decide)
theorem c995 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16223969280=722329122 :=
  positive_midpoint (a:=16223846400) (b:=16223969280) (c:=16224092160) (lo:=722323967) (mid:=722329122) (hi:=722334305) (u:=5155) (v:=5183) delta994 delta995 (c994 h0 h1) (c996 h0 h1) (by decide) (by decide)
theorem c998 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224215040=722339528 :=
  positive_midpoint (a:=16224092160) (b:=16224215040) (c:=16224337920) (lo:=722334305) (mid:=722339528) (hi:=722344738) (u:=5223) (v:=5210) b996_998 b998_1000 (c996 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c997 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224100252=722334654 :=
  positive_midpoint (a:=16224092160) (b:=16224100252) (c:=16224215040) (lo:=722334305) (mid:=722334654) (hi:=722339528) (u:=349) (v:=4874) delta996 delta997 (c996 h0 h1) (c998 h0 h1) (by decide) (by decide)
theorem c999 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224258187=722341386 :=
  positive_midpoint (a:=16224215040) (b:=16224258187) (c:=16224337920) (lo:=722339528) (mid:=722341386) (hi:=722344738) (u:=1858) (v:=3352) delta998 delta999 (c998 h0 h1) (c1000 h0 h1) (by decide) (by decide)
theorem c1004 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224829440=722365644 :=
  positive_midpoint (a:=16224337920) (b:=16224829440) (c:=16225198080) (lo:=722344738) (mid:=722365644) (hi:=722381280) (u:=20906) (v:=15636) b1000_1004 b1004_1008 (c1000 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1002 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224583680=722355293 :=
  positive_midpoint (a:=16224337920) (b:=16224583680) (c:=16224829440) (lo:=722344738) (mid:=722355293) (hi:=722365644) (u:=10555) (v:=10351) b1000_1002 b1002_1004 (c1000 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1001 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224460800=722350018 :=
  positive_midpoint (a:=16224337920) (b:=16224460800) (c:=16224583680) (lo:=722344738) (mid:=722350018) (hi:=722355293) (u:=5280) (v:=5275) delta1000 delta1001 (c1000 h0 h1) (c1002 h0 h1) (by decide) (by decide)
theorem c1003 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224706560=722360501 :=
  positive_midpoint (a:=16224583680) (b:=16224706560) (c:=16224829440) (lo:=722355293) (mid:=722360501) (hi:=722365644) (u:=5208) (v:=5143) delta1002 delta1003 (c1002 h0 h1) (c1004 h0 h1) (by decide) (by decide)
theorem c1006 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225075200=722376048 :=
  positive_midpoint (a:=16224829440) (b:=16225075200) (c:=16225198080) (lo:=722365644) (mid:=722376048) (hi:=722381280) (u:=10404) (v:=5232) b1004_1006 b1006_1008 (c1004 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1005 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16224952320=722370855 :=
  positive_midpoint (a:=16224829440) (b:=16224952320) (c:=16225075200) (lo:=722365644) (mid:=722370855) (hi:=722376048) (u:=5211) (v:=5193) delta1004 delta1005 (c1004 h0 h1) (c1006 h0 h1) (by decide) (by decide)
theorem c1007 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225153207=722379357 :=
  positive_midpoint (a:=16225075200) (b:=16225153207) (c:=16225198080) (lo:=722376048) (mid:=722379357) (hi:=722381280) (u:=3309) (v:=1923) delta1006 delta1007 (c1006 h0 h1) (c1008 h0 h1) (by decide) (by decide)
theorem c1016 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225812480=722407444 :=
  positive_midpoint (a:=16225198080) (b:=16225812480) (c:=16226549760) (lo:=722381280) (mid:=722407444) (hi:=722438986) (u:=26164) (v:=31542) b1008_1016 b1016_1024 (c1008 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1012 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225521773=722395086 :=
  positive_midpoint (a:=16225198080) (b:=16225521773) (c:=16225812480) (lo:=722381280) (mid:=722395086) (hi:=722407444) (u:=13806) (v:=12358) b1008_1012 b1012_1016 (c1008 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1010 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225320960=722386617 :=
  positive_midpoint (a:=16225198080) (b:=16225320960) (c:=16225521773) (lo:=722381280) (mid:=722386617) (hi:=722395086) (u:=5337) (v:=8469) b1008_1010 b1010_1012 (c1008 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1009 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225311161=722386174 :=
  positive_midpoint (a:=16225198080) (b:=16225311161) (c:=16225320960) (lo:=722381280) (mid:=722386174) (hi:=722386617) (u:=4894) (v:=443) delta1008 delta1009 (c1008 h0 h1) (c1010 h0 h1) (by decide) (by decide)
theorem c1011 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225443840=722391801 :=
  positive_midpoint (a:=16225320960) (b:=16225443840) (c:=16225521773) (lo:=722386617) (mid:=722391801) (hi:=722395086) (u:=5184) (v:=3285) delta1010 delta1011 (c1010 h0 h1) (c1012 h0 h1) (by decide) (by decide)
theorem c1014 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225679735=722401775 :=
  positive_midpoint (a:=16225521773) (b:=16225679735) (c:=16225812480) (lo:=722395086) (mid:=722401775) (hi:=722407444) (u:=6689) (v:=5669) b1012_1014 b1014_1016 (c1012 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1013 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225566720=722397007 :=
  positive_midpoint (a:=16225521773) (b:=16225566720) (c:=16225679735) (lo:=722395086) (mid:=722397007) (hi:=722401775) (u:=1921) (v:=4768) delta1012 delta1013 (c1012 h0 h1) (c1014 h0 h1) (by decide) (by decide)
theorem c1015 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225689600=722402204 :=
  positive_midpoint (a:=16225679735) (b:=16225689600) (c:=16225812480) (lo:=722401775) (mid:=722402204) (hi:=722407444) (u:=429) (v:=5240) delta1014 delta1015 (c1014 h0 h1) (c1016 h0 h1) (by decide) (by decide)
theorem c1020 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226181120=722423292 :=
  positive_midpoint (a:=16225812480) (b:=16226181120) (c:=16226549760) (lo:=722407444) (mid:=722423292) (hi:=722438986) (u:=15848) (v:=15694) b1016_1020 b1020_1024 (c1016 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1018 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226058240=722418043 :=
  positive_midpoint (a:=16225812480) (b:=16226058240) (c:=16226181120) (lo:=722407444) (mid:=722418043) (hi:=722423292) (u:=10599) (v:=5249) b1016_1018 b1018_1020 (c1016 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1017 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16225935360=722412706 :=
  positive_midpoint (a:=16225812480) (b:=16225935360) (c:=16226058240) (lo:=722407444) (mid:=722412706) (hi:=722418043) (u:=5262) (v:=5337) delta1016 delta1017 (c1016 h0 h1) (c1018 h0 h1) (by decide) (by decide)
theorem c1019 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226153639=722422105 :=
  positive_midpoint (a:=16226058240) (b:=16226153639) (c:=16226181120) (lo:=722418043) (mid:=722422105) (hi:=722423292) (u:=4062) (v:=1187) delta1018 delta1019 (c1018 h0 h1) (c1020 h0 h1) (by decide) (by decide)
theorem c1022 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226426880=722433792 :=
  positive_midpoint (a:=16226181120) (b:=16226426880) (c:=16226549760) (lo:=722423292) (mid:=722433792) (hi:=722438986) (u:=10500) (v:=5194) b1020_1022 b1022_1024 (c1020 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem c1021 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226304000=722428546 :=
  positive_midpoint (a:=16226181120) (b:=16226304000) (c:=16226426880) (lo:=722423292) (mid:=722428546) (hi:=722433792) (u:=5254) (v:=5246) delta1020 delta1021 (c1020 h0 h1) (c1022 h0 h1) (by decide) (by decide)
theorem c1023 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16226469591=722435628 :=
  positive_midpoint (a:=16226426880) (b:=16226469591) (c:=16226549760) (lo:=722433792) (mid:=722435628) (hi:=722438986) (u:=1836) (v:=3358) delta1022 delta1023 (c1022 h0 h1) (c1024 h0 h1) (by decide) (by decide)
theorem rank616481FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16221100082:ℕ).primeCounting=722207055 := c962 h0 h1
theorem rank616463FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16221573719:ℕ).primeCounting=722227195 := c967 h0 h1
theorem rank616459FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16221678976:ℕ).primeCounting=722231667 := c969 h0 h1
theorem rank616439FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16222205279:ℕ).primeCounting=722254046 := c974 h0 h1
theorem rank616433FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16222363176:ℕ).primeCounting=722260764 := c976 h0 h1
theorem rank616411FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16222942160:ℕ).primeCounting=722285442 := c982 h0 h1
theorem rank616409FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16222994797:ℕ).primeCounting=722287703 := c984 h0 h1
theorem rank616393FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16223415905:ℕ).primeCounting=722305598 := c988 h0 h1
theorem rank616391FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16223468545:ℕ).primeCounting=722307858 := c989 h0 h1
theorem rank616387FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16223573826:ℕ).primeCounting=722312326 := c991 h0 h1
theorem rank616367FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16224100251:ℕ).primeCounting=722334654 := c997 h0 h1
theorem rank616361FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16224258186:ℕ).primeCounting=722341386 := c999 h0 h1
theorem rank616327FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16225153206:ℕ).primeCounting=722379357 := c1007 h0 h1
theorem rank616321FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16225311160:ℕ).primeCounting=722386174 := c1009 h0 h1
theorem rank616313FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16225521772:ℕ).primeCounting=722395086 := c1012 h0 h1
theorem rank616307FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16225679734:ℕ).primeCounting=722401775 := c1014 h0 h1
theorem rank616289FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16226153638:ℕ).primeCounting=722422105 := c1019 h0 h1
theorem rank616277FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16226469590:ℕ).primeCounting=722435628 := c1023 h0 h1
end ConfirmedCensus16133775360To16637091840
