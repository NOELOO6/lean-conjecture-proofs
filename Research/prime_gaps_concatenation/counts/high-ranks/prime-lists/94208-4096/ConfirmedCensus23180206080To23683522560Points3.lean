module
public import Mathlib.NumberTheory.PrimeCounting
public import PrimeBatchCensus
import ConfirmedCensus23180206080To23683522560Boundaries
import ConfirmedCensus23180206080To23683522560Bounds3
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount.PrimeBatch
public section
namespace ConfirmedCensus23180206080To23683522560
theorem c224 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203184640=1016823952 :=
  positive_midpoint (a:=23200112640) (b:=23203184640) (c:=23206748160) (lo:=1016695638) (mid:=1016823952) (hi:=1016973153) (u:=128314) (v:=149201) b192_224 b224_256 (c192 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c208 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201710080=1016762526 :=
  positive_midpoint (a:=23200112640) (b:=23201710080) (c:=23203184640) (lo:=1016695638) (mid:=1016762526) (hi:=1016823952) (u:=66888) (v:=61426) b192_208 b208_224 (c192 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c200 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200849920=1016726520 :=
  positive_midpoint (a:=23200112640) (b:=23200849920) (c:=23201710080) (lo:=1016695638) (mid:=1016726520) (hi:=1016762526) (u:=30882) (v:=36006) b192_200 b200_208 (c192 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c196 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200481280=1016711049 :=
  positive_midpoint (a:=23200112640) (b:=23200481280) (c:=23200849920) (lo:=1016695638) (mid:=1016711049) (hi:=1016726520) (u:=15411) (v:=15471) b192_196 b196_200 (c192 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c194 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200295108=1016703223 :=
  positive_midpoint (a:=23200112640) (b:=23200295108) (c:=23200481280) (lo:=1016695638) (mid:=1016703223) (hi:=1016711049) (u:=7585) (v:=7826) b192_194 b194_196 (c192 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c193 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200235520=1016700706 :=
  positive_midpoint (a:=23200112640) (b:=23200235520) (c:=23200295108) (lo:=1016695638) (mid:=1016700706) (hi:=1016703223) (u:=5068) (v:=2517) delta192 delta193 (c192 h0 h1) (c194 h0 h1) (by decide) (by decide)
theorem c195 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200358400=1016705911 :=
  positive_midpoint (a:=23200295108) (b:=23200358400) (c:=23200481280) (lo:=1016703223) (mid:=1016705911) (hi:=1016711049) (u:=2688) (v:=5138) delta194 delta195 (c194 h0 h1) (c196 h0 h1) (by decide) (by decide)
theorem c198 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200725719=1016721327 :=
  positive_midpoint (a:=23200481280) (b:=23200725719) (c:=23200849920) (lo:=1016711049) (mid:=1016721327) (hi:=1016726520) (u:=10278) (v:=5193) b196_198 b198_200 (c196 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c197 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200604160=1016716184 :=
  positive_midpoint (a:=23200481280) (b:=23200604160) (c:=23200725719) (lo:=1016711049) (mid:=1016716184) (hi:=1016721327) (u:=5135) (v:=5143) delta196 delta197 (c196 h0 h1) (c198 h0 h1) (by decide) (by decide)
theorem c199 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200727040=1016721386 :=
  positive_midpoint (a:=23200725719) (b:=23200727040) (c:=23200849920) (lo:=1016721327) (mid:=1016721386) (hi:=1016726520) (u:=59) (v:=5134) delta198 delta199 (c198 h0 h1) (c200 h0 h1) (by decide) (by decide)
theorem c204 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201218560=1016741962 :=
  positive_midpoint (a:=23200849920) (b:=23201218560) (c:=23201710080) (lo:=1016726520) (mid:=1016741962) (hi:=1016762526) (u:=15442) (v:=20564) b200_204 b204_208 (c200 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c202 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200972800=1016731551 :=
  positive_midpoint (a:=23200849920) (b:=23200972800) (c:=23201218560) (lo:=1016726520) (mid:=1016731551) (hi:=1016741962) (u:=5031) (v:=10411) b200_202 b202_204 (c200 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c201 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23200941031=1016730252 :=
  positive_midpoint (a:=23200849920) (b:=23200941031) (c:=23200972800) (lo:=1016726520) (mid:=1016730252) (hi:=1016731551) (u:=3732) (v:=1299) delta200 delta201 (c200 h0 h1) (c202 h0 h1) (by decide) (by decide)
theorem c203 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201095680=1016736757 :=
  positive_midpoint (a:=23200972800) (b:=23201095680) (c:=23201218560) (lo:=1016731551) (mid:=1016736757) (hi:=1016741962) (u:=5206) (v:=5205) delta202 delta203 (c202 h0 h1) (c204 h0 h1) (by decide) (by decide)
theorem c206 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201464320=1016752339 :=
  positive_midpoint (a:=23201218560) (b:=23201464320) (c:=23201710080) (lo:=1016741962) (mid:=1016752339) (hi:=1016762526) (u:=10377) (v:=10187) b204_206 b206_208 (c204 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c205 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201341440=1016747134 :=
  positive_midpoint (a:=23201218560) (b:=23201341440) (c:=23201464320) (lo:=1016741962) (mid:=1016747134) (hi:=1016752339) (u:=5172) (v:=5205) delta204 delta205 (c204 h0 h1) (c206 h0 h1) (by decide) (by decide)
theorem c207 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201587200=1016757401 :=
  positive_midpoint (a:=23201464320) (b:=23201587200) (c:=23201710080) (lo:=1016752339) (mid:=1016757401) (hi:=1016762526) (u:=5062) (v:=5125) delta206 delta207 (c206 h0 h1) (c208 h0 h1) (by decide) (by decide)
theorem c216 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202555994=1016797676 :=
  positive_midpoint (a:=23201710080) (b:=23202555994) (c:=23203184640) (lo:=1016762526) (mid:=1016797676) (hi:=1016823952) (u:=35150) (v:=26276) b208_216 b216_224 (c208 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c212 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202078720=1016777889 :=
  positive_midpoint (a:=23201710080) (b:=23202078720) (c:=23202555994) (lo:=1016762526) (mid:=1016777889) (hi:=1016797676) (u:=15363) (v:=19787) b208_212 b212_216 (c208 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c210 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201909982=1016770805 :=
  positive_midpoint (a:=23201710080) (b:=23201909982) (c:=23202078720) (lo:=1016762526) (mid:=1016770805) (hi:=1016777889) (u:=8279) (v:=7084) b208_210 b210_212 (c208 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c209 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201832960=1016767584 :=
  positive_midpoint (a:=23201710080) (b:=23201832960) (c:=23201909982) (lo:=1016762526) (mid:=1016767584) (hi:=1016770805) (u:=5058) (v:=3221) delta208 delta209 (c208 h0 h1) (c210 h0 h1) (by decide) (by decide)
theorem c211 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23201955840=1016772729 :=
  positive_midpoint (a:=23201909982) (b:=23201955840) (c:=23202078720) (lo:=1016770805) (mid:=1016772729) (hi:=1016777889) (u:=1924) (v:=5160) delta210 delta211 (c210 h0 h1) (c212 h0 h1) (by decide) (by decide)
theorem c214 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202324480=1016788037 :=
  positive_midpoint (a:=23202078720) (b:=23202324480) (c:=23202555994) (lo:=1016777889) (mid:=1016788037) (hi:=1016797676) (u:=10148) (v:=9639) b212_214 b214_216 (c212 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c213 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202201600=1016783008 :=
  positive_midpoint (a:=23202078720) (b:=23202201600) (c:=23202324480) (lo:=1016777889) (mid:=1016783008) (hi:=1016788037) (u:=5119) (v:=5029) delta212 delta213 (c212 h0 h1) (c214 h0 h1) (by decide) (by decide)
theorem c215 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202447360=1016793201 :=
  positive_midpoint (a:=23202324480) (b:=23202447360) (c:=23202555994) (lo:=1016788037) (mid:=1016793201) (hi:=1016797676) (u:=5164) (v:=4475) delta214 delta215 (c214 h0 h1) (c216 h0 h1) (by decide) (by decide)
theorem c220 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202879014=1016811137 :=
  positive_midpoint (a:=23202555994) (b:=23202879014) (c:=23203184640) (lo:=1016797676) (mid:=1016811137) (hi:=1016823952) (u:=13461) (v:=12815) b216_220 b220_224 (c216 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c218 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202693120=1016803435 :=
  positive_midpoint (a:=23202555994) (b:=23202693120) (c:=23202879014) (lo:=1016797676) (mid:=1016803435) (hi:=1016811137) (u:=5759) (v:=7702) b216_218 b218_220 (c216 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c217 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202570240=1016798270 :=
  positive_midpoint (a:=23202555994) (b:=23202570240) (c:=23202693120) (lo:=1016797676) (mid:=1016798270) (hi:=1016803435) (u:=594) (v:=5165) delta216 delta217 (c216 h0 h1) (c218 h0 h1) (by decide) (by decide)
theorem c219 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202816000=1016808523 :=
  positive_midpoint (a:=23202693120) (b:=23202816000) (c:=23202879014) (lo:=1016803435) (mid:=1016808523) (hi:=1016811137) (u:=5088) (v:=2614) delta218 delta219 (c218 h0 h1) (c220 h0 h1) (by decide) (by decide)
theorem c222 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202986689=1016815669 :=
  positive_midpoint (a:=23202879014) (b:=23202986689) (c:=23203184640) (lo:=1016811137) (mid:=1016815669) (hi:=1016823952) (u:=4532) (v:=8283) b220_222 b222_224 (c220 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c221 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23202938880=1016813675 :=
  positive_midpoint (a:=23202879014) (b:=23202938880) (c:=23202986689) (lo:=1016811137) (mid:=1016813675) (hi:=1016815669) (u:=2538) (v:=1994) delta220 delta221 (c220 h0 h1) (c222 h0 h1) (by decide) (by decide)
theorem c223 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203061760=1016818813 :=
  positive_midpoint (a:=23202986689) (b:=23203061760) (c:=23203184640) (lo:=1016815669) (mid:=1016818813) (hi:=1016823952) (u:=3144) (v:=5139) delta222 delta223 (c222 h0 h1) (c224 h0 h1) (by decide) (by decide)
theorem c240 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204904960=1016895938 :=
  positive_midpoint (a:=23203184640) (b:=23204904960) (c:=23206748160) (lo:=1016823952) (mid:=1016895938) (hi:=1016973153) (u:=71986) (v:=77215) b224_240 b240_256 (c224 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c232 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204167680=1016865072 :=
  positive_midpoint (a:=23203184640) (b:=23204167680) (c:=23204904960) (lo:=1016823952) (mid:=1016865072) (hi:=1016895938) (u:=41120) (v:=30866) b224_232 b232_240 (c224 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c228 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203676160=1016844509 :=
  positive_midpoint (a:=23203184640) (b:=23203676160) (c:=23204167680) (lo:=1016823952) (mid:=1016844509) (hi:=1016865072) (u:=20557) (v:=20563) b224_228 b228_232 (c224 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c226 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203430400=1016834148 :=
  positive_midpoint (a:=23203184640) (b:=23203430400) (c:=23203676160) (lo:=1016823952) (mid:=1016834148) (hi:=1016844509) (u:=10196) (v:=10361) b224_226 b226_228 (c224 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c225 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203307520=1016829075 :=
  positive_midpoint (a:=23203184640) (b:=23203307520) (c:=23203430400) (lo:=1016823952) (mid:=1016829075) (hi:=1016834148) (u:=5123) (v:=5073) delta224 delta225 (c224 h0 h1) (c226 h0 h1) (by decide) (by decide)
theorem c227 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203553280=1016839303 :=
  positive_midpoint (a:=23203430400) (b:=23203553280) (c:=23203676160) (lo:=1016834148) (mid:=1016839303) (hi:=1016844509) (u:=5155) (v:=5206) delta226 delta227 (c226 h0 h1) (c228 h0 h1) (by decide) (by decide)
theorem c230 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203921920=1016854777 :=
  positive_midpoint (a:=23203676160) (b:=23203921920) (c:=23204167680) (lo:=1016844509) (mid:=1016854777) (hi:=1016865072) (u:=10268) (v:=10295) b228_230 b230_232 (c228 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c229 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23203799040=1016849604 :=
  positive_midpoint (a:=23203676160) (b:=23203799040) (c:=23203921920) (lo:=1016844509) (mid:=1016849604) (hi:=1016854777) (u:=5095) (v:=5173) delta228 delta229 (c228 h0 h1) (c230 h0 h1) (by decide) (by decide)
theorem c231 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204044800=1016859883 :=
  positive_midpoint (a:=23203921920) (b:=23204044800) (c:=23204167680) (lo:=1016854777) (mid:=1016859883) (hi:=1016865072) (u:=5106) (v:=5189) delta230 delta231 (c230 h0 h1) (c232 h0 h1) (by decide) (by decide)
theorem c236 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204536320=1016880532 :=
  positive_midpoint (a:=23204167680) (b:=23204536320) (c:=23204904960) (lo:=1016865072) (mid:=1016880532) (hi:=1016895938) (u:=15460) (v:=15406) b232_236 b236_240 (c232 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c234 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204290560=1016870224 :=
  positive_midpoint (a:=23204167680) (b:=23204290560) (c:=23204536320) (lo:=1016865072) (mid:=1016870224) (hi:=1016880532) (u:=5152) (v:=10308) b232_234 b234_236 (c232 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c233 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204171182=1016865228 :=
  positive_midpoint (a:=23204167680) (b:=23204171182) (c:=23204290560) (lo:=1016865072) (mid:=1016865228) (hi:=1016870224) (u:=156) (v:=4996) delta232 delta233 (c232 h0 h1) (c234 h0 h1) (by decide) (by decide)
theorem c235 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204413440=1016875385 :=
  positive_midpoint (a:=23204290560) (b:=23204413440) (c:=23204536320) (lo:=1016870224) (mid:=1016875385) (hi:=1016880532) (u:=5161) (v:=5147) delta234 delta235 (c234 h0 h1) (c236 h0 h1) (by decide) (by decide)
theorem c238 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204659200=1016885618 :=
  positive_midpoint (a:=23204536320) (b:=23204659200) (c:=23204904960) (lo:=1016880532) (mid:=1016885618) (hi:=1016895938) (u:=5086) (v:=10320) b236_238 b238_240 (c236 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c237 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204601937=1016883218 :=
  positive_midpoint (a:=23204536320) (b:=23204601937) (c:=23204659200) (lo:=1016880532) (mid:=1016883218) (hi:=1016885618) (u:=2686) (v:=2400) delta236 delta237 (c236 h0 h1) (c238 h0 h1) (by decide) (by decide)
theorem c239 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23204782080=1016890769 :=
  positive_midpoint (a:=23204659200) (b:=23204782080) (c:=23204904960) (lo:=1016885618) (mid:=1016890769) (hi:=1016895938) (u:=5151) (v:=5169) delta238 delta239 (c238 h0 h1) (c240 h0 h1) (by decide) (by decide)
theorem c248 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205888000=1016937078 :=
  positive_midpoint (a:=23204904960) (b:=23205888000) (c:=23206748160) (lo:=1016895938) (mid:=1016937078) (hi:=1016973153) (u:=41140) (v:=36075) b240_248 b248_256 (c240 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c244 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205396480=1016916511 :=
  positive_midpoint (a:=23204904960) (b:=23205396480) (c:=23205888000) (lo:=1016895938) (mid:=1016916511) (hi:=1016937078) (u:=20573) (v:=20567) b240_244 b244_248 (c240 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c242 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205150720=1016906220 :=
  positive_midpoint (a:=23204904960) (b:=23205150720) (c:=23205396480) (lo:=1016895938) (mid:=1016906220) (hi:=1016916511) (u:=10282) (v:=10291) b240_242 b242_244 (c240 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c241 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205027840=1016901117 :=
  positive_midpoint (a:=23204904960) (b:=23205027840) (c:=23205150720) (lo:=1016895938) (mid:=1016901117) (hi:=1016906220) (u:=5179) (v:=5103) delta240 delta241 (c240 h0 h1) (c242 h0 h1) (by decide) (by decide)
theorem c243 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205273600=1016911345 :=
  positive_midpoint (a:=23205150720) (b:=23205273600) (c:=23205396480) (lo:=1016906220) (mid:=1016911345) (hi:=1016916511) (u:=5125) (v:=5166) delta242 delta243 (c242 h0 h1) (c244 h0 h1) (by decide) (by decide)
theorem c246 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205642240=1016926739 :=
  positive_midpoint (a:=23205396480) (b:=23205642240) (c:=23205888000) (lo:=1016916511) (mid:=1016926739) (hi:=1016937078) (u:=10228) (v:=10339) b244_246 b246_248 (c244 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c245 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205519360=1016921639 :=
  positive_midpoint (a:=23205396480) (b:=23205519360) (c:=23205642240) (lo:=1016916511) (mid:=1016921639) (hi:=1016926739) (u:=5128) (v:=5100) delta244 delta245 (c244 h0 h1) (c246 h0 h1) (by decide) (by decide)
theorem c247 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23205765120=1016931897 :=
  positive_midpoint (a:=23205642240) (b:=23205765120) (c:=23205888000) (lo:=1016926739) (mid:=1016931897) (hi:=1016937078) (u:=5158) (v:=5181) delta246 delta247 (c246 h0 h1) (c248 h0 h1) (by decide) (by decide)
theorem c252 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206256640=1016952588 :=
  positive_midpoint (a:=23205888000) (b:=23206256640) (c:=23206748160) (lo:=1016937078) (mid:=1016952588) (hi:=1016973153) (u:=15510) (v:=20565) b248_252 b252_256 (c248 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c250 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206109705=1016946383 :=
  positive_midpoint (a:=23205888000) (b:=23206109705) (c:=23206256640) (lo:=1016937078) (mid:=1016946383) (hi:=1016952588) (u:=9305) (v:=6205) b248_250 b250_252 (c248 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c249 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206010880=1016942206 :=
  positive_midpoint (a:=23205888000) (b:=23206010880) (c:=23206109705) (lo:=1016937078) (mid:=1016942206) (hi:=1016946383) (u:=5128) (v:=4177) delta248 delta249 (c248 h0 h1) (c250 h0 h1) (by decide) (by decide)
theorem c251 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206133760=1016947365 :=
  positive_midpoint (a:=23206109705) (b:=23206133760) (c:=23206256640) (lo:=1016946383) (mid:=1016947365) (hi:=1016952588) (u:=982) (v:=5223) delta250 delta251 (c250 h0 h1) (c252 h0 h1) (by decide) (by decide)
theorem c254 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206502400=1016962828 :=
  positive_midpoint (a:=23206256640) (b:=23206502400) (c:=23206748160) (lo:=1016952588) (mid:=1016962828) (hi:=1016973153) (u:=10240) (v:=10325) b252_254 b254_256 (c252 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem c253 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206379520=1016957678 :=
  positive_midpoint (a:=23206256640) (b:=23206379520) (c:=23206502400) (lo:=1016952588) (mid:=1016957678) (hi:=1016962828) (u:=5090) (v:=5150) delta252 delta253 (c252 h0 h1) (c254 h0 h1) (by decide) (by decide)
theorem c255 (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : Nat.count Nat.Prime 23206625280=1016967955 :=
  positive_midpoint (a:=23206502400) (b:=23206625280) (c:=23206748160) (lo:=1016962828) (mid:=1016967955) (hi:=1016973153) (u:=5127) (v:=5198) delta254 delta255 (c254 h0 h1) (c256 h0 h1) (by decide) (by decide)
theorem rank431029FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23200295107:ℕ).primeCounting=1016703223 := c194 h0 h1
theorem rank431021FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23200725718:ℕ).primeCounting=1016721327 := c198 h0 h1
theorem rank431017FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23200941030:ℕ).primeCounting=1016730252 := c201 h0 h1
theorem rank430999FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23201909981:ℕ).primeCounting=1016770805 := c210 h0 h1
theorem rank430987FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23202555993:ℕ).primeCounting=1016797676 := c216 h0 h1
theorem rank430981FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23202879013:ℕ).primeCounting=1016811137 := c220 h0 h1
theorem rank430979FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23202986688:ℕ).primeCounting=1016815669 := c222 h0 h1
theorem rank430957FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23204171181:ℕ).primeCounting=1016865228 := c233 h0 h1
theorem rank430949FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23204601936:ℕ).primeCounting=1016883218 := c237 h0 h1
theorem rank430921FromCounts (h0 : Nat.count Nat.Prime 23180206080=1015860226) (h1 : Nat.count Nat.Prime 23683522560=1036941837) : (23206109704:ℕ).primeCounting=1016946383 := c250 h0 h1
end ConfirmedCensus23180206080To23683522560
