module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus16133775360To16637091840Boundaries
import ConfirmedCensus16133775360To16637091840Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus16133775360To16637091840
theorem c96 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142376960=718858353 :=
  positive_midpoint (a:=16139366659) (b:=16142376960) (c:=16145620582) (lo:=718730513) (mid:=718858353) (hi:=718996065) (u:=127840) (v:=137712) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140779520=718790558 :=
  positive_midpoint (a:=16139366659) (b:=16140779520) (c:=16142376960) (lo:=718730513) (mid:=718790558) (hi:=718858353) (u:=60045) (v:=67795) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140042240=718759348 :=
  positive_midpoint (a:=16139366659) (b:=16140042240) (c:=16140779520) (lo:=718730513) (mid:=718759348) (hi:=718790558) (u:=28835) (v:=31210) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139731339=718746169 :=
  positive_midpoint (a:=16139366659) (b:=16139731339) (c:=16140042240) (lo:=718730513) (mid:=718746169) (hi:=718759348) (u:=15656) (v:=13179) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139550720=718738423 :=
  positive_midpoint (a:=16139366659) (b:=16139550720) (c:=16139731339) (lo:=718730513) (mid:=718738423) (hi:=718746169) (u:=7910) (v:=7746) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139427840=718733138 :=
  positive_midpoint (a:=16139366659) (b:=16139427840) (c:=16139550720) (lo:=718730513) (mid:=718733138) (hi:=718738423) (u:=2625) (v:=5285) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139673600=718743681 :=
  positive_midpoint (a:=16139550720) (b:=16139673600) (c:=16139731339) (lo:=718738423) (mid:=718743681) (hi:=718746169) (u:=5258) (v:=2488) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139887635=718752742 :=
  positive_midpoint (a:=16139731339) (b:=16139887635) (c:=16140042240) (lo:=718746169) (mid:=718752742) (hi:=718759348) (u:=6573) (v:=6606) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139796480=718748910 :=
  positive_midpoint (a:=16139731339) (b:=16139796480) (c:=16139887635) (lo:=718746169) (mid:=718748910) (hi:=718752742) (u:=2741) (v:=3832) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16139919360=718754070 :=
  positive_midpoint (a:=16139887635) (b:=16139919360) (c:=16140042240) (lo:=718752742) (mid:=718754070) (hi:=718759348) (u:=1328) (v:=5278) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140410880=718774980 :=
  positive_midpoint (a:=16140042240) (b:=16140410880) (c:=16140779520) (lo:=718759348) (mid:=718774980) (hi:=718790558) (u:=15632) (v:=15578) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140165120=718764497 :=
  positive_midpoint (a:=16140042240) (b:=16140165120) (c:=16140410880) (lo:=718759348) (mid:=718764497) (hi:=718774980) (u:=5149) (v:=10483) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140148135=718763791 :=
  positive_midpoint (a:=16140042240) (b:=16140148135) (c:=16140165120) (lo:=718759348) (mid:=718763791) (hi:=718764497) (u:=4443) (v:=706) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140288000=718769717 :=
  positive_midpoint (a:=16140165120) (b:=16140288000) (c:=16140410880) (lo:=718764497) (mid:=718769717) (hi:=718774980) (u:=5220) (v:=5263) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140533760=718780122 :=
  positive_midpoint (a:=16140410880) (b:=16140533760) (c:=16140779520) (lo:=718774980) (mid:=718780122) (hi:=718790558) (u:=5142) (v:=10436) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140460746=718777078 :=
  positive_midpoint (a:=16140410880) (b:=16140460746) (c:=16140533760) (lo:=718774980) (mid:=718777078) (hi:=718780122) (u:=2098) (v:=3044) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140656640=718785328 :=
  positive_midpoint (a:=16140533760) (b:=16140656640) (c:=16140779520) (lo:=718780122) (mid:=718785328) (hi:=718790558) (u:=5206) (v:=5230) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141516800=718822017 :=
  positive_midpoint (a:=16140779520) (b:=16141516800) (c:=16142376960) (lo:=718790558) (mid:=718822017) (hi:=718858353) (u:=31459) (v:=36336) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141086005=718803665 :=
  positive_midpoint (a:=16140779520) (b:=16141086005) (c:=16141516800) (lo:=718790558) (mid:=718803665) (hi:=718822017) (u:=13107) (v:=18352) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140929686=718796948 :=
  positive_midpoint (a:=16140779520) (b:=16140929686) (c:=16141086005) (lo:=718790558) (mid:=718796948) (hi:=718803665) (u:=6390) (v:=6717) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16140902400=718795758 :=
  positive_midpoint (a:=16140779520) (b:=16140902400) (c:=16140929686) (lo:=718790558) (mid:=718795758) (hi:=718796948) (u:=5200) (v:=1190) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141025280=718801077 :=
  positive_midpoint (a:=16140929686) (b:=16141025280) (c:=16141086005) (lo:=718796948) (mid:=718801077) (hi:=718803665) (u:=4129) (v:=2588) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141271040=718811567 :=
  positive_midpoint (a:=16141086005) (b:=16141271040) (c:=16141516800) (lo:=718803665) (mid:=718811567) (hi:=718822017) (u:=7902) (v:=10450) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141148160=718806372 :=
  positive_midpoint (a:=16141086005) (b:=16141148160) (c:=16141271040) (lo:=718803665) (mid:=718806372) (hi:=718811567) (u:=2707) (v:=5195) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141393920=718816831 :=
  positive_midpoint (a:=16141271040) (b:=16141393920) (c:=16141516800) (lo:=718811567) (mid:=718816831) (hi:=718822017) (u:=5264) (v:=5186) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141885440=718837661 :=
  positive_midpoint (a:=16141516800) (b:=16141885440) (c:=16142376960) (lo:=718822017) (mid:=718837661) (hi:=718858353) (u:=15644) (v:=20692) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141762560=718832469 :=
  positive_midpoint (a:=16141516800) (b:=16141762560) (c:=16141885440) (lo:=718822017) (mid:=718832469) (hi:=718837661) (u:=10452) (v:=5192) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141639680=718827237 :=
  positive_midpoint (a:=16141516800) (b:=16141639680) (c:=16141762560) (lo:=718822017) (mid:=718827237) (hi:=718832469) (u:=5220) (v:=5232) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16141763424=718832506 :=
  positive_midpoint (a:=16141762560) (b:=16141763424) (c:=16141885440) (lo:=718832469) (mid:=718832506) (hi:=718837661) (u:=37) (v:=5155) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142131200=718847953 :=
  positive_midpoint (a:=16141885440) (b:=16142131200) (c:=16142376960) (lo:=718837661) (mid:=718847953) (hi:=718858353) (u:=10292) (v:=10400) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142008320=718842851 :=
  positive_midpoint (a:=16141885440) (b:=16142008320) (c:=16142131200) (lo:=718837661) (mid:=718842851) (hi:=718847953) (u:=5190) (v:=5102) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142254080=718853154 :=
  positive_midpoint (a:=16142131200) (b:=16142254080) (c:=16142376960) (lo:=718847953) (mid:=718853154) (hi:=718858353) (u:=5201) (v:=5199) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144097280=718931411 :=
  positive_midpoint (a:=16142376960) (b:=16144097280) (c:=16145620582) (lo:=718858353) (mid:=718931411) (hi:=718996065) (u:=73058) (v:=64654) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143114240=718889597 :=
  positive_midpoint (a:=16142376960) (b:=16143114240) (c:=16144097280) (lo:=718858353) (mid:=718889597) (hi:=718931411) (u:=31244) (v:=41814) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142745600=718873944 :=
  positive_midpoint (a:=16142376960) (b:=16142745600) (c:=16143114240) (lo:=718858353) (mid:=718873944) (hi:=718889597) (u:=15591) (v:=15653) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142622720=718868774 :=
  positive_midpoint (a:=16142376960) (b:=16142622720) (c:=16142745600) (lo:=718858353) (mid:=718868774) (hi:=718873944) (u:=10421) (v:=5170) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142499840=718863523 :=
  positive_midpoint (a:=16142376960) (b:=16142499840) (c:=16142622720) (lo:=718858353) (mid:=718863523) (hi:=718868774) (u:=5170) (v:=5251) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142649364=718869878 :=
  positive_midpoint (a:=16142622720) (b:=16142649364) (c:=16142745600) (lo:=718868774) (mid:=718869878) (hi:=718873944) (u:=1104) (v:=4066) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142868480=718879162 :=
  positive_midpoint (a:=16142745600) (b:=16142868480) (c:=16143114240) (lo:=718873944) (mid:=718879162) (hi:=718889597) (u:=5218) (v:=10435) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142805717=718876492 :=
  positive_midpoint (a:=16142745600) (b:=16142805717) (c:=16142868480) (lo:=718873944) (mid:=718876492) (hi:=718879162) (u:=2548) (v:=2670) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16142991360=718884352 :=
  positive_midpoint (a:=16142868480) (b:=16142991360) (c:=16143114240) (lo:=718879162) (mid:=718884352) (hi:=718889597) (u:=5190) (v:=5245) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143605760=718910533 :=
  positive_midpoint (a:=16143114240) (b:=16143605760) (c:=16144097280) (lo:=718889597) (mid:=718910533) (hi:=718931411) (u:=20936) (v:=20878) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143360000=718900080 :=
  positive_midpoint (a:=16143114240) (b:=16143360000) (c:=16143605760) (lo:=718889597) (mid:=718900080) (hi:=718910533) (u:=10483) (v:=10453) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143237120=718894822 :=
  positive_midpoint (a:=16143114240) (b:=16143237120) (c:=16143360000) (lo:=718889597) (mid:=718894822) (hi:=718900080) (u:=5225) (v:=5258) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143482880=718905281 :=
  positive_midpoint (a:=16143360000) (b:=16143482880) (c:=16143605760) (lo:=718900080) (mid:=718905281) (hi:=718910533) (u:=5201) (v:=5252) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143851520=718920944 :=
  positive_midpoint (a:=16143605760) (b:=16143851520) (c:=16144097280) (lo:=718910533) (mid:=718920944) (hi:=718931411) (u:=10411) (v:=10467) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143728640=718915714 :=
  positive_midpoint (a:=16143605760) (b:=16143728640) (c:=16143851520) (lo:=718910533) (mid:=718915714) (hi:=718920944) (u:=5181) (v:=5230) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16143974400=718926192 :=
  positive_midpoint (a:=16143851520) (b:=16143974400) (c:=16144097280) (lo:=718920944) (mid:=718926192) (hi:=718931411) (u:=5248) (v:=5219) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144890708=718965148 :=
  positive_midpoint (a:=16144097280) (b:=16144890708) (c:=16145620582) (lo:=718931411) (mid:=718965148) (hi:=718996065) (u:=33737) (v:=30917) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144588800=718952377 :=
  positive_midpoint (a:=16144097280) (b:=16144588800) (c:=16144890708) (lo:=718931411) (mid:=718952377) (hi:=718965148) (u:=20966) (v:=12771) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144343040=718941982 :=
  positive_midpoint (a:=16144097280) (b:=16144343040) (c:=16144588800) (lo:=718931411) (mid:=718941982) (hi:=718952377) (u:=10571) (v:=10395) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144220160=718936679 :=
  positive_midpoint (a:=16144097280) (b:=16144220160) (c:=16144343040) (lo:=718931411) (mid:=718936679) (hi:=718941982) (u:=5268) (v:=5303) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144465920=718947148 :=
  positive_midpoint (a:=16144343040) (b:=16144465920) (c:=16144588800) (lo:=718941982) (mid:=718947148) (hi:=718952377) (u:=5166) (v:=5229) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144734315=718958456 :=
  positive_midpoint (a:=16144588800) (b:=16144734315) (c:=16144890708) (lo:=718952377) (mid:=718958456) (hi:=718965148) (u:=6079) (v:=6692) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144711680=718957512 :=
  positive_midpoint (a:=16144588800) (b:=16144711680) (c:=16144734315) (lo:=718952377) (mid:=718957512) (hi:=718958456) (u:=5135) (v:=944) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144834560=718962710 :=
  positive_midpoint (a:=16144734315) (b:=16144834560) (c:=16144890708) (lo:=718958456) (mid:=718962710) (hi:=718965148) (u:=4254) (v:=2438) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145326080=718983580 :=
  positive_midpoint (a:=16144890708) (b:=16145326080) (c:=16145620582) (lo:=718965148) (mid:=718983580) (hi:=718996065) (u:=18432) (v:=12485) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145080320=718973119 :=
  positive_midpoint (a:=16144890708) (b:=16145080320) (c:=16145326080) (lo:=718965148) (mid:=718973119) (hi:=718983580) (u:=7971) (v:=10461) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16144957440=718967919 :=
  positive_midpoint (a:=16144890708) (b:=16144957440) (c:=16145080320) (lo:=718965148) (mid:=718967919) (hi:=718973119) (u:=2771) (v:=5200) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145203200=718978313 :=
  positive_midpoint (a:=16145080320) (b:=16145203200) (c:=16145326080) (lo:=718973119) (mid:=718978313) (hi:=718983580) (u:=5194) (v:=5267) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145448960=718988813 :=
  positive_midpoint (a:=16145326080) (b:=16145448960) (c:=16145620582) (lo:=718983580) (mid:=718988813) (hi:=718996065) (u:=5233) (v:=7252) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145359905=718985031 :=
  positive_midpoint (a:=16145326080) (b:=16145359905) (c:=16145448960) (lo:=718983580) (mid:=718985031) (hi:=718988813) (u:=1451) (v:=3782) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : Nat.count Nat.Prime 16145571840=718994013 :=
  positive_midpoint (a:=16145448960) (b:=16145571840) (c:=16145620582) (lo:=718988813) (mid:=718994013) (hi:=718996065) (u:=5200) (v:=2052) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank619603FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16139366658:ℕ).primeCounting=718730513 := c64 h0 h1
