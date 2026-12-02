module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus30729953280To31233269760Boundaries
import ConfirmedCensus30729953280To31233269760Bounds1
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus30729953280To31233269760
theorem c96 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740760097=1330698830 :=
  positive_midpoint (a:=30737326080) (b:=30740760097) (c:=30744453120) (lo:=1330556820) (mid:=1330698830) (hi:=1330851843) (u:=142010) (v:=153013) b64_96 b96_128 (c64 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c80 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739059201=1330628558 :=
  positive_midpoint (a:=30737326080) (b:=30739059201) (c:=30740760097) (lo:=1330556820) (mid:=1330628558) (hi:=1330698830) (u:=71738) (v:=70272) b64_80 b80_96 (c64 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c72 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738186240=1330592499 :=
  positive_midpoint (a:=30737326080) (b:=30738186240) (c:=30739059201) (lo:=1330556820) (mid:=1330592499) (hi:=1330628558) (u:=35679) (v:=36059) b64_72 b72_80 (c64 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c68 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737736412=1330573873 :=
  positive_midpoint (a:=30737326080) (b:=30737736412) (c:=30738186240) (lo:=1330556820) (mid:=1330573873) (hi:=1330592499) (u:=17053) (v:=18626) b64_68 b68_72 (c64 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c66 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737571840=1330567052 :=
  positive_midpoint (a:=30737326080) (b:=30737571840) (c:=30737736412) (lo:=1330556820) (mid:=1330567052) (hi:=1330573873) (u:=10232) (v:=6821) b64_66 b66_68 (c64 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c65 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737448960=1330561925 :=
  positive_midpoint (a:=30737326080) (b:=30737448960) (c:=30737571840) (lo:=1330556820) (mid:=1330561925) (hi:=1330567052) (u:=5105) (v:=5127) delta64 delta65 (c64 h0 h1) (c66 h0 h1) (by decide) (by decide)
theorem c67 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737694720=1330572157 :=
  positive_midpoint (a:=30737571840) (b:=30737694720) (c:=30737736412) (lo:=1330567052) (mid:=1330572157) (hi:=1330573873) (u:=5105) (v:=1716) delta66 delta67 (c66 h0 h1) (c68 h0 h1) (by decide) (by decide)
theorem c70 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737940480=1330582347 :=
  positive_midpoint (a:=30737736412) (b:=30737940480) (c:=30738186240) (lo:=1330573873) (mid:=1330582347) (hi:=1330592499) (u:=8474) (v:=10152) b68_70 b70_72 (c68 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c69 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30737817600=1330577211 :=
  positive_midpoint (a:=30737736412) (b:=30737817600) (c:=30737940480) (lo:=1330573873) (mid:=1330577211) (hi:=1330582347) (u:=3338) (v:=5136) delta68 delta69 (c68 h0 h1) (c70 h0 h1) (by decide) (by decide)
theorem c71 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738063360=1330587416 :=
  positive_midpoint (a:=30737940480) (b:=30738063360) (c:=30738186240) (lo:=1330582347) (mid:=1330587416) (hi:=1330592499) (u:=5069) (v:=5083) delta70 delta71 (c70 h0 h1) (c72 h0 h1) (by decide) (by decide)
theorem c76 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738677760=1330612756 :=
  positive_midpoint (a:=30738186240) (b:=30738677760) (c:=30739059201) (lo:=1330592499) (mid:=1330612756) (hi:=1330628558) (u:=20257) (v:=15802) b72_76 b76_80 (c72 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c74 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738432000=1330602704 :=
  positive_midpoint (a:=30738186240) (b:=30738432000) (c:=30738677760) (lo:=1330592499) (mid:=1330602704) (hi:=1330612756) (u:=10205) (v:=10052) b72_74 b74_76 (c72 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c73 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738309120=1330597568 :=
  positive_midpoint (a:=30738186240) (b:=30738309120) (c:=30738432000) (lo:=1330592499) (mid:=1330597568) (hi:=1330602704) (u:=5069) (v:=5136) delta72 delta73 (c72 h0 h1) (c74 h0 h1) (by decide) (by decide)
theorem c75 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738554880=1330607759 :=
  positive_midpoint (a:=30738432000) (b:=30738554880) (c:=30738677760) (lo:=1330602704) (mid:=1330607759) (hi:=1330612756) (u:=5055) (v:=4997) delta74 delta75 (c74 h0 h1) (c76 h0 h1) (by decide) (by decide)
theorem c78 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738923520=1330622991 :=
  positive_midpoint (a:=30738677760) (b:=30738923520) (c:=30739059201) (lo:=1330612756) (mid:=1330622991) (hi:=1330628558) (u:=10235) (v:=5567) b76_78 b78_80 (c76 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c77 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30738800640=1330617902 :=
  positive_midpoint (a:=30738677760) (b:=30738800640) (c:=30738923520) (lo:=1330612756) (mid:=1330617902) (hi:=1330622991) (u:=5146) (v:=5089) delta76 delta77 (c76 h0 h1) (c78 h0 h1) (by decide) (by decide)
theorem c79 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739046400=1330628039 :=
  positive_midpoint (a:=30738923520) (b:=30739046400) (c:=30739059201) (lo:=1330622991) (mid:=1330628039) (hi:=1330628558) (u:=5048) (v:=519) delta78 delta79 (c78 h0 h1) (c80 h0 h1) (by decide) (by decide)
theorem c88 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740004120=1330667626 :=
  positive_midpoint (a:=30739059201) (b:=30740004120) (c:=30740760097) (lo:=1330628558) (mid:=1330667626) (hi:=1330698830) (u:=39068) (v:=31204) b80_88 b88_96 (c80 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c84 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739537920=1330648293 :=
  positive_midpoint (a:=30739059201) (b:=30739537920) (c:=30740004120) (lo:=1330628558) (mid:=1330648293) (hi:=1330667626) (u:=19735) (v:=19333) b80_84 b84_88 (c80 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c82 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739292160=1330638175 :=
  positive_midpoint (a:=30739059201) (b:=30739292160) (c:=30739537920) (lo:=1330628558) (mid:=1330638175) (hi:=1330648293) (u:=9617) (v:=10118) b80_82 b82_84 (c80 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c81 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739169280=1330633104 :=
  positive_midpoint (a:=30739059201) (b:=30739169280) (c:=30739292160) (lo:=1330628558) (mid:=1330633104) (hi:=1330638175) (u:=4546) (v:=5071) delta80 delta81 (c80 h0 h1) (c82 h0 h1) (by decide) (by decide)
theorem c83 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739415040=1330643203 :=
  positive_midpoint (a:=30739292160) (b:=30739415040) (c:=30739537920) (lo:=1330638175) (mid:=1330643203) (hi:=1330648293) (u:=5028) (v:=5090) delta82 delta83 (c82 h0 h1) (c84 h0 h1) (by decide) (by decide)
theorem c86 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739783680=1330658520 :=
  positive_midpoint (a:=30739537920) (b:=30739783680) (c:=30740004120) (lo:=1330648293) (mid:=1330658520) (hi:=1330667626) (u:=10227) (v:=9106) b84_86 b86_88 (c84 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c85 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739660800=1330653429 :=
  positive_midpoint (a:=30739537920) (b:=30739660800) (c:=30739783680) (lo:=1330648293) (mid:=1330653429) (hi:=1330658520) (u:=5136) (v:=5091) delta84 delta85 (c84 h0 h1) (c86 h0 h1) (by decide) (by decide)
theorem c87 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30739906560=1330663668 :=
  positive_midpoint (a:=30739783680) (b:=30739906560) (c:=30740004120) (lo:=1330658520) (mid:=1330663668) (hi:=1330667626) (u:=5148) (v:=3958) delta86 delta87 (c86 h0 h1) (c88 h0 h1) (by decide) (by decide)
theorem c92 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740275200=1330678763 :=
  positive_midpoint (a:=30740004120) (b:=30740275200) (c:=30740760097) (lo:=1330667626) (mid:=1330678763) (hi:=1330698830) (u:=11137) (v:=20067) b88_92 b92_96 (c88 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c90 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740152320=1330673741 :=
  positive_midpoint (a:=30740004120) (b:=30740152320) (c:=30740275200) (lo:=1330667626) (mid:=1330673741) (hi:=1330678763) (u:=6115) (v:=5022) b88_90 b90_92 (c88 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c89 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740029440=1330668641 :=
  positive_midpoint (a:=30740004120) (b:=30740029440) (c:=30740152320) (lo:=1330667626) (mid:=1330668641) (hi:=1330673741) (u:=1015) (v:=5100) delta88 delta89 (c88 h0 h1) (c90 h0 h1) (by decide) (by decide)
theorem c91 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740193110=1330675366 :=
  positive_midpoint (a:=30740152320) (b:=30740193110) (c:=30740275200) (lo:=1330673741) (mid:=1330675366) (hi:=1330678763) (u:=1625) (v:=3397) delta90 delta91 (c90 h0 h1) (c92 h0 h1) (by decide) (by decide)
theorem c94 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740520960=1330688915 :=
  positive_midpoint (a:=30740275200) (b:=30740520960) (c:=30740760097) (lo:=1330678763) (mid:=1330688915) (hi:=1330698830) (u:=10152) (v:=9915) b92_94 b94_96 (c92 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c93 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740398080=1330683787 :=
  positive_midpoint (a:=30740275200) (b:=30740398080) (c:=30740520960) (lo:=1330678763) (mid:=1330683787) (hi:=1330688915) (u:=5024) (v:=5128) delta92 delta93 (c92 h0 h1) (c94 h0 h1) (by decide) (by decide)
theorem c95 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740643840=1330694031 :=
  positive_midpoint (a:=30740520960) (b:=30740643840) (c:=30740760097) (lo:=1330688915) (mid:=1330694031) (hi:=1330698830) (u:=5116) (v:=4799) delta94 delta95 (c94 h0 h1) (c96 h0 h1) (by decide) (by decide)
theorem c112 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742609920=1330775360 :=
  positive_midpoint (a:=30740760097) (b:=30742609920) (c:=30744453120) (lo:=1330698830) (mid:=1330775360) (hi:=1330851843) (u:=76530) (v:=76483) b96_112 b112_128 (c96 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c104 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741626880=1330734717 :=
  positive_midpoint (a:=30740760097) (b:=30741626880) (c:=30742609920) (lo:=1330698830) (mid:=1330734717) (hi:=1330775360) (u:=35887) (v:=40643) b96_104 b104_112 (c96 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c100 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741135360=1330714366 :=
  positive_midpoint (a:=30740760097) (b:=30741135360) (c:=30741626880) (lo:=1330698830) (mid:=1330714366) (hi:=1330734717) (u:=15536) (v:=20351) b96_100 b100_104 (c96 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c98 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740889600=1330704134 :=
  positive_midpoint (a:=30740760097) (b:=30740889600) (c:=30741135360) (lo:=1330698830) (mid:=1330704134) (hi:=1330714366) (u:=5304) (v:=10232) b96_98 b98_100 (c96 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c97 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30740766720=1330699086 :=
  positive_midpoint (a:=30740760097) (b:=30740766720) (c:=30740889600) (lo:=1330698830) (mid:=1330699086) (hi:=1330704134) (u:=256) (v:=5048) delta96 delta97 (c96 h0 h1) (c98 h0 h1) (by decide) (by decide)
theorem c99 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741012480=1330709264 :=
  positive_midpoint (a:=30740889600) (b:=30741012480) (c:=30741135360) (lo:=1330704134) (mid:=1330709264) (hi:=1330714366) (u:=5130) (v:=5102) delta98 delta99 (c98 h0 h1) (c100 h0 h1) (by decide) (by decide)
theorem c102 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741381120=1330724532 :=
  positive_midpoint (a:=30741135360) (b:=30741381120) (c:=30741626880) (lo:=1330714366) (mid:=1330724532) (hi:=1330734717) (u:=10166) (v:=10185) b100_102 b102_104 (c100 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c101 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741258240=1330719430 :=
  positive_midpoint (a:=30741135360) (b:=30741258240) (c:=30741381120) (lo:=1330714366) (mid:=1330719430) (hi:=1330724532) (u:=5064) (v:=5102) delta100 delta101 (c100 h0 h1) (c102 h0 h1) (by decide) (by decide)
theorem c103 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741504000=1330729596 :=
  positive_midpoint (a:=30741381120) (b:=30741504000) (c:=30741626880) (lo:=1330724532) (mid:=1330729596) (hi:=1330734717) (u:=5064) (v:=5121) delta102 delta103 (c102 h0 h1) (c104 h0 h1) (by decide) (by decide)
theorem c108 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742118400=1330755008 :=
  positive_midpoint (a:=30741626880) (b:=30742118400) (c:=30742609920) (lo:=1330734717) (mid:=1330755008) (hi:=1330775360) (u:=20291) (v:=20352) b104_108 b108_112 (c104 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c106 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741872640=1330744856 :=
  positive_midpoint (a:=30741626880) (b:=30741872640) (c:=30742118400) (lo:=1330734717) (mid:=1330744856) (hi:=1330755008) (u:=10139) (v:=10152) b104_106 b106_108 (c104 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c105 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741749760=1330739725 :=
  positive_midpoint (a:=30741626880) (b:=30741749760) (c:=30741872640) (lo:=1330734717) (mid:=1330739725) (hi:=1330744856) (u:=5008) (v:=5131) delta104 delta105 (c104 h0 h1) (c106 h0 h1) (by decide) (by decide)
theorem c107 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30741995520=1330749926 :=
  positive_midpoint (a:=30741872640) (b:=30741995520) (c:=30742118400) (lo:=1330744856) (mid:=1330749926) (hi:=1330755008) (u:=5070) (v:=5082) delta106 delta107 (c106 h0 h1) (c108 h0 h1) (by decide) (by decide)
theorem c110 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742364160=1330765173 :=
  positive_midpoint (a:=30742118400) (b:=30742364160) (c:=30742609920) (lo:=1330755008) (mid:=1330765173) (hi:=1330775360) (u:=10165) (v:=10187) b108_110 b110_112 (c108 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c109 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742241280=1330760084 :=
  positive_midpoint (a:=30742118400) (b:=30742241280) (c:=30742364160) (lo:=1330755008) (mid:=1330760084) (hi:=1330765173) (u:=5076) (v:=5089) delta108 delta109 (c108 h0 h1) (c110 h0 h1) (by decide) (by decide)
theorem c111 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742487040=1330770248 :=
  positive_midpoint (a:=30742364160) (b:=30742487040) (c:=30742609920) (lo:=1330765173) (mid:=1330770248) (hi:=1330775360) (u:=5075) (v:=5112) delta110 delta111 (c110 h0 h1) (c112 h0 h1) (by decide) (by decide)
theorem c120 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743592960=1330816249 :=
  positive_midpoint (a:=30742609920) (b:=30743592960) (c:=30744453120) (lo:=1330775360) (mid:=1330816249) (hi:=1330851843) (u:=40889) (v:=35594) b112_120 b120_128 (c112 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c116 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743101440=1330795712 :=
  positive_midpoint (a:=30742609920) (b:=30743101440) (c:=30743592960) (lo:=1330775360) (mid:=1330795712) (hi:=1330816249) (u:=20352) (v:=20537) b112_116 b116_120 (c112 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c114 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742855680=1330785498 :=
  positive_midpoint (a:=30742609920) (b:=30742855680) (c:=30743101440) (lo:=1330775360) (mid:=1330785498) (hi:=1330795712) (u:=10138) (v:=10214) b112_114 b114_116 (c112 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c113 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742732800=1330780409 :=
  positive_midpoint (a:=30742609920) (b:=30742732800) (c:=30742855680) (lo:=1330775360) (mid:=1330780409) (hi:=1330785498) (u:=5049) (v:=5089) delta112 delta113 (c112 h0 h1) (c114 h0 h1) (by decide) (by decide)
theorem c115 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30742978560=1330790613 :=
  positive_midpoint (a:=30742855680) (b:=30742978560) (c:=30743101440) (lo:=1330785498) (mid:=1330790613) (hi:=1330795712) (u:=5115) (v:=5099) delta114 delta115 (c114 h0 h1) (c116 h0 h1) (by decide) (by decide)
theorem c118 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743347200=1330805960 :=
  positive_midpoint (a:=30743101440) (b:=30743347200) (c:=30743592960) (lo:=1330795712) (mid:=1330805960) (hi:=1330816249) (u:=10248) (v:=10289) b116_118 b118_120 (c116 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c117 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743224320=1330800847 :=
  positive_midpoint (a:=30743101440) (b:=30743224320) (c:=30743347200) (lo:=1330795712) (mid:=1330800847) (hi:=1330805960) (u:=5135) (v:=5113) delta116 delta117 (c116 h0 h1) (c118 h0 h1) (by decide) (by decide)
theorem c119 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743470080=1330811167 :=
  positive_midpoint (a:=30743347200) (b:=30743470080) (c:=30743592960) (lo:=1330805960) (mid:=1330811167) (hi:=1330816249) (u:=5207) (v:=5082) delta118 delta119 (c118 h0 h1) (c120 h0 h1) (by decide) (by decide)
theorem c124 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743961600=1330831481 :=
  positive_midpoint (a:=30743592960) (b:=30743961600) (c:=30744453120) (lo:=1330816249) (mid:=1330831481) (hi:=1330851843) (u:=15232) (v:=20362) b120_124 b124_128 (c120 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c122 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743715840=1330821287 :=
  positive_midpoint (a:=30743592960) (b:=30743715840) (c:=30743961600) (lo:=1330816249) (mid:=1330821287) (hi:=1330831481) (u:=5038) (v:=10194) b120_122 b122_124 (c120 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c121 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743595341=1330816348 :=
  positive_midpoint (a:=30743592960) (b:=30743595341) (c:=30743715840) (lo:=1330816249) (mid:=1330816348) (hi:=1330821287) (u:=99) (v:=4939) delta120 delta121 (c120 h0 h1) (c122 h0 h1) (by decide) (by decide)
theorem c123 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30743838720=1330826411 :=
  positive_midpoint (a:=30743715840) (b:=30743838720) (c:=30743961600) (lo:=1330821287) (mid:=1330826411) (hi:=1330831481) (u:=5124) (v:=5070) delta122 delta123 (c122 h0 h1) (c124 h0 h1) (by decide) (by decide)
theorem c126 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744207360=1330841651 :=
  positive_midpoint (a:=30743961600) (b:=30744207360) (c:=30744453120) (lo:=1330831481) (mid:=1330841651) (hi:=1330851843) (u:=10170) (v:=10192) b124_126 b126_128 (c124 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem c125 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744084480=1330836502 :=
  positive_midpoint (a:=30743961600) (b:=30744084480) (c:=30744207360) (lo:=1330831481) (mid:=1330836502) (hi:=1330841651) (u:=5021) (v:=5149) delta124 delta125 (c124 h0 h1) (c126 h0 h1) (by decide) (by decide)
theorem c127 (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : Nat.count Nat.Prime 30744330240=1330846749 :=
  positive_midpoint (a:=30744207360) (b:=30744330240) (c:=30744453120) (lo:=1330841651) (mid:=1330846749) (hi:=1330851843) (u:=5098) (v:=5094) delta126 delta127 (c126 h0 h1) (c128 h0 h1) (by decide) (by decide)
theorem rank325333FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30737736411:ℕ).primeCounting=1330573873 := c68 h0 h1
theorem rank325319FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30739059200:ℕ).primeCounting=1330628558 := c80 h0 h1
theorem rank325309FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30740004119:ℕ).primeCounting=1330667626 := c88 h0 h1
theorem rank325307FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30740193109:ℕ).primeCounting=1330675366 := c91 h0 h1
theorem rank325301FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30740760096:ℕ).primeCounting=1330698830 := c96 h0 h1
theorem rank325271FromCounts (h0 : Nat.count Nat.Prime 30729953280=1330251179) (h1 : Nat.count Nat.Prime 31233269760=1351084807) : (30743595340:ℕ).primeCounting=1330816348 := c121 h0 h1
end ConfirmedCensus30729953280To31233269760