theorem rank619589FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16139731338:ℕ).primeCounting=718746169 := c68 h0 h1
theorem rank619583FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16139887634:ℕ).primeCounting=718752742 := c70 h0 h1
theorem rank619573FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16140148134:ℕ).primeCounting=718763791 := c73 h0 h1
theorem rank619561FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16140460745:ℕ).primeCounting=718777078 := c77 h0 h1
theorem rank619543FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16140929685:ℕ).primeCounting=718796948 := c82 h0 h1
theorem rank619537FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16141086004:ℕ).primeCounting=718803665 := c84 h0 h1
theorem rank619511FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16141763423:ℕ).primeCounting=718832506 := c91 h0 h1
theorem rank619477FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16142649363:ℕ).primeCounting=718869878 := c99 h0 h1
theorem rank619471FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16142805716:ℕ).primeCounting=718876492 := c101 h0 h1
theorem rank619397FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16144734314:ℕ).primeCounting=718958456 := c118 h0 h1
theorem rank619391FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16144890707:ℕ).primeCounting=718965148 := c120 h0 h1
theorem rank619373FromCounts (h0 : Nat.count Nat.Prime 16133775360=718492777) (h1 : Nat.count Nat.Prime 16637091840=739891358) : (16145359904:ℕ).primeCounting=718985031 := c125 h0 h1
end ConfirmedCensus16133775360To16637091840
